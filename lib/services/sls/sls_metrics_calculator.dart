// lib/services/sls/sls_metrics_calculator.dart
//
// A+C Hybrid 아키텍처 — Algorithm 레이어.
//
// 역할:
//   raw 포즈 시계열(UnifiedVideoFrameResult[]) 에서 임상 정량 지표를 **순수 Dart**로 계산.
//   계산 결과(SLSComputedMetrics)를 LLM 에 전달하여 해석만 요청함으로써
//   토큰 사용량을 1/30 수준으로 절감한다.
//
// 수식 기준:
//   - 골반 경사각: 대측(contralateral) 고관절의 지지측 고관절 대비 수직 변위를 atan2 로 각도화.
//   - 몸통 기울기: 어깨 중점 → 골반 중점 벡터의 수직선 대비 편차.
//   - 슬관절 정렬(mKD): 고관절-발목 선에서 무릎의 수직 편위 → 각도 환산.
//   - 동요(Sway): 고관절 중점 궤적의 RMS 반경. 단계: dynamic(0~5s) / static(5s+).
//   - mm 환산: 골반 폭(≈300mm)를 기준으로 픽셀 스케일 추정.

import 'dart:math';

import 'package:hpe/services/pose_detection/pose_types.dart';
import 'package:hpe/services/sls/sls_prompt_builder.dart';

// ── MediaPipe 랜드마크 인덱스 상수 ─────────────────────────────────
const int _kLShoulder = 11;
const int _kRShoulder = 12;
const int _kLHip = 23;
const int _kRHip = 24;
const int _kLKnee = 25;
const int _kRKnee = 26;
const int _kLAnkle = 27;
const int _kRAnkle = 28;

/// 가시성 임계값: 이 값 미만 랜드마크는 품질 경고 대상
const double _kMinVisibility = 0.5;

/// Dart 계산 결과 모델.
///
/// 필드 명명 규칙은 [SLSAnalysisResult] 와 일치하도록 유지하되,
/// LLM 이 채워야 할 임상 해석 부분은 포함하지 않는다.
class SLSComputedMetrics {
  // ── 시간 지표 ──────────────────────────────────────────────────
  final double durationSec;
  final double ageNormativeMinSec; // 연령 정상 하한 (Springer 2007)
  final double ageNormativeMeanSec; // 연령 정상 평균
  final String fallRiskFlag; // 'none' | 'warning' | 'high'
  final bool cutoff5secPassed;
  final bool cutoff10secPassed;
  final bool cutoff30secPassed;

  // ── 골반 경사 ──────────────────────────────────────────────────
  final double maxContralateralDropDeg;
  final double meanDynamicPhaseDeg;
  final double meanStaticPhaseDeg;
  final List<double> pelvicTimeseries;
  final bool positiveTrendelenburg; // maxContralateralDropDeg >= 4°

  // ── 몸통 기울기 ────────────────────────────────────────────────
  final double maxIpsilateralLeanDeg;
  final List<double> trunkTimeseries;

  // ── 슬관절 정렬 ────────────────────────────────────────────────
  final double mkdMaxDeg;
  final bool mkdFlag; // >= 3°
  final String kneePattern; // 'neutral' | 'valgus' | 'varus'
  final List<double> kneeTimeseries;

  // ── 동요 지수 ─────────────────────────────────────────────────
  final double swayDynamicRadiusMm;
  final double swayStaticRadiusMm;
  final String swayGrade; // 'normal' | 'mild' | 'moderate' | 'severe'

  // ── 데이터 품질 ────────────────────────────────────────────────
  final double meanVisibilityScore;
  final String reliabilityGrade; // 'High' | 'Medium' | 'Low'
  final List<int> lowConfidenceLandmarks;

  // ── 스냅샷 프레임 ──────────────────────────────────────────────
  final int maxPelvicDropFrame;
  final int maxTrunkLeanFrame;
  final int mostStableFrame;

