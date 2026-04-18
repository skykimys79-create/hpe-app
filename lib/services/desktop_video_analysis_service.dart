// lib/services/desktop_video_analysis_service.dart
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' show Offset;

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/models/gait_analysis_result.dart';
import 'package:hpe/models/gait_summary.dart';
import 'package:hpe/models/golf_analysis_result.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/models/movement_cycle_result.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/services/pose_detection/pose_service_desktop.dart';
import 'package:hpe/utils/angle_calculator.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class DesktopVideoAnalysisService {
  static String? _cachedFfmpegPath;
  static bool _ffmpegSearchDone = false;
  // 병렬 ensureFfmpeg 호출 중복 방지
  static Future<String?>? _downloadInFlight;

  /// 최소 유효 프레임 크기 (바이트).
  /// 480px JPEG 실제 영상 프레임은 보통 5KB 이상.
  /// 빈/흰/검 프레임은 1-3KB 수준으로 압축됨.
  static const int _kMinValidFrameSize = 3000;

  Future<MovementAnalysisResult?> analyzeVideo({
    required String videoPath,
    required AnalysisViewType viewType,
    required String exerciseId,
    required String serverUrl,
    required AppLocalizations l10n,
    int fps = 5,
    int? trimStartMs,
    int? trimEndMs,
  }) async {
    // FFmpeg 가용성 확인 (video_thumbnail 완전 배제)
    await _ensureFfmpegAvailable();

    final poseService = PoseServiceDesktop(serverUrl: serverUrl);
    final result = await poseService.detectPoseVideo(videoPath, fps: fps);
    if (result == null || result.framesWithPose.isEmpty) return null;

    final fullDurationMs = result.durationMs;
    final safeStartMs =
        (trimStartMs ?? 0).clamp(0, max(fullDurationMs - 1, 0)).toInt();
    final safeEndMs = (trimEndMs ?? fullDurationMs)
        .clamp(safeStartMs + 1, fullDurationMs)
        .toInt();

    final Map<String, double> minAngles = {};
    final Map<String, double> maxAngles = {};
    final Map<String, int> minAngleTimestamps = {};
    final Map<String, int> maxAngleTimestamps = {};
    final Map<String, Map<int, Offset>> minAngleLandmarks = {};
    final Map<String, Map<int, Offset>> maxAngleLandmarks = {};

    final List<Map<String, double?>> frameAnglesList = [];
    final List<int> timestamps = [];

    for (final frame in result.framesWithPose) {
      if (frame.timestampMs < safeStartMs || frame.timestampMs > safeEndMs) {
        continue;
      }
      final poseResult = frame.poseResult;
      if (poseResult == null) continue;

      final landmarks = poseResult.toOffsetMap();
      final calculator = AngleCalculator.fromCorrection(landmarks);
      final angles =
          _calculateViewSpecificAngles(calculator, viewType, landmarks);

      final movementCycleAngles =
          _calculateMovementCycleAngles(calculator, landmarks);
      for (final entry in movementCycleAngles.entries) {
        // 기본 각도 키(WESA, ESHA 등)는 항상 추가 — 주기 감지에 필수
        angles.putIfAbsent(entry.key, () => entry.value);
      }

      frameAnglesList.add(angles);
      timestamps.add(frame.timestampMs);

      for (final entry in angles.entries) {
        final value = entry.value;
        if (value == null) continue;

        if (!minAngles.containsKey(entry.key) ||
            value < minAngles[entry.key]!) {
          minAngles[entry.key] = value;
          minAngleTimestamps[entry.key] = frame.timestampMs;
          minAngleLandmarks[entry.key] = Map<int, Offset>.from(landmarks);
        }
        if (!maxAngles.containsKey(entry.key) ||
            value > maxAngles[entry.key]!) {
          maxAngles[entry.key] = value;
          maxAngleTimestamps[entry.key] = frame.timestampMs;
          maxAngleLandmarks[entry.key] = Map<int, Offset>.from(landmarks);
        }
      }
    }

    if (minAngles.isEmpty || maxAngles.isEmpty) return null;

    // ── 골프 스윙 분석 ──────────────────────────────────────────────
    GolfAnalysisResult? golfResult;
    if (exerciseId == 'golf') {
      debugPrint('[Desktop] Starting Golf Swing Analysis...');
      // 프레임별 랜드마크 맵 수집 (트림 범위 내)
      final List<Map<int, Offset>> allLandmarks = [];
      final List<int> allTimestamps = [];
      for (final frame in result.framesWithPose) {
        if (frame.timestampMs < safeStartMs || frame.timestampMs > safeEndMs) {
          continue;
        }
        final poseResult = frame.poseResult;
        if (poseResult == null) continue;
        allLandmarks.add(poseResult.toOffsetMap());
        allTimestamps.add(frame.timestampMs);
      }
      final analyzer = _DesktopGolfSwingAnalyzer(
        allLandmarks, allTimestamps, viewType,
      );
      golfResult = analyzer.analyze();
      debugPrint(
        '[Desktop] Golf Swing Analysis complete. '
        'Found ${golfResult?.phases.length ?? 0} phases.',
      );

      // 각 스윙 단계에 키프레임 이미지 저장 + 랜드마크 스케일링
      if (golfResult != null) {
        final Directory appDir = await getApplicationDocumentsDirectory();
        final Directory golfFramesDir =
            Directory(p.join(appDir.path, 'HPE_Reports', 'frames'));
        await golfFramesDir.create(recursive: true);

        // 썸네일 크기 및 스케일 계산 (maxWidth: 480 기준)
        final double golfThumbW = result.imageWidth > 0
            ? min(480.0, result.imageWidth.toDouble())
            : 480.0;
        final double golfThumbH =
            result.imageWidth > 0 && result.imageHeight > 0
                ? golfThumbW * result.imageHeight / result.imageWidth
                : golfThumbW;
        final double golfScaleX =
            result.imageWidth > 0 ? golfThumbW / result.imageWidth : 1.0;
        final double golfScaleY =
            result.imageHeight > 0 ? golfThumbH / result.imageHeight : 1.0;

        final Map<GolfSwingPhase, GolfPhaseResult> updatedPhases = {};
        for (final phaseEntry in golfResult.phases.entries) {
          final phase = phaseEntry.key;
          final phaseResult = phaseEntry.value;

          try {
            if (phaseResult.frameIndex >= 0 &&
                phaseResult.frameIndex < allTimestamps.length) {
              final timeMs = allTimestamps[phaseResult.frameIndex];
              final thumbBytes = await _extractFrameBytes(
                videoPath: videoPath,
                timeMs: timeMs,
                maxWidth: 480,
                quality: 90,
              );
              // 랜드마크를 썸네일 좌표로 스케일링
              final scaledLandmarks = phaseResult.landmarks?.map(
                (k, v) => MapEntry(
                  k,
                  Offset(v.dx * golfScaleX, v.dy * golfScaleY),
                ),
              );
              if (thumbBytes != null) {
                final filePath = p.join(
                  golfFramesDir.path,
                  'golf_${phase.name}_${DateTime.now().millisecondsSinceEpoch}.jpg',
                );
                await File(filePath).writeAsBytes(thumbBytes);
                updatedPhases[phase] = phaseResult.copyWith(
                  imagePath: filePath,
                  landmarks: scaledLandmarks,
                  imageWidth: golfThumbW,
                  imageHeight: golfThumbH,
                );
              } else {
                updatedPhases[phase] = phaseResult.copyWith(
                  landmarks: scaledLandmarks,
                  imageWidth: golfThumbW,
                  imageHeight: golfThumbH,
                );
              }
            } else {
              updatedPhases[phase] = phaseResult;
            }
          } catch (e) {
            debugPrint(
              'Error creating golf phase image for ${phase.name}: $e',
            );
            updatedPhases[phase] = phaseResult;
          }
        }
        golfResult = GolfAnalysisResult(phases: updatedPhases);
      }
    }

    // ── 움직임 주기 분석 (골프가 아닐 때만) ─────────────────────────
    List<MovementCycleResult>? movementCycles;
    if (exerciseId != 'golf') {
      movementCycles = _DesktopMovementCycleAnalyzer(
        frameAngles: frameAnglesList,
        timestamps: timestamps,
        exerciseId: exerciseId,
      ).analyze();
    }

    // ── 보행(Gait) 분석 ─────────────────────────────────────────────
    List<GaitCycleResult>? gaitCycles;
    GaitSummary? gaitSummary;
    final bool isGaitMode = viewType == AnalysisViewType.gaitFront ||
        viewType == AnalysisViewType.gaitBack ||
        viewType == AnalysisViewType.gaitSide;

    if (isGaitMode) {
      debugPrint('[Desktop] Starting Gait Analysis...');
      // 프레임별 랜드마크/타임스탬프 수집 (트림 범위 내)
      final List<Map<int, Offset>> gaitAllLandmarks = [];
      final List<int> gaitAllTimestamps = [];
      for (final frame in result.framesWithPose) {
        if (frame.timestampMs < safeStartMs || frame.timestampMs > safeEndMs) {
          continue;
        }
        final poseResult = frame.poseResult;
        if (poseResult == null) continue;
        gaitAllLandmarks.add(poseResult.toOffsetMap());
        gaitAllTimestamps.add(frame.timestampMs);
      }

      final gaitAnalyzer = _DesktopGaitAnalyzer(
        gaitAllLandmarks, gaitAllTimestamps, viewType,
      );
      gaitCycles = gaitAnalyzer.analyzeCycles();
      gaitSummary = gaitAnalyzer.calculateSummary();
      debugPrint(
        '[Desktop] Gait Analysis complete. '
        'Found ${gaitCycles.length} cycles, '
        'summary: ${gaitSummary != null ? "OK" : "null"}',
      );

      // 각 단계별 키프레임 이미지 추출 + 랜드마크 스케일링
      if (gaitCycles.isNotEmpty) {
        final Directory gaitAppDir = await getApplicationDocumentsDirectory();
        final Directory gaitFramesDir =
            Directory(p.join(gaitAppDir.path, 'HPE_Reports', 'frames'));
        await gaitFramesDir.create(recursive: true);

        final double gaitThumbW = result.imageWidth > 0
            ? min(480.0, result.imageWidth.toDouble())
            : 480.0;
        final double gaitThumbH =
            result.imageWidth > 0 && result.imageHeight > 0
                ? gaitThumbW * result.imageHeight / result.imageWidth
                : gaitThumbW;
        final double gaitScaleX =
            result.imageWidth > 0 ? gaitThumbW / result.imageWidth : 1.0;
        final double gaitScaleY =
            result.imageHeight > 0 ? gaitThumbH / result.imageHeight : 1.0;

        final List<GaitCycleResult> updatedCycles = [];
        for (final cycle in gaitCycles) {
          final Map<GaitPhase, GaitPhaseResult> updatedPhases = {};
          for (final phaseEntry in cycle.phases.entries) {
            final phase = phaseEntry.key;
            final phaseResult = phaseEntry.value;
            try {
              if (phaseResult.frameIndex >= 0 &&
                  phaseResult.frameIndex < gaitAllTimestamps.length) {
                final timeMs = gaitAllTimestamps[phaseResult.frameIndex];
                final thumbBytes = await _extractFrameBytes(
                  videoPath: videoPath,
                  timeMs: timeMs,
                  maxWidth: 480,
                  quality: 90,
                );
                final scaledLandmarks = phaseResult.landmarks?.map(
                  (k, v) => MapEntry(
                    k,
                    Offset(v.dx * gaitScaleX, v.dy * gaitScaleY),
                  ),
                );
                if (thumbBytes != null) {
                  final filePath = p.join(
                    gaitFramesDir.path,
                    'gait_${cycle.foot}_${phase.name}_${DateTime.now().millisecondsSinceEpoch}.jpg',
                  );
                  await File(filePath).writeAsBytes(thumbBytes);
                  updatedPhases[phase] = phaseResult.copyWith(
                    imagePath: filePath,
                    landmarks: scaledLandmarks,
                    imageWidth: gaitThumbW,
                    imageHeight: gaitThumbH,
                  );
                } else {
                  updatedPhases[phase] = phaseResult.copyWith(
                    landmarks: scaledLandmarks,
                    imageWidth: gaitThumbW,
                    imageHeight: gaitThumbH,
                  );
                }
              } else {
                updatedPhases[phase] = phaseResult;
              }
            } catch (e) {
              debugPrint(
                'Error creating gait phase image for '
                '${cycle.foot} ${phase.name}: $e',
              );
              updatedPhases[phase] = phaseResult;
            }
          }
          updatedCycles.add(GaitCycleResult(
            foot: cycle.foot,
            cycleDuration: cycle.cycleDuration,
            phases: updatedPhases,
            graphData: cycle.graphData,
            kneeAngles: cycle.kneeAngles,
            ankleAngles: cycle.ankleAngles,
            hipAngles: cycle.hipAngles,
            footAngles: cycle.footAngles,
          ));
        }
        gaitCycles = updatedCycles;
      }
    }

    final Directory appDir = await getApplicationDocumentsDirectory();
    final Directory framesDir =
        Directory(p.join(appDir.path, 'HPE_Reports', 'frames'));
    await framesDir.create(recursive: true);

    final Map<String, String> minAngleFramePaths = {};
    final Map<String, String> maxAngleFramePaths = {};
    // 키프레임 오버레이용 스케일링된 랜드마크 맵 (썸네일 픽셀 기준)
    final Map<String, Map<int, Offset>> minAngleLandmarkMapsResult = {};
    final Map<String, Map<int, Offset>> maxAngleLandmarkMapsResult = {};
    final List<String> failedKeys = [];

    // 썸네일 크기 계산 (maxWidth: 480 기준)
    final double thumbW = result.imageWidth > 0
        ? min(480.0, result.imageWidth.toDouble())
        : 480.0;
    final double thumbH = result.imageWidth > 0 && result.imageHeight > 0
        ? thumbW * result.imageHeight / result.imageWidth
        : thumbW;
    final double scaleX =
        result.imageWidth > 0 ? thumbW / result.imageWidth : 1.0;
    final double scaleY =
        result.imageHeight > 0 ? thumbH / result.imageHeight : 1.0;

    // FFmpeg로 raw JPEG 저장 → result screen에서 Stack+CustomPaint로 overlay
    for (final entry in minAngleTimestamps.entries) {
      final key = entry.key;
      try {
        final thumbBytes = await _extractFrameBytes(
          videoPath: videoPath,
          timeMs: entry.value,
          maxWidth: 480,
          quality: 90,
        );
        if (thumbBytes != null) {
          final safeKey = key.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
          final filePath = p.join(framesDir.path,
              'min_${safeKey}_${DateTime.now().millisecondsSinceEpoch}.jpg');
          await File(filePath).writeAsBytes(thumbBytes);
          minAngleFramePaths[key] = filePath;
          // 소스 좌표 → 썸네일 좌표로 스케일링된 랜드마크 맵
          final lm = minAngleLandmarks[key];
          if (lm != null && lm.isNotEmpty) {
            minAngleLandmarkMapsResult[key] =
                lm.map((k, v) => MapEntry(k, Offset(v.dx * scaleX, v.dy * scaleY)));
          }
        } else {
          failedKeys.add('min_$key');
        }
      } catch (e) {
        debugPrint('Min frame image creation failed for $key: $e');
        failedKeys.add('min_$key');
      }
    }

    for (final entry in maxAngleTimestamps.entries) {
      final key = entry.key;
      try {
        final thumbBytes = await _extractFrameBytes(
          videoPath: videoPath,
          timeMs: entry.value,
          maxWidth: 480,
          quality: 90,
        );
        if (thumbBytes != null) {
          final safeKey = key.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
          final filePath = p.join(framesDir.path,
              'max_${safeKey}_${DateTime.now().millisecondsSinceEpoch}.jpg');
          await File(filePath).writeAsBytes(thumbBytes);
          maxAngleFramePaths[key] = filePath;
          // 소스 좌표 → 썸네일 좌표로 스케일링된 랜드마크 맵
          final lm = maxAngleLandmarks[key];
          if (lm != null && lm.isNotEmpty) {
            maxAngleLandmarkMapsResult[key] =
                lm.map((k, v) => MapEntry(k, Offset(v.dx * scaleX, v.dy * scaleY)));
          }
        } else {
          failedKeys.add('max_$key');
        }
      } catch (e) {
        debugPrint('Max frame image creation failed for $key: $e');
        failedKeys.add('max_$key');
      }
    }

    String thumbnailPath = '';
    String? paintedThumbnailPath;
    if (safeEndMs > safeStartMs) {
      final midTime = ((safeStartMs + safeEndMs) / 2).round();
      final thumbBytes = await _extractFrameBytes(
        videoPath: videoPath,
        timeMs: midTime,
        maxWidth: 480,
        quality: 85,
      );
      if (thumbBytes != null) {
        final rawPath = p.join(
          framesDir.path,
          'thumb_${DateTime.now().millisecondsSinceEpoch}.jpg',
        );
        await File(rawPath).writeAsBytes(thumbBytes);
        thumbnailPath = rawPath;
        paintedThumbnailPath = rawPath;
      }
    }

    return MovementAnalysisResult(
      videoDuration: Duration(milliseconds: safeEndMs - safeStartMs),
      analyzedFrameCount: result.analyzedFrames,
      maxAngles: maxAngles,
      minAngles: minAngles,
      thumbnailPath: thumbnailPath,
      paintedThumbnailPath: paintedThumbnailPath,
      minAngleFramePaths: minAngleFramePaths,
      maxAngleFramePaths: maxAngleFramePaths,
      minAnglePoses: {},
      maxAnglePoses: {},
      minAngleLandmarkMaps: minAngleLandmarkMapsResult,
      maxAngleLandmarkMaps: maxAngleLandmarkMapsResult,
      movementCycles: movementCycles,
      gaitCycles: gaitCycles,
      gaitSummary: gaitSummary,
      golfResult: golfResult,
      failedKeys: failedKeys,
    );
  }

  // ─── FFmpeg 프레임 추출 ────────────────────────────────────────────

  /// FFmpeg 가용성 확인. 없으면 자동 다운로드, 그래도 실패하면 에러.
  Future<void> _ensureFfmpegAvailable() async {
    final ffmpeg = await ensureFfmpeg();
    if (ffmpeg == null) {
      throw StateError(
        'FFmpeg 자동 설치에 실패했습니다.\n'
        '인터넷 연결을 확인하거나 FFmpeg를 수동 설치 후 재시도하세요.\n'
        '수동 설치: winget install --id Gyan.FFmpeg',
      );
    }
    debugPrint('[DesktopVideoAnalysis] FFmpeg 준비 완료: $ffmpeg');
  }

  /// FFmpeg CLI로 비디오에서 특정 타임스탬프의 프레임을 JPEG 바이트로 추출.
  Future<Uint8List?> _extractFrameBytes({
    required String videoPath,
    required int timeMs,
    int maxWidth = 480,
    int quality = 90,
  }) async {
    // FFmpeg 자동 설치 (이미 있으면 즉시 반환, 없으면 다운로드)
    final ffmpegPath = await ensureFfmpeg();
    if (ffmpegPath == null) return null;

    try {
      final seconds = timeMs / 1000.0;
      final timeStr = seconds.toStringAsFixed(3);
      // FFmpeg mjpeg q:v 범위: 2(최고)~31(최저). quality 0-100 → 31-2 매핑
      final qv = max(2, min(31, (31 - (quality * 29 / 100)).round()));

      final tempDir = await getTemporaryDirectory();
      final tempPath = p.join(
        tempDir.path,
        'hpe_frame_${DateTime.now().millisecondsSinceEpoch}_$timeMs.jpg',
      );

      final result = await Process.run(ffmpegPath, [
        '-y',
        '-ss', timeStr,
        '-i', videoPath,
        '-vframes', '1',
        '-vf', 'scale=$maxWidth:-1',
        '-q:v', '$qv',
        tempPath,
      ]);

      if (result.exitCode == 0) {
        final file = File(tempPath);
        if (await file.exists()) {
          final frameBytes = await file.readAsBytes();
          try {
            await file.delete();
          } catch (_) {}
          if (frameBytes.isNotEmpty && frameBytes.length >= _kMinValidFrameSize) {
            return frameBytes;
          } else {
            debugPrint(
              'FFmpeg frame too small at ${timeMs}ms: '
              '${frameBytes.length} bytes (< $_kMinValidFrameSize)',
            );
          }
        }
      } else {
        debugPrint(
          'FFmpeg exit ${result.exitCode} at ${timeMs}ms: ${result.stderr}',
        );
      }

      // 실패 시 임시 파일 정리
      try {
        await File(tempPath).delete();
      } catch (_) {}
    } catch (e) {
      debugPrint('FFmpeg execution error at ${timeMs}ms: $e');
    }
    return null;
  }

  /// FFmpeg 실행파일 경로 탐색 (시스템 PATH → WinGet → 일반 설치 경로).
  static Future<String?> _findFfmpeg() async {
    if (_ffmpegSearchDone) return _cachedFfmpegPath;
    _ffmpegSearchDone = true;

    // 1) 시스템 PATH에서 탐색
    try {
      final result = await Process.run(
        Platform.isWindows ? 'where' : 'which',
        ['ffmpeg'],
      );
      if (result.exitCode == 0) {
        final output = (result.stdout as String).trim();
        final firstLine = output.split('\n').first.trim();
        if (firstLine.isNotEmpty) {
          _cachedFfmpegPath = firstLine;
          return _cachedFfmpegPath;
        }
      }
    } catch (_) {}

    // 2) 앱 실행 파일 옆 ffmpeg 탐색 (ZIP 번들 포함)
    if (Platform.isWindows) {
      final exeDir = File(Platform.resolvedExecutable).parent;
      final bundledPaths = [
        p.join(exeDir.path, 'ffmpeg', 'ffmpeg.exe'),   // hpe.exe 옆 ffmpeg/
        p.join(exeDir.path, 'ffmpeg.exe'),              // hpe.exe 옆 직접
      ];
      for (final fp in bundledPaths) {
        if (File(fp).existsSync()) {
          _cachedFfmpegPath = fp;
          return _cachedFfmpegPath;
        }
      }

      // 2-b) LOCALAPPDATA\HPE\ffmpeg.exe (auto-download 저장 위치)
      final appData = Platform.environment['LOCALAPPDATA'];
      if (appData != null) {
        final hpeFfmpeg = p.join(appData, 'HPE', 'ffmpeg.exe');
        if (File(hpeFfmpeg).existsSync()) {
          _cachedFfmpegPath = hpeFfmpeg;
          return _cachedFfmpegPath;
        }
      }
    }

    // 3) Windows 일반 설치 경로 확인
    if (Platform.isWindows) {
      final commonPaths = [
        r'C:\ffmpeg\bin\ffmpeg.exe',
        r'C:\Program Files\ffmpeg\bin\ffmpeg.exe',
        r'C:\Program Files (x86)\ffmpeg\bin\ffmpeg.exe',
      ];
      // WinGet 설치 경로 추가
      final userProfile = Platform.environment['USERPROFILE'];
      if (userProfile != null) {
        commonPaths.add(p.join(
          userProfile,
          'AppData', 'Local', 'Microsoft', 'WinGet', 'Links',
          'ffmpeg.exe',
        ));
      }
      for (final fp in commonPaths) {
        if (File(fp).existsSync()) {
          _cachedFfmpegPath = fp;
          return _cachedFfmpegPath;
        }
      }
    }

    return null;
  }

  /// FFmpeg이 없으면 자동으로 다운로드 + 압축해제하여 %LOCALAPPDATA%\HPE\ffmpeg.exe 에 저장.
  ///
  /// [onProgress] 콜백으로 UI에 진행 상태를 표시할 수 있음.
  /// 반환값: ffmpeg.exe 경로 (실패 시 null).
  static Future<String?> ensureFfmpeg({
    void Function(String message, double progress)? onProgress,
  }) async {
    // 1) 이미 존재하면 즉시 반환
    final existing = await _findFfmpeg();
    if (existing != null) return existing;
    if (!Platform.isWindows) return null;

    // 1-b) 병렬 호출 병합 (여러 곳에서 동시 호출해도 한 번만 다운로드)
    if (_downloadInFlight != null) return _downloadInFlight;
    _downloadInFlight = _performFfmpegDownload(onProgress);
    final r = await _downloadInFlight;
    _downloadInFlight = null;
    return r;
  }

  static Future<String?> _performFfmpegDownload(
    void Function(String message, double progress)? onProgress,
  ) async {
    final appData = Platform.environment['LOCALAPPDATA'];
    if (appData == null) return null;
    final hpeDir = Directory(p.join(appData, 'HPE'));
    if (!hpeDir.existsSync()) hpeDir.createSync(recursive: true);
    final targetExe = p.join(hpeDir.path, 'ffmpeg.exe');

    // 2) 다운로드 (gyan.dev essentials build - about 90MB)
    onProgress?.call('FFmpeg 다운로드 중... (최초 1회, 약 90MB)', 0.0);
    final zipPath = p.join(hpeDir.path, 'ffmpeg_download.zip');
    // 공식 gyan.dev 재배포 (SourceForge 미러) — 직접 다운로드 가능
    const url = 'https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip';

    try {
      final request = http.Request('GET', Uri.parse(url));
      final streamed = await http.Client().send(request).timeout(
            const Duration(minutes: 10),
          );
      if (streamed.statusCode != 200) {
        debugPrint('[FFmpeg AutoDownload] HTTP ${streamed.statusCode}');
        return null;
      }
      final total = streamed.contentLength ?? 0;
      final sink = File(zipPath).openWrite();
      int received = 0;
      await for (final chunk in streamed.stream) {
        sink.add(chunk);
        received += chunk.length;
        if (total > 0) {
          final pct = received / total;
          onProgress?.call(
            'FFmpeg 다운로드 중... ${(pct * 100).toStringAsFixed(0)}%',
            pct * 0.8,
          );
        }
      }
      await sink.close();
    } catch (e) {
      debugPrint('[FFmpeg AutoDownload] download failed: $e');
      try {
        if (File(zipPath).existsSync()) File(zipPath).deleteSync();
      } catch (_) {}
      return null;
    }

    // 3) PowerShell Expand-Archive 로 압축 해제
    onProgress?.call('FFmpeg 설치 중...', 0.85);
    final extractDir = Directory(p.join(hpeDir.path, 'ffmpeg_extracted'));
    if (extractDir.existsSync()) {
      extractDir.deleteSync(recursive: true);
    }
    extractDir.createSync(recursive: true);
    try {
      final result = await Process.run(
        'powershell',
        [
          '-NoProfile',
          '-ExecutionPolicy', 'Bypass',
          '-Command',
          'Expand-Archive -LiteralPath "$zipPath" -DestinationPath "${extractDir.path}" -Force',
        ],
      );
      if (result.exitCode != 0) {
        debugPrint('[FFmpeg AutoDownload] extract failed: ${result.stderr}');
        return null;
      }
    } catch (e) {
      debugPrint('[FFmpeg AutoDownload] extract exception: $e');
      return null;
    }

    // 4) 추출된 폴더 내에서 ffmpeg.exe 찾아 이동
    onProgress?.call('FFmpeg 설치 마무리 중...', 0.95);
    File? foundExe;
    try {
      for (final entity in extractDir.listSync(recursive: true)) {
        if (entity is File &&
            p.basename(entity.path).toLowerCase() == 'ffmpeg.exe') {
          foundExe = entity;
          break;
        }
      }
    } catch (e) {
      debugPrint('[FFmpeg AutoDownload] scan failed: $e');
    }
    if (foundExe == null) {
      debugPrint('[FFmpeg AutoDownload] ffmpeg.exe not found in archive');
      return null;
    }

    try {
      await foundExe.copy(targetExe);
    } catch (e) {
      debugPrint('[FFmpeg AutoDownload] copy failed: $e');
      return null;
    }

    // 5) 임시 파일 정리
    try {
      File(zipPath).deleteSync();
      extractDir.deleteSync(recursive: true);
    } catch (_) {}

    // 6) 캐시 업데이트 + 반환
    _cachedFfmpegPath = targetExe;
    _ffmpegSearchDone = true;
    onProgress?.call('FFmpeg 설치 완료', 1.0);
    debugPrint('[FFmpeg AutoDownload] installed at: $targetExe');
    return targetExe;
  }

  // ─── 각도 계산 ─────────────────────────────────────────────────────

  Map<String, double?> _calculateMovementCycleAngles(
    AngleCalculator calculator,
    Map<int, Offset> landmarks,
  ) {
    final isLeftVisible = _isLeftVisible(landmarks);
    return {
      'WESA': calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true),
      'ESHA': calculator.calculateESHA(useLeft: isLeftVisible),
      'SHKA': calculator.calculateSHKA(useLeft: isLeftVisible),
      'HKAA': calculator.calculateKVA(useLeft: isLeftVisible),
      'KAFA': calculator.calculateKAFA(useLeft: isLeftVisible),
    };
  }

  bool _isLeftVisible(Map<int, Offset> landmarks) {
    final left = landmarks[11];
    final right = landmarks[12];
    if (left == null || right == null) return true;
    return left.dx < right.dx;
  }

  Map<String, double?> _calculateViewSpecificAngles(
    AngleCalculator calculator,
    AnalysisViewType viewType,
    Map<int, Offset>? customLandmarks,
  ) {
    final angles = <String, double?>{};

    bool isLeftVisible = true;
    final leftShoulder = customLandmarks?[11];
    final rightShoulder = customLandmarks?[12];
    if (leftShoulder != null && rightShoulder != null) {
      isLeftVisible = leftShoulder.dx < rightShoulder.dx;
    }

    switch (viewType) {
      case AnalysisViewType.movementFront:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['WESA_LEFT'] =
            calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] =
            calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        break;
      case AnalysisViewType.movementBack:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['WESA_LEFT'] =
            calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] =
            calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['KAFA_LEFT'] = calculator.calculateKAFA(useLeft: true);
        angles['KAFA_RIGHT'] = calculator.calculateKAFA(useLeft: false);
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        break;
      case AnalysisViewType.movementSide:
        angles['HeadLevel'] =
            calculator.calculateHeadLevelAngle(useLeft: isLeftVisible);
        angles['WESA'] =
            calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
        angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
        angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
        angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
        angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        break;
      default:
        final allAngles =
            AngleCalculator.calculateAllAngles(customLandmarks ?? {});
        angles.addAll(allAngles.map((k, v) => MapEntry(k, v as double?)));
        break;
    }

    return angles;
  }
}

