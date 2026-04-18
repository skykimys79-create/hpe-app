// lib/models/sls_analysis_result.dart
// Single Leg Stance (SLS) 검사 분석 결과 모델.
//
// 본 모델은 SLS_Prompt_AllPlatforms.md 섹션 4 "결과 출력 스키마 (JSON)" 와
// 필드명·구조를 **엄격히 일치**시킨 Dart 매핑입니다. LLM 응답(JSON)을 그대로
// 파싱해 UI 및 DB 영속화에 사용합니다.
//
// 서버 저장: DatabaseService.reports.analysisData 에 toJson() 결과를 jsonEncode 하여 저장.
// 서버 → Flutter: LLM(Claude) 응답 JSON 의 전체 객체를 fromJson 으로 역직렬화.
//
// 주의: LLM 은 때때로 스키마 외 필드를 추가하거나 일부 필드를 누락할 수 있으므로
// 모든 필드는 optional 로 받고 기본값으로 방어합니다.

import 'dart:convert';

/// schema_version — 섹션 4 의 "1.0" 과 동일.
const String kSLSSchemaVersion = '1.0';

class SLSAnalysisResult {
  final String schemaVersion;
  final String platform; // HPE_Windows | HPE_iOS | AlignPro_Android
  final String analysisTimestamp; // ISO8601
  final int userAge;
  final String stanceSide; // left | right
  final int trialNumber;

  final SLSTimeMetrics timeMetrics;
  final SLSPelvicTilt pelvicTilt;
  final SLSTrunkLean trunkLean;
  final SLSKneeAlignment kneeAlignment;
  final SLSSwayIndex swayIndex;
  final SLSCompensationPattern compensationPattern;
  final SLSAsymmetry asymmetry;
  final SLSDataQuality dataQuality;
  final SLSClinicalInterpretation clinicalInterpretation;
  final SLSSnapshotFrames snapshotFrames;
  final SLSProgressTracking progressTracking;
  final SLSBatchSummary batchSummary;

  /// LLM 이 반환했지만 스키마에 맵핑되지 않은 원본 JSON.
  /// 디버깅·추후 필드 추가·제3자 호환성을 위해 보관.
  final Map<String, dynamic>? rawJson;

  const SLSAnalysisResult({
    this.schemaVersion = kSLSSchemaVersion,
    this.platform = 'HPE_Windows',
    this.analysisTimestamp = '',
    this.userAge = 0,
    this.stanceSide = 'left',
    this.trialNumber = 1,
    this.timeMetrics = const SLSTimeMetrics(),
    this.pelvicTilt = const SLSPelvicTilt(),
    this.trunkLean = const SLSTrunkLean(),
    this.kneeAlignment = const SLSKneeAlignment(),
    this.swayIndex = const SLSSwayIndex(),
    this.compensationPattern = const SLSCompensationPattern(),
    this.asymmetry = const SLSAsymmetry(),
    this.dataQuality = const SLSDataQuality(),
    this.clinicalInterpretation = const SLSClinicalInterpretation(),
    this.snapshotFrames = const SLSSnapshotFrames(),
    this.progressTracking = const SLSProgressTracking(),
    this.batchSummary = const SLSBatchSummary(),
    this.rawJson,
  });

