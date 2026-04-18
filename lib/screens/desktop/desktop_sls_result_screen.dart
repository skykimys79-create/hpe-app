// lib/screens/desktop/desktop_sls_result_screen.dart
// SLS 분석 결과 렌더링 화면.
//
// 섹션 4 스키마의 모든 블록을 카드로 구성하여 임상가가 한 눈에 파악할 수 있게 배치:
//  1. 헤더: 낙상위험 플래그 + 균형유지 시간 + 보상패턴 분류
//  2. 정량 지표 4개 카드 (pelvic_tilt / trunk_lean / knee_alignment / sway_index)
//  3. 임상 해석 (summary_ko, key_findings, rehabilitation_direction)
//  4. 시계열 그래프 (pelvic/trunk/knee) — fl_chart 재사용
//  5. 데이터 품질 및 제한사항
//  6. 원본 JSON 뷰 (디버그/클립보드 복사)

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:hpe/models/sls_analysis_result.dart';

class DesktopSlsResultScreen extends StatelessWidget {
  final SLSAnalysisResult result;
  final String? videoPath;

  const DesktopSlsResultScreen({
    super.key,
    required this.result,
    this.videoPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SLS 검사 결과'),
        actions: [
          IconButton(
            tooltip: '원본 JSON 복사',
            icon: const Icon(Icons.code),
            onPressed: () => _copyJson(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _headerCard(context),
            const SizedBox(height: 16),
            _interpretationCard(),
            const SizedBox(height: 16),
            _metricsGrid(context),
            const SizedBox(height: 16),
            _timeseriesCard(),
            const SizedBox(height: 16),
            _dataQualityCard(),
          ],
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  Header — 한 눈에 보는 요약
  // ══════════════════════════════════════════════════════════════

  Widget _headerCard(BuildContext context) {
    final t = result.timeMetrics;
    final c = result.compensationPattern;
    final (riskColor, riskLabel) = _riskStyle(t.fallRiskFlag);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple.shade400, Colors.deepPurple.shade700],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${result.stanceSide == "left" ? "좌측" : "우측"} 지지 · ${result.trialNumber}회차',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  '${t.durationSec.toStringAsFixed(1)}초',
                  style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  '연령 기준: 평균 ${t.ageNormativeMeanSec.toStringAsFixed(1)}초 · ${t.agePercentileEstimated}',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _cutoffChip('5초', t.cutoff5secPassed),
                    const SizedBox(width: 8),
                    _cutoffChip('10초', t.cutoff10secPassed),
                    const SizedBox(width: 8),
                    _cutoffChip('30초', t.cutoff30secPassed),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: riskColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '낙상위험: $riskLabel',
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      '보상 패턴',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                    Text(
                      c.classification,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
                    Text(
                      '신뢰도: ${c.confidence}',
                      style: const TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cutoffChip(String label, bool passed) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: passed ? Colors.green.shade400 : Colors.white24,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(passed ? Icons.check_circle : Icons.remove_circle_outline,
              color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  (Color, String) _riskStyle(String flag) {
    switch (flag) {
      case 'high':
        return (Colors.red.shade700, '높음');
      case 'warning':
        return (Colors.orange.shade700, '주의');
      case 'none':
      default:
        return (Colors.green.shade600, '정상');
    }
  }

  // ══════════════════════════════════════════════════════════════
  //  임상 해석
  // ══════════════════════════════════════════════════════════════

  Widget _interpretationCard() {
    final ci = result.clinicalInterpretation;
    return _card(
      '임상 해석',
      Icons.medical_services_outlined,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (ci.summaryKo.isNotEmpty) ...[
            Text(ci.summaryKo,
                style:
                    const TextStyle(fontSize: 14, height: 1.5)),
            const SizedBox(height: 12),
          ],
          if (ci.keyFindings.isNotEmpty) ...[
            const Text('주요 소견',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            ...ci.keyFindings.map((f) => _bullet(f)),
            const SizedBox(height: 12),
          ],
          if (ci.rehabilitationDirection.isNotEmpty) ...[
            const Text('재활 방향',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            ...ci.rehabilitationDirection.map((r) => _bullet(r)),
            const SizedBox(height: 12),
          ],
          if (ci.reassessmentRecommendation.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.event_available,
                      color: Colors.amber, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '재평가 권장: ${ci.reassessmentRecommendation}',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  정량 지표 4개 카드
  // ══════════════════════════════════════════════════════════════

  Widget _metricsGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final cols = constraints.maxWidth > 1100 ? 4 : 2;
        final gap = 12.0;
        final w = (constraints.maxWidth - gap * (cols - 1)) / cols;
        final cards = [
          _pelvicTiltCard(),
          _trunkLeanCard(),
          _kneeAlignmentCard(),
          _swayCard(),
        ];
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children:
              cards.map((c) => SizedBox(width: w, child: c)).toList(),
        );
      },
    );
  }

  Widget _pelvicTiltCard() {
    final p = result.pelvicTilt;
    return _metricCard(
      title: '골반 경사 (Trendelenburg)',
      icon: Icons.unfold_less,
      primaryValue: '${p.maxContralateralDropDeg.toStringAsFixed(1)}°',
      primaryLabel: '반대측 최대 낙하',
      secondary: [
        ('Dynamic', '${p.meanDynamicPhaseDeg.toStringAsFixed(1)}°'),
        ('Static', '${p.meanStaticPhaseDeg.toStringAsFixed(1)}°'),
        ('기준', '≥ ${p.thresholdUsedDeg}°'),
      ],
      flag: p.positiveTrendelenburg,
      flagPositiveLabel: 'Positive Trendelenburg',
      flagNegativeLabel: '정상 범위',
    );
  }

  Widget _trunkLeanCard() {
    final t = result.trunkLean;
    return _metricCard(
      title: '몸통 측방 기울기',
      icon: Icons.accessibility,
      primaryValue: '${t.maxIpsilateralLeanDeg.toStringAsFixed(1)}°',
      primaryLabel: '지지측 최대 기울기',
      secondary: [
        (
          '보상 발생',
          t.compensationOnsetSec == null
              ? '없음'
              : '${t.compensationOnsetSec!.toStringAsFixed(1)}초'
        ),
        ('기준', '≥ ${t.thresholdUsedDeg}°'),
      ],
      flag: t.compensatedPatternDetected,
      flagPositiveLabel: 'Compensated 패턴',
      flagNegativeLabel: '정상 범위',
    );
  }

  Widget _kneeAlignmentCard() {
    final k = result.kneeAlignment;
    return _metricCard(
      title: '슬관절 정렬 (MKD)',
      icon: Icons.straighten,
      primaryValue: '${k.mkdMaxDeg.toStringAsFixed(1)}°',
      primaryLabel: 'Medial Knee Displacement',
      secondary: [
        ('패턴', k.pattern),
      ],
      flag: k.mkdFlag,
      flagPositiveLabel: 'MKD ≥ 3° (Bottom-up 가능성)',
      flagNegativeLabel: '중립 정렬',
    );
  }

  Widget _swayCard() {
    final s = result.swayIndex;
    return _metricCard(
      title: '동요 (Sway)',
      icon: Icons.blur_on,
      primaryValue: '${s.staticPhaseRadiusMm.toStringAsFixed(0)}mm',
      primaryLabel: 'Static phase 반경',
      secondary: [
        ('Dynamic', '${s.dynamicPhaseRadiusMm.toStringAsFixed(0)}mm'),
        ('등급', s.swayGrade),
      ],
      flag: s.swayGrade != 'normal',
      flagPositiveLabel: '증가 (${s.swayGrade})',
      flagNegativeLabel: '정상',
    );
  }

  Widget _metricCard({
    required String title,
    required IconData icon,
    required String primaryValue,
    required String primaryLabel,
    required List<(String, String)> secondary,
    required bool flag,
    required String flagPositiveLabel,
    required String flagNegativeLabel,
  }) {
    final color = flag ? Colors.orange : Colors.green;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.deepPurple),
              const SizedBox(width: 6),
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(primaryValue,
              style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold)),
          Text(primaryLabel,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
          const SizedBox(height: 10),
          ...secondary.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Row(
                  children: [
                    SizedBox(
                      width: 70,
                      child: Text(e.$1,
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey.shade600)),
                    ),
                    Text(e.$2,
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
              )),
          const SizedBox(height: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color),
            ),
            child: Text(
              flag ? flagPositiveLabel : flagNegativeLabel,
              style: TextStyle(
                  fontSize: 11,
                  color: color,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  시계열 그래프 (골반 + 몸통)
  // ══════════════════════════════════════════════════════════════

  Widget _timeseriesCard() {
    final pelvic = result.pelvicTilt.timeseriesDeg;
    final trunk = result.trunkLean.timeseriesDeg;
    if (pelvic.isEmpty && trunk.isEmpty) {
      return const SizedBox.shrink();
    }

    return _card(
      '시계열 각도 변화',
      Icons.show_chart,
      SizedBox(
        height: 240,
        child: LineChart(
          LineChartData(
            gridData: const FlGridData(show: true),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 22,
                  getTitlesWidget: (v, _) => Text(
                      '${v.toInt()}', style: const TextStyle(fontSize: 10)),
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 36,
                  getTitlesWidget: (v, _) => Text('${v.toInt()}°',
                      style: const TextStyle(fontSize: 10)),
                ),
              ),
              topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false)),
            ),
            borderData: FlBorderData(show: true),
            lineBarsData: [
              if (pelvic.isNotEmpty)
                LineChartBarData(
                  spots: pelvic
                      .asMap()
                      .entries
                      .map((e) => FlSpot(e.key.toDouble(), e.value))
                      .toList(),
                  isCurved: true,
                  color: Colors.blue,
                  dotData: const FlDotData(show: false),
                  barWidth: 2,
                ),
              if (trunk.isNotEmpty)
                LineChartBarData(
                  spots: trunk
                      .asMap()
                      .entries
                      .map((e) => FlSpot(e.key.toDouble(), e.value))
                      .toList(),
                  isCurved: true,
                  color: Colors.orange,
                  dotData: const FlDotData(show: false),
                  barWidth: 2,
                ),
            ],
          ),
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _legendDot(Colors.blue, '골반 경사'),
          const SizedBox(width: 12),
          _legendDot(Colors.orange, '몸통 기울기'),
        ],
      ),
    );
  }

  Widget _legendDot(Color color, String label) => Row(
        children: [
          Container(
              width: 10,
              height: 10,
              decoration:
                  BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 11)),
        ],
      );

  // ══════════════════════════════════════════════════════════════
  //  데이터 품질 / 제한사항
  // ══════════════════════════════════════════════════════════════

  Widget _dataQualityCard() {
    final q = result.dataQuality;
    return _card(
      '데이터 품질',
      Icons.analytics_outlined,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _reliabilityBadge(q.reliabilityGrade),
              const SizedBox(width: 12),
              Text(
                '평균 가시성 점수: ${q.meanVisibilityScore.toStringAsFixed(2)}',
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ],
          ),
          if (q.lowConfidenceLandmarks.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              '저신뢰 랜드마크: ${q.lowConfidenceLandmarks.join(", ")}',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
          if (q.analysisLimitations.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Text('제한사항',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 4),
            ...q.analysisLimitations.map((l) => _bullet(l)),
          ],
        ],
      ),
    );
  }

  Widget _reliabilityBadge(String grade) {
    final color = switch (grade) {
      'High' => Colors.green,
      'Low' => Colors.red,
      _ => Colors.orange,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text('신뢰도 $grade',
          style: TextStyle(
              color: color, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  공통 유틸
  // ══════════════════════════════════════════════════════════════

  Widget _card(String title, IconData icon, Widget child, {Widget? trailing}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.deepPurple),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
              ),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _bullet(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 4, left: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
          ],
        ),
      );

  void _copyJson(BuildContext context) {
    Clipboard.setData(ClipboardData(text: result.toJsonString()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('원본 JSON 이 클립보드에 복사되었습니다.'),
          duration: Duration(seconds: 2)),
    );
  }
}
