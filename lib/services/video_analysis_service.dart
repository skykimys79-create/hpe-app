// lib/services/video_analysis_service.dart
import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/models/gait_analysis_result.dart';
import 'package:hpe/models/gait_summary.dart';
import 'package:hpe/models/golf_analysis_result.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/models/movement_cycle_result.dart';
import 'package:hpe/services/gait_analyzer.dart';
import 'package:hpe/services/golf_swing_analyzer.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/utils/angle_calculator.dart';
import 'package:hpe/widgets/gait_pose_painter.dart';
import 'package:hpe/widgets/golf_pose_painter.dart';
import 'package:hpe/widgets/movement_pose_painter.dart';
import 'package:hpe/widgets/blue_pose_painter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:hpe/l10n/app_localizations.dart';

/// Windows headless Canvas에서 GPU 텍스처 접근 문제를 피하기 위한 신뢰성 있는 이미지 디코딩.
/// decodeImageFromList()이 반환하는 ui.Image는 GPU 텍스처로 offscreen PictureRecorder에서
/// drawImageRect()가 투명하게 렌더링될 수 있음.
/// 이 함수는 raw RGBA 픽셀로 변환 후 재생성하여 CPU-accessible 이미지를 반환함.
Future<ui.Image> _decodeImageReliably(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodec(bytes);
  final frame = await codec.getNextFrame();
  final decoded = frame.image;
  final width = decoded.width;
  final height = decoded.height;

  // raw RGBA 픽셀 추출 (GPU 의존성 제거)
  final rawData = await decoded.toByteData(format: ui.ImageByteFormat.rawRgba);
  if (rawData == null) return decoded; // fallback: raw 변환 실패 시 원본 반환

  // 독립 버퍼로 복사 (decoded가 GC되어도 안전)
  final rawBytes = Uint8List.fromList(
    rawData.buffer.asUint8List(rawData.offsetInBytes, rawData.lengthInBytes),
  );

  // raw 픽셀로 ui.Image 재생성 — headless canvas에서 항상 안전하게 사용 가능
  final completer = Completer<ui.Image>();
  ui.decodeImageFromPixels(
    rawBytes,
    width,
    height,
    ui.PixelFormat.rgba8888,
    completer.complete,
  );
  return completer.future;
}

// ... (MovementAnalyzer 클래스는 동일) ...
class MovementAnalyzer {
  final List<Pose> poses;
  final List<int> timestamps;
  final String exerciseId;

  MovementAnalyzer(this.poses, this.timestamps, this.exerciseId);

  List<MovementCycleResult> analyze() {
    if (poses.length < 5) return [];

    final angleKey = _getAngleKeyForExercise();
    final angleValues = _getAngleValues(angleKey);
    if (angleValues.isEmpty) return [];

    final peaks = _findKeyEvents(angleValues, findPeaks: true);
    final valleys = _findKeyEvents(angleValues, findPeaks: false);

    if (peaks.length < 2) {
      debugPrint("Not enough peaks found for cycle analysis.");
      return [];
    }

    final List<MovementCycleResult> cycles = [];
    for (int i = 0; i < peaks.length - 1; i++) {
      final startFrame = peaks[i];
      final endFrame = peaks[i + 1];

      final hasValleyInBetween =
          valleys.any((v) => v > startFrame && v < endFrame);
      if (!hasValleyInBetween) {
        debugPrint(
            "Skipping cycle ${i + 1}: No valley found between peaks $startFrame and $endFrame.");
        continue;
      }

      final cyclePoses = poses.sublist(startFrame, endFrame + 1);
      if (cyclePoses.isEmpty) continue;

      final Map<String, List<double>> angleSeries = {};
      final Map<String, double> minAngles = {};
      final Map<String, double> maxAngles = {};
      final relevantAngleKeys = _getRelevantAngleKeys();

      for (int j = 0; j < cyclePoses.length; j++) {
        final pose = cyclePoses[j];
        final calculator = AngleCalculator(pose.landmarks);
        final isLeftVisible =
            (pose.landmarks[PoseLandmarkType.leftAnkle]?.likelihood ?? 0) > 0.5;

        for (final key in relevantAngleKeys) {
          double? angle;

          if (key == 'WESA')
            angle = calculator.calculateWESA(
                useLeft: isLeftVisible, rawAngle: true);
          if (key == 'ESHA')
            angle = calculator.calculateESHA(useLeft: isLeftVisible);
          if (key == 'SHKA')
            angle = calculator.calculateSHKA(useLeft: isLeftVisible);
          if (key == 'HKAA')
            angle = calculator.calculateHKAA(useLeft: isLeftVisible);
          if (key == 'KAFA')
            angle = calculator.calculateKAFA(useLeft: isLeftVisible);

          if (angle != null) {
            angleSeries.putIfAbsent(key, () => []).add(angle);
            minAngles[key] = min(minAngles[key] ?? 180.0, angle);
            maxAngles[key] = max(maxAngles[key] ?? 0.0, angle);
          }
        }
      }

      cycles.add(MovementCycleResult(
        cycleIndex: i + 1,
        cycleDuration: Duration(
            milliseconds: timestamps[endFrame] - timestamps[startFrame]),
        angleSeries: angleSeries,
        minAnglesInCycle: minAngles,
        maxAnglesInCycle: maxAngles,
      ));
    }
    debugPrint("Analyzed ${cycles.length} movement cycles.");
    return cycles;
  }

