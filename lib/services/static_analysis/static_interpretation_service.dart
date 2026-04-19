// lib/services/static_analysis/static_interpretation_service.dart
//
// A+C Hybrid — 정적 분석 Claude Haiku 해석 서비스.
//
// 역할:
//   DiagnosisService(Algorithm) 가 이미 계산한 각도·소견 목록을 받아
//   **매우 짧은** 프롬프트를 구성하고 Claude Haiku 에 임상 해석만 요청한다.
//
// 비용:
//   입력 ~250 토큰 + 출력 ~400 토큰 = 총 ~650 토큰 (Haiku ~$0.0002/call)
//
// 지원 분석 유형:
//   - 'posture'       : Kendall 체형 분류 → Upper/Lower/Layered Cross Syndrome
//   - 'overheadSquat' : OHSA NASM 보상 패턴 종합 → 기능적 운동 패턴 분류

import 'package:flutter/foundation.dart';
import 'package:hpe/models/analysis_result.dart';
import 'package:hpe/models/squat_analysis_result.dart';
import 'package:hpe/models/static_interpretation_result.dart';
import 'package:hpe/services/sls/claude_api_service.dart';

class StaticInterpretationService {
  final ClaudeApiService _claude;

  StaticInterpretationService({ClaudeApiService? claude})
      : _claude = claude ?? ClaudeApiService();

  // ══════════════════════════════════════════════════════════════
  //  공통 시스템 프롬프트 (매우 짧음 — 토큰 절감)
  // ══════════════════════════════════════════════════════════════

  static const String _systemPrompt = '''
당신은 물리치료 전문 AI 해석 엔진입니다.
Algorithm 이 계산한 정적 자세 분석 수치와 소견을 받아 종합 임상 패턴 분류와 재활 방향을 제공합니다.
규칙:
- 진단하지 않습니다. 기능적 소견을 해석하고 재활 방향을 제안합니다.
- 의료 진단·수술 권고는 절대 포함하지 않습니다.
- 반드시 유효한 JSON 단일 객체만 반환합니다. 마크다운 펜스나 설명 텍스트 없이.
''';

  // ══════════════════════════════════════════════════════════════
  //  자세분석 (Posture) 해석 요청
  // ══════════════════════════════════════════════════════════════

  /// [analysisType] 'posture' 화면의 AI 해석 요청.
  ///
  /// [angles]        AngleCalculator 가 계산한 각도 맵.
  /// [findings]      DiagnosisService.diagnose() 결과 (비정상 소견만 권장).
  /// [viewKey]       현재 뷰 키 ('front', 'rightSide', 'back' 등).
  /// [patientAge]    환자 연령 (연령 맞춤 해석용).
  /// [patientGender] '남성' | '여성' | '미입력'
  Future<StaticInterpretationResult> interpretPosture({
    required Map<String, double?> angles,
    required List<AnalysisResult> findings,
    required String viewKey,
    int patientAge = 0,
    String patientGender = '미입력',
  }) async {
    final userPrompt = _buildPosturePrompt(
      angles: angles,
      findings: findings,
      viewKey: viewKey,
      patientAge: patientAge,
      patientGender: patientGender,
    );
    return _requestInterpretation(userPrompt, 'posture/$viewKey');
  }

  // ══════════════════════════════════════════════════════════════
  //  오버헤드스쿼트 (OHSA) 해석 요청
  // ══════════════════════════════════════════════════════════════

  /// [analysisType] 'overheadSquat' 화면의 AI 해석 요청.
  ///
  /// [angles]        AngleCalculator 가 계산한 OHSA 각도 맵.
  /// [sqResults]     DiagnosisService.diagnoseOverheadSquat() 결과.
  /// [viewKey]       현재 뷰 키 ('front', 'rightSide' 등).
  Future<StaticInterpretationResult> interpretOverheadSquat({
    required Map<String, double?> angles,
    required List<SquatAnalysisResult> sqResults,
    required String viewKey,
    int patientAge = 0,
    String patientGender = '미입력',
  }) async {
    final userPrompt = _buildOhsaPrompt(
      angles: angles,
      sqResults: sqResults,
      viewKey: viewKey,
      patientAge: patientAge,
      patientGender: patientGender,
    );
    return _requestInterpretation(userPrompt, 'overheadSquat/$viewKey');
  }

  // ══════════════════════════════════════════════════════════════
  //  프롬프트 빌더 — 자세분석
  // ══════════════════════════════════════════════════════════════