class _DesktopMovementCycleAnalyzer {
  final List<Map<String, double?>> frameAngles;
  final List<int> timestamps;
  final String exerciseId;

  _DesktopMovementCycleAnalyzer({
    required this.frameAngles,
    required this.timestamps,
    required this.exerciseId,
  });

  List<MovementCycleResult> analyze() {
    if (frameAngles.length < 5) return [];
    final angleKey = _getAngleKeyForExercise();
    final angleValues = _getAngleValues(angleKey);
    if (angleValues.isEmpty) return [];

    final peaks = _findKeyEvents(angleValues, findPeaks: true);
    final valleys = _findKeyEvents(angleValues, findPeaks: false);
    if (peaks.length < 2) return [];

    final List<MovementCycleResult> cycles = [];
    for (int i = 0; i < peaks.length - 1; i++) {
      final startFrame = peaks[i];
      final endFrame = peaks[i + 1];

      final hasValley = valleys.any((v) => v > startFrame && v < endFrame);
      if (!hasValley) continue;

      final relevantKeys = _getRelevantAngleKeys();
      final Map<String, List<double>> series = {};
      final Map<String, double> minAngles = {};
      final Map<String, double> maxAngles = {};

      for (final key in relevantKeys) {
        series[key] = [];
      }

      for (int j = startFrame; j <= endFrame && j < frameAngles.length; j++) {
        for (final key in relevantKeys) {
          final existing = series[key]!;
          final value = frameAngles[j][key] ??
              (existing.isNotEmpty
                  ? existing.last
                  : (angleValues.isNotEmpty ? angleValues[j] : 180.0));
          existing.add(value);
          minAngles[key] = min(minAngles[key] ?? double.infinity, value);
          maxAngles[key] =
              max(maxAngles[key] ?? double.negativeInfinity, value);
        }
      }

      final durationMs = timestamps[endFrame] - timestamps[startFrame];
      cycles.add(MovementCycleResult(
        cycleIndex: i + 1,
        cycleDuration: Duration(milliseconds: max(0, durationMs)),
        angleSeries: series,
        minAnglesInCycle: minAngles,
        maxAnglesInCycle: maxAngles,
      ));
    }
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
    final values = <double>[];
    for (int i = 0; i < frameAngles.length; i++) {
      final value = frameAngles[i][angleKey];
      if (value != null) {
        values.add(value);
      } else {
        values.add(values.isNotEmpty ? values.last : 180.0);
      }
    }
    return values;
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

      final isKeyEvent = findPeaks
          ? (current > prev && current > next)
          : (current < prev && current < next);

      if (!isKeyEvent) continue;

      double minNeighbor = double.infinity;
      double maxNeighbor = double.negativeInfinity;
      final startWindow = max(0, i - minDistance);
      final endWindow = min(values.length - 1, i + minDistance);
      for (int j = startWindow; j <= endWindow; j++) {
        if (j == i) continue;
        minNeighbor = min(minNeighbor, values[j]);
        maxNeighbor = max(maxNeighbor, values[j]);
      }

      final isProminent = findPeaks
          ? (current - minNeighbor > prominence)
          : (maxNeighbor - current > prominence);

      final isDistantEnough =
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
    return keyEvents;
  }
}

