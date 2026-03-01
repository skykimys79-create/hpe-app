// lib/models/squat_analysis_result.dart
class SquatAnalysisResult {
  final String compensation;
  final String view;
  final List<String> overactiveMuscles;
  final List<String> underactiveMuscles;
  final double? value;
  final String? side;

  SquatAnalysisResult({
    required this.compensation,
    required this.view,
    required this.overactiveMuscles,
    required this.underactiveMuscles,
    this.value,
    this.side,
  });

  // [New Added] JSON 직렬화 (PDF 생성 및 데이터 저장 시 필요)
  Map<String, dynamic> toJson() {
    return {
      'compensation': compensation,
      'view': view,
      'overactiveMuscles': overactiveMuscles,
      'underactiveMuscles': underactiveMuscles,
      'value': value,
      'side': side,
    };
  }

  factory SquatAnalysisResult.fromJson(Map<String, dynamic> json) {
    return SquatAnalysisResult(
      compensation: json['compensation'] as String,
      view: json['view'] as String,
      // [안전한 변환 코드]
      overactiveMuscles: (json['overactiveMuscles'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ?? [],
      underactiveMuscles: (json['underactiveMuscles'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ?? [],
      value: (json['value'] as num?)?.toDouble(),
      side: json['side'] as String?,
    );
  }
}