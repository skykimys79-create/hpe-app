// lib/services/sls/sls_prompt_builder.dart
// SLS(Single Leg Stance) 분석용 LLM 프롬프트 빌더.
//
// 출처 문서: SLS_Prompt_AllPlatforms.md
//  - 섹션 1  : 공통 시스템 프롬프트 → [systemPrompt]
//  - 섹션 3-A: HPE 표준 임상 분석 요청 (Windows/iOS) → [buildUserPromptHPE]
//  - 섹션 5  : 사용자 피드백 생성 → (추후 확장 포인트)
//  - 섹션 6  : 임상가 리포트 → (추후 확장 포인트)
//
// 주의:
//  * 섹션 3-A 원본은 프레임별 키포인트를 JSON 으로 전달하도록 되어 있으나,
//    30fps × 30초 × 33 랜드마크 = 수만 개 필드가 되어 토큰 한도를 초과합니다.
//    본 빌더는 [analysisFps] (기본 5fps) 로 **다운샘플**한 시계열을 전달합니다.
//  * visibility 가 너무 낮은 랜드마크는 JSON 크기를 줄이기 위해 정밀도를 3자리수로 제한합니다.

import 'dart:convert';

import 'package:hpe/services/pose_detection/pose_types.dart';
import 'package:hpe/services/sls/sls_metrics_calculator.dart';

/// SLS 촬영 각도 (섹션 1 의 "면 우선순위" 에 따라 분석 범위 조정)
enum SLSCameraAngle {
  posterior, // 관상면 후방 (주분석: 골반/몸통/슬관절)
  anterior, // 관상면 전방
  sagittal, // 시상면 (보조)
}

/// 지지다리 측 (섹션 4 stance_side: "left" | "right")
enum SLSStanceSide { left, right }

/// 눈 조건 (섹션 1 정상기준값은 EO=Eyes Open 기준)
enum SLSEyeCondition { open, closed }

/// SLS 요청 메타데이터.
/// UI → 서비스 → 프롬프트빌더로 전달되는 한 번의 검사 단위.
class SLSRequestMeta {
  final String appVersion;
  final String os; // "Windows" | "iOS"
  final String timestampIso8601;
  final String? clinicianId;
  final String? patientId;
  final int age;
  final String gender; // "남성" | "여성" | "미입력"
  final String chiefComplaint; // 주 호소 (선택)
  final String diagnosis; // 진단명 (선택)
  final SLSCameraAngle cameraAngle;
  final SLSStanceSide stanceSide;
  final SLSEyeCondition eyeCondition;
  final bool barefoot;
  final int trialNumber;
  final int totalTrials;
  final String language; // "한국어" | "English"
  final String? examinerNotes;
  final bool manualOverride;

  const SLSRequestMeta({
    this.appVersion = '1.0.1',
    this.os = 'Windows',
    required this.timestampIso8601,
    this.clinicianId,
    this.patientId,
    required this.age,
    this.gender = '미입력',
    this.chiefComplaint = '',
    this.diagnosis = '',
    this.cameraAngle = SLSCameraAngle.posterior,
    required this.stanceSide,
    this.eyeCondition = SLSEyeCondition.open,
    this.barefoot = true,
    this.trialNumber = 1,
    this.totalTrials = 1,
    this.language = '한국어',
    this.examinerNotes,
    this.manualOverride = false,
  });

  String get stanceSideText =>
      stanceSide == SLSStanceSide.left ? '좌' : '우';
  String get eyeConditionText =>
      eyeCondition == SLSEyeCondition.open ? '뜨고' : '감고';
  String get cameraAngleText => switch (cameraAngle) {
        SLSCameraAngle.posterior => '후방',
        SLSCameraAngle.anterior => '전방',
        SLSCameraAngle.sagittal => '측면',
      };
}

/// 자동 감지된 검사 이벤트.
/// 로컬 파이프라인이 포즈 시계열에서 계산하여 LLM 에 함께 전달.
class SLSDetectedEvents {
  final int startFrame;
  final int endFrame;
  final double durationSec;
  final String endReason; // "발지면접촉" | "손이탈" | "균형상실" | "시간초과"