// ─── 보행 이벤트(발꿈치 닿기 등) 감지를 위한 내부 데이터 클래스 ──────────
class _DesktopGaitEvent {
  final int frameIndex;
  final int footIndex; // 29=leftHeel, 30=rightHeel
  final Map<int, Offset> landmarks;
  final int timestampMs;

  _DesktopGaitEvent(this.frameIndex, this.footIndex, this.landmarks, this.timestampMs);
}

// ─── 데스크톱 보행 분석기 ─────────────────────────────────────────────
// GaitAnalyzer(gait_analyzer.dart)의 Map<int, Offset> 기반 포팅 버전
// (모바일 GaitAnalyzer는 List<Pose>를 요구하므로 데스크톱에서 사용 불가)
class _DesktopGaitAnalyzer {
  final List<Map<int, Offset>> allLandmarks;
  final List<int> timestamps;
  final AnalysisViewType viewType;

  // MediaPipe 랜드마크 인덱스 (ML Kit PoseLandmarkType과 동일)
  static const int _leftHeel = 29;
  static const int _rightHeel = 30;
  static const int _leftFootIndex = 31;
  static const int _rightFootIndex = 32;
  static const int _leftShoulder = 11;
  static const int _rightShoulder = 12;
  static const int _leftAnkle = 27;

