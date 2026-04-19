// lib/models/static_interpretation_result.dart
//
// A+C Hybrid — 정적 분석(자세분석 / 오버헤드스쿼트) LLM 해석 결과 모델.

import 'dart:convert';

class StaticInterpretationResult {
  final String patternClassification;
  final String summaryKo;
  final String summaryEn;
  final List<String> keyFindings;

  /// 재활 우선순위 5개 (1=가장 우선).
  /// 관례적으로 4번=통합운동, 5번=중심안정화 운동.
  final List<String> rehabilitationPriorities;

  /// 재활 우선순위 각 항목에 대응되는 YouTube 교육 링크 5개.
  /// 인덱스는 [rehabilitationPriorities] 와 1:1 매칭.
  final List<String> rehabilitationYoutubeLinks;

  final String reassessmentNote;
  final Map<String, dynamic>? rawJson;

  const StaticInterpretationResult({
    required this.patternClassification,
    required this.summaryKo,
    required this.summaryEn,
    required this.keyFindings,
    required this.rehabilitationPriorities,
    required this.rehabilitationYoutubeLinks,
    required this.reassessmentNote,
    this.rawJson,
  });

  factory StaticInterpretationResult.fromJson(Map<String, dynamic> json) {
    List<String> toStrList(dynamic v) {
      if (v is! List) return const [];
      return v.map((e) => e.toString()).toList();
    }

    return StaticInterpretationResult(
      patternClassification:
          (json['pattern_classification'] ?? '').toString(),
      summaryKo: (json['summary_ko'] ?? '').toString(),
      summaryEn: (json['summary_en'] ?? '').toString(),
      keyFindings: toStrList(json['key_findings']),
      rehabilitationPriorities: toStrList(json['rehab_priorities']),
      rehabilitationYoutubeLinks: toStrList(json['rehab_youtube_links']),
      reassessmentNote: (json['reassessment_note'] ?? '').toString(),
      rawJson: json,
    );
  }

  Map<String, dynamic> toJson() => {
        'pattern_classification': patternClassification,
        'summary_ko': summaryKo,
        'summary_en': summaryEn,
        'key_findings': keyFindings,
        'rehab_priorities': rehabilitationPriorities,
        'rehab_youtube_links': rehabilitationYoutubeLinks,
        'reassessment_note': reassessmentNote,
      };

  String toJsonString() => jsonEncode(toJson());
}