  String _getAngleKeyForExercise() {
    switch (exerciseId) {
      case 'squat':
      case 'lunge':
      case 'deadlift':
      case 'situp':
      case 'bridge':
        return 'SHKA';
      case 'pushup':
      case 'pullup':
        return 'ESHA';
      case 'plank':
      case 'burpee':
      case 'jumping_jack':
      case 'other':
      default:
        return 'SHKA';
    }
  }

  List<String> _getRelevantAngleKeys() {
    return ['WESA', 'ESHA', 'SHKA', 'HKAA', 'KAFA'];
  }

  List<double> _getAngleValues(String angleKey) {
    final angleValues = <double>[];
    for (var pose in poses) {
      final calculator = AngleCalculator(pose.landmarks);
      final isLeftVisible =
          (pose.landmarks[PoseLandmarkType.leftAnkle]?.likelihood ?? 0) > 0.5;
      double? angle;
      if (angleKey == 'SHKA')
        angle = calculator.calculateSHKA(useLeft: isLeftVisible);
      if (angleKey == 'ESHA')
        angle = calculator.calculateESHA(useLeft: isLeftVisible);
      if (angleKey == 'WESA')
        angle =
            calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
      if (angleKey == 'HKAA')
        angle = calculator.calculateHKAA(useLeft: isLeftVisible);
      if (angleKey == 'KAFA')
        angle = calculator.calculateKAFA(useLeft: isLeftVisible);

      angleValues
          .add(angle ?? (angleValues.isNotEmpty ? angleValues.last : 180.0));
    }
    return angleValues;
  }

  List<int> _findKeyEvents(List<double> values, {required bool findPeaks}) {
    final keyEvents = <int>[];
    if (values.length < 3) return [];

    const double prominence = 10.0;
    const int minDistance = 5;

    for (int i = 1; i < values.length - 1; i++) {
      final current = values[i];
      final prev = values[i - 1];
      final next = values[i + 1];

      bool isKeyEvent = findPeaks
          ? (current > prev && current > next)
          : (current < prev && current < next);

      if (isKeyEvent) {
        double minNeighborInWindow = double.infinity;
        double maxNeighborInWindow = double.negativeInfinity;

        int startWindow = max(0, i - minDistance);
        int endWindow = min(values.length - 1, i + minDistance);

        for (int j = startWindow; j <= endWindow; j++) {
          if (j == i) continue;
          minNeighborInWindow = min(minNeighborInWindow, values[j]);
          maxNeighborInWindow = max(maxNeighborInWindow, values[j]);
        }
        bool isProminent = findPeaks
            ? (current - minNeighborInWindow > prominence)
            : (maxNeighborInWindow - current > prominence);

        bool isDistantEnough =
            keyEvents.isEmpty || (i - keyEvents.last).abs() >= minDistance;

        if (isProminent && isDistantEnough) {
          keyEvents.add(i);
        } else if (isProminent && !isDistantEnough && keyEvents.isNotEmpty) {
          if ((findPeaks && values[i] > values[keyEvents.last]) ||
              (!findPeaks && values[i] < values[keyEvents.last])) {
            keyEvents.last = i;
          }
        }
      }
    }
    return keyEvents;
  }
}

class VideoAnalysisService {
  final _mlKitService = MlKitService();

