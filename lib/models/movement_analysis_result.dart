// lib/models/movement_analysis_result.dart
import 'dart:ui' show Offset;
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/models/gait_analysis_result.dart';
import 'package:hpe/models/gait_summary.dart';
import 'package:hpe/models/movement_cycle_result.dart';
import 'package:hpe/models/golf_analysis_result.dart';

class MovementAnalysisResult {
  final Duration videoDuration;
  final int analyzedFrameCount;
  final Map<String, double> maxAngles;
  final Map<String, double> minAngles;
  final String thumbnailPath;
  final String? paintedThumbnailPath;
  final Map<String, String> minAngleFramePaths;
  final Map<String, String> maxAngleFramePaths;

  // [수정] 이 필드들은 JSON으로 직렬화되지 않습니다.
  final Map<String, Pose> minAnglePoses;
  final Map<String, Pose> maxAnglePoses;

  // [추가] 키프레임 오버레이용 랜드마크 좌표 맵 (썸네일 픽셀 기준, JSON 직렬화됨)
  final Map<String, Map<int, Offset>> minAngleLandmarkMaps;
  final Map<String, Map<int, Offset>> maxAngleLandmarkMaps;

  final List<GaitCycleResult>? gaitCycles;
  final GaitSummary? gaitSummary;
  final GolfAnalysisResult? golfResult;
  final List<MovementCycleResult>? movementCycles;
  final List<String> failedKeys;

  MovementAnalysisResult({
    required this.videoDuration,
    required this.analyzedFrameCount,
    required this.maxAngles,
    required this.minAngles,
    required this.thumbnailPath,
    this.paintedThumbnailPath,
    required this.minAngleFramePaths,
    required this.maxAngleFramePaths,
    required this.minAnglePoses,     // 생성자에는 유지
    required this.maxAnglePoses,     // 생성자에는 유지
    this.minAngleLandmarkMaps = const {},
    this.maxAngleLandmarkMaps = const {},
    this.gaitCycles,
    this.gaitSummary,
    this.movementCycles,
    this.golfResult,
    this.failedKeys = const [],
  });

  // [추가] JSON 직렬화/역직렬화
  Map<String, dynamic> toJson() {
    return {
      'videoDurationMs': videoDuration.inMilliseconds,
      'analyzedFrameCount': analyzedFrameCount,
      'maxAngles': maxAngles,
      'minAngles': minAngles,
      'thumbnailPath': thumbnailPath,
      'paintedThumbnailPath': paintedThumbnailPath,
      'minAngleFramePaths': minAngleFramePaths,
      'maxAngleFramePaths': maxAngleFramePaths,
      // Pose 맵은 직렬화에서 제외
      'gaitCycles': gaitCycles?.map((e) => e.toJson()).toList(),
      'gaitSummary': gaitSummary?.toJson(),
      'golfResult': golfResult?.toJson(),
      'movementCycles': movementCycles?.map((e) => e.toJson()).toList(),
      // [추가] 랜드마크 좌표 맵 직렬화 (DB 저장 후 리포트 화면에서도 overlay 표시 가능)
      'minAngleLandmarkMaps': minAngleLandmarkMaps.map(
        (key, lmMap) => MapEntry(
          key,
          lmMap.map((lmIdx, offset) =>
              MapEntry(lmIdx.toString(), [offset.dx, offset.dy])),
        ),
      ),
      'maxAngleLandmarkMaps': maxAngleLandmarkMaps.map(
        (key, lmMap) => MapEntry(
          key,
          lmMap.map((lmIdx, offset) =>
              MapEntry(lmIdx.toString(), [offset.dx, offset.dy])),
        ),
      ),
    };
  }

  // [헬퍼] JSON에서 Map<String, Map<int, Offset>> 복원
  static Map<String, Map<int, Offset>> _parseLandmarkMaps(
      Map<String, dynamic>? raw) {
    if (raw == null) return {};
    final result = <String, Map<int, Offset>>{};
    for (final entry in raw.entries) {
      final lmJson = entry.value as Map<String, dynamic>?;
      if (lmJson == null) continue;
      final lmMap = <int, Offset>{};
      for (final lm in lmJson.entries) {
        final coords = lm.value as List<dynamic>;
        lmMap[int.parse(lm.key)] = Offset(
          (coords[0] as num).toDouble(),
          (coords[1] as num).toDouble(),
        );
      }
      result[entry.key] = lmMap;
    }
    return result;
  }

  factory MovementAnalysisResult.fromJson(Map<String, dynamic> json) {
    return MovementAnalysisResult(
      videoDuration: Duration(milliseconds: json['videoDurationMs']),
      analyzedFrameCount: json['analyzedFrameCount'],
      maxAngles: Map<String, double>.from(json['maxAngles']),
      minAngles: Map<String, double>.from(json['minAngles']),
      thumbnailPath: json['thumbnailPath'],
      paintedThumbnailPath: json['paintedThumbnailPath'],
      minAngleFramePaths: Map<String, String>.from(json['minAngleFramePaths']),
      maxAngleFramePaths: Map<String, String>.from(json['maxAngleFramePaths']),
      // Pose 맵은 비어 있는 상태로 복원 (DB에서 불러올 땐 필요 없음)
      minAnglePoses: {},
      maxAnglePoses: {},
      // [수정] 랜드마크 맵은 JSON에서 복원 (신규 분석 결과만 존재, 구버전은 빈 맵)
      minAngleLandmarkMaps: _parseLandmarkMaps(
          json['minAngleLandmarkMaps'] as Map<String, dynamic>?),
      maxAngleLandmarkMaps: _parseLandmarkMaps(
          json['maxAngleLandmarkMaps'] as Map<String, dynamic>?),
      gaitCycles: (json['gaitCycles'] as List<dynamic>?)
          ?.map((e) => GaitCycleResult.fromJson(e))
          .toList(),
      gaitSummary: json['gaitSummary'] != null
          ? GaitSummary.fromJson(json['gaitSummary'])
          : null,
      golfResult: json['golfResult'] != null
          ? GolfAnalysisResult.fromJson(json['golfResult'])
          : null,
      movementCycles: (json['movementCycles'] as List<dynamic>?)
          ?.map((e) => MovementCycleResult.fromJson(e))
          .toList(),
    );
  }
}