  String _buildPosturePrompt({
    required Map<String, double?> angles,
    required List<AnalysisResult> findings,
    required String viewKey,
    required int patientAge,
    required String patientGender,
  }) {
    final buf = StringBuffer();

    buf.writeln('## 자세분석 소견 요약 (Algorithm 계산)');
    buf.writeln('분석 유형: 자세분석 (Posture Assessment)');
    buf.writeln('뷰: $viewKey');
    if (patientAge > 0) buf.writeln('환자: $patientAge세 / $patientGender');
    buf.writeln();

    // 핵심 각도만 — 존재하는 것만 포함
    buf.writeln('### 측정 각도 (핵심 지표)');
    _writeAngle(buf, angles, 'CVA', '경추 전방경사', '정상 ≥50°');
    _writeAngle(buf, angles, 'Custom_CVA', '경추 전방경사(커스텀)', '정상 ≥53°');
    _writeAngle(buf, angles, 'CLA', '경추 전방각', '정상 ≥30°');
    _writeAngle(buf, angles, 'Custom_CLA', '경추 전방각(커스텀)', '정상 ≥35°');
    _writeAngle(buf, angles, 'TKA', '흉추 후만각', '정상 170-180°');
    _writeAngle(buf, angles, 'Custom_TKA', '흉추 후만각(커스텀)', '정상 140-165°');
    _writeAngle(buf, angles, 'LLA', '요추 전만각', '정상 175-180°');
    _writeAngle(buf, angles, 'Custom_LLA', '요추 전만각(커스텀)', '정상 140-170°');
    _writeAngle(buf, angles, 'PTA', '골반 경사각', '정상 -5~10°');
    _writeAngle(buf, angles, 'PelvicTilt', '골반 경사(커스텀)', '정상 5-12°');
    _writeAngle(buf, angles, 'SSA', '어깨 수평', '정상 ~0°');
    _writeAngle(buf, angles, 'HHA', '골반 수평', '정상 ~0°');
    _writeAngle(buf, angles, 'KVA_LEFT', '좌측 무릎 정렬', '정상 175-185°');
    _writeAngle(buf, angles, 'KVA_RIGHT', '우측 무릎 정렬', '정상 175-185°');
    buf.writeln();

    // 비정상 소견만 (Algorithm 결과)
    final abnormal = findings.where((r) => !r.diseaseName.contains('정상')).toList();
    if (abnormal.isNotEmpty) {
      buf.writeln('### 소견 목록 (Algorithm 임계값 기반)');
      for (final r in abnormal) {
        buf.writeln('- ${r.diseaseName}'
            '${r.calculatedAngle != 0 ? " (${r.calculatedAngle.toStringAsFixed(1)}°)" : ""}');
      }
    } else {
      buf.writeln('### 소견: 이상 없음 (모든 각도 정상 범위)');
    }

    buf.writeln();
    buf.writeln(_interpretationSchema('자세분석'));
    return buf.toString();
  }

  // ══════════════════════════════════════════════════════════════
  //  프롬프트 빌더 — 오버헤드스쿼트
  // ══════════════════════════════════════════════════════════════

  String _buildOhsaPrompt({
    required Map<String, double?> angles,
    required List<SquatAnalysisResult> sqResults,
    required String viewKey,
    required int patientAge,
    required String patientGender,
  }) {
    final buf = StringBuffer();

    buf.writeln('## 오버헤드 스쿼트 분석 소견 (OHSA, Algorithm 계산)');
    buf.writeln('뷰: $viewKey');
    if (patientAge > 0) buf.writeln('환자: $patientAge세 / $patientGender');
    buf.writeln();

    buf.writeln('### 측정 각도');
    _writeAngle(buf, angles, 'FPPA_RIGHT', '우측 FPPA (무릎 정렬)', '기준 <10°=정상');
    _writeAngle(buf, angles, 'FPPA_LEFT', '좌측 FPPA (무릎 정렬)', '기준 <10°=정상');
    _writeAngle(buf, angles, 'FA_RIGHT', '우측 발 외회전', '기준 <20°=정상');
    _writeAngle(buf, angles, 'FA_LEFT', '좌측 발 외회전', '기준 <20°=정상');
    _writeAngle(buf, angles, 'Dorsiflexion_RIGHT', '우측 발목 배측굴곡', '기준 ≥15°=정상');
    _writeAngle(buf, angles, 'Dorsiflexion_LEFT', '좌측 발목 배측굴곡', '기준 ≥15°=정상');
    _writeAngle(buf, angles, 'TorsoTibiaDiff', '몸통-정강이 각도 차', '기준 <15°=정상');
    _writeAngle(buf, angles, 'ShoulderFlexion', '어깨 굴곡', '기준 ≥160°=정상');
    _writeAngle(buf, angles, 'HHA', '골반 수평 비대칭', '기준 <5°=정상');
    _writeAngle(buf, angles, 'LLA', '요추 전만각', '정상 175-180°');
    buf.writeln();

    if (sqResults.isNotEmpty) {
      buf.writeln('### OHSA 보상 패턴 목록 (Algorithm 감지)');
      for (final r in sqResults) {
        final val = r.value != null ? ' (${r.value!.toStringAsFixed(1)})' : '';
        final side = r.side != null ? ' [${r.side}]' : '';
        buf.writeln('- ${r.compensation}$val$side');
        if (r.overactiveMuscles.isNotEmpty) {
          buf.writeln('  과활성: ${r.overactiveMuscles.take(3).join(", ")}');
        }
        if (r.underactiveMuscles.isNotEmpty) {
          buf.writeln('  저활성: ${r.underactiveMuscles.take(3).join(", ")}');
        }
      }
    } else {
      buf.writeln('### OHSA 보상 패턴: 없음 (정상 범위)');
    }

    buf.writeln();
    buf.writeln(_interpretationSchema('오버헤드 스쿼트'));
    return buf.toString();
  }