  Future<String?> _createPaintedImageFile(
    String originalPath,
    Pose pose,
    String key,
    AnalysisViewType viewType,
    ui.Image originalUiImage,
    AppLocalizations l10n,
  ) async {
    try {
      final imageSize = Size(
          originalUiImage.width.toDouble(), originalUiImage.height.toDouble());

      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // canvas.drawImageRect 사용 (Windows 헤드리스 캔버스에서 paintImage() 미작동)
      // paintImage()는 Flutter framework 함수로 headless/offscreen Canvas에서 이미지를 렌더링하지 못함
      canvas.drawImageRect(
        originalUiImage,
        Rect.fromLTWH(0, 0, originalUiImage.width.toDouble(), originalUiImage.height.toDouble()),
        Rect.fromLTWH(0, 0, imageSize.width, imageSize.height),
        Paint(),
      );

      final CustomPainter painter;
      if (key == 'thumb') {
        painter = BluePosePainter(image: originalUiImage, pose: pose);
      } else if (viewType.name.startsWith('gait')) {
        // [Modified] GaitPosePainter 생성자에 viewType 전달
        painter = GaitPosePainter(
            pose: pose, imageSize: imageSize, l10n: l10n, viewType: viewType);
      } else if (viewType.name.startsWith('golf')) {
        painter = GolfPosePainter(pose: pose, imageSize: imageSize, l10n: l10n);
      } else {
        painter = MovementPosePainter(
          pose: pose,
          imageSize: imageSize,
          angleName: key,
          l10n: l10n,
        );
      }
      painter.paint(canvas, imageSize);

      final picture = recorder.endRecording();
      final paintedUiImage = await picture.toImage(
          imageSize.width.toInt(), imageSize.height.toInt());
      final byteData =
          await paintedUiImage.toByteData(format: ui.ImageByteFormat.png);

      if (byteData == null) return null;

      final appDocDir = await getApplicationDocumentsDirectory();
      final paintedFilePath =
          '${appDocDir.path}/painted_${key}_${DateTime.now().millisecondsSinceEpoch}.png';
      final paintedFile = File(paintedFilePath);
      await paintedFile.writeAsBytes(byteData.buffer.asUint8List());

      return paintedFilePath;
    } catch (e) {
      debugPrint("그려진 이미지 파일 생성 오류: $e");
      return null;
    }
  }