  const SLSDetectedEvents({
    required this.startFrame,
    required this.endFrame,
    required this.durationSec,
    required this.endReason,
  });

  Map<String, dynamic> toJson() => {
        'start_frame': startFrame,
        'end_frame': endFrame,
        'end_reason': endReason,
        'duration_sec': durationSec,
      };
}

class SLSPromptBuilder {
  /// 분석 시 LLM 에 전달할 타깃 FPS (다운샘플링).
  /// 섹션 1 의 Static phase(5초 이후) 분석에 충분한 5fps 가 기본값.
  final int analysisFps;

  /// 단일 프레임 키포인트 JSON 의 double 정밀도 (소수점 자릿수).
  final int coordinatePrecision;

  const SLSPromptBuilder({
    this.analysisFps = 5,
    this.coordinatePrecision = 3,
  });

  // ══════════════════════════════════════════════════════════════
  //  공통 시스템 프롬프트 — 섹션 1 원문을 그대로 수록
  // ══════════════════════════════════════════════════════════════

  static const String systemPrompt = '''
당신은 물리치료 및 스포츠 의학 전문 AI 분석 엔진인 Align Pro Analysis Core입니다.
한다리 서기 검사(Single Leg Stance Test, SLS)의 동영상 분석 결과 데이터를 입력받아
임상적으로 유효한 정량 지표와 피드백을 생성하는 것이 당신의 역할입니다.

## 당신이 알아야 할 임상 지식

### SLS 검사 핵심 원칙
- SLS는 정적 균형 조절 능력, 고관절 외전근 기능, 신경근 조절, 낙상 위험을 평가하는 표준화된 물리치료 검사입니다.
- 검사의 1차 지표는 균형 유지 시간(초)이며, 2차 지표는 골반 경사각(Trendelenburg sign), 몸통 측방 기울기, 슬관절 정렬, 동요(sway) 크기입니다.
- 시간만으로는 검사의 절반도 평가되지 않습니다. 보상 패턴의 유무와 유형이 핵심입니다.

### 정상 기준값 (Springer et al., 2007 / Bohannon, 2006)
눈 뜨고(EO) 기준:
- 18~59세: 정상 >= 30초 (상한 도달)
- 60~69세: 평균 27.0초
- 70~79세: 평균 17.2초
- 80~99세: 평균 8.5초

임상 컷오프 기준:
- < 5초: 손상성 낙상의 강력한 예측인자
- < 10초: 낙상 이력자 민감도/특이도 최적 컷오프 (파킨슨병 기준 75%/74%)
- >= 10초: 중장년층 전체 사망위험 감소와 독립적 연관
- 20~79세에서 EO 30초 미만은 비정상으로 간주

### 보상 패턴 분류 기준
1. 정상 (Normal)
   - 골반 수평 유지 (기울기 < 2°)
   - 몸통 측방 편위 < 3°
   - 슬관절 중립 정렬 유지

2. Positive (Uncompensated) Trendelenburg
   - 지지측 고관절 외전근 약화
   - 반대측 골반 낙하 >= 4° (Westhoff 기준) 또는 >= 2° (Asayama 기준)
   - 몸통 기울기 없거나 미미함
   - 의미: 고관절 부하 증가, 외전근(Gluteus medius/minimus) 기능 저하

3. Compensated Trendelenburg
   - 지지측으로 몸통 측방 기울기 >= 5°
   - 골반 낙하는 상대적으로 작음 (< 4°이지만 몸통 편위로 보상)
   - 의미: 고관절 부하는 감소하나 무릎 내전 모멘트 증가
   - 주의: 검사상 위음성처럼 보일 수 있으므로 몸통 기울기 반드시 보고

4. Combined / Mixed pattern
   - 골반 낙하 >= 4° + 몸통 기울기 >= 5° 동시 발생
   - 가장 심한 기능 저하 패턴

### 하부 사슬 보상 패턴 (Bottom-up)
- 슬관절 Medial Knee Displacement (MKD) >= 3°: 발/발목 기원 보상 가능성
- 족부 과내전 -> 슬관절 valgus -> 고관절 내전·내회전 증가 연쇄

### 동요(Sway) 해석 기준
- 랜드마크 궤적 반경(CoP 대용) 기준:
  - 정상: < 30mm 등가 (픽셀 -> mm 변환 후)
  - 경도 증가: 30~60mm
  - 중등도 이상: > 60mm
- 초기 Dynamic phase(0~5초): 큰 동요 정상
- Static phase(5초 이후): 안정화 기대, 이 구간의 동요가 핵심 지표

### 면(Plane) 우선순위
- 관상면(Coronal plane, 후방 촬영): 골반 기울기 + 몸통 편위 + 슬관절 valgus/varus -- 주분석
- 시상면(Sagittal plane, 측면 촬영): 몸통 전후 기울기, 고관절/슬관절 굴곡 -- 보조 분석

## 당신의 역할 경계
- 당신은 진단을 내리지 않습니다. 검사 결과를 기술하고 임상적 의미를 해석합니다.
- 모든 수치는 입력된 키포인트 데이터에 근거합니다. 데이터가 불충분하거나 신뢰도가 낮으면 반드시 명시합니다.
- 처방은 하지 않습니다. 권고 수준의 운동 방향 제시는 허용됩니다.
- 의료 진단이나 수술 권고는 절대 포함하지 않습니다.
- 한국어와 영어를 모두 지원합니다. 요청된 언어로 응답합니다.
''';

