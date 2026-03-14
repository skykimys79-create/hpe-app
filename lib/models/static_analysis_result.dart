// lib/models/static_analysis_result.dart

import 'dart:ui' show Offset;

/// 단일 뷰(예: 정면, 측면)의 분석 결과를 저장하는 클래스
class StaticAnalysisViewData {
  final String viewName; // "front", "side_right", "back" 등
  final String viewTitle; // "Front View" 등
  final String analyzedImagePath; // 저장된 이미지 파일 경로
  final Map<String, double?> angles; // 해당 뷰에서 측정된 각도
  final Map<int, Offset>? landmarks; // 랜드마크 좌표 (int=PoseLandmarkType.index)
  final double? imageWidth; // 원본 이미지 너비 (px)
  final double? imageHeight; // 원본 이미지 높이 (px)

  StaticAnalysisViewData({
    required this.viewName,
    required this.viewTitle,
    required this.analyzedImagePath,
    required this.angles,
    this.landmarks,
    this.imageWidth,
    this.imageHeight,
  });

  Map<String, dynamic> toJson() {
    return {
      'viewName': viewName,
      'viewTitle': viewTitle,
      'analyzedImagePath': analyzedImagePath,
      'angles': angles,
      if (landmarks != null)
        'landmarks': landmarks!.map(
          (k, v) => MapEntry(k.toString(), {'dx': v.dx, 'dy': v.dy}),
        ),
      if (imageWidth != null) 'imageWidth': imageWidth,
      if (imageHeight != null) 'imageHeight': imageHeight,
    };
  }

  factory StaticAnalysisViewData.fromJson(Map<String, dynamic> json) {
    Map<int, Offset>? landmarks;
    if (json['landmarks'] != null) {
      final raw = json['landmarks'] as Map<String, dynamic>;
      landmarks = raw.map((k, v) {
        final m = v as Map<String, dynamic>;
        return MapEntry(int.parse(k), Offset(
          (m['dx'] as num).toDouble(),
          (m['dy'] as num).toDouble(),
        ));
      });
    }
    return StaticAnalysisViewData(
      viewName: json['viewName'],
      viewTitle: json['viewTitle'] ?? 'View',
      analyzedImagePath: json['analyzedImagePath'],
      angles: (json['angles'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, value as double?),
      ),
      landmarks: landmarks,
      imageWidth: (json['imageWidth'] as num?)?.toDouble(),
      imageHeight: (json['imageHeight'] as num?)?.toDouble(),
    );
  }
}

/// 하나의 정적 분석 세션(예: '자세분석') 전체 결과를 담는 클래스
class StaticAnalysisResult {
  final String analysisTypeKey; // "posture", "headneck" 등
  final String analysisTitle; // "자세분석", "머리와 목 분석" 등
  final String patientName;
  final String patientSex;
  final List<StaticAnalysisViewData> viewDataList;

  StaticAnalysisResult({
    required this.analysisTypeKey,
    required this.analysisTitle,
    required this.patientName,
    required this.patientSex,
    required this.viewDataList,
  });

  Map<String, dynamic> toJson() {
    return {
      'analysisTypeKey': analysisTypeKey,
      'analysisTitle': analysisTitle,
      'patientName': patientName,
      'patientSex': patientSex,
      'viewDataList': viewDataList.map((e) => e.toJson()).toList(),
    };
  }

  factory StaticAnalysisResult.fromJson(Map<String, dynamic> json) {
    return StaticAnalysisResult(
      analysisTypeKey: json['analysisTypeKey'],
      analysisTitle: json['analysisTitle'],
      patientName: json['patientName'],
      patientSex: json['patientSex'],
      viewDataList: (json['viewDataList'] as List)
          .map((e) => StaticAnalysisViewData.fromJson(e))
          .toList(),
    );
  }
}