  // ══════════════════════════════════════════════════════════════
  //  공통 JSON 스키마 명세
  // ══════════════════════════════════════════════════════════════

  String _interpretationSchema(String analysisName) => '''
---
위 $analysisName 소견을 바탕으로 다음 JSON을 반환하세요.
**반드시 유효한 JSON 단일 객체만** 반환. 마크다운 펜스·설명 텍스트 없이.

재활 우선순위(rehab_priorities)는 **정확히 5개** 항목으로 구성하세요:
  1) 가장 우선되는 개별 기능 회복 (예: 경추 심부근 활성화, 고관절 가동성 등)
  2) 두 번째 우선 (예: 단축근 이완·스트레칭)
  3) 세 번째 우선 (예: 약화근 강화)
  4) **통합운동을 위한 재활** (multi-joint/기능적 패턴 통합 운동)
  5) **중심안정화 운동재활** (core·lumbopelvic stability)

rehab_youtube_links 는 위 5개 각 항목에 대응되는 YouTube 교육 영상 검색 URL 5개.
환각 방지를 위해 반드시 아래 형식(YouTube 검색 URL)만 사용:
  "https://www.youtube.com/results?search_query=<항목+핵심+키워드>"
(예: "https://www.youtube.com/results?search_query=deep+neck+flexor+activation+rehab")

{
  "pattern_classification": "패턴명 (예: Upper Cross Syndrome / Normal)",
  "summary_ko": "한국어 임상 요약 2~3문장",
  "summary_en": "English clinical summary 2-3 sentences",
  "key_findings": ["핵심 소견 1", "핵심 소견 2", "핵심 소견 3"],
  "rehab_priorities": [
    "재활 우선순위 1",
    "재활 우선순위 2",
    "재활 우선순위 3",
    "통합운동: ...",
    "중심안정화: ..."
  ],
  "rehab_youtube_links": [
    "https://www.youtube.com/results?search_query=...",
    "https://www.youtube.com/results?search_query=...",
    "https://www.youtube.com/results?search_query=...",
    "https://www.youtube.com/results?search_query=...",
    "https://www.youtube.com/results?search_query=..."
  ],
  "reassessment_note": "재평가 권장 시기 또는 조건"
}''';

  // ══════════════════════════════════════════════════════════════
  //  공통 Claude 호출 + 파싱
  // ══════════════════════════════════════════════════════════════

  Future<StaticInterpretationResult> _requestInterpretation(
    String userPrompt,
    String context,
  ) async {
    final response = await _claude.sendInterpretationRequest(
      systemPrompt: _systemPrompt,
      userPrompt: userPrompt,
    );

    debugPrint('[StaticInterpretationService] $context'
        ' | tokens: in=${response.inputTokens} out=${response.outputTokens}');

    if (response.parsedJson == null) {
      debugPrint('[StaticInterpretationService] Parse failed:\n${response.text}');
      final truncated = response.stopReason.toUpperCase().contains('MAX_TOKENS') ||
          response.stopReason.toUpperCase() == 'LENGTH';
      final hint = truncated
          ? 'AI 응답이 출력 한도에 도달해 잘렸습니다. 모델의 maxTokens를 늘려주세요.'
          : 'AI 응답을 파싱할 수 없습니다. 재시도해주세요.';
      throw StateError('$hint\n(stop=${response.stopReason})\n'
          '${response.text.substring(0, response.text.length.clamp(0, 300))}');
    }

    return StaticInterpretationResult.fromJson(response.parsedJson!);
  }

  // ══════════════════════════════════════════════════════════════
  //  헬퍼
  // ══════════════════════════════════════════════════════════════

  void _writeAngle(
    StringBuffer buf,
    Map<String, double?> angles,
    String key,
    String label,
    String normal,
  ) {
    final v = angles[key];
    if (v == null) return;
    buf.writeln('- $label ($key): ${v.toStringAsFixed(1)}°  [$normal]');
  }

  void dispose() => _claude.dispose();
}