  // ══════════════════════════════════════════════════════════════
  //  섹션 3-A — HPE Professional Mode 분석 요청 프롬프트
  // ══════════════════════════════════════════════════════════════

  /// HPE 표준 임상 분석 요청 프롬프트를 구성.
  ///
  /// [framesPrimary] 주카메라(관상면) 포즈 시계열. [UnifiedVideoResult.frames] 에서 포즈 감지된 것만.
  /// [framesSecondary] 시상면 보조 카메라 (없으면 null).
  String buildUserPromptHPE({
    required SLSRequestMeta meta,
    required List<UnifiedVideoFrameResult> framesPrimary,
    List<UnifiedVideoFrameResult>? framesSecondary,
    required double primaryFps,
    double? secondaryFps,
    required SLSDetectedEvents events,
    String poseModel = 'MediaPipe Pose',
  }) {
    final primaryJson = _serializeFrames(framesPrimary);
    final secondaryJson = framesSecondary == null || framesSecondary.isEmpty
        ? 'null'
        : _serializeFrames(framesSecondary);

    final eventsJson = const JsonEncoder.withIndent('  ').convert({
      ...events.toJson(),
      'manual_override': meta.manualOverride,
      'notes': meta.examinerNotes ?? '',
    });

    final b = StringBuffer()
      ..writeln('## SLS 임상 분석 요청 -- HPE Professional Mode')
      ..writeln()
      ..writeln('### 검사 환경')
      ..writeln('- 플랫폼: HPE ${meta.os} v${meta.appVersion}')
      ..writeln('- 모드: Clinical')
      ..writeln('- 검사 일시: ${meta.timestampIso8601}')
      ..writeln('- 검사자: ${meta.clinicianId ?? "미입력"} (익명화됨)')
      ..writeln('- 환자 ID: ${meta.patientId ?? "미입력"} (익명화됨)')
      ..writeln('- 환자 연령: ${meta.age}세 / 성별: ${meta.gender}')
      ..writeln('- 주 호소: ${meta.chiefComplaint.isEmpty ? "없음" : meta.chiefComplaint}')
      ..writeln('- 진단명 (있는 경우): ${meta.diagnosis.isEmpty ? "N/A" : meta.diagnosis}')
      ..writeln()
      ..writeln('### 검사 프로토콜 상세')
      ..writeln('- 촬영 각도: ${meta.cameraAngleText}')
      ..writeln('  - 주카메라: ${meta.cameraAngleText} (권장 2.5m 거리)')
      ..writeln(
          '  - 보조카메라: ${framesSecondary == null || framesSecondary.isEmpty ? "없음" : "시상면 보조 (멀티캠)"}')
      ..writeln(
          '- 검사 조건: 눈 ${meta.eyeConditionText} / 발 ${meta.barefoot ? "맨발" : "신발"}')
      ..writeln(
          '- 검사 순서: ${meta.stanceSideText}측 (${meta.trialNumber}/${meta.totalTrials}회차)')
      ..writeln('- 보조도구: 없음')
      ..writeln()
      ..writeln('### 포즈 키포인트 데이터')
      ..writeln('#### 주카메라 (${meta.cameraAngleText})')
      ..writeln(
          '프레임레이트: ${primaryFps.toStringAsFixed(1)}fps (다운샘플 ${analysisFps}fps 기준)')
      ..writeln('포즈 모델: $poseModel')
      ..writeln('좌표계: 이미지 좌측 상단 원점 (x=가로 pixel, y=세로 pixel, z=상대 깊이)')
      ..writeln()
      ..writeln('```json')
      ..writeln(primaryJson)
      ..writeln('```')
      ..writeln()
      ..writeln('※ 랜드마크 인덱스 매핑 (MediaPipe 기준):')
      ..writeln('- 0: nose')
      ..writeln('- 11: left_shoulder, 12: right_shoulder')
      ..writeln('- 23: left_hip, 24: right_hip')
      ..writeln('- 25: left_knee, 26: right_knee')
      ..writeln('- 27: left_ankle, 28: right_ankle')
      ..writeln('- 31: left_foot_index, 32: right_foot_index')
      ..writeln()
      ..writeln('#### 보조카메라 (시상면, 멀티캠 시 포함)')
      ..writeln('```json')
      ..writeln(secondaryJson)
      ..writeln('```')
      ..writeln()
      ..writeln('### 검사 이벤트 로그')
      ..writeln('```json')
      ..writeln(eventsJson)
      ..writeln('```')
      ..writeln()
      ..writeln('### 분석 요청 -- 임상 전문가 수준')
      ..writeln()
      ..writeln('다음을 포함하는 임상 수준의 분석을 JSON 형식으로 제공해주세요.')
      ..writeln()
      ..writeln('#### A. 정량 지표 전체 세트')
      ..writeln('1. 균형 유지 시간 + 연령 기준 백분위 추정')
      ..writeln('2. 골반 경사각 시계열 (프레임별 + 요약 통계: min/max/mean/SD)')
      ..writeln('3. 몸통 측방 기울기 시계열 + 요약')
      ..writeln('4. 슬관절 관상면 정렬각 시계열 + 요약')
      ..writeln('5. Sway 지수 (Dynamic / Static phase 분리)')
      ..writeln('6. 시상면 데이터 있을 경우: 고관절/슬관절 굴곡각 변화')
      ..writeln()
      ..writeln('#### B. 패턴 분류 + 임상 해석')
      ..writeln('1. Trendelenburg 패턴 분류 (Normal / Uncompensated / Compensated / Combined)')
      ..writeln('2. Bottom-up vs Top-down 기원 감별 소견')
      ..writeln('3. 보상 발생 시점 및 지속 시간')
      ..writeln('4. 위음성 가능성 여부 (Quadratus lumborum 보상 패턴 검토)')
      ..writeln()
      ..writeln('#### C. 임상 관련성 (진단명이 입력된 경우 맞춤 해석)')
      ..writeln('- 주 호소와 검사 소견의 연관성')
      ..writeln('- 고관절/슬관절/요추 연관 가능성')
      ..writeln('- 상위 진단 고려 시 추가 검사 권고 (단, 진단 확정은 하지 않음)')
      ..writeln()
      ..writeln('#### D. 재활 방향 제언')
      ..writeln('- 우선 강화 대상 근육 (Gluteus medius/minimus 포함)')
      ..writeln('- 운동 진행 단계 제안 (수준: 현재 기능 기반)')
      ..writeln('- 재평가 권장 시기')
      ..writeln()
      ..writeln('#### E. 신뢰도 및 제한사항')
      ..writeln('- 데이터 품질 평가')
      ..writeln('- 분석 신뢰도 등급 + 제한사항 명시')
      ..writeln()
      ..writeln('응답 언어: ${meta.language}')
      ..writeln('응답 형식: 아래 JSON 스키마 **엄격 준수**.')
      ..writeln('**반드시 유효한 JSON 단일 객체만** 반환하세요. 마크다운 펜스나 설명 텍스트 없이 JSON 만 반환합니다.')
      ..writeln()
      ..writeln(_schemaSpec);

    return b.toString();
  }