  Future<MovementAnalysisResult?> processVideo(
    String videoPath,
    AnalysisViewType viewType,
    AppLocalizations l10n, {
    String? exerciseId,
    int? trimStartMs,
    int? trimEndMs,
  }) async {
    final fullDuration = await _resolveVideoDuration(videoPath);
    if (fullDuration == Duration.zero) return null;

    final fullDurationMs = fullDuration.inMilliseconds;
    final int safeStartMs =
        (trimStartMs ?? 0).clamp(0, max(fullDurationMs - 1, 0));
    final int safeEndMs = (trimEndMs ?? fullDurationMs).clamp(
      safeStartMs + 1,
      fullDurationMs,
    );
    final analysisDurationMs = safeEndMs - safeStartMs;
    final analysisDuration = Duration(milliseconds: analysisDurationMs);

    final tempDir = await getTemporaryDirectory();
    final Map<String, List<double>> angleHistory = {};

    final Map<String, Pose> minAnglePoses = {};
    final Map<String, Pose> maxAnglePoses = {};
    final Map<String, int> minAngleTimestamps = {};
    final Map<String, int> maxAngleTimestamps = {};
    final Map<String, double> currentMinAngles = {};
    final Map<String, double> currentMaxAngles = {};

    final List<Pose> allPoses = [];
    final List<int> allTimestamps = [];

    int analyzedFrameCount = 0;
    final frameInterval = (analysisDurationMs / 150).clamp(50.0, 300.0);

    debugPrint(
      'Analyzing video window [${safeStartMs}ms ~ ${safeEndMs}ms] '
      '($analysisDuration) with interval: ${frameInterval.toStringAsFixed(1)} ms',
    );

    for (double i = safeStartMs.toDouble(); i < safeEndMs; i += frameInterval) {
      final timeMs = i.toInt();

      Uint8List? thumbnailData;
      File? tempFile;
      try {
        thumbnailData = await VideoThumbnail.thumbnailData(
          video: videoPath,
          imageFormat: ImageFormat.JPEG,
          maxWidth: 480,
          timeMs: timeMs,
          quality: 75,
        );

        if (thumbnailData != null) {
          analyzedFrameCount++;
          tempFile = File('${tempDir.path}/frame_$timeMs.jpg');
          await tempFile.writeAsBytes(thumbnailData);

          final result =
              await _mlKitService.processPoseImage(tempFile.path, viewType);

          if (result != null) {
            allPoses.add(result.pose!);
            allTimestamps.add(timeMs);

            result.angles.forEach((key, value) {
              if (value != null) {
                angleHistory.putIfAbsent(key, () => []).add(value);

                if (!currentMinAngles.containsKey(key) ||
                    value < currentMinAngles[key]!) {
                  currentMinAngles[key] = value;
                  minAnglePoses[key] = result.pose!;
                  minAngleTimestamps[key] = timeMs;
                }
                if (!currentMaxAngles.containsKey(key) ||
                    value > currentMaxAngles[key]!) {
                  currentMaxAngles[key] = value;
                  maxAnglePoses[key] = result.pose!;
                  maxAngleTimestamps[key] = timeMs;
                }
              }
            });
          }
        }
      } catch (e) {
        debugPrint("Error processing frame at ${timeMs}ms: $e");
      } finally {
        await tempFile?.delete();
      }
    }

    debugPrint(
        "Processed $analyzedFrameCount frames. Found ${allPoses.length} poses.");

    if (angleHistory.isEmpty) {
      debugPrint("No angles detected in the video.");
      return null;
    }

    final appDocDir = await getApplicationDocumentsDirectory();

    List<GaitCycleResult>? gaitCycles;
    GaitSummary? gaitSummary;
    List<MovementCycleResult>? movementCycles;
    GolfAnalysisResult? golfResult;

    if (viewType.name.startsWith('gait')) {
      debugPrint("Starting Gait Analysis...");
      final analyzer =
          GaitAnalyzer(allPoses, allTimestamps, _mlKitService, viewType);
      gaitCycles = analyzer.analyzeCycles();
      gaitSummary = analyzer.calculateSummary();
      debugPrint(
          "Gait Analysis complete. Found ${gaitCycles?.length ?? 0} cycles.");

      if (gaitCycles != null) {
        final List<GaitCycleResult> updatedGaitCycles = [];
        for (final cycle in gaitCycles) {
          final Map<GaitPhase, GaitPhaseResult> updatedPhases = {};
          for (final phaseEntry in cycle.phases.entries) {
            final phase = phaseEntry.key;
            final phaseResult = phaseEntry.value;
            Uint8List? phaseThumbnailBytes;
            ui.Image? phaseUiImage;
            String? originalPath;

            try {
              phaseThumbnailBytes = await VideoThumbnail.thumbnailData(
                video: videoPath,
                imageFormat: ImageFormat.JPEG,
                maxWidth: 480,
                timeMs: phaseResult.timestampMs,
                quality: 95,
              );

              if (phaseThumbnailBytes != null) {
                phaseUiImage = await _decodeImageReliably(phaseThumbnailBytes);

                if (phaseResult.frameIndex >= 0 &&
                    phaseResult.frameIndex < allPoses.length) {
                  final poseForPhase = allPoses[phaseResult.frameIndex];
                  final paintedPath = await _createPaintedImageFile(
                    originalPath ?? '',
                    poseForPhase,
                    'gait_${cycle.foot}_${phase.name}',
                    viewType,
                    phaseUiImage,
                    l10n,
                  );
                  updatedPhases[phase] = GaitPhaseResult(
                    frameIndex: phaseResult.frameIndex,
                    timestampMs: phaseResult.timestampMs,
                    imagePath: paintedPath,
                    instantaneousAngles: phaseResult.instantaneousAngles,
                  );
                } else {
                  updatedPhases[phase] = phaseResult;
                }
              } else {
                updatedPhases[phase] = phaseResult;
              }
            } catch (e) {
              debugPrint(
                  "Error creating painted image for gait phase ${phase.name}: $e");
              updatedPhases[phase] = phaseResult;
            }
          }
          updatedGaitCycles.add(GaitCycleResult(
            foot: cycle.foot,
            cycleDuration: cycle.cycleDuration,
            phases: updatedPhases,
            kneeAngles: cycle.kneeAngles,
            ankleAngles: cycle.ankleAngles,
            hipAngles: cycle.hipAngles,
            footAngles: cycle.footAngles,
            graphData: cycle.graphData,
          ));
        }
        gaitCycles = updatedGaitCycles;
      }
    } else if (exerciseId == 'golf') {
      debugPrint("Starting Golf Swing Analysis...");
      final analyzer = GolfSwingAnalyzer(allPoses, allTimestamps, viewType);
      golfResult = analyzer.analyze();
      debugPrint(
          "Golf Swing Analysis complete. Found ${golfResult?.phases.length ?? 0} phases.");

      if (golfResult != null) {
        final Map<GolfSwingPhase, GolfPhaseResult> updatedPhases = {};
        for (final phaseEntry in golfResult.phases.entries) {
          final phase = phaseEntry.key;
          final phaseResult = phaseEntry.value;
          Uint8List? phaseThumbnailBytes;
          ui.Image? phaseUiImage;
          String? originalPath;

          try {
            phaseThumbnailBytes = await VideoThumbnail.thumbnailData(
              video: videoPath,
              imageFormat: ImageFormat.JPEG,
              maxWidth: 480,
              timeMs: allTimestamps[phaseResult.frameIndex],
              quality: 95,
            );
            if (phaseThumbnailBytes != null) {
              phaseUiImage = await _decodeImageReliably(phaseThumbnailBytes);
              final poseForPhase = allPoses[phaseResult.frameIndex];
              final paintedPath = await _createPaintedImageFile(
                originalPath ?? '',
                poseForPhase,
                'golf_${viewType.name}_${phase.name}',
                viewType,
                phaseUiImage,
                l10n,
              );
              updatedPhases[phase] =
                  phaseResult.copyWith(imagePath: paintedPath);
            } else {
              updatedPhases[phase] = phaseResult;
            }
          } catch (e) {
            debugPrint(
                "Error creating painted image for golf phase ${phase.name}: $e");
            updatedPhases[phase] = phaseResult;
          }
        }
        golfResult = GolfAnalysisResult(phases: updatedPhases);
      }
    } else if (exerciseId != null) {
      debugPrint("Starting Movement Analysis for exercise: $exerciseId...");
      final analyzer = MovementAnalyzer(allPoses, allTimestamps, exerciseId);
      movementCycles = analyzer.analyze();
      debugPrint(
          "Movement Analysis complete. Found ${movementCycles?.length ?? 0} cycles.");
    }

    final Map<String, String> minAngleFramePaths = {};
    final Map<String, String> maxAngleFramePaths = {};
    // [추가] 키프레임 오버레이용 랜드마크 맵 (이미지 픽셀 기준)
    final Map<String, Map<int, Offset>> minAngleLandmarkMapsResult = {};
    final Map<String, Map<int, Offset>> maxAngleLandmarkMapsResult = {};

    // headless canvas 합성 대신 raw JPEG 저장 → result screen에서 Stack+CustomPaint로 overlay
    for (String key in minAngleTimestamps.keys) {
      try {
        final thumbBytes = await VideoThumbnail.thumbnailData(
            video: videoPath,
            imageFormat: ImageFormat.JPEG,
            maxWidth: 480,
            timeMs: minAngleTimestamps[key]!,
            quality: 95);
        if (thumbBytes != null) {
          final thumbFile = File(
              '${appDocDir.path}/frame_min_${key.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}_${DateTime.now().millisecondsSinceEpoch}.jpg');
          await thumbFile.writeAsBytes(thumbBytes);
          minAngleFramePaths[key] = thumbFile.path;
          // Pose 랜드마크를 Map<int, Offset>으로 변환 (이미지 픽셀 좌표)
          final pose = minAnglePoses[key];
          if (pose != null) {
            final Map<int, Offset> lmMap = {};
            for (final entry in pose.landmarks.entries) {
              final lm = entry.value;
              if (lm.likelihood > 0.4) {
                lmMap[entry.key.index] = Offset(lm.x, lm.y);
              }
            }
            minAngleLandmarkMapsResult[key] = lmMap;
          }
        }
      } catch (e) {
        debugPrint("Error saving thumbnail for min angle $key: $e");
      }
    }
    for (String key in maxAngleTimestamps.keys) {
      try {
        final thumbBytes = await VideoThumbnail.thumbnailData(
            video: videoPath,
            imageFormat: ImageFormat.JPEG,
            maxWidth: 480,
            timeMs: maxAngleTimestamps[key]!,
            quality: 95);
        if (thumbBytes != null) {
          final thumbFile = File(
              '${appDocDir.path}/frame_max_${key.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_')}_${DateTime.now().millisecondsSinceEpoch}.jpg');
          await thumbFile.writeAsBytes(thumbBytes);
          maxAngleFramePaths[key] = thumbFile.path;
          // Pose 랜드마크를 Map<int, Offset>으로 변환 (이미지 픽셀 좌표)
          final pose = maxAnglePoses[key];
          if (pose != null) {
            final Map<int, Offset> lmMap = {};
            for (final entry in pose.landmarks.entries) {
              final lm = entry.value;
              if (lm.likelihood > 0.4) {
                lmMap[entry.key.index] = Offset(lm.x, lm.y);
              }
            }
            maxAngleLandmarkMapsResult[key] = lmMap;
          }
        }
      } catch (e) {
        debugPrint("Error saving thumbnail for max angle $key: $e");
      }
    }

