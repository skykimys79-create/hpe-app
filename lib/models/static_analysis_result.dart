// lib/models/static_analysis_result.dart

/// 단일 뷰(예: 정면, 측면)의 분석 결과를 저장하는 클래스
class StaticAnalysisViewData {
  final String viewName; // "assets/images/standing_front.png"
  // ▼▼▼ [추가] 뷰 제목 (예: "Front View") ▼▼▼
  final String viewTitle;
  // ▲▲▲ [추가] ▲▲▲
  final String analyzedImagePath; // 저장된 이미지 파일 경로
  final Map<String, double?> angles; // 해당 뷰에서 측정된 각도

  StaticAnalysisViewData({
    required this.viewName,
    required this.viewTitle, // [추가]
    required this.analyzedImagePath,
    required this.angles,
  });

  Map<String, dynamic> toJson() {
    return {
      'viewName': viewName,
      'viewTitle': viewTitle, // [추가]
      'analyzedImagePath': analyzedImagePath,
      'angles': angles,
    };
  }

  factory StaticAnalysisViewData.fromJson(Map<String, dynamic> json) {
    return StaticAnalysisViewData(
      viewName: json['viewName'],
      viewTitle: json['viewTitle'] ?? 'View', // [추가] (하위 호환성)
      analyzedImagePath: json['analyzedImagePath'],
      angles: (json['angles'] as Map<String, dynamic>).map(
            (key, value) => MapEntry(key, value as double?),
      ),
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