  // ── 내부 스케일 (디버깅용) ──────────────────────────────────────
  final double pixelsPerMm; // 0 이면 mm 환산 불가

  const SLSComputedMetrics({
    required this.durationSec,
    required this.ageNormativeMinSec,
    required this.ageNormativeMeanSec,
    required this.fallRiskFlag,
    required this.cutoff5secPassed,
    required this.cutoff10secPassed,
    required this.cutoff30secPassed,
    required this.maxContralateralDropDeg,
    required this.meanDynamicPhaseDeg,
    required this.meanStaticPhaseDeg,
    required this.pelvicTimeseries,
    required this.positiveTrendelenburg,
    required this.maxIpsilateralLeanDeg,
    required this.trunkTimeseries,
    required this.mkdMaxDeg,
    required this.mkdFlag,
    required this.kneePattern,
    required this.kneeTimeseries,
    required this.swayDynamicRadiusMm,
    required this.swayStaticRadiusMm,
    required this.swayGrade,
    required this.meanVisibilityScore,
    required this.reliabilityGrade,
    required this.lowConfidenceLandmarks,
    required this.maxPelvicDropFrame,
    required this.maxTrunkLeanFrame,
    required this.mostStableFrame,
    required this.pixelsPerMm,
  });

  /// LLM 에 전달할 간결한 텍스트 요약.
  /// JSON 이 아닌 사람이 읽기 쉬운 구조화 텍스트 → Haiku 에 최적.
  String toPromptSummary(SLSRequestMeta meta) {
    final buf = StringBuffer()
      ..writeln('## SLS 정량 지표 요약 (Algorithm 계산)')
      ..writeln()
      ..writeln('### 환자 정보')
      ..writeln('- 연령: ${meta.age}세 / 성별: ${meta.gender}')
      ..writeln('- 지지측: ${meta.stanceSideText}측 / 눈: ${meta.eyeConditionText} (${meta.eyeCondition == SLSEyeCondition.open ? "EO" : "EC"})')
      ..writeln('- 촬영 각도: ${meta.cameraAngleText}')
      ..writeln(
          '- 주 호소: ${meta.chiefComplaint.isEmpty ? "없음" : meta.chiefComplaint}')
      ..writeln(
          '- 진단: ${meta.diagnosis.isEmpty ? "N/A" : meta.diagnosis}')
      ..writeln()
      ..writeln('### 시간 지표')
      ..writeln(
          '- 균형 유지 시간: ${durationSec.toStringAsFixed(1)}초')
      ..writeln(
          '- 연령 정상 범위 (EO): ${ageNormativeMinSec.toStringAsFixed(0)}~${ageNormativeMeanSec.toStringAsFixed(0)}초')
      ..writeln('- 5초 컷오프 통과: ${cutoff5secPassed ? "통과" : "미통과"}')
      ..writeln(
          '- 10초 컷오프 통과: ${cutoff10secPassed ? "통과" : "미통과"}')
      ..writeln(
          '- 30초 컷오프 통과: ${cutoff30secPassed ? "통과" : "미통과"}')
      ..writeln(
          '- 낙상 위험 플래그: $fallRiskFlag')
      ..writeln()
      ..writeln('### 골반 경사각 (Pelvic Tilt)')
      ..writeln(
          '- 최대 대측 낙하: ${maxContralateralDropDeg.toStringAsFixed(1)}° (기준 ≥4°: Positive Trendelenburg)')
      ..writeln(
          '- Dynamic phase 평균 (0~5초): ${meanDynamicPhaseDeg.toStringAsFixed(1)}°')
      ..writeln(
          '- Static phase 평균 (5초~): ${meanStaticPhaseDeg.toStringAsFixed(1)}°')
      ..writeln(
          '- Positive Trendelenburg 감지: ${positiveTrendelenburg ? "예" : "아니오"}')
      ..writeln()
      ..writeln('### 몸통 측방 기울기 (Trunk Lateral Lean)')
      ..writeln(
          '- 최대 동측 기울기: ${maxIpsilateralLeanDeg.toStringAsFixed(1)}° (기준 ≥5°: Compensated 패턴)')
      ..writeln()
      ..writeln('### 슬관절 정렬 (Knee Alignment — 지지측)')
      ..writeln(
          '- mKD 최대: ${mkdMaxDeg.toStringAsFixed(1)}° (기준 ≥3°: 이상)')
      ..writeln('- 패턴: $kneePattern')
      ..writeln()
      ..writeln('### 동요 지수 (Sway)')
      ..writeln(
          '- Dynamic phase (0~5초): ${swayDynamicRadiusMm.toStringAsFixed(1)} mm 등가')
      ..writeln(
          '- Static phase (5초~): ${swayStaticRadiusMm.toStringAsFixed(1)} mm 등가')
      ..writeln('- 동요 등급: $swayGrade')
      ..writeln()
      ..writeln('### 데이터 품질')
      ..writeln(
          '- 평균 가시성: ${(meanVisibilityScore * 100).toStringAsFixed(0)}%')
      ..writeln('- 신뢰도 등급: $reliabilityGrade')
      ..writeln(
          '- 저신뢰 랜드마크: ${lowConfidenceLandmarks.isEmpty ? "없음" : lowConfidenceLandmarks.join(", ")}');

    return buf.toString();
  }
}