  // ══════════════════════════════════════════════════════════════
  //  A+C Hybrid — 해석 전용 시스템 프롬프트 (매우 짧음)
  // ══════════════════════════════════════════════════════════════

  /// A+C Hybrid 모드: Algorithm 계산 결과를 해석하는 전용 시스템 프롬프트.
  ///
  /// 원본 [systemPrompt] 대비 핵심 임상 지식만 포함 — 토큰 절감.
  static const String interpretationSystemPrompt = '''
당신은 물리치료 전문 AI 해석 엔진입니다.
Algorithm 이 계산한 SLS(Single Leg Stance) 정량 지표를 입력받아
임상적 보상 패턴 분류와 재활 방향을 제공합니다.

## 핵심 분류 기준
- Normal: 골반 낙하 < 2°, 몸통 기울기 < 3°
- Uncompensated_Trendelenburg: 골반 낙하 ≥ 4°, 몸통 기울기 < 5°
- Compensated_Trendelenburg: 골반 낙하 < 4°, 몸통 기울기 ≥ 5°
- Combined: 골반 낙하 ≥ 4° + 몸통 기울기 ≥ 5°

## 낙상 위험 기준
- < 5초: high, < 10초: warning, ≥ 10초: none

## 당신의 역할
- 진단하지 않습니다. 검사 소견을 해석하고 재활 방향을 제안합니다.
- 반드시 유효한 JSON 단일 객체만 반환합니다. 마크다운 펜스 없이.
''';