  _DesktopGaitAnalyzer(this.allLandmarks, this.timestamps, this.viewType);

  /// 보행 요약 데이터 계산 (속도, 보폭, 케이던스 등)
  GaitSummary? calculateSummary() {
    final heelStrikes = _detectHeelStrikes();
    if (heelStrikes.length < 3) return null;

    // 픽셀 당 실제 거리(m) 환산 (평균 어깨 너비 40cm 기준)
    double pixelsPerMeter = 0;
    int count = 0;
    for (final lm in allLandmarks) {
      final lS = lm[_leftShoulder];
      final rS = lm[_rightShoulder];
      if (lS != null && rS != null) {
        pixelsPerMeter += (lS.dx - rS.dx).abs() / 0.40;
        count++;
      }
    }
    pixelsPerMeter = (count == 0 || pixelsPerMeter == 0) ? 1.0 : pixelsPerMeter / count;

    final List<double> strideTimes = [];
    final List<double> strideLengths = [];
    final List<double> stepTimes = [];
    final List<double> stepLengths = [];
    final List<double> stepWidths = [];

    // 1. Step(한 발짝) 데이터 계산
    for (int i = 0; i < heelStrikes.length - 1; i++) {
      final s1 = heelStrikes[i];
      final s2 = heelStrikes[i + 1];
      stepTimes.add((s2.timestampMs - s1.timestampMs) / 1000.0);

      final p1 = s1.landmarks[s1.footIndex];
      final p2 = s2.landmarks[s2.footIndex];
      if (p1 != null && p2 != null) {
        stepLengths.add(sqrt(pow(p2.dy - p1.dy, 2) + pow(p2.dx - p1.dx, 2)) / pixelsPerMeter);

        final oppFoot = s1.landmarks[s1.footIndex == _rightHeel ? _leftHeel : _rightHeel];
        if (oppFoot != null) {
          stepWidths.add((p1.dx - oppFoot.dx).abs() / pixelsPerMeter);
        }
      }
    }

    // 2. Stride(한 걸음) 데이터 계산
    for (int i = 0; i < heelStrikes.length - 2; i++) {
      final s1 = heelStrikes[i];
      final s3 = heelStrikes[i + 2];
      if (s1.footIndex == s3.footIndex) {
        strideTimes.add((s3.timestampMs - s1.timestampMs) / 1000.0);
        final p1 = s1.landmarks[s1.footIndex];
        final p3 = s3.landmarks[s3.footIndex];
        if (p1 != null && p3 != null) {
          strideLengths.add(sqrt(pow(p3.dy - p1.dy, 2) + pow(p3.dx - p1.dx, 2)) / pixelsPerMeter);
        }
      }
    }

    final totalDuration = (heelStrikes.last.timestampMs - heelStrikes.first.timestampMs) / 1000.0;
    if (totalDuration <= 0 || stepTimes.isEmpty) return null;

    return GaitSummary(
      totalStrides: (stepLengths.length / 2).floor(),
      totalSteps: stepLengths.length,
      avgStrideLengthCm: (strideLengths.isNotEmpty ? strideLengths.average : (stepLengths.isNotEmpty ? stepLengths.average * 2 : 0)) * 100,
      avgStepLengthCm: stepLengths.isNotEmpty ? stepLengths.average * 100 : 0,
      avgStepWidthCm: stepWidths.isNotEmpty ? stepWidths.average * 100 : 0.0,
      avgStepRateStepsPerMin: (heelStrikes.length - 1) / totalDuration * 60,
      avgStrideTimeSec: strideTimes.isNotEmpty ? strideTimes.average : (stepTimes.isNotEmpty ? stepTimes.average * 2 : 0),
      avgStepTimeSec: stepTimes.isNotEmpty ? stepTimes.average : 0,
      avgWalkingSpeedMps: strideLengths.isNotEmpty && strideTimes.isNotEmpty
          ? strideLengths.average / strideTimes.average
          : 0.0,
    );
  }