/// SLS 정량 지표 계산기.
///
/// 모든 메서드는 순수 함수(side-effect 없음). 외부 패키지 의존 없음.
class SLSMetricsCalculator {
  const SLSMetricsCalculator();

  /// 전체 계산 실행.
  SLSComputedMetrics calculate({
    required List<UnifiedVideoFrameResult> frames,
    required SLSDetectedEvents events,
    required SLSRequestMeta meta,
  }) {
    final durationSec = events.durationSec;
    final side = meta.stanceSide;
    final age = meta.age;

    // 유효 프레임만 (가시성 있는 포즈)
    final validFrames = frames
        .where((f) => f.poseResult != null)
        .toList()
      ..sort((a, b) => a.frameIndex.compareTo(b.frameIndex));

    if (validFrames.isEmpty) {
      return _emptyMetrics(durationSec, age);
    }

    final startTs = validFrames.first.timestampMs / 1000.0;

    // ── 스케일 (픽셀→mm) 추정 ────────────────────────────────────
    final pixelsPerMm = _estimatePixelsPerMm(validFrames);

    // ── 골반 경사 시계열 ─────────────────────────────────────────
    final pelvicSeries = <_FrameMetric>[];
    for (final f in validFrames) {
      final lm = f.poseResult!.landmarks;
      final lHip = lm[_kLHip];
      final rHip = lm[_kRHip];
      if (lHip == null || rHip == null) continue;
      if (lHip.visibility < _kMinVisibility ||
          rHip.visibility < _kMinVisibility) {
        continue;
      }
      final deg = _pelvicContralateralDrop(lHip, rHip, side);
      pelvicSeries.add(_FrameMetric(
        frame: f.frameIndex,
        ts: f.timestampMs / 1000.0 - startTs,
        value: deg,
      ));
    }

    // ── 몸통 기울기 시계열 ──────────────────────────────────────
    final trunkSeries = <_FrameMetric>[];
    for (final f in validFrames) {
      final lm = f.poseResult!.landmarks;
      final lS = lm[_kLShoulder];
      final rS = lm[_kRShoulder];
      final lH = lm[_kLHip];
      final rH = lm[_kRHip];
      if (lS == null || rS == null || lH == null || rH == null) continue;
      if ([lS, rS, lH, rH].any((l) => l.visibility < _kMinVisibility)) {
        continue;
      }
      final deg = _trunkIpsilateralLean(lS, rS, lH, rH, side);
      trunkSeries.add(_FrameMetric(
        frame: f.frameIndex,
        ts: f.timestampMs / 1000.0 - startTs,
        value: deg,
      ));
    }

    // ── 슬관절 정렬 시계열 (지지측만) ───────────────────────────
    final kneeSeries = <_FrameMetric>[];
    for (final f in validFrames) {
      final lm = f.poseResult!.landmarks;
      final hip = lm[side == SLSStanceSide.left ? _kLHip : _kRHip];
      final knee = lm[side == SLSStanceSide.left ? _kLKnee : _kRKnee];
      final ankle = lm[side == SLSStanceSide.left ? _kLAnkle : _kRAnkle];
      if (hip == null || knee == null || ankle == null) continue;
      if ([hip, knee, ankle].any((l) => l.visibility < _kMinVisibility)) {
        continue;
      }
      final deg = _mkdAngle(hip, knee, ankle, side);
      kneeSeries.add(_FrameMetric(
        frame: f.frameIndex,
        ts: f.timestampMs / 1000.0 - startTs,
        value: deg,
      ));
    }

    // ── 동요(Sway) ───────────────────────────────────────────────
    final hipPositions = <_FrameMetric2D>[];
    for (final f in validFrames) {
      final lm = f.poseResult!.landmarks;
      final lH = lm[_kLHip];
      final rH = lm[_kRHip];
      if (lH == null || rH == null) continue;
      if (lH.visibility < _kMinVisibility || rH.visibility < _kMinVisibility) {
        continue;
      }
      hipPositions.add(_FrameMetric2D(
        ts: f.timestampMs / 1000.0 - startTs,
        x: (lH.x + rH.x) / 2,
        y: (lH.y + rH.y) / 2,
      ));
    }

    // ── 5초 기준 Dynamic / Static 분리 ──────────────────────────
    const kDynamicEndSec = 5.0;
    final pelvicDyn =
        pelvicSeries.where((m) => m.ts < kDynamicEndSec).toList();
    final pelvicStat =
        pelvicSeries.where((m) => m.ts >= kDynamicEndSec).toList();

    final hipDyn =
        hipPositions.where((m) => m.ts < kDynamicEndSec).toList();
    final hipStat =
        hipPositions.where((m) => m.ts >= kDynamicEndSec).toList();

    // ── 통계 요약 ────────────────────────────────────────────────
    final pelvicValues = pelvicSeries.map((m) => m.value).toList();
    final trunkValues = trunkSeries.map((m) => m.value).toList();
    final kneeValues = kneeSeries.map((m) => m.value).toList();

    final maxPelvicDrop = pelvicValues.isEmpty
        ? 0.0
        : pelvicValues.reduce(max);
    final meanPelvicDyn =
        _mean(pelvicDyn.map((m) => m.value).toList());
    final meanPelvicStat =
        _mean(pelvicStat.map((m) => m.value).toList());

    final maxTrunkLean =
        trunkValues.isEmpty ? 0.0 : trunkValues.reduce(max);

    final mkdMax = kneeValues.isEmpty ? 0.0 : kneeValues.reduce(max);

    // sway radii in pixels → mm
    final swayDynPx = _swayRadius(hipDyn);
    final swayStatPx = _swayRadius(hipStat);
    final swayDynMm =
        pixelsPerMm > 0 ? swayDynPx / pixelsPerMm : swayDynPx;
    final swayStatMm =
        pixelsPerMm > 0 ? swayStatPx / pixelsPerMm : swayStatPx;

    // ── 스냅샷 프레임 ────────────────────────────────────────────
    int maxPelvicFrame = 0;
    int maxTrunkFrame = 0;
    int mostStableFrame = 0;

    if (pelvicSeries.isNotEmpty) {
      maxPelvicFrame = pelvicSeries
          .reduce((a, b) => a.value > b.value ? a : b)
          .frame;
    }
    if (trunkSeries.isNotEmpty) {
      maxTrunkFrame = trunkSeries
          .reduce((a, b) => a.value > b.value ? a : b)
          .frame;
    }
    // 가장 안정적 프레임: static phase에서 pelvic 가장 작은 프레임
    if (pelvicStat.isNotEmpty) {
      mostStableFrame = pelvicStat
          .reduce((a, b) => a.value < b.value ? a : b)
          .frame;
    }

    // ── 연령 정상값 (Springer 2007 / Bohannon 2006) ──────────────
    final (normMin, normMean) = _ageNormative(age);

    // ── 낙상 위험 ─────────────────────────────────────────────────
    final fallRiskFlag = _fallRiskFlag(durationSec);

    // ── 슬관절 패턴 분류 ──────────────────────────────────────────
    final kneePattern = _classifyKneePattern(mkdMax);

    // ── 동요 등급 ─────────────────────────────────────────────────
    final swayGrade = _swayGrade(swayStatMm);

    // ── 데이터 품질 ──────────────────────────────────────────────
    final (meanVis, lowConfLm) = _dataQuality(validFrames);
    final reliabilityGrade = _reliabilityGrade(meanVis, validFrames.length);

    return SLSComputedMetrics(
      durationSec: durationSec,
      ageNormativeMinSec: normMin,
      ageNormativeMeanSec: normMean,
      fallRiskFlag: fallRiskFlag,
      cutoff5secPassed: durationSec >= 5.0,
      cutoff10secPassed: durationSec >= 10.0,
      cutoff30secPassed: durationSec >= 30.0,
      maxContralateralDropDeg: maxPelvicDrop,
      meanDynamicPhaseDeg: meanPelvicDyn,
      meanStaticPhaseDeg: meanPelvicStat,
      pelvicTimeseries: pelvicValues,
      positiveTrendelenburg: maxPelvicDrop >= 4.0,
      maxIpsilateralLeanDeg: maxTrunkLean,
      trunkTimeseries: trunkValues,
      mkdMaxDeg: mkdMax,
      mkdFlag: mkdMax >= 3.0,
      kneePattern: kneePattern,
      kneeTimeseries: kneeValues,
      swayDynamicRadiusMm: swayDynMm,
      swayStaticRadiusMm: swayStatMm,
      swayGrade: swayGrade,
      meanVisibilityScore: meanVis,
      reliabilityGrade: reliabilityGrade,
      lowConfidenceLandmarks: lowConfLm,
      maxPelvicDropFrame: maxPelvicFrame,
      maxTrunkLeanFrame: maxTrunkFrame,
      mostStableFrame: mostStableFrame,
      pixelsPerMm: pixelsPerMm,
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  개별 수식
  // ══════════════════════════════════════════════════════════════

  /// 대측(contralateral) 골반 낙하 각도 (도).
  ///
  /// 양수 = 대측이 아래로 낙하 (Trendelenburg 방향).
  /// 이미지 좌표계: Y 아래 방향 → 낙하 시 contralateral.y > stance.y.
  double _pelvicContralateralDrop(
    UnifiedPoseLandmark lHip,
    UnifiedPoseLandmark rHip,
    SLSStanceSide side,
  ) {
    // 대측 hip 이 지지측보다 낮으면(Y가 크면) 양수
    final dropPixels = side == SLSStanceSide.left
        ? rHip.y - lHip.y // 좌측 지지: 우측이 대측
        : lHip.y - rHip.y; // 우측 지지: 좌측이 대측

    final hipWidthPx = (rHip.x - lHip.x).abs();
    if (hipWidthPx < 1.0) return 0.0;

    return atan2(dropPixels, hipWidthPx) * 180.0 / pi;
  }

  /// 동측(ipsilateral) 몸통 기울기 각도 (도).
  ///
  /// 양수 = 지지측으로 기울기 (Compensated Trendelenburg 패턴).
  double _trunkIpsilateralLean(
    UnifiedPoseLandmark lS,
    UnifiedPoseLandmark rS,
    UnifiedPoseLandmark lH,
    UnifiedPoseLandmark rH,
    SLSStanceSide side,
  ) {
    final shoulderMidX = (lS.x + rS.x) / 2;
    final hipMidX = (lH.x + rH.x) / 2;
    final shoulderMidY = (lS.y + rS.y) / 2;
    final hipMidY = (lH.y + rH.y) / 2;

    // trunk vector: hip → shoulder (수직이면 기울기=0)
    final dx = shoulderMidX - hipMidX;
    final dy = hipMidY - shoulderMidY; // Y 반전: 위 방향 양수

    if (dy.abs() < 1.0) return 0.0;

    // 수직선 대비 각도: 양수=오른쪽, 음수=왼쪽
    final rawDeg = atan2(dx, dy) * 180.0 / pi;

    // ipsilateral 부호: 좌측 지지이면 좌측=음수 → 반전
    return side == SLSStanceSide.left ? -rawDeg : rawDeg;
  }

  /// 지지측 슬관절 mKD 각도 (도).
  ///
  /// 양수 = Valgus (내측 편위). 음수 = Varus (외측 편위).
  double _mkdAngle(
    UnifiedPoseLandmark hip,
    UnifiedPoseLandmark knee,
    UnifiedPoseLandmark ankle,
    SLSStanceSide side,
  ) {
    // hip-ankle 벡터
    final haX = ankle.x - hip.x;
    final haY = ankle.y - hip.y;
    final haLen = sqrt(haX * haX + haY * haY);
    if (haLen < 1.0) return 0.0;

    // hip→knee 벡터
    final hkX = knee.x - hip.x;
    final hkY = knee.y - hip.y;
    final hkLen = sqrt(hkX * hkX + hkY * hkY);
    if (hkLen < 1.0) return 0.0;

    // knee 의 hip-ankle 선 대비 수직 편위 (교차 적 부호)
    final cross = haX * hkY - haY * hkX;
    final perpDist = cross / haLen; // 부호 있는 수직 거리(픽셀)

    // 각도로 환산 (asin 사용, 클램프)
    final sinVal = (perpDist / hkLen).clamp(-1.0, 1.0);
    final rawDeg = asin(sinVal) * 180.0 / pi;

    // Valgus 방향: 좌무릎은 오른쪽(+x) 편위 = cross > 0
    //             우무릎은 왼쪽(-x) 편위 = cross < 0
    // → 좌측 지지: rawDeg 그대로, 우측 지지: 부호 반전하여 valgus 를 양수 통일
    return side == SLSStanceSide.left ? rawDeg : -rawDeg;
  }

  /// 위치 목록의 RMS 반경 (픽셀).
  double _swayRadius(List<_FrameMetric2D> positions) {
    if (positions.isEmpty) return 0.0;
    final meanX =
        positions.map((p) => p.x).reduce((a, b) => a + b) / positions.length;
    final meanY =
        positions.map((p) => p.y).reduce((a, b) => a + b) / positions.length;
    var sumSq = 0.0;
    for (final p in positions) {
      final dx = p.x - meanX;
      final dy = p.y - meanY;
      sumSq += dx * dx + dy * dy;
    }
    return sqrt(sumSq / positions.length);
  }

  /// 픽셀/mm 스케일 추정.
  ///
  /// 추정 기준: 성인 고관절 폭 ≈ 300mm.
  /// 두 고관절 간 픽셀 거리 평균 / 300.
  double _estimatePixelsPerMm(List<UnifiedVideoFrameResult> frames) {
    if (frames.isEmpty) return 0.0;
    double sumWidth = 0;
    int count = 0;
    for (final f in frames) {
      final lm = f.poseResult?.landmarks;
      if (lm == null) continue;
      final lH = lm[_kLHip];
      final rH = lm[_kRHip];
      if (lH == null || rH == null) continue;
      if (lH.visibility < _kMinVisibility || rH.visibility < _kMinVisibility) {
        continue;
      }
      sumWidth += (rH.x - lH.x).abs();
      count++;
    }
    if (count == 0) return 0.0;
    const kHipWidthMm = 300.0;
    return (sumWidth / count) / kHipWidthMm;
  }

  // ── 분류/평가 헬퍼 ─────────────────────────────────────────────

  (double min, double mean) _ageNormative(int age) {
    if (age < 60) return (30.0, 30.0); // 상한 도달
    if (age < 70) return (19.0, 27.0); // 60-69세
    if (age < 80) return (10.0, 17.2); // 70-79세
    return (4.0, 8.5); // 80세 이상
  }

  String _fallRiskFlag(double durationSec) {
    if (durationSec < 5.0) return 'high';
    if (durationSec < 10.0) return 'warning';
    return 'none';
  }

  String _classifyKneePattern(double mkdDeg) {
    if (mkdDeg >= 3.0) return 'valgus';
    if (mkdDeg <= -3.0) return 'varus';
    return 'neutral';
  }

  String _swayGrade(double radiusMm) {
    if (radiusMm < 30.0) return 'normal';
    if (radiusMm < 60.0) return 'mild';
    if (radiusMm < 100.0) return 'moderate';
    return 'severe';
  }

  (double meanVis, List<int> lowConf) _dataQuality(
      List<UnifiedVideoFrameResult> frames) {
    const keyIds = [
      _kLShoulder, _kRShoulder,
      _kLHip, _kRHip,
      _kLKnee, _kRKnee,
      _kLAnkle, _kRAnkle,
    ];
    double totalVis = 0;
    int totalCount = 0;
    final lowSet = <int>{};

    for (final f in frames) {
      final lm = f.poseResult?.landmarks;
      if (lm == null) continue;
      for (final id in keyIds) {
        final l = lm[id];
        if (l == null) continue;
        totalVis += l.visibility;
        totalCount++;
        if (l.visibility < _kMinVisibility) lowSet.add(id);
      }
    }

    final meanVis = totalCount > 0 ? totalVis / totalCount : 0.0;
    return (meanVis, lowSet.toList()..sort());
  }

  String _reliabilityGrade(double meanVis, int frameCount) {
    if (frameCount < 5) return 'Low';
    if (meanVis >= 0.75 && frameCount >= 15) return 'High';
    if (meanVis >= 0.5) return 'Medium';
    return 'Low';
  }

  double _mean(List<double> values) {
    if (values.isEmpty) return 0.0;
    return values.reduce((a, b) => a + b) / values.length;
  }

  SLSComputedMetrics _emptyMetrics(double durationSec, int age) {
    final (normMin, normMean) = _ageNormative(age);
    return SLSComputedMetrics(
      durationSec: durationSec,
      ageNormativeMinSec: normMin,
      ageNormativeMeanSec: normMean,
      fallRiskFlag: _fallRiskFlag(durationSec),
      cutoff5secPassed: durationSec >= 5.0,
      cutoff10secPassed: durationSec >= 10.0,
      cutoff30secPassed: durationSec >= 30.0,
      maxContralateralDropDeg: 0.0,
      meanDynamicPhaseDeg: 0.0,
      meanStaticPhaseDeg: 0.0,
      pelvicTimeseries: const [],
      positiveTrendelenburg: false,
      maxIpsilateralLeanDeg: 0.0,
      trunkTimeseries: const [],
      mkdMaxDeg: 0.0,
      mkdFlag: false,
      kneePattern: 'neutral',
      kneeTimeseries: const [],
      swayDynamicRadiusMm: 0.0,
      swayStaticRadiusMm: 0.0,
      swayGrade: 'normal',
      meanVisibilityScore: 0.0,
      reliabilityGrade: 'Low',
      lowConfidenceLandmarks: const [],
      maxPelvicDropFrame: 0,
      maxTrunkLeanFrame: 0,
      mostStableFrame: 0,
      pixelsPerMm: 0.0,
    );
  }
}

// ── 내부 헬퍼 데이터 클래스 ───────────────────────────────────────

class _FrameMetric {
  final int frame;
  final double ts; // seconds from start
  final double value;
  const _FrameMetric({required this.frame, required this.ts, required this.value});
}

class _FrameMetric2D {
  final double ts;
  final double x;
  final double y;
  const _FrameMetric2D({required this.ts, required this.x, required this.y});
}