  factory SLSAnalysisResult.fromJson(Map<String, dynamic> json) {
    return SLSAnalysisResult(
      schemaVersion: _s(json['schema_version']) ?? kSLSSchemaVersion,
      platform: _s(json['platform']) ?? 'HPE_Windows',
      analysisTimestamp: _s(json['analysis_timestamp']) ?? '',
      userAge: _i(json['user_age']) ?? 0,
      stanceSide: _s(json['stance_side']) ?? 'left',
      trialNumber: _i(json['trial_number']) ?? 1,
      timeMetrics: SLSTimeMetrics.fromJson(_m(json['time_metrics'])),
      pelvicTilt: SLSPelvicTilt.fromJson(_m(json['pelvic_tilt'])),
      trunkLean: SLSTrunkLean.fromJson(_m(json['trunk_lean'])),
      kneeAlignment: SLSKneeAlignment.fromJson(_m(json['knee_alignment'])),
      swayIndex: SLSSwayIndex.fromJson(_m(json['sway_index'])),
      compensationPattern: SLSCompensationPattern.fromJson(
          _m(json['compensation_pattern'])),
      asymmetry: SLSAsymmetry.fromJson(_m(json['asymmetry'])),
      dataQuality: SLSDataQuality.fromJson(_m(json['data_quality'])),
      clinicalInterpretation: SLSClinicalInterpretation.fromJson(
          _m(json['clinical_interpretation'])),
      snapshotFrames: SLSSnapshotFrames.fromJson(_m(json['snapshot_frames'])),
      progressTracking:
          SLSProgressTracking.fromJson(_m(json['progress_tracking'])),
      batchSummary: SLSBatchSummary.fromJson(_m(json['batch_summary'])),
      rawJson: json,
    );
  }

  Map<String, dynamic> toJson() => {
        'schema_version': schemaVersion,
        'platform': platform,
        'analysis_timestamp': analysisTimestamp,
        'user_age': userAge,
        'stance_side': stanceSide,
        'trial_number': trialNumber,
        'time_metrics': timeMetrics.toJson(),
        'pelvic_tilt': pelvicTilt.toJson(),
        'trunk_lean': trunkLean.toJson(),
        'knee_alignment': kneeAlignment.toJson(),
        'sway_index': swayIndex.toJson(),
        'compensation_pattern': compensationPattern.toJson(),
        'asymmetry': asymmetry.toJson(),
        'data_quality': dataQuality.toJson(),
        'clinical_interpretation': clinicalInterpretation.toJson(),
        'snapshot_frames': snapshotFrames.toJson(),
        'progress_tracking': progressTracking.toJson(),
        'batch_summary': batchSummary.toJson(),
      };

  String toJsonString() => jsonEncode(toJson());

