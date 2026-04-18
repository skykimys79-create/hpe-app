// lib/services/sls/sls_analysis_service.dart
// SLS(Single Leg Stance) 분석 오케스트레이터 — A+C Hybrid 버전.
//
// 책임:
//  1) 입력 비디오 → 로컬 MediaPipe 서버(hpe-server.exe:8001) 로 포즈 시계열 추출
//  2) 검사 이벤트(시작/종료 프레임, 종료 사유) 감지
//  3) [Algorithm] Dart 로 모든 정량 지표 계산 → SLSComputedMetrics
//  4) [Claude] 해석 전용 프롬프트로 Haiku 호출 → 임상 해석 JSON 수신
//  5) Algorithm 지표 + LLM 해석을 합쳐 SLSAnalysisResult 반환
//
// 비용:
//  Full LLM 방식: ~3000 입력 + ~1500 출력 토큰 (Sonnet ~$0.05/call)
//  A+C Hybrid:   ~400 입력 + ~500 출력 토큰   (Haiku  ~$0.0002/call)
//  → 약 250배 비용 절감
//
// 진행률 콜백:
//  (stage, 0.0-1.0 progress, humanText) 형태로 UI 에 전달.

import 'package:flutter/foundation.dart';

import 'package:hpe/models/sls_analysis_result.dart';
import 'package:hpe/services/pose_detection/pose_service_desktop.dart';
import 'package:hpe/services/pose_detection/pose_types.dart';
import 'package:hpe/services/sls/claude_api_service.dart';
import 'package:hpe/services/sls/sls_metrics_calculator.dart';
import 'package:hpe/services/sls/sls_prompt_builder.dart';

enum SLSAnalysisStage {
  poseDetection,
  metricsCalculation, // 신규: Dart 계산 단계
  promptBuilding,
  llmRequest,
  parsing,
  done,
}

typedef SLSProgressCallback = void Function(
  SLSAnalysisStage stage,
  double progress,
  String message,
);

class SLSAnalysisService {
  final PoseServiceDesktop _pose;
  final ClaudeApiService _claude;
  final SLSPromptBuilder _promptBuilder;
  final SLSMetricsCalculator _calculator;

  SLSAnalysisService({
    PoseServiceDesktop? poseService,
    ClaudeApiService? claudeService,
    SLSPromptBuilder? promptBuilder,
    SLSMetricsCalculator? calculator,
  })  : _pose = poseService ?? PoseServiceDesktop(),
        _claude = claudeService ?? ClaudeApiService(),
        _promptBuilder = promptBuilder ?? const SLSPromptBuilder(),
        _calculator = calculator ?? const SLSMetricsCalculator();

  /// 단일 비디오에 대해 SLS 분석을 수행.
  ///
  /// [videoPath] 로컬 비디오 파일 경로.
  /// [meta] 검사 메타데이터 (연령·측정측·촬영각도 등).
  /// [onProgress] UI 진행률 콜백.
  Future<SLSAnalysisResult> analyze({
    required String videoPath,
    required SLSRequestMeta meta,
    SLSProgressCallback? onProgress,
  }) async {
    // ── 1) 포즈 시계열 추출 ─────────────────────────────────────
    onProgress?.call(SLSAnalysisStage.poseDetection, 0.05,
        '비디오에서 포즈를 감지 중...');

    final videoResult = await _pose.detectPoseVideo(
      videoPath,
      fps: _promptBuilder.analysisFps,
    );
    if (videoResult == null || videoResult.frames.isEmpty) {
      throw StateError('포즈 감지 결과가 비어 있습니다. 비디오에 사람이 감지되지 않았을 수 있습니다.');
    }
    onProgress?.call(SLSAnalysisStage.poseDetection, 0.45,
        '총 ${videoResult.frames.length} 프레임 감지 완료');

    // ── 2) 검사 이벤트 감지 (시작/종료) ────────────────────────
    final events = _detectEvents(videoResult, meta);
    final framesForAnalysis = videoResult.framesWithPose
        .where((f) =>
            f.frameIndex >= events.startFrame &&
            f.frameIndex <= events.endFrame)
        .toList();

    if (framesForAnalysis.isEmpty) {
      throw StateError('유효한 검사 구간을 찾을 수 없습니다. 검사 중 포즈 감지에 실패했습니다.');
    }

    // ── 3) [Algorithm] Dart 정량 지표 계산 ─────────────────────
    onProgress?.call(SLSAnalysisStage.metricsCalculation, 0.55,
        '정량 지표 계산 중 (골반/몸통/무릎/동요)...');

    final metrics = _calculator.calculate(
      frames: framesForAnalysis,
      events: events,
      meta: meta,
    );

    debugPrint('[SLSAnalysisService] A+C Metrics computed:'
        ' duration=${metrics.durationSec.toStringAsFixed(1)}s'
        ' pelvic=${metrics.maxContralateralDropDeg.toStringAsFixed(1)}°'
        ' trunk=${metrics.maxIpsilateralLeanDeg.toStringAsFixed(1)}°'
        ' mkd=${metrics.mkdMaxDeg.toStringAsFixed(1)}°'
        ' sway_stat=${metrics.swayStaticRadiusMm.toStringAsFixed(1)}mm');

    // ── 4) [Claude] 해석 전용 프롬프트 구성 ─────────────────────
    onProgress?.call(SLSAnalysisStage.promptBuilding, 0.65,
        'AI 해석 요청 프롬프트 구성 중...');

    final userPrompt = _promptBuilder.buildInterpretationPrompt(
      metrics: metrics,
      meta: meta,
    );

    // ── 5) Claude Haiku 호출 (해석 전용) ────────────────────────
    onProgress?.call(SLSAnalysisStage.llmRequest, 0.72,
        'Claude AI 에 임상 해석 요청 중... (수 초 소요)');

    final response = await _claude.sendInterpretationRequest(
      systemPrompt: SLSPromptBuilder.interpretationSystemPrompt,
      userPrompt: userPrompt,
    );

    // ── 6) 응답 파싱 + Algorithm 지표 병합 ──────────────────────
    onProgress?.call(SLSAnalysisStage.parsing, 0.92, '분석 결과 파싱 중...');

    if (response.parsedJson == null) {
      debugPrint('[SLSAnalysisService] LLM interpretation not JSON:\n'
          '${response.text}');
      throw StateError('AI 응답을 JSON 으로 파싱할 수 없습니다. 재시도해주세요.');
    }

    final result = _mergeMetricsAndInterpretation(
      metrics: metrics,
      interpretationJson: response.parsedJson!,
      meta: meta,
      events: events,
    );

    onProgress?.call(SLSAnalysisStage.done, 1.0,
        '완료 (토큰: 입력 ${response.inputTokens}, 출력 ${response.outputTokens})');

    return result;
  }