  /// 좌/우 보행 주기를 각각 독립적으로 분석
  List<GaitCycleResult> analyzeCycles() {
    if (allLandmarks.length < 10) return [];
    final heelStrikes = _detectHeelStrikes();
    if (heelStrikes.length < 3) return [];

    final List<GaitCycleResult> cycles = [];

    // 우측발 주기
    final rStrikes = heelStrikes.where((s) => s.footIndex == _rightHeel).toList();
    if (rStrikes.length >= 2) {
      final c = _buildCycle(rStrikes[0], rStrikes[1], 'Right');
      if (c != null) cycles.add(c);
    }

    // 좌측발 주기
    final lStrikes = heelStrikes.where((s) => s.footIndex == _leftHeel).toList();
    if (lStrikes.length >= 2) {
      final c = _buildCycle(lStrikes[0], lStrikes[1], 'Left');
      if (c != null) cycles.add(c);
    }
    return cycles;
  }

  /// 1주기를 5단계(HS, TO, MS, MSw, CE)로 나누고 그래프 데이터를 촬영면에 맞게 수집
  GaitCycleResult? _buildCycle(_DesktopGaitEvent start, _DesktopGaitEvent end, String foot) {
    final Map<String, List<double>> graphData = {};
    final isLeft = foot == 'Left';

    // 1주기 내의 모든 프레임에서 그래프용 각도 데이터 수집
    for (int i = start.frameIndex; i <= end.frameIndex; i++) {
      if (i >= allLandmarks.length) break;
      final calc = AngleCalculator.fromCorrection(allLandmarks[i]);
      final frameAngles = _getAnglesForGraph(calc, isLeft);
      frameAngles.forEach((key, value) {
        if (value != null) graphData.putIfAbsent(key, () => []).add(value);
      });
    }

    final Map<GaitPhase, GaitPhaseResult> phases = {};

    // 1. 발꿈치 닿기 (Heel Strike)
    phases[GaitPhase.heelStrike] = _createPhaseResult(start.frameIndex);

    // 2. 발가락 떼기 (Toe Off) - 수직 속도 기반 탐색
    final toeOffIdx = _findToeOff(
      start.frameIndex,
      end.frameIndex,
      isLeft ? _leftFootIndex : _rightFootIndex,
    );
    if (toeOffIdx == -1) return null;
    phases[GaitPhase.toeOff] = _createPhaseResult(toeOffIdx);

    // 3. 중간 디딤기 (Mid Stance) - HS와 TO 사이
    phases[GaitPhase.midStance] = _createPhaseResult(
      start.frameIndex + ((toeOffIdx - start.frameIndex) * 0.5).round(),
    );

    // 4. 중간 흔들기 (Mid Swing) - TO와 CE 사이
    phases[GaitPhase.midSwing] = _createPhaseResult(
      toeOffIdx + ((end.frameIndex - toeOffIdx) * 0.5).round(),
    );

    // 5. 주기 완료 (Cycle End)
    phases[GaitPhase.cycleEnd] = _createPhaseResult(end.frameIndex);

    return GaitCycleResult(
      foot: foot,
      cycleDuration: Duration(milliseconds: end.timestampMs - start.timestampMs),
      phases: phases,
      graphData: graphData,
      kneeAngles: graphData['HKAA'] ?? [],
      ankleAngles: graphData['KAFA'] ?? [],
      hipAngles: graphData['SHKA'] ?? [],
      footAngles: graphData['FA'] ?? [],
    );
  }

