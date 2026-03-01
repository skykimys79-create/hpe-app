// lib/models/golf_analysis_result.dart
import 'dart:ui' show Offset;

enum GolfSwingPhase {
  address,
  takeaway,
  backswing,
  top,
  downswing,
  impact,
  followThrough,
  finish,
}

class GolfPhaseResult {
  final int frameIndex;
  final Map<String, double?> angles;
  final String? imagePath;
  /// 썸네일 픽셀 좌표 기준 랜드마크 (스켈레톤 오버레이용)
  final Map<int, Offset>? landmarks;
  /// 썸네일 이미지 너비 (px)
  final double? imageWidth;
  /// 썸네일 이미지 높이 (px)
  final double? imageHeight;

  GolfPhaseResult({
    required this.frameIndex,
    required this.angles,
    this.imagePath,
    this.landmarks,
    this.imageWidth,
    this.imageHeight,
  });

  GolfPhaseResult copyWith({
    String? imagePath,
    Map<int, Offset>? landmarks,
    double? imageWidth,
    double? imageHeight,
  }) {
    return GolfPhaseResult(
      frameIndex: frameIndex,
      angles: angles,
      imagePath: imagePath ?? this.imagePath,
      landmarks: landmarks ?? this.landmarks,
      imageWidth: imageWidth ?? this.imageWidth,
      imageHeight: imageHeight ?? this.imageHeight,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'frameIndex': frameIndex,
      'angles': angles,
      'imagePath': imagePath,
      'landmarks': landmarks?.map(
        (k, v) => MapEntry(k.toString(), {'dx': v.dx, 'dy': v.dy}),
      ),
      'imageWidth': imageWidth,
      'imageHeight': imageHeight,
    };
  }

  factory GolfPhaseResult.fromJson(Map<String, dynamic> json) {
    Map<int, Offset>? landmarks;
    if (json['landmarks'] != null) {
      landmarks = (json['landmarks'] as Map<String, dynamic>).map(
        (key, value) {
          final map = value as Map<String, dynamic>;
          return MapEntry(
            int.parse(key),
            Offset((map['dx'] as num).toDouble(), (map['dy'] as num).toDouble()),
          );
        },
      );
    }
    return GolfPhaseResult(
      frameIndex: json['frameIndex'],
      angles: (json['angles'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, value as double?),
      ),
      imagePath: json['imagePath'],
      landmarks: landmarks,
      imageWidth: (json['imageWidth'] as num?)?.toDouble(),
      imageHeight: (json['imageHeight'] as num?)?.toDouble(),
    );
  }
}

class GolfAnalysisResult {
  final Map<GolfSwingPhase, GolfPhaseResult> phases;

  GolfAnalysisResult({required this.phases});

  Map<String, dynamic> toJson() {
    final stringKeyPhases = phases.map(
      (key, value) => MapEntry(key.name, value.toJson()),
    );
    return {
      'phases': stringKeyPhases,
    };
  }

  factory GolfAnalysisResult.fromJson(Map<String, dynamic> json) {
    final phasesMap = (json['phases'] as Map<String, dynamic>).map(
      (key, value) => MapEntry(
        GolfSwingPhase.values.byName(key),
        GolfPhaseResult.fromJson(value),
      ),
    );
    return GolfAnalysisResult(phases: phasesMap);
  }
}

// GolfDiagnosis 모델은 DB에 저장되지 않고 런타임에 생성되므로 수정 필요 없음
class GolfDiagnosis {
  final GolfSwingPhase phase;
  final String issue;
  final String description;
  final String measuredValue;
  final String normalRange;

  GolfDiagnosis({
    required this.phase,
    required this.issue,
    required this.description,
    required this.measuredValue,
    required this.normalRange,
  });
}