  static SLSAnalysisResult? fromJsonString(String? s) {
    if (s == null || s.isEmpty) return null;
    try {
      final decoded = jsonDecode(s);
      if (decoded is Map<String, dynamic>) {
        return SLSAnalysisResult.fromJson(decoded);
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}

// ══════════════════════════════════════════════════════════════
// 하위 블록
// ══════════════════════════════════════════════════════════════

class SLSTimeMetrics {
  final double durationSec;
  final double ageNormativeMinSec;
  final double ageNormativeMeanSec;
  final String agePercentileEstimated;
  final String fallRiskFlag; // none | warning | high
  final bool cutoff5secPassed;
  final bool cutoff10secPassed;
  final bool cutoff30secPassed;

  const SLSTimeMetrics({
    this.durationSec = 0.0,
    this.ageNormativeMinSec = 0.0,
    this.ageNormativeMeanSec = 0.0,
    this.agePercentileEstimated = '',
    this.fallRiskFlag = 'none',
    this.cutoff5secPassed = false,
    this.cutoff10secPassed = false,
    this.cutoff30secPassed = false,
  });

  factory SLSTimeMetrics.fromJson(Map<String, dynamic> j) {
    final range = _m(j['age_normative_range_sec']);
    return SLSTimeMetrics(
      durationSec: _d(j['duration_sec']) ?? 0,
      ageNormativeMinSec: _d(range['min']) ?? 0,
      ageNormativeMeanSec: _d(range['mean']) ?? 0,
      agePercentileEstimated: _s(j['age_percentile_estimated']) ?? '',
      fallRiskFlag: _s(j['fall_risk_flag']) ?? 'none',
      cutoff5secPassed: _b(j['cutoff_5sec_passed']) ?? false,
      cutoff10secPassed: _b(j['cutoff_10sec_passed']) ?? false,
      cutoff30secPassed: _b(j['cutoff_30sec_passed']) ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'duration_sec': durationSec,
        'age_normative_range_sec': {
          'min': ageNormativeMinSec,
          'mean': ageNormativeMeanSec,
        },
        'age_percentile_estimated': agePercentileEstimated,
        'fall_risk_flag': fallRiskFlag,
        'cutoff_5sec_passed': cutoff5secPassed,
        'cutoff_10sec_passed': cutoff10secPassed,
        'cutoff_30sec_passed': cutoff30secPassed,
      };
}

class SLSPelvicTilt {
  final double maxContralateralDropDeg;
  final double meanDynamicPhaseDeg;
  final double meanStaticPhaseDeg;
  final List<double> timeseriesDeg;
  final bool positiveTrendelenburg;
  final double thresholdUsedDeg;

  const SLSPelvicTilt({
    this.maxContralateralDropDeg = 0.0,
    this.meanDynamicPhaseDeg = 0.0,
    this.meanStaticPhaseDeg = 0.0,
    this.timeseriesDeg = const [],
    this.positiveTrendelenburg = false,
    this.thresholdUsedDeg = 4.0,
  });

  factory SLSPelvicTilt.fromJson(Map<String, dynamic> j) => SLSPelvicTilt(
        maxContralateralDropDeg: _d(j['max_contralateral_drop_deg']) ?? 0,
        meanDynamicPhaseDeg: _d(j['mean_dynamic_phase_deg']) ?? 0,
        meanStaticPhaseDeg: _d(j['mean_static_phase_deg']) ?? 0,
        timeseriesDeg: _dl(j['timeseries_deg']),
        positiveTrendelenburg: _b(j['positive_trendelenburg']) ?? false,
        thresholdUsedDeg: _d(j['threshold_used_deg']) ?? 4.0,
      );

  Map<String, dynamic> toJson() => {
        'max_contralateral_drop_deg': maxContralateralDropDeg,
        'mean_dynamic_phase_deg': meanDynamicPhaseDeg,
        'mean_static_phase_deg': meanStaticPhaseDeg,
        'timeseries_deg': timeseriesDeg,
        'positive_trendelenburg': positiveTrendelenburg,
        'threshold_used_deg': thresholdUsedDeg,
      };
}

class SLSTrunkLean {
  final double maxIpsilateralLeanDeg;
  final bool compensatedPatternDetected;
  final double? compensationOnsetSec;
  final List<double> timeseriesDeg;
  final double thresholdUsedDeg;

  const SLSTrunkLean({
    this.maxIpsilateralLeanDeg = 0.0,
    this.compensatedPatternDetected = false,
    this.compensationOnsetSec,
    this.timeseriesDeg = const [],
    this.thresholdUsedDeg = 5.0,
  });

  factory SLSTrunkLean.fromJson(Map<String, dynamic> j) => SLSTrunkLean(
        maxIpsilateralLeanDeg: _d(j['max_ipsilateral_lean_deg']) ?? 0,
        compensatedPatternDetected:
            _b(j['compensated_pattern_detected']) ?? false,
        compensationOnsetSec: _d(j['compensation_onset_sec']),
        timeseriesDeg: _dl(j['timeseries_deg']),
        thresholdUsedDeg: _d(j['threshold_used_deg']) ?? 5.0,
      );

  Map<String, dynamic> toJson() => {
        'max_ipsilateral_lean_deg': maxIpsilateralLeanDeg,
        'compensated_pattern_detected': compensatedPatternDetected,
        'compensation_onset_sec': compensationOnsetSec,
        'timeseries_deg': timeseriesDeg,
        'threshold_used_deg': thresholdUsedDeg,
      };
}

class SLSKneeAlignment {
  final double mkdMaxDeg;
  final bool mkdFlag;
  final String pattern; // neutral | valgus | varus
  final List<double> timeseriesDeg;

  const SLSKneeAlignment({
    this.mkdMaxDeg = 0.0,
    this.mkdFlag = false,
    this.pattern = 'neutral',
    this.timeseriesDeg = const [],
  });

  factory SLSKneeAlignment.fromJson(Map<String, dynamic> j) => SLSKneeAlignment(
        mkdMaxDeg: _d(j['mKD_max_deg']) ?? _d(j['mkd_max_deg']) ?? 0,
        mkdFlag: _b(j['mKD_flag']) ?? _b(j['mkd_flag']) ?? false,
        pattern: _s(j['pattern']) ?? 'neutral',
        timeseriesDeg: _dl(j['timeseries_deg']),
      );

  Map<String, dynamic> toJson() => {
        'mKD_max_deg': mkdMaxDeg,
        'mKD_flag': mkdFlag,
        'pattern': pattern,
        'timeseries_deg': timeseriesDeg,
      };
}

class SLSSwayIndex {
  final double dynamicPhaseRadiusMm;
  final double staticPhaseRadiusMm;
  final String swayGrade; // normal | mild | moderate | severe

  const SLSSwayIndex({
    this.dynamicPhaseRadiusMm = 0.0,
    this.staticPhaseRadiusMm = 0.0,
    this.swayGrade = 'normal',
  });

  factory SLSSwayIndex.fromJson(Map<String, dynamic> j) => SLSSwayIndex(
        dynamicPhaseRadiusMm:
            _d(j['dynamic_phase_radius_mm_estimated']) ?? 0,
        staticPhaseRadiusMm:
            _d(j['static_phase_radius_mm_estimated']) ?? 0,
        swayGrade: _s(j['sway_grade']) ?? 'normal',
      );

  Map<String, dynamic> toJson() => {
        'dynamic_phase_radius_mm_estimated': dynamicPhaseRadiusMm,
        'static_phase_radius_mm_estimated': staticPhaseRadiusMm,
        'sway_grade': swayGrade,
      };
}

class SLSCompensationPattern {
  final String classification;
  final String confidence; // High | Medium | Low
  final String basis;
  final bool falseNegativeRisk;
  final String originHypothesis; // Top-down | Bottom-up | Mixed | N/A

  const SLSCompensationPattern({
    this.classification = 'Normal',
    this.confidence = 'Medium',
    this.basis = '',
    this.falseNegativeRisk = false,
    this.originHypothesis = 'N/A',
  });

  factory SLSCompensationPattern.fromJson(Map<String, dynamic> j) =>
      SLSCompensationPattern(
        classification: _s(j['classification']) ?? 'Normal',
        confidence: _s(j['confidence']) ?? 'Medium',
        basis: _s(j['basis']) ?? '',
        falseNegativeRisk: _b(j['false_negative_risk']) ?? false,
        originHypothesis: _s(j['origin_hypothesis']) ?? 'N/A',
      );

  Map<String, dynamic> toJson() => {
        'classification': classification,
        'confidence': confidence,
        'basis': basis,
        'false_negative_risk': falseNegativeRisk,
        'origin_hypothesis': originHypothesis,
      };
}

class SLSAsymmetry {
  final bool available;
  final double? timeDiffSec;
  final double? pelvicTiltDiffDeg;
  final double? asymmetryPercent;
  final bool asymmetryFlag;

  const SLSAsymmetry({
    this.available = false,
    this.timeDiffSec,
    this.pelvicTiltDiffDeg,
    this.asymmetryPercent,
    this.asymmetryFlag = false,
  });

  factory SLSAsymmetry.fromJson(Map<String, dynamic> j) => SLSAsymmetry(
        available: _b(j['available']) ?? false,
        timeDiffSec: _d(j['time_diff_sec']),
        pelvicTiltDiffDeg: _d(j['pelvic_tilt_diff_deg']),
        asymmetryPercent: _d(j['asymmetry_percent']),
        asymmetryFlag: _b(j['asymmetry_flag']) ?? false,
      );

  Map<String, dynamic> toJson() => {
        'available': available,
        'time_diff_sec': timeDiffSec,
        'pelvic_tilt_diff_deg': pelvicTiltDiffDeg,
        'asymmetry_percent': asymmetryPercent,
        'asymmetry_flag': asymmetryFlag,
      };
}

class SLSDataQuality {
  final double meanVisibilityScore;
  final String reliabilityGrade; // High | Medium | Low
  final List<int> lowConfidenceLandmarks;
  final List<String> analysisLimitations;

  const SLSDataQuality({
    this.meanVisibilityScore = 0.0,
    this.reliabilityGrade = 'Medium',
    this.lowConfidenceLandmarks = const [],
    this.analysisLimitations = const [],
  });

  factory SLSDataQuality.fromJson(Map<String, dynamic> j) => SLSDataQuality(
        meanVisibilityScore: _d(j['mean_visibility_score']) ?? 0,
        reliabilityGrade: _s(j['reliability_grade']) ?? 'Medium',
        lowConfidenceLandmarks: _il(j['low_confidence_landmarks']),
        analysisLimitations: _sl(j['analysis_limitations']),
      );

  Map<String, dynamic> toJson() => {
        'mean_visibility_score': meanVisibilityScore,
        'reliability_grade': reliabilityGrade,
        'low_confidence_landmarks': lowConfidenceLandmarks,
        'analysis_limitations': analysisLimitations,
      };
}

class SLSClinicalInterpretation {
  final String summaryKo;
  final String summaryEn;
  final List<String> keyFindings;
  final List<String> rehabilitationDirection;
  final String reassessmentRecommendation;

  const SLSClinicalInterpretation({
    this.summaryKo = '',
    this.summaryEn = '',
    this.keyFindings = const [],
    this.rehabilitationDirection = const [],
    this.reassessmentRecommendation = '',
  });

  factory SLSClinicalInterpretation.fromJson(Map<String, dynamic> j) =>
      SLSClinicalInterpretation(
        summaryKo: _s(j['summary_ko']) ?? '',
        summaryEn: _s(j['summary_en']) ?? '',
        keyFindings: _sl(j['key_findings']),
        rehabilitationDirection: _sl(j['rehabilitation_direction']),
        reassessmentRecommendation:
            _s(j['reassessment_recommendation']) ?? '',
      );

  Map<String, dynamic> toJson() => {
        'summary_ko': summaryKo,
        'summary_en': summaryEn,
        'key_findings': keyFindings,
        'rehabilitation_direction': rehabilitationDirection,
        'reassessment_recommendation': reassessmentRecommendation,
      };
}

class SLSSnapshotFrames {
  final int maxPelvicDropFrame;
  final int maxTrunkLeanFrame;
  final int mostStableFrame;

  const SLSSnapshotFrames({
    this.maxPelvicDropFrame = 0,
    this.maxTrunkLeanFrame = 0,
    this.mostStableFrame = 0,
  });

  factory SLSSnapshotFrames.fromJson(Map<String, dynamic> j) =>
      SLSSnapshotFrames(
        maxPelvicDropFrame: _i(j['max_pelvic_drop_frame']) ?? 0,
        maxTrunkLeanFrame: _i(j['max_trunk_lean_frame']) ?? 0,
        mostStableFrame: _i(j['most_stable_frame']) ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'max_pelvic_drop_frame': maxPelvicDropFrame,
        'max_trunk_lean_frame': maxTrunkLeanFrame,
        'most_stable_frame': mostStableFrame,
      };
}

class SLSProgressTracking {
  final bool available;
  final String trendDurationSec;
  final String trendPelvicTilt;
  final bool mdcExceeded;
  final bool clinicallySignificantChange;
  final int sessionsAnalyzed;

  const SLSProgressTracking({
    this.available = false,
    this.trendDurationSec = 'insufficient_data',
    this.trendPelvicTilt = 'insufficient_data',
    this.mdcExceeded = false,
    this.clinicallySignificantChange = false,
    this.sessionsAnalyzed = 0,
  });

  factory SLSProgressTracking.fromJson(Map<String, dynamic> j) =>
      SLSProgressTracking(
        available: _b(j['available']) ?? false,
        trendDurationSec:
            _s(j['trend_duration_sec']) ?? 'insufficient_data',
        trendPelvicTilt:
            _s(j['trend_pelvic_tilt']) ?? 'insufficient_data',
        mdcExceeded: _b(j['mdc_exceeded']) ?? false,
        clinicallySignificantChange:
            _b(j['clinically_significant_change']) ?? false,
        sessionsAnalyzed: _i(j['sessions_analyzed']) ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'available': available,
        'trend_duration_sec': trendDurationSec,
        'trend_pelvic_tilt': trendPelvicTilt,
        'mdc_exceeded': mdcExceeded,
        'clinically_significant_change': clinicallySignificantChange,
        'sessions_analyzed': sessionsAnalyzed,
      };
}

class SLSBatchSummary {
  final bool available;
  final int n;
  final double meanDurationSec;
  final double sdDurationSec;
  final Map<String, int> patternDistribution;
  final Map<String, int> fallRiskDistribution;

  const SLSBatchSummary({
    this.available = false,
    this.n = 0,
    this.meanDurationSec = 0.0,
    this.sdDurationSec = 0.0,
    this.patternDistribution = const {},
    this.fallRiskDistribution = const {},
  });

  factory SLSBatchSummary.fromJson(Map<String, dynamic> j) {
    final pd = _m(j['pattern_distribution']);
    final fd = _m(j['fall_risk_distribution']);
    return SLSBatchSummary(
      available: _b(j['available']) ?? false,
      n: _i(j['n']) ?? 0,
      meanDurationSec: _d(j['mean_duration_sec']) ?? 0,
      sdDurationSec: _d(j['sd_duration_sec']) ?? 0,
      patternDistribution:
          pd.map((k, v) => MapEntry(k, _i(v) ?? 0)),
      fallRiskDistribution:
          fd.map((k, v) => MapEntry(k, _i(v) ?? 0)),
    );
  }

  Map<String, dynamic> toJson() => {
        'available': available,
        'n': n,
        'mean_duration_sec': meanDurationSec,
        'sd_duration_sec': sdDurationSec,
        'pattern_distribution': patternDistribution,
        'fall_risk_distribution': fallRiskDistribution,
      };
}

// ── 안전 파싱 헬퍼 (모두 null-safe) ──────────────────────────────

String? _s(dynamic v) => v?.toString();

int? _i(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is num) return v.toInt();
  return int.tryParse(v.toString());
}

double? _d(dynamic v) {
  if (v == null) return null;
  if (v is double) return v;
  if (v is num) return v.toDouble();
  return double.tryParse(v.toString());
}

bool? _b(dynamic v) {
  if (v == null) return null;
  if (v is bool) return v;
  final s = v.toString().toLowerCase();
  if (s == 'true') return true;
  if (s == 'false') return false;
  return null;
}

Map<String, dynamic> _m(dynamic v) {
  if (v is Map<String, dynamic>) return v;
  if (v is Map) return v.map((k, val) => MapEntry(k.toString(), val));
  return const {};
}

List<double> _dl(dynamic v) {
  if (v is! List) return const [];
  return v
      .map((e) => _d(e))
      .where((e) => e != null)
      .cast<double>()
      .toList(growable: false);
}

List<int> _il(dynamic v) {
  if (v is! List) return const [];
  return v
      .map((e) => _i(e))
      .where((e) => e != null)
      .cast<int>()
      .toList(growable: false);
}

List<String> _sl(dynamic v) {
  if (v is! List) return const [];
  return v.map((e) => e.toString()).toList(growable: false);
}