    String? representativeThumbnailPath;
    String? paintedThumbnailPath;
    Uint8List? representativeThumbnailBytes;
    ui.Image? representativeUiImage;

    try {
      final midTime = ((safeStartMs + safeEndMs) / 2).round();
      representativeThumbnailBytes = await VideoThumbnail.thumbnailData(
          video: videoPath,
          imageFormat: ImageFormat.JPEG,
          maxWidth: 480,
          timeMs: midTime,
          quality: 95);

      if (representativeThumbnailBytes != null) {
        final thumbFile = File(
            '${appDocDir.path}/thumb_${DateTime.now().millisecondsSinceEpoch}.jpg');
        await thumbFile.writeAsBytes(representativeThumbnailBytes);
        representativeThumbnailPath = thumbFile.path;
        paintedThumbnailPath = thumbFile.path;
      }
    } catch (e) {
      debugPrint("Error creating representative thumbnail: $e");
    }

    return MovementAnalysisResult(
      videoDuration: analysisDuration,
      analyzedFrameCount: analyzedFrameCount,
      minAngles: currentMinAngles,
      maxAngles: currentMaxAngles,
      thumbnailPath: representativeThumbnailPath ?? '',
      paintedThumbnailPath: paintedThumbnailPath,
      minAngleFramePaths: minAngleFramePaths,
      maxAngleFramePaths: maxAngleFramePaths,
      minAnglePoses: minAnglePoses,
      maxAnglePoses: maxAnglePoses,
      minAngleLandmarkMaps: minAngleLandmarkMapsResult,
      maxAngleLandmarkMaps: maxAngleLandmarkMapsResult,
      gaitCycles: gaitCycles,
      gaitSummary: gaitSummary,
      movementCycles: movementCycles,
      golfResult: golfResult,
    );
  }

  Future<Duration> _resolveVideoDuration(String videoPath) async {
    VideoPlayerController? controller;
    try {
      controller = VideoPlayerController.file(File(videoPath));
      await controller.initialize();
      final duration = controller.value.duration;
      if (duration > Duration.zero) {
        return duration;
      }
    } on MissingPluginException catch (e) {
      debugPrint(
        'video_player plugin is unavailable on this platform. '
        'Falling back to thumbnail-based duration probe: $e',
      );
    } on UnimplementedError catch (e) {
      debugPrint(
        'video_player is not implemented on this platform. '
        'Falling back to thumbnail-based duration probe: $e',
      );
    } catch (e) {
      debugPrint(
        'Failed to initialize video_player. '
        'Falling back to thumbnail-based duration probe: $e',
      );
    } finally {
      try {
        await controller?.dispose();
      } catch (_) {}
    }

    return _estimateVideoDurationFromThumbnails(videoPath);
  }

  Future<Duration> _estimateVideoDurationFromThumbnails(
      String videoPath) async {
    const int maxProbeMs = 15 * 60 * 1000; // 15 minutes cap
    const int minResolutionMs = 1000;

    Future<bool> hasFrameAt(int timeMs) async {
      try {
        final bytes = await VideoThumbnail.thumbnailData(
          video: videoPath,
          imageFormat: ImageFormat.JPEG,
          maxWidth: 64,
          timeMs: timeMs,
          quality: 20,
        );
        return bytes != null && bytes.isNotEmpty;
      } catch (_) {
        return false;
      }
    }

    if (!await hasFrameAt(0)) {
      return Duration.zero;
    }

    int low = 0;
    int high = 1000;

    while (high < maxProbeMs && await hasFrameAt(high)) {
      low = high;
      high *= 2;
    }

    if (high > maxProbeMs) {
      high = maxProbeMs;
    }

    if (await hasFrameAt(high)) {
      return Duration(milliseconds: high);
    }

    while (high - low > minResolutionMs) {
      final mid = (low + high) ~/ 2;
      if (await hasFrameAt(mid)) {
        low = mid;
      } else {
        high = mid;
      }
    }

    return Duration(milliseconds: max(low, minResolutionMs));
  }

  void dispose() {
    _mlKitService.dispose();
  }
}