  /// 촬영면(Front/Back/Side)에 따른 그래프용 각도 목록 정의
  Map<String, double?> _getAnglesForGraph(AngleCalculator calc, bool isLeft) {
    final Map<String, double?> angles = {};
    switch (viewType) {
      case AnalysisViewType.gaitFront:
      case AnalysisViewType.gaitBack:
        angles['SSA'] = calc.calculateSSA();
        angles['HHA'] = calc.calculateHHA();
        angles['HKAA'] = calc.calculateKVA(useLeft: isLeft);
        break;
      case AnalysisViewType.gaitSide:
      default:
        angles['SHKA'] = calc.calculateSHKA(useLeft: isLeft);
        angles['HKAA'] = calc.calculateHKAA(useLeft: isLeft);
        angles['KAFA'] = calc.calculateKAFA(useLeft: isLeft);
        angles['FA'] = calc.calculateFA(useLeft: isLeft);
        break;
    }
    return angles;
  }

  /// 리포트 테이블(Key Frames)용 측정 데이터 생성
  GaitPhaseResult _createPhaseResult(int frameIndex) {
    final landmarks = allLandmarks[frameIndex];
    final calc = AngleCalculator.fromCorrection(landmarks);
    final Map<String, double?> angles = {};
    bool isLeftVisible = landmarks[_leftAnkle] != null;

    if (viewType == AnalysisViewType.gaitFront || viewType == AnalysisViewType.gaitBack) {
      angles['SSA'] = calc.calculateSSA();
      angles['HHA'] = calc.calculateHHA();
      angles['KKA'] = calc.calculateKKA();
      angles['AAA(ankle)'] = calc.calculateAAA_ankle();
      angles['FFA'] = calc.calculateFFA();
      angles['AAA(ear)'] = calc.calculateAAA_auricle();
      angles['HKAA_LEFT'] = calc.calculateKVA(useLeft: true);
      angles['HKAA_RIGHT'] = calc.calculateKVA(useLeft: false);
    } else {
      angles['SHKA'] = calc.calculateSHKA(useLeft: isLeftVisible);
      angles['HKAA'] = calc.calculateHKAA(useLeft: isLeftVisible);
      angles['KAFA'] = calc.calculateKAFA(useLeft: isLeftVisible);
      angles['FA'] = calc.calculateFA(useLeft: isLeftVisible);
      angles['ESHA'] = calc.calculateESHA(useLeft: isLeftVisible);
      angles['WESA'] = calc.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
    }

    return GaitPhaseResult(
      frameIndex: frameIndex,
      timestampMs: timestamps[frameIndex],
      instantaneousAngles: angles,
      landmarks: Map<int, Offset>.from(landmarks),
    );
  }

