// lib/models/gait_analysis_result.dart
import 'dart:ui' show Offset;

/// 보행 주기의 각 단계를 나타내는 열거형
enum GaitPhase {
  heelStrike,      // 발꿈치닿기 (0%)
  midStance,       // 중간디딤기 (~30%)
  toeOff,          // 발가락떼기 (~60%)
  midSwing,        // 중간흔들기 (~80%)
  cycleEnd,        // 주기 완료 (다음 발꿈치닿기, 100%)
}

/// 각 보행 단계별 분석 결과를 담는 클래스
class GaitPhaseResult {
  final int frameIndex;         // 해당 단계가 나타난 동영상 프레임 인덱스
  final int timestampMs;        // 해당 단계의 시간 (밀리초)
  final String? imagePath;      // 해당 단계의 대표 이미지 파일 경로
  final Map<String, double?> instantaneousAngles; // 해당 순간의 모든 관절 각도
  /// 썸네일 픽셀 좌표 기준 랜드마크 (스켈레톤 오버레이용)
  final Map<int, Offset>? landmarks;
  /// 썸네일 이미지 너비 (px)
  final double? imageWidth;
  /// 썸네일 이미지 높이 (px)
  final double? imageHeight;

  GaitPhaseResult({
    required this.frameIndex,
    required this.timestampMs,
    this.imagePath,
    required this.instantaneousAngles,
    this.landmarks,
    this.imageWidth,
    this.imageHeight,
  });

  GaitPhaseResult copyWith({
    String? imagePath,
    Map<int, Offset>? landmarks,
    double? imageWidth,
    double? imageHeight,
  }) {
    return GaitPhaseResult(
      frameIndex: frameIndex,
      timestampMs: timestampMs,
      imagePath: imagePath ?? this.imagePath,
      instantaneousAngles: instantaneousAngles,
      landmarks: landmarks ?? this.landmarks,
      imageWidth: imageWidth ?? this.imageWidth,
      imageHeight: imageHeight ?? this.imageHeight,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'frameIndex': frameIndex,
      'timestampMs': timestampMs,
      'imagePath': imagePath,
      'instantaneousAngles': instantaneousAngles,
      'landmarks': landmarks?.map(
        (k, v) => MapEntry(k.toString(), {'dx': v.dx, 'dy': v.dy}),
      ),
      'imageWidth': imageWidth,
      'imageHeight': imageHeight,
    };
  }

  factory GaitPhaseResult.fromJson(Map<String, dynamic> json) {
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
    return GaitPhaseResult(
      frameIndex: json['frameIndex'],
      timestampMs: json['timestampMs'],
      imagePath: json['imagePath'],
      instantaneousAngles: (json['instantaneousAngles'] as Map<String, dynamic>).map(
            (key, value) => MapEntry(key, value as double?),
      ),
      landmarks: landmarks,
      imageWidth: (json['imageWidth'] as num?)?.toDouble(),
      imageHeight: (json['imageHeight'] as num?)?.toDouble(),
    );
  }
}

/// 하나의 완전한 걸음주기(좌/우)에 대한 분석 결과를 담는 클래스
class GaitCycleResult {
  final String foot; // 'Left' 또는 'Right'
  final Duration cycleDuration; // 이 주기에 걸린 시간
  final Map<GaitPhase, GaitPhaseResult> phases; // 각 단계별 분석 결과 맵

  // 하위 호환성을 위해 기존 필드 유지
  final List<double> kneeAngles;
  final List<double> ankleAngles;
  final List<double> hipAngles;
  final List<double> footAngles;

  // [New Added] 뷰 타입에 따라 유동적인 그래프 데이터를 저장할 맵
  // 예: {'SSA': [1.2, 1.5, ...], 'HHA': [0.5, -0.2, ...]}
  final Map<String, List<double>> graphData;


  GaitCycleResult({
    required this.foot,
    required this.cycleDuration,
    required this.phases,
    required this.kneeAngles,
    required this.ankleAngles,
    required this.hipAngles,
    required this.footAngles,
    this.graphData = const {}, // [New Added]
  });

  // [New Modified] JSON 직렬화에 graphData 추가
  Map<String, dynamic> toJson() {
    return {
      'foot': foot,
      'cycleDurationMs': cycleDuration.inMilliseconds,
      'phases': phases.map((key, value) => MapEntry(key.name, value.toJson())),
      'kneeAngles': kneeAngles,
      'ankleAngles': ankleAngles,
      'hipAngles': hipAngles,
      'footAngles': footAngles,
      'graphData': graphData, // [New Added]
    };
  }

  factory GaitCycleResult.fromJson(Map<String, dynamic> json) {
    return GaitCycleResult(
      foot: json['foot'],
      cycleDuration: Duration(milliseconds: json['cycleDurationMs']),
      phases: (json['phases'] as Map<String, dynamic>).map(
            (key, value) => MapEntry(
          GaitPhase.values.byName(key),
          GaitPhaseResult.fromJson(value),
        ),
      ),
      kneeAngles: List<double>.from(json['kneeAngles']),
      ankleAngles: List<double>.from(json['ankleAngles']),
      hipAngles: List<double>.from(json['hipAngles']),
      footAngles: List<double>.from(json['footAngles']),
      // [New Added] graphData 역직렬화
      graphData: json['graphData'] != null
          ? (json['graphData'] as Map<String, dynamic>).map(
            (key, value) => MapEntry(key, List<double>.from(value)),
      )
          : {},
    );
  }
}