  // ══════════════════════════════════════════════════════════════
  //  Algorithm 지표 + LLM 해석 병합 → SLSAnalysisResult
  // ══════════════════════════════════════════════════════════════

  SLSAnalysisResult _mergeMetricsAndInterpretation({
    required SLSComputedMetrics metrics,
    required Map<String, dynamic> interpretationJson,
    required SLSRequestMeta meta,
    required SLSDetectedEvents events,
  }) {
    // LLM 이 반환한 두 블록
    final cp = _m(interpretationJson['compensation_pattern']);
    final ci = _m(interpretationJson['clinical_interpretation']);

    return SLSAnalysisResult(
      schemaVersion: kSLSSchemaVersion,
      platform: 'HPE_${meta.os}',
      analysisTimestamp: meta.timestampIso8601,
      userAge: meta.age,
      stanceSide: meta.stanceSide == SLSStanceSide.left ? 'left' : 'right',
      trialNumber: meta.trialNumber,

      // ── Algorithm 계산 지표 ──────────────────────────────────
      timeMetrics: SLSTimeMetrics(
        durationSec: metrics.durationSec,
        ageNormativeMinSec: metrics.ageNormativeMinSec,
        ageNormativeMeanSec: metrics.ageNormativeMeanSec,
        agePercentileEstimated: _estimatePercentile(metrics, meta.age),
        fallRiskFlag: metrics.fallRiskFlag,
        cutoff5secPassed: metrics.cutoff5secPassed,
        cutoff10secPassed: metrics.cutoff10secPassed,
        cutoff30secPassed: metrics.cutoff30secPassed,
      ),

      pelvicTilt: SLSPelvicTilt(
        maxContralateralDropDeg: metrics.maxContralateralDropDeg,
        meanDynamicPhaseDeg: metrics.meanDynamicPhaseDeg,
        meanStaticPhaseDeg: metrics.meanStaticPhaseDeg,
        timeseriesDeg: metrics.pelvicTimeseries,
        positiveTrendelenburg: metrics.positiveTrendelenburg,
        thresholdUsedDeg: 4.0,
      ),

      trunkLean: SLSTrunkLean(
        maxIpsilateralLeanDeg: metrics.maxIpsilateralLeanDeg,
        compensatedPatternDetected: metrics.maxIpsilateralLeanDeg >= 5.0,
        compensationOnsetSec: null, // 향후 온셋 감지 가능
        timeseriesDeg: metrics.trunkTimeseries,
        thresholdUsedDeg: 5.0,
      ),

      kneeAlignment: SLSKneeAlignment(
        mkdMaxDeg: metrics.mkdMaxDeg,
        mkdFlag: metrics.mkdFlag,
        pattern: metrics.kneePattern,
        timeseriesDeg: metrics.kneeTimeseries,
      ),

      swayIndex: SLSSwayIndex(
        dynamicPhaseRadiusMm: metrics.swayDynamicRadiusMm,
        staticPhaseRadiusMm: metrics.swayStaticRadiusMm,
        swayGrade: metrics.swayGrade,
      ),

      dataQuality: SLSDataQuality(
        meanVisibilityScore: metrics.meanVisibilityScore,
        reliabilityGrade: metrics.reliabilityGrade,
        lowConfidenceLandmarks: metrics.lowConfidenceLandmarks,
        analysisLimitations: _buildLimitations(metrics),
      ),

      snapshotFrames: SLSSnapshotFrames(
        maxPelvicDropFrame: metrics.maxPelvicDropFrame,
        maxTrunkLeanFrame: metrics.maxTrunkLeanFrame,
        mostStableFrame: metrics.mostStableFrame,
      ),

      // ── LLM 해석 ──────────────────────────────────────────────
      compensationPattern: SLSCompensationPattern(
        classification: _s(cp['classification']) ?? 'Normal',
        confidence: _s(cp['confidence']) ?? 'Medium',
        basis: _s(cp['basis']) ?? '',
        falseNegativeRisk: _b(cp['false_negative_risk']) ?? false,
        originHypothesis: _s(cp['origin_hypothesis']) ?? 'N/A',
      ),

      clinicalInterpretation: SLSClinicalInterpretation(
        summaryKo: _s(ci['summary_ko']) ?? '',
        summaryEn: _s(ci['summary_en']) ?? '',
        keyFindings: _sl(ci['key_findings']),
        rehabilitationDirection: _sl(ci['rehabilitation_direction']),
        reassessmentRecommendation:
            _s(ci['reassessment_recommendation']) ?? '',
      ),

      // 비대칭은 좌/우 양측 데이터가 있을 때만 — v1 에서는 단일 시도
      asymmetry: const SLSAsymmetry(available: false),

      // 경과 추적 — 추후 구현
      progressTracking: const SLSProgressTracking(available: false),
      batchSummary: const SLSBatchSummary(available: false),

      rawJson: interpretationJson,
    );
  }