  /// 발꿈치 닿기(Heel Strike) 검출 - 발뒤꿈치 Y속도의 0-Crossing 지점
  List<_DesktopGaitEvent> _detectHeelStrikes() {
    final strikes = <_DesktopGaitEvent>[];
    final lVels = <double>[];
    final rVels = <double>[];

    for (int i = 0; i < allLandmarks.length - 1; i++) {
      final l1 = allLandmarks[i][_leftHeel];
      final l2 = allLandmarks[i + 1][_leftHeel];
      final r1 = allLandmarks[i][_rightHeel];
      final r2 = allLandmarks[i + 1][_rightHeel];
      lVels.add((l2 != null && l1 != null) ? l2.dy - l1.dy : 0);
      rVels.add((r2 != null && r1 != null) ? r2.dy - r1.dy : 0);
    }

    for (int i = 1; i < lVels.length; i++) {
      if (lVels[i - 1] > 0.5 && lVels[i] <= 0.5) {
        if (strikes.isEmpty || strikes.last.footIndex != _leftHeel) {
          strikes.add(_DesktopGaitEvent(i, _leftHeel, allLandmarks[i], timestamps[i]));
        }
      }
      if (rVels[i - 1] > 0.5 && rVels[i] <= 0.5) {
        if (strikes.isEmpty || strikes.last.footIndex != _rightHeel) {
          strikes.add(_DesktopGaitEvent(i, _rightHeel, allLandmarks[i], timestamps[i]));
        }
      }
    }
    return strikes;
  }

  /// 발가락 떼기(Toe Off) 프레임 검출 - 발가락 위쪽 속도 최대 지점
  int _findToeOff(int start, int end, int typeIndex) {
    double maxUp = -double.infinity;
    int idx = -1;
    for (int i = start + 1; i < end && i < allLandmarks.length; i++) {
      final p1 = allLandmarks[i - 1][typeIndex];
      final p2 = allLandmarks[i][typeIndex];
      if (p1 != null && p2 != null) {
        final vel = p1.dy - p2.dy; // 위쪽 방향 속도
        if (vel > maxUp) {
          maxUp = vel;
          idx = i;
        }
      }
    }
    return idx;
  }
}

// ─── 데스크톱 골프 스윙 분석기 ─────────────────────────────────────────
// GolfSwingAnalyzer의 Map<int, Offset> 기반 포팅 버전
// (모바일 GolfSwingAnalyzer는 List<Pose>를 요구하므로 데스크톱에서 사용 불가)
class _DesktopGolfSwingAnalyzer {
  final List<Map<int, Offset>> landmarksList;
  final List<int> timestamps;
  final AnalysisViewType viewType;

  _DesktopGolfSwingAnalyzer(
    this.landmarksList,
    this.timestamps,
    this.viewType,
  );

  // ML Kit PoseLandmarkType 인덱스 상수
  static const int _leftWrist = 15;
  static const int _rightWrist = 16;
  static const int _leftShoulder = 11;
  static const int _rightShoulder = 12;
  static const int _leftHip = 23;
  static const int _rightHip = 24;
  static const int _leftAnkle = 27;
  static const int _rightAnkle = 28;

  GolfAnalysisResult? analyze() {
    if (landmarksList.length < 20) return null;

    // 1. 양쪽 손목의 중점(Wrist Point) 궤적 추출
    final wristPoints = landmarksList.map((lm) {
      final lWrist = lm[_leftWrist];
      final rWrist = lm[_rightWrist];
      if (lWrist != null && rWrist != null) {
        return Point(
          (lWrist.dx + rWrist.dx) / 2,
          (lWrist.dy + rWrist.dy) / 2,
        );
      }
      if (lWrist != null) return Point(lWrist.dx, lWrist.dy);
      if (rWrist != null) return Point(rWrist.dx, rWrist.dy);
      return null;
    }).toList();

    // 2. 손목 속도 계산
    final wristVelocities = <double>[];
    for (int i = 0; i < wristPoints.length - 1; i++) {
      final p1 = wristPoints[i];
      final p2 = wristPoints[i + 1];
      if (p1 != null && p2 != null) {
        wristVelocities.add(p1.distanceTo(p2));
      } else {
        wristVelocities.add(0.0);
      }
    }

    // 3. 프레임 초기화
    final addressFrame = wristPoints.indexWhere((p) => p != null);
    if (addressFrame == -1) return null;

    int topFrame = -1;
    int impactFrame = -1;
    int finishFrame = -1;
    int takeawayFrame = -1;
    int backswingFrame = -1;
    int downswingFrame = -1;
    int followThroughFrame = -1;

    // ─── 임팩트 우선 감지 ───
    impactFrame = _findMaxVelocityFrame(wristVelocities, addressFrame);

    if (impactFrame != -1) {
      topFrame = _findMinYFrame(wristPoints, addressFrame, impactFrame);
    } else {
      topFrame = _findMinYFrame(
        wristPoints, addressFrame, (wristPoints.length * 0.8).toInt(),
      );
      impactFrame = _findMaxVelocityFrame(wristVelocities, topFrame);
    }

    if (impactFrame != -1 && impactFrame < wristPoints.length - 1) {
      finishFrame =
          _findFinishFrame(wristPoints, wristVelocities, impactFrame);
    }

    if (topFrame == -1) {
      topFrame = (addressFrame + (impactFrame - addressFrame) / 2).toInt();
    }
    if (finishFrame == -1) finishFrame = wristPoints.length - 1;

    // ─── 중간 단계 계산 (Y축 높이 비율) ───
    if (addressFrame < wristPoints.length &&
        topFrame < wristPoints.length &&
        wristPoints[addressFrame] != null &&
        wristPoints[topFrame] != null) {
      final double addressY = wristPoints[addressFrame]!.y;
      final double topY = wristPoints[topFrame]!.y;
      final double heightRange = addressY - topY;

      final double takeawayTargetY = addressY - (heightRange * (2.0 / 6.0));
      takeawayFrame = _findFrameByTargetY(
        wristPoints, addressFrame, topFrame, takeawayTargetY,
      );
      if (takeawayFrame == -1) {
        takeawayFrame = addressFrame + (topFrame - addressFrame) ~/ 3;
      }

      final double backswingTargetY = addressY - (heightRange * (4.0 / 6.0));
      backswingFrame = _findFrameByTargetY(
        wristPoints, addressFrame, topFrame, backswingTargetY,
      );
      if (backswingFrame == -1) {
        backswingFrame = addressFrame + (topFrame - addressFrame) * 2 ~/ 3;
      }

      downswingFrame = _findFrameByTargetY(
        wristPoints, topFrame, impactFrame, backswingTargetY,
      );
      if (downswingFrame == -1) {
        downswingFrame = topFrame + (impactFrame - topFrame) ~/ 2;
      }

      final double followTargetY = addressY - (heightRange * (4.5 / 6.0));
      followThroughFrame = _findFrameByTargetY(
        wristPoints, impactFrame, finishFrame, followTargetY,
      );
      if (followThroughFrame == -1) {
        followThroughFrame = impactFrame + (finishFrame - impactFrame) ~/ 2;
      }
    } else {
      takeawayFrame = addressFrame + (topFrame - addressFrame) ~/ 4;
      backswingFrame = addressFrame + (topFrame - addressFrame) * 3 ~/ 4;
      downswingFrame = topFrame + (impactFrame - topFrame) ~/ 2;
      followThroughFrame = impactFrame + (finishFrame - impactFrame) ~/ 2;
    }

    // ─── 어드레스 프레임 기준값 계산 ───
    double addressHipCenterX = 0.0;
    double shoulderWidth = 1.0;

    if (addressFrame >= 0 && addressFrame < landmarksList.length) {
      final addressLm = landmarksList[addressFrame];
      final leftHip = addressLm[_leftHip];
      final rightHip = addressLm[_rightHip];
      final leftShoulder = addressLm[_leftShoulder];
      final rightShoulder = addressLm[_rightShoulder];

      if (leftHip != null &&
          rightHip != null &&
          leftShoulder != null &&
          rightShoulder != null) {
        addressHipCenterX = (leftHip.dx + rightHip.dx) / 2;
        shoulderWidth = sqrt(
          pow(leftShoulder.dx - rightShoulder.dx, 2) +
              pow(leftShoulder.dy - rightShoulder.dy, 2),
        );
        if (shoulderWidth == 0) shoulderWidth = 1.0;
      }
    }

    // ─── 각 단계별 각도 계산 ───
    final Map<GolfSwingPhase, int> phaseFrames = {
      GolfSwingPhase.address: addressFrame,
      GolfSwingPhase.takeaway: takeawayFrame,
      GolfSwingPhase.backswing: backswingFrame,
      GolfSwingPhase.top: topFrame,
      GolfSwingPhase.downswing: downswingFrame,
      GolfSwingPhase.impact: impactFrame,
      GolfSwingPhase.followThrough: followThroughFrame,
      GolfSwingPhase.finish: finishFrame,
    };

    final Map<GolfSwingPhase, GolfPhaseResult> phaseResults = {};
    phaseFrames.forEach((phase, frameIndex) {
      if (frameIndex >= 0 && frameIndex < landmarksList.length) {
        final lm = landmarksList[frameIndex];
        final calculator = AngleCalculator.fromCorrection(lm);

        final angles = _calculateAnglesForPhase(
          lm, calculator, addressHipCenterX, shoulderWidth,
        );

        phaseResults[phase] = GolfPhaseResult(
          frameIndex: frameIndex,
          angles: angles,
          landmarks: Map<int, Offset>.from(lm),
        );
      }
    });

    return GolfAnalysisResult(phases: phaseResults);
  }

