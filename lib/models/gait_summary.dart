// lib/models/gait_summary.dart
class GaitSummary {
  final int totalStrides;
  final int totalSteps;
  final double avgStrideLengthCm;
  final double avgStepLengthCm;
  final double avgStepWidthCm;
  final double avgStepRateStepsPerMin; // Cadence
  final double avgStrideTimeSec;
  final double avgStepTimeSec;
  final double avgWalkingSpeedMps; // meters per second

  GaitSummary({
    required this.totalStrides,
    required this.totalSteps,
    required this.avgStrideLengthCm,
    required this.avgStepLengthCm,
    required this.avgStepWidthCm,
    required this.avgStepRateStepsPerMin,
    required this.avgStrideTimeSec,
    required this.avgStepTimeSec,
    required this.avgWalkingSpeedMps,
  });

  // [추가] JSON 직렬화/역직렬화
  Map<String, dynamic> toJson() {
    return {
      'totalStrides': totalStrides,
      'totalSteps': totalSteps,
      'avgStrideLengthCm': avgStrideLengthCm,
      'avgStepLengthCm': avgStepLengthCm,
      'avgStepWidthCm': avgStepWidthCm,
      'avgStepRateStepsPerMin': avgStepRateStepsPerMin,
      'avgStrideTimeSec': avgStrideTimeSec,
      'avgStepTimeSec': avgStepTimeSec,
      'avgWalkingSpeedMps': avgWalkingSpeedMps,
    };
  }

  factory GaitSummary.fromJson(Map<String, dynamic> json) {
    return GaitSummary(
      totalStrides: json['totalStrides'],
      totalSteps: json['totalSteps'],
      avgStrideLengthCm: json['avgStrideLengthCm'],
      avgStepLengthCm: json['avgStepLengthCm'],
      avgStepWidthCm: json['avgStepWidthCm'],
      avgStepRateStepsPerMin: json['avgStepRateStepsPerMin'],
      avgStrideTimeSec: json['avgStrideTimeSec'],
      avgStepTimeSec: json['avgStepTimeSec'],
      avgWalkingSpeedMps: json['avgWalkingSpeedMps'],
    );
  }
}