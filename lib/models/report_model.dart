// lib/models/report_model.dart

class Report {
  final int? id;
  final String title;       // 예: "자세 분석;홍길동;남성" (형식: 제목;이름;성별)
  final String date;        // 예: "2024-05-20 14:30"
  final String analysisType;  // 예: "golf", "posture", "gait", "scoliosis", "overheadSquat" 등
  final String analysisData;  // 분석 결과 객체(StaticAnalysisResult 등)를 JSON 문자열로 변환한 데이터

  Report({
    this.id,
    required this.title,
    required this.date,
    required this.analysisType,
    required this.analysisData,
  });

  // 객체 복사 및 수정을 위한 copyWith 메서드
  Report copyWith({
    int? id,
    String? title,
    String? date,
    String? analysisType,
    String? analysisData,
  }) {
    return Report(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      analysisType: analysisType ?? this.analysisType,
      analysisData: analysisData ?? this.analysisData,
    );
  }

  // 데이터베이스 저장을 위한 Map 변환
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'analysisType': analysisType,
      'analysisData': analysisData,
    };
  }

  // 데이터베이스에서 불러올 때 Map에서 객체 생성
  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'],
      title: map['title'],
      date: map['date'],
      analysisType: map['analysisType'],
      analysisData: map['analysisData'],
    );
  }
}