  // ─── 헬퍼 함수들 (GolfSwingAnalyzer와 동일 로직) ───

  int _findMaxVelocityFrame(List<double> velocities, int startIdx) {
    int maxFrame = -1;
    double maxVel = -1.0;
    for (int i = startIdx; i < velocities.length; i++) {
      if (velocities[i] > maxVel) {
        maxVel = velocities[i];
        maxFrame = i;
      }
    }
    return maxFrame;
  }

  int _findMinYFrame(
    List<Point<double>?> points, int startIdx, int endIdx,
  ) {
    int minFrame = -1;
    double minY = double.infinity;
    final safeEnd = min(endIdx, points.length - 1);
    for (int i = startIdx; i <= safeEnd; i++) {
      final p = points[i];
      if (p != null && p.y < minY) {
        minY = p.y;
        minFrame = i;
      }
    }
    return minFrame;
  }

  int _findFinishFrame(
    List<Point<double>?> points,
    List<double> velocities,
    int impactIdx,
  ) {
    int highestFrame = _findMinYFrame(points, impactIdx, points.length - 1);
    int stableFrame = -1;
    const double velocityThreshold = 5.0;
    for (int i = impactIdx + 5; i < velocities.length - 5; i++) {
      if (velocities[i] < velocityThreshold &&
          velocities[i + 1] < velocityThreshold) {
        stableFrame = i;
        break;
      }
    }
    if (stableFrame != -1 && highestFrame != -1) {
      return max(stableFrame, highestFrame);
    }
    return highestFrame != -1 ? highestFrame : points.length - 1;
  }

  int _findFrameByTargetY(
    List<Point<double>?> points, int startIdx, int endIdx, double targetY,
  ) {
    if (startIdx >= endIdx) return -1;
    int closestFrame = -1;
    double minDiff = double.infinity;
    for (int i = startIdx; i <= endIdx; i++) {
      final p = points[i];
      if (p != null) {
        final diff = (p.y - targetY).abs();
        if (diff < minDiff) {
          minDiff = diff;
          closestFrame = i;
        }
      }
    }
    return closestFrame;
  }

  // ─── 골프 각도 계산 (GolfSwingAnalyzer._calculateAnglesForPhase 포팅) ───

  Map<String, double?> _calculateAnglesForPhase(
    Map<int, Offset> lm,
    AngleCalculator calculator,
    double addressHipCenterX,
    double shoulderWidth,
  ) {
    final angles = <String, double?>{};

    // isLeftVisible: 데스크톱에서는 X좌표 비교로 판별
    final leftAnkle = lm[_leftAnkle];
    final rightAnkle = lm[_rightAnkle];
    final bool isLeftVisible;
    if (leftAnkle != null && rightAnkle != null) {
      isLeftVisible = leftAnkle.dx < rightAnkle.dx;
    } else {
      isLeftVisible = leftAnkle != null;
    }

    switch (viewType) {
      case AnalysisViewType.golfFront:
      case AnalysisViewType.golfBack:
      case AnalysisViewType.golfSide:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['FFA'] = calculator.calculateFFA();

        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['WESA_LEFT'] =
            calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] =
            calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);

        if (viewType == AnalysisViewType.golfSide) {
          angles['HeadLevel'] =
              calculator.calculateHeadLevelAngle(useLeft: isLeftVisible);
          angles['LLA'] = calculator.calculateLLA();
          angles['PTA'] = calculator.calculatePTA();
          angles['WESA'] = calculator.calculateWESA(
            useLeft: isLeftVisible, rawAngle: true,
          );
          angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
          angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
          angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
          angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        }
        break;
      default:
        break;
    }

    angles['Spine Forward Tilt'] = calculator.calculateTKA();
    angles['Knee Flex'] = calculator.calculateKVA(useLeft: isLeftVisible);

    // Z축 3D 회전 분석
    final shoulderTilt = calculator.calculateSSA();
    final hipTilt = calculator.calculateHHA();
    final shoulderRotation = calculator.calculateShoulderRotation();
    final hipRotation = calculator.calculateHipRotation();
    final xFactor = calculator.calculateXFactor();

    angles['Shoulder Turn'] = shoulderRotation ?? shoulderTilt;
    angles['Hip Turn'] = hipRotation ?? hipTilt;
    angles['Shoulder Rotation'] = shoulderRotation;
    angles['Hip Rotation'] = hipRotation;
    angles['X-Factor'] = xFactor;
    angles['Shoulder Tilt'] = shoulderTilt;
    angles['Hip Tilt'] = hipTilt;

    // 골반 좌우 이동량 (Sway/Slide)
    final leftHip = lm[_leftHip];
    final rightHip = lm[_rightHip];
    if (leftHip != null && rightHip != null && shoulderWidth > 0) {
      final currentHipCenterX = (leftHip.dx + rightHip.dx) / 2;
      final shiftRatio =
          (currentHipCenterX - addressHipCenterX) / shoulderWidth;
      angles['Hip Lateral Shift'] = shiftRatio;
    }

    return angles;
  }
}
