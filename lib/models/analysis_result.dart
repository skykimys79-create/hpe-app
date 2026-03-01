//lib/models/analysis_result.dart
import 'dart:ui';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

class AnalysisResult {
  final String diseaseName;
  final String recommendation;
  final String description;
  final double calculatedAngle;
  final String angleName;
  final String imagePath;
  final Pose? originalPose; // 원본 데이터 (선택적)
  final Map<int, Offset> adjustedLandmarks;
  final double? cva;
  final String? side;
  final bool isCorrected;

  /// [신규] 보정된 랜드마크 좌표 (보정된 경우에만 값 존재)
  /// PoseLandmarkType(0~32) 뿐만 아니라 커스텀 ID(33~)도 지원하기 위해 int 사용 권장
  final Map<int, Offset>? correctedLandmarks;

  AnalysisResult({
    required this.diseaseName,
    required this.recommendation,
    required this.description,
    required this.calculatedAngle,
    required this.angleName,
    required this.imagePath, // [New Added]
    required this.adjustedLandmarks, // [New Added]
    this.originalPose,
    this.side,
    this.isCorrected = false,
    this.correctedLandmarks,
    this.cva,
  });

  /// 객체 복사 및 수정을 위한 copyWith 메서드
  AnalysisResult copyWith({
    String? diseaseName,
    String? recommendation,
    String? description,
    double? calculatedAngle,
    String? angleName,
    String? imagePath,
    Pose? originalPose,
    Map<int, Offset>? adjustedLandmarks,
    double? cva,
    String? side,
    bool? isCorrected,
    Map<int, Offset>? correctedLandmarks,
  }) {
    return AnalysisResult(
      diseaseName: diseaseName ?? this.diseaseName,
      recommendation: recommendation ?? this.recommendation,
      description: description ?? this.description,
      calculatedAngle: calculatedAngle ?? this.calculatedAngle,
      angleName: angleName ?? this.angleName,
      imagePath: imagePath ?? this.imagePath,
      adjustedLandmarks: adjustedLandmarks ?? this.adjustedLandmarks,
      originalPose: originalPose ?? this.originalPose,
      cva: cva ?? this.cva,
      side: side ?? this.side,
      isCorrected: isCorrected ?? this.isCorrected,
      correctedLandmarks: correctedLandmarks ?? this.correctedLandmarks,
    );
  }
}