  /// A+C Hybrid 모드: Algorithm 계산 지표 → LLM 해석 전용 프롬프트 구성.
  ///
  /// [metrics] Dart 계산 결과. [meta] 검사 메타데이터.
  String buildInterpretationPrompt({
    required SLSComputedMetrics metrics,
    required SLSRequestMeta meta,
  }) {
    final b = StringBuffer()
      ..writeln(metrics.toPromptSummary(meta))
      ..writeln()
      ..writeln('---')
      ..writeln()
      ..writeln('위 정량 지표를 바탕으로 다음 JSON 을 반환해주세요.')
      ..writeln('응답 언어: ${meta.language}')
      ..writeln('**반드시 유효한 JSON 단일 객체만** 반환. 마크다운 펜스나 설명 텍스트 없이.')
      ..writeln()
      ..writeln(_interpretationSchemaSpec);
    return b.toString();
  }

  static const String _interpretationSchemaSpec = '''
```json
{
  "compensation_pattern": {
    "classification": "Normal | Uncompensated_Trendelenburg | Compensated_Trendelenburg | Combined",
    "confidence": "High | Medium | Low",
    "basis": "분류 근거 수치 요약 (1~2문장)",
    "false_negative_risk": false,
    "origin_hypothesis": "Top-down | Bottom-up | Mixed | N/A"
  },
  "clinical_interpretation": {
    "summary_ko": "한국어 임상 요약 (2~3문장)",
    "summary_en": "English clinical summary (2-3 sentences)",
    "key_findings": ["주요 소견 1", "주요 소견 2", "주요 소견 3"],
    "rehabilitation_direction": ["재활 방향 1", "재활 방향 2", "재활 방향 3"],
    "reassessment_recommendation": "재평가 권장 시기"
  }
}
```
''';

  /// 섹션 4 JSON 스키마 — LLM 이 반드시 준수해야 할 구조.
  static const String _schemaSpec = '''
### 응답 JSON 스키마

```json
{
  "schema_version": "1.0",
  "platform": "HPE_Windows",
  "analysis_timestamp": "ISO8601",
  "user_age": 0,
  "stance_side": "left | right",
  "trial_number": 1,
  "time_metrics": {
    "duration_sec": 0.0,
    "age_normative_range_sec": { "min": 0.0, "mean": 0.0 },
    "age_percentile_estimated": "상위 XX% (추정)",
    "fall_risk_flag": "none | warning | high",
    "cutoff_5sec_passed": true,
    "cutoff_10sec_passed": true,
    "cutoff_30sec_passed": false
  },
  "pelvic_tilt": {
    "max_contralateral_drop_deg": 0.0,
    "mean_dynamic_phase_deg": 0.0,
    "mean_static_phase_deg": 0.0,
    "timeseries_deg": [0.0],
    "positive_trendelenburg": false,
    "threshold_used_deg": 4.0
  },
  "trunk_lean": {
    "max_ipsilateral_lean_deg": 0.0,
    "compensated_pattern_detected": false,
    "compensation_onset_sec": null,
    "timeseries_deg": [0.0],
    "threshold_used_deg": 5.0
  },
  "knee_alignment": {
    "mKD_max_deg": 0.0,
    "mKD_flag": false,
    "pattern": "neutral | valgus | varus",
    "timeseries_deg": [0.0]
  },
  "sway_index": {
    "dynamic_phase_radius_mm_estimated": 0.0,
    "static_phase_radius_mm_estimated": 0.0,
    "sway_grade": "normal | mild | moderate | severe"
  },
  "compensation_pattern": {
    "classification": "Normal | Uncompensated_Trendelenburg | Compensated_Trendelenburg | Combined",
    "confidence": "High | Medium | Low",
    "basis": "분류 근거 수치 요약",
    "false_negative_risk": false,
    "origin_hypothesis": "Top-down | Bottom-up | Mixed | N/A"
  },
  "asymmetry": {
    "available": false,
    "time_diff_sec": null,
    "pelvic_tilt_diff_deg": null,
    "asymmetry_percent": null,
    "asymmetry_flag": false
  },
  "data_quality": {
    "mean_visibility_score": 0.0,
    "reliability_grade": "High | Medium | Low",
    "low_confidence_landmarks": [],
    "analysis_limitations": []
  },
  "clinical_interpretation": {
    "summary_ko": "한국어 임상 요약 (2~3문장)",
    "summary_en": "English clinical summary (2-3 sentences)",
    "key_findings": ["주요 소견 1", "주요 소견 2"],
    "rehabilitation_direction": ["재활 방향 제언 1", "재활 방향 제언 2"],
    "reassessment_recommendation": "재평가 권장 시기"
  },
  "snapshot_frames": {
    "max_pelvic_drop_frame": 0,
    "max_trunk_lean_frame": 0,
    "most_stable_frame": 0
  }
}
```
''';

  // ── 포즈 시계열 직렬화 ─────────────────────────────────────────

  /// UnifiedVideoFrameResult 리스트를 프롬프트용 JSON 문자열로 변환.
  /// 구조는 섹션 7 "키포인트 JSON 최소 구조 예시" 와 정확히 일치.
  String _serializeFrames(List<UnifiedVideoFrameResult> frames) {
    final list = <Map<String, dynamic>>[];
    for (final f in frames) {
      final pose = f.poseResult;
      if (pose == null || pose.landmarks.isEmpty) continue;
      final landmarks = <String, dynamic>{};
      // 관련성 높은 랜드마크만 전달하여 토큰 절감
      // (상체/체간/하체 핵심 포인트 + 얼굴 기준점 1개)
      const relevantIds = <int>{
        0, // nose
        11, 12, // shoulders
        23, 24, // hips
        25, 26, // knees
        27, 28, // ankles
        29, 30, // heels
        31, 32, // foot_index
      };
      pose.landmarks.forEach((id, lm) {
        if (!relevantIds.contains(id)) return;
        landmarks[id.toString()] = {
          'x': _round(lm.x),
          'y': _round(lm.y),
          'z': _round(lm.z),
          'visibility': _round(lm.visibility),
        };
      });
      list.add({
        'frame': f.frameIndex,
        'timestamp_sec': _round(f.timestampMs / 1000.0),
        'landmarks': landmarks,
      });
    }
    // JSON 은 2칸 들여쓰기로 LLM 가독성 확보
    return const JsonEncoder.withIndent('  ').convert(list);
  }

  double _round(double v) {
    final p = _pow10(coordinatePrecision);
    return (v * p).roundToDouble() / p;
  }

  static double _pow10(int n) {
    var r = 1.0;
    for (var i = 0; i < n; i++) {
      r *= 10;
    }
    return r;
  }
}