  // ── 백분위 추정 (간이) ────────────────────────────────────────

  String _estimatePercentile(SLSComputedMetrics metrics, int age) {
    final d = metrics.durationSec;
    final mean = metrics.ageNormativeMeanSec;
    if (mean <= 0) return '데이터 부족';
    final ratio = d / mean;
    if (ratio >= 1.2) return '상위 25% (추정)';
    if (ratio >= 0.9) return '중위 50% (추정)';
    if (ratio >= 0.6) return '하위 30% (추정)';
    return '하위 10% (추정)';
  }

  // ── 제한사항 목록 자동 생성 ────────────────────────────────────

  List<String> _buildLimitations(SLSComputedMetrics metrics) {
    final limitations = <String>[];
    if (metrics.reliabilityGrade == 'Low') {
      limitations.add('데이터 신뢰도 낮음 (가시성 불량) — 결과 해석 주의');
    }
    if (metrics.lowConfidenceLandmarks.isNotEmpty) {
      limitations.add(
          '저신뢰 랜드마크 ${metrics.lowConfidenceLandmarks.length}개 — 관련 수치 부정확 가능');
    }
    if (metrics.pixelsPerMm <= 0) {
      limitations.add('mm 환산 기준 미확보 — 동요 수치는 픽셀 단위 추정');
    }
    return limitations;
  }

  // ══════════════════════════════════════════════════════════════
  //  검사 이벤트 자동 감지
  // ══════════════════════════════════════════════════════════════

  SLSDetectedEvents _detectEvents(
      UnifiedVideoResult videoResult, SLSRequestMeta meta) {
    final withPose = videoResult.framesWithPose;
    if (withPose.isEmpty) {
      return const SLSDetectedEvents(
        startFrame: 0,
        endFrame: 0,
        durationSec: 0,
        endReason: '감지실패',
      );
    }

    final first = withPose.first;
    final last = withPose.last;
    final durationSec = (last.timestampMs - first.timestampMs) / 1000.0;

    final endRatio = videoResult.durationMs > 0
        ? last.timestampMs / videoResult.durationMs
        : 1.0;
    final endReason = endRatio >= 0.95 ? '시간초과' : '균형상실';

    return SLSDetectedEvents(
      startFrame: first.frameIndex,
      endFrame: last.frameIndex,
      durationSec: durationSec,
      endReason: endReason,
    );
  }

  void dispose() {
    _claude.dispose();
  }

  // ── 안전 파싱 헬퍼 ────────────────────────────────────────────

  static String? _s(dynamic v) => v?.toString();
  static bool? _b(dynamic v) {
    if (v == null) return null;
    if (v is bool) return v;
    return v.toString().toLowerCase() == 'true';
  }

  static Map<String, dynamic> _m(dynamic v) {
    if (v is Map<String, dynamic>) return v;
    if (v is Map) return v.map((k, val) => MapEntry(k.toString(), val));
    return const {};
  }

  static List<String> _sl(dynamic v) {
    if (v is! List) return const [];
    return v.map((e) => e.toString()).toList(growable: false);
  }
}
