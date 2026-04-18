// lib/models/static_interpretation_result.dart
//
// A+C Hybrid — 정적 분석(자세분석 / 오버헤드스쿼트) Claude Haiku 해석 결과 모델.
//
// Algorithm(DiagnosisService) 이 개별 소견을 생성한 뒤,
// Haiku 가 소견을 종합하여 패턴 분류 + 임상 요약 + 재활 우선순위를 반환한다.

import 'dart:convert';

class StaticInterpretationResult {
  /// 패턴 분류 (예: "Upper Cross Syndrome", "Lower Cross Syndrome",
  ///   "OHSA — Knee Valgus + Heel Rise Complex" 등)
  final String patternClassification;

  /// 한국어 임상 요약 (2~3문장)
  final String summaryKo;

  /// 영문 임상 요약
  final String summaryEn;

  /// 종합 핵심 소견 (3~5 bullet)
  final List<String> keyFindings;

  /// 재활 우선순위 (3~5 bullet, 1번이 가장 우선)
  final List<String> rehabilitationPriorities;

  /// 재평가 권고
  final String reassessmentNote;

  /// LLM 원본 JSON (디버깅용)
  final Map<String, dynamic>? rawJson;

  const StaticInterpretationResult({
    required this.patternClassification,
    required this.summaryKo,
    required this.summaryEn,
    required this.keyFindings,
    required this.rehabilitationPriorities,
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
        'reassessment_note': reassessmentNote,
      };

  String toJsonString() => jsonEncode(toJson());
}
