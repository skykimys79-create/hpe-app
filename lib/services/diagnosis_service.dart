// lib/services/diagnosis_service.dart
import 'dart:ui'; // Offset 사용
import 'package:hpe/models/analysis_result.dart';
import 'package:hpe/models/squat_analysis_result.dart';
import 'package:hpe/l10n/app_localizations.dart'; // [New Modified] Localization import

class DiagnosisService {
// =========================================================
  // [New Modified] OHSA 임상 가이드라인 기준 상수 (논문 및 NASM 근거)
  // =========================================================
  static const double THRESHOLD_FEET_TURN_OUT = 20.0;
  static const double THRESHOLD_HEEL_RISE_RATIO = 0.1;
  static const double THRESHOLD_DORSIFLEXION_MIN = 15.0; // 발목 배측굴곡 최소
  static const double THRESHOLD_FPPA_VALGUS = 10.0; // 무릎 내전(Valgus) 위험 기준
  static const double THRESHOLD_SQUAT_DEPTH_MIN = 90.0; // 최소 고관절 굴곡 깊이
  static const double THRESHOLD_TORSO_TIBIA_DIFF = 15.0; // 상체-정강이 각도 차이
  static const double THRESHOLD_SHOULDER_FLEXION_MIN = 160.0; // 어깨 굴곡 최소 기준
  static const double THRESHOLD_ASYMMETRY = 5.0; // 좌우 비대칭 위험 기준

  // 기존 허리/골반 로직 유지를 위한 기타 상수
  static const double THRESHOLD_LUMBAR_ARCH = 175.0;
  static const double THRESHOLD_LUMBAR_ROUND = 180.0;

  // Kendall Posture Logic Constants
  static const double THRESHOLD_PTA_ANTERIOR = 12.0;
  static const double THRESHOLD_PTA_POSTERIOR = 5.0;
  static const double THRESHOLD_SWAY_RATIO = 0.07;

  // [각도별 정상 범위 문자열 반환 함수]
  // 키(Key) 값이 정확해야 범위가 반환됩니다.
  static String getNormalRange(String key) {
    switch (key) {
    // 경추
      case 'CVA':
        return '50° ~';
      case 'Custom_CVA':
        return '53° ~';
      case 'CLA':
        return '30° ~';
      case 'Custom_CLA':
        return '35° ~';

    // 흉추
      case 'TKA':
        return '170° ~ 180°';
      case 'Custom_TKA':
        return '140° ~ 165°';

    // 요추
      case 'LLA':
        return '175° ~ 180°';
      case 'Custom_LLA':
        return '140° ~ 170°';

    // 골반
      case 'PTA': // Trunk Inclination
        return '-5° ~ 10°';
      case 'PelvicTilt': // Custom Pelvic Tilt
        return '5° ~ 12°';

    // 하지
      case 'KVA_LEFT':
      case 'KVA_RIGHT':
      case 'KVA':
        return '175° ~ 185°';
      case 'KAFA_LEFT':
      case 'KAFA_RIGHT':
      case 'KAFA':
        return '5° ~ 15°';
      case 'Ankle Angle':
        return '90° ~ 95°';

      default:
        return '';
    }
  }

  // SLR 분석
  // [New Modified] l10n을 사용하여 결과 메시지 반환
  static String analyzeSLR(double angle, AppLocalizations l10n) {
    if (angle < 35.0) return l10n.slrResultUnder35;
    else if (angle >= 35.0 && angle <= 70.0) return l10n.slrResult35to70;
    else return l10n.slrResultOver70;
  }

  // 통합 분석 텍스트 생성
  // [New Modified] 하드코딩된 텍스트 제거 및 l10n 적용
  static String generateDiagnosisText(String analysisTypeKey, Map<String, double?> angles, AppLocalizations l10n) {
    if (analysisTypeKey == 'posture' || analysisTypeKey == 'headneck' || analysisTypeKey == 'hipleg') {
      List<AnalysisResult> results = diagnose(angles, l10n);
      if (results.isEmpty) return l10n.diagnosisNormalMessage;

      StringBuffer buffer = StringBuffer();
      for (var result in results) {
        buffer.writeln("- ${result.diseaseName}");
        buffer.writeln("  : ${result.description}");
        buffer.writeln();
      }
      return buffer.toString();

    } else if (analysisTypeKey == 'slr') {
      StringBuffer buffer = StringBuffer();
      if (angles.containsKey('SLR_Angle_R') && angles['SLR_Angle_R'] != null) {
        double angle = angles['SLR_Angle_R']!;
        buffer.writeln("${l10n.rightLeg} ${l10n.measuredAngle}: ${angle.toStringAsFixed(1)}°");
        buffer.writeln(analyzeSLR(angle, l10n));
        buffer.writeln();
      }
      if (angles.containsKey('SLR_Angle_L') && angles['SLR_Angle_L'] != null) {
        double angle = angles['SLR_Angle_L']!;
        buffer.writeln("${l10n.leftLeg} ${l10n.measuredAngle}: ${angle.toStringAsFixed(1)}°");
        buffer.writeln(analyzeSLR(angle, l10n));
      }
      if (buffer.isEmpty) return l10n.slrNoData;
      return buffer.toString();
    }
    return l10n.diagnosisNoLogic;
  }

  // 척추측만 분석
  // [New Modified] 'Asymmetry', 'is higher' 등 하드코딩 문자열 제거
  static List<AnalysisResult> diagnoseScoliosisBending(Map<String, double?> angles, AppLocalizations l10n) {
    final List<AnalysisResult> results = [];
    void checkAsymmetry({required String angleKey, required String partName, double threshold = 1.5}) {
      if (!angles.containsKey(angleKey) || angles[angleKey] == null) return;
      final double angle = angles[angleKey]!;
      if (angle.abs() > threshold) {
        final bool isRightHigh = angle > 0;
        final String highSide = isRightHigh ? l10n.right : l10n.left;
        final String asymmetryText = l10n.asymmetry;
        final String diseaseName = '$partName $asymmetryText';
        final String higherText = l10n.isHigher;
        final String description = '$highSide $partName $higherText (${angle.abs().toStringAsFixed(1)}°)';

        results.add(AnalysisResult(
          diseaseName: diseaseName,
          recommendation: 'scoliosis_correction_ex',
          description: description,
          calculatedAngle: angle,
          angleName: angleKey,
          side: isRightHigh ? 'Right' : 'Left', // 데이터 로직용 영어 유지
          imagePath: '',
          adjustedLandmarks: {},
        ));
      }
    }
    checkAsymmetry(angleKey: 'SSA', partName: l10n.shoulderLevel);
    checkAsymmetry(angleKey: 'HHA', partName: l10n.hipLevel);
    checkAsymmetry(angleKey: 'EEA(elbow)', partName: l10n.elbowLevel);
    checkAsymmetry(angleKey: 'WWA', partName: l10n.wristLevel);
    return results;
  }

  // =========================================================
  // 일반 자세 분석 (정적/동적 각도 기반 분석)
  // [Modified] 키 값(Key)을 정확히 전달하여 정상 범위 출력 오류 수정
  // [New Modified] 질환명, 정상 상태 메시지에 l10n 적용
  // =========================================================
  static List<AnalysisResult> diagnose(
      Map<String, double?> angles,
      AppLocalizations l10n, {
        bool isCorrected = false,
        Map<int, Offset>? correctedLandmarks,
      }) {
    final List<AnalysisResult> results = [];
    final diagnosedDiseases = <String>{};

    // Kendall 체형 분류
    bool hasPelvic = angles.containsKey('PTA') || angles.containsKey('PelvicTilt');
    bool hasLumbar = angles.containsKey('LLA') || angles.containsKey('Custom_LLA');
    bool hasThoracic = angles.containsKey('TKA') || angles.containsKey('Custom_TKA');

    if (hasPelvic && hasLumbar && hasThoracic) {
      final result = _diagnoseKendallType(angles, l10n, isCorrected, correctedLandmarks);
      if (result != null) {
        results.add(result);
        diagnosedDiseases.add(result.diseaseName);
      }
    }

    // 결과 추가 헬퍼 함수
    void addResult({
      required double? angle,
      required bool Function(double) condition,
      required String diseaseName,
      required String recommendationKey,
      required String descriptionKey,
      required String angleName, // 이 값은 getNormalRange의 Key와 일치해야 함
      bool isNormal = false,
    }) {
      if (angle != null && condition(angle)) {
        if (!isNormal && diagnosedDiseases.contains(diseaseName)) return;

        // [New Modified] 정상/비정상 메시지 처리에 l10n 적용
        String descText = isNormal
            ? "${l10n.normalState} (${getNormalRange(angleName)})"
            : _getRecommendationText(descriptionKey, l10n);

        results.add(AnalysisResult(
          diseaseName: diseaseName,
          recommendation: recommendationKey,
          description: descText,
          calculatedAngle: angle,
          angleName: angleName,
          isCorrected: isCorrected,
          correctedLandmarks: correctedLandmarks,
          imagePath: '',
          adjustedLandmarks: {},
        ));
        if (!isNormal) diagnosedDiseases.add(diseaseName);
      }
    }

    // =============================================================
    // 1. 경추 (CVA - 거북목)
    // =============================================================
    // [Fix] cvaKey를 angleName으로 사용 (getNormalRange 매칭을 위해)
    String cvaKey = angles.containsKey('Custom_CVA') ? 'Custom_CVA' : 'CVA';

    if (angles.containsKey(cvaKey) && angles[cvaKey] != null) {
      double val = angles[cvaKey]!;

      // [New Modified] 하드코딩된 '거북목' 제거
      if (cvaKey == 'Custom_CVA') {
        if (val < 48.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.cfsName, recommendationKey: 'cfs_ex', descriptionKey: 'CFS', angleName: cvaKey);
        } else if (val < 53.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: "${l10n.cfsName} (${l10n.mild})", recommendationKey: 'cfs_ex', descriptionKey: 'MILD_CFS', angleName: cvaKey);
        } else {
          // 정상
          addResult(angle: val, condition: (a) => true, diseaseName: "${l10n.cfsName}: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: cvaKey, isNormal: true);
        }
      } else {
        if (val < 40) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.cfsName, recommendationKey: 'cfs_ex', descriptionKey: 'CFS', angleName: cvaKey);
        } else if (val < 50) {
          addResult(angle: val, condition: (a) => true, diseaseName: "${l10n.cfsName} (${l10n.mild})", recommendationKey: 'cfs_ex', descriptionKey: 'MILD_CFS', angleName: cvaKey);
        } else {
          // 정상
          addResult(angle: val, condition: (a) => true, diseaseName: "${l10n.cfsName}: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: cvaKey, isNormal: true);
        }
      }
    }

    // =============================================================
    // 2. 경추 (CLA - 일자목)
    // =============================================================
    // [Fix] claKey를 angleName으로 사용
    String claKey = angles.containsKey('Custom_CLA') ? 'Custom_CLA' : 'CLA';

    if (angles.containsKey(claKey) && angles[claKey] != null) {
      double val = angles[claKey]!;

      // [New Modified] 하드코딩된 '일자목' 제거
      if (claKey == 'Custom_CLA') {
        if (val < 35.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.cesName, recommendationKey: 'ces_ex', descriptionKey: 'CES', angleName: claKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "${l10n.cesName}: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: claKey, isNormal: true);
        }
      } else {
        if (val < 30) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.cesName, recommendationKey: 'ces_ex', descriptionKey: 'CES', angleName: claKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "${l10n.cesName}: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: claKey, isNormal: true);
        }
      }
    }

    // CRS (경추 회전 증후군)
    if ((angles['EEA'] ?? 0).abs() > 1.0 || (angles['AAA(auricle)'] ?? 0).abs() > 1.0) {
      addResult(
          angle: angles['EEA'] ?? angles['AAA(auricle)'],
          condition: (a) => true,
          diseaseName: l10n.crsName,
          recommendationKey: 'crs_ex',
          descriptionKey: 'CRS',
          angleName: 'EEA/AAA');
    }

    // Elbow (WESA)
    final wesaLeft = angles['WESA_LEFT'];
    final wesaRight = angles['WESA_RIGHT'];

    if (wesaLeft != null && wesaLeft < 5) {
      addResult(angle: wesaLeft, condition: (a) => true, diseaseName: '${l10n.wesaDecreaseName} - ${l10n.left}', recommendationKey: 'default_ex', descriptionKey: 'WESA_DECREASE', angleName: 'WESA_LEFT');
    }
    if (wesaRight != null && wesaRight < 5) {
      addResult(angle: wesaRight, condition: (a) => true, diseaseName: '${l10n.wesaDecreaseName} - ${l10n.right}', recommendationKey: 'default_ex', descriptionKey: 'WESA_DECREASE', angleName: 'WESA_RIGHT');
    }
    if (wesaLeft != null && wesaLeft > 15) {
      addResult(angle: wesaLeft, condition: (a) => true, diseaseName: '${l10n.wesaIncreaseName} - ${l10n.left}', recommendationKey: 'default_ex', descriptionKey: 'WESA_INCREASE', angleName: 'WESA_LEFT');
    }
    if (wesaRight != null && wesaRight > 15) {
      addResult(angle: wesaRight, condition: (a) => true, diseaseName: '${l10n.wesaIncreaseName} - ${l10n.right}', recommendationKey: 'default_ex', descriptionKey: 'WESA_INCREASE', angleName: 'WESA_RIGHT');
    }

    // =============================================================
    // 3. 흉추 (TKA - 굽은등/편평등)
    // =============================================================
    // [Fix] tkaKey를 angleName으로 사용
    String tkaKey = angles.containsKey('Custom_TKA') ? 'Custom_TKA' : 'TKA';

    if (angles.containsKey(tkaKey) && angles[tkaKey] != null) {
      double val = angles[tkaKey]!;
      // [New Modified] 하드코딩 제거 (l10n.thoracicKyphosis 등 사용 필요, 여기서는 tesName/tfsName 활용하여 구성)
      String normalTitle = l10n.tkaNormalTitle; // "흉추 후만"

      if (tkaKey == 'Custom_TKA') {
        if (val < 140.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.tfsName, recommendationKey: 'tfs_ex', descriptionKey: 'TFS', angleName: tkaKey);
        } else if (val > 165.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.tesName, recommendationKey: 'tes_ex', descriptionKey: 'TES', angleName: tkaKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "$normalTitle: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: tkaKey, isNormal: true);
        }
      } else {
        if (val < 170.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.tfsName, recommendationKey: 'tfs_ex', descriptionKey: 'TFS', angleName: tkaKey);
        } else if (val > 180.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.tesName, recommendationKey: 'tes_ex', descriptionKey: 'TES', angleName: tkaKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "$normalTitle: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: tkaKey, isNormal: true);
        }
      }
    }

    // =============================================================
    // 4. 요추 (LLA - 전만/후만)
    // =============================================================
    // [Fix] llaKey를 angleName으로 사용
    String llaKey = angles.containsKey('Custom_LLA') ? 'Custom_LLA' : 'LLA';

    if (angles.containsKey(llaKey) && angles[llaKey] != null) {
      double val = angles[llaKey]!;
      // [New Modified] 하드코딩 제거
      String normalTitle = l10n.llaNormalTitle; // "요추 전만"

      if (llaKey == 'Custom_LLA') {
        if (val < 140.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.lesName, recommendationKey: 'les_ex', descriptionKey: 'LES', angleName: llaKey);
        } else if (val > 170.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.lfsName, recommendationKey: 'lfs_ex', descriptionKey: 'LFS', angleName: llaKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "$normalTitle: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: llaKey, isNormal: true);
        }
      } else {
        if (val < 175.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.lesName, recommendationKey: 'les_ex', descriptionKey: 'LES', angleName: llaKey);
        } else if (val >= 180.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.lfsName, recommendationKey: 'lfs_ex', descriptionKey: 'LFS', angleName: llaKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "$normalTitle: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: llaKey, isNormal: true);
        }
      }
    }

    // LRS (요추 회전 증후군)
    if ((angles['SSA'] ?? 0).abs() > 5.0 && (angles['HHA'] ?? 0).abs() > 5.0) {
      addResult(
          angle: angles['SSA'] ?? angles['HHA'],
          condition: (a) => true,
          diseaseName: l10n.lrsName,
          recommendationKey: 'lrs_ex',
          descriptionKey: 'LRS',
          angleName: 'SSA/HHA');
    }

    // =============================================================
    // 5. 골반 (PTA - 전방/후방경사)
    // =============================================================
    // [Fix] ptaKey를 angleName으로 사용 (PelvicTilt 또는 PTA)
    String ptaKey = angles.containsKey('PelvicTilt') && angles['PelvicTilt'] != 0.0 ? 'PelvicTilt' : 'PTA';

    if (angles.containsKey(ptaKey) && angles[ptaKey] != null) {
      double val = angles[ptaKey]!;
      // [New Modified] 하드코딩 제거
      String normalTitle = l10n.ptaNormalTitle; // "골반 경사"

      if (ptaKey == 'PelvicTilt') { // Custom
        if (val > 12.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.patName, recommendationKey: 'pat_ex', descriptionKey: 'PAT', angleName: ptaKey);
        } else if (val < 5.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.pptName, recommendationKey: 'ppt_ex', descriptionKey: 'PPT', angleName: ptaKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "$normalTitle: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: ptaKey, isNormal: true);
        }
      } else { // PTA (Default)
        if (val > 10.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.patName, recommendationKey: 'pat_ex', descriptionKey: 'PAT', angleName: ptaKey);
        } else if (val < -5.0) {
          addResult(angle: val, condition: (a) => true, diseaseName: l10n.pptName, recommendationKey: 'ppt_ex', descriptionKey: 'PPT', angleName: ptaKey);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "$normalTitle: ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: ptaKey, isNormal: true);
        }
      }
    }

    // =============================================================
    // 6. 하지 (KVA - X다리/O다리)
    // =============================================================
    void checkLeg(String key, String side) {
      if (angles.containsKey(key) && angles[key] != null) {
        double val = angles[key]!;
        String normalTitle = l10n.kneeAlignmentTitle; // "무릎 정렬"

        if (val < 175) {
          addResult(angle: val, condition: (a) => true, diseaseName: '${l10n.kvarName} - $side', recommendationKey: 'kvar_ex', descriptionKey: 'KVAR', angleName: key);
        } else if (val > 185) {
          addResult(angle: val, condition: (a) => true, diseaseName: '${l10n.kvalName} - $side', recommendationKey: 'kval_ex', descriptionKey: 'KVAL', angleName: key);
        } else {
          addResult(angle: val, condition: (a) => true, diseaseName: "$normalTitle($side): ${l10n.normalState}", recommendationKey: '', descriptionKey: '', angleName: key, isNormal: true);
        }
      }
    }
    checkLeg('KVA_LEFT', l10n.left);
    checkLeg('KVA_RIGHT', l10n.right);

    final hhkLeft = angles['HHK_LEFT'];
    final hhkRight = angles['HHK_RIGHT'];

    if (hhkLeft != null && hhkLeft < 90) {
      addResult(angle: hhkLeft, condition: (a) => true, diseaseName: '${l10n.haddsName} - ${l10n.left}', recommendationKey: 'hadds_ex', descriptionKey: 'HADDS', angleName: 'HHK_LEFT');
    }
    if (hhkRight != null && hhkRight < 90) {
      addResult(angle: hhkRight, condition: (a) => true, diseaseName: '${l10n.haddsName} - ${l10n.right}', recommendationKey: 'hadds_ex', descriptionKey: 'HADDS', angleName: 'HHK_RIGHT');
    }
    if (hhkLeft != null && hhkLeft > 90) {
      addResult(angle: hhkLeft, condition: (a) => true, diseaseName: '${l10n.habdsName} - ${l10n.left}', recommendationKey: 'habds_ex', descriptionKey: 'HABDS', angleName: 'HHK_LEFT');
    }
    if (hhkRight != null && hhkRight > 90) {
      addResult(angle: hhkRight, condition: (a) => true, diseaseName: '${l10n.habdsName} - ${l10n.right}', recommendationKey: 'habds_ex', descriptionKey: 'HABDS', angleName: 'HHK_RIGHT');
    }

    // Foot & Ankle (족부)
    final ahaLeft = angles['AHA_LEFT'];
    final ahaRight = angles['AHA_RIGHT'];

    if ((angles['FPA_LEFT'] != null && angles['FPA_LEFT']! > 15) || (ahaLeft != null && ahaLeft == 1.0)) {
      addResult(angle: angles['FPA_LEFT'] ?? ahaLeft!, condition: (a) => true, diseaseName: '${l10n.psName} - ${l10n.left}', recommendationKey: 'ps_ex', descriptionKey: 'PS', angleName: 'FPA/AHA_LEFT');
    }
    if ((angles['FPA_RIGHT'] != null && angles['FPA_RIGHT']! > 15) || (ahaRight != null && ahaRight == 1.0)) {
      addResult(angle: angles['FPA_RIGHT'] ?? ahaRight!, condition: (a) => true, diseaseName: '${l10n.psName} - ${l10n.right}', recommendationKey: 'ps_ex', descriptionKey: 'PS', angleName: 'FPA/AHA_RIGHT');
    }

    if ((angles['FPA_LEFT'] != null && angles['FPA_LEFT']! < 5) || (ahaLeft != null && ahaLeft == -1.0)) {
      addResult(angle: angles['FPA_LEFT'] ?? ahaLeft!, condition: (a) => true, diseaseName: '${l10n.ssName} - ${l10n.left}', recommendationKey: 'ss_ex', descriptionKey: 'SS', angleName: 'FPA/AHA_LEFT');
    }
    if ((angles['FPA_RIGHT'] != null && angles['FPA_RIGHT']! < 5) || (ahaRight != null && ahaRight == -1.0)) {
      addResult(angle: angles['FPA_RIGHT'] ?? ahaRight!, condition: (a) => true, diseaseName: '${l10n.ssName} - ${l10n.right}', recommendationKey: 'ss_ex', descriptionKey: 'SS', angleName: 'FPA/AHA_RIGHT');
    }

    addResult(
        angle: angles['AnkleAngle'],
        condition: (a) => a > 95,
        diseaseName: l10n.idsName,
        recommendationKey: 'ids_ex',
        descriptionKey: 'IDS',
        angleName: 'Ankle Angle');

    // KAFA
    final kafaLeft = angles['KAFA_LEFT'];
    final kafaRight = angles['KAFA_RIGHT'];

    if (kafaLeft != null && kafaLeft < 5) {
      addResult(angle: kafaLeft, condition: (a) => true, diseaseName: '${l10n.intoeingName} - ${l10n.left}', recommendationKey: 'ss_ex', descriptionKey: 'SS', angleName: 'KAFA_LEFT');
    }
    if (kafaRight != null && kafaRight < 5) {
      addResult(angle: kafaRight, condition: (a) => true, diseaseName: '${l10n.intoeingName} - ${l10n.right}', recommendationKey: 'ss_ex', descriptionKey: 'SS', angleName: 'KAFA_RIGHT');
    }
    if (kafaLeft != null && kafaLeft > 20) {
      addResult(angle: kafaLeft, condition: (a) => true, diseaseName: '${l10n.outtoeingName} - ${l10n.left}', recommendationKey: 'ps_ex', descriptionKey: 'PS', angleName: 'KAFA_LEFT');
    }
    if (kafaRight != null && kafaRight > 20) {
      addResult(angle: kafaRight, condition: (a) => true, diseaseName: '${l10n.outtoeingName} - ${l10n.right}', recommendationKey: 'ps_ex', descriptionKey: 'PS', angleName: 'KAFA_RIGHT');
    }

    return results;
  }

  // Kendall 분류 헬퍼 함수
  static AnalysisResult? _diagnoseKendallType(
      Map<String, double?> angles,
      AppLocalizations l10n,
      bool isCorrected,
      Map<int, Offset>? correctedLandmarks,
      ) {
    final double pta = angles['PelvicTilt'] ?? angles['PTA'] ?? 0.0;
    final double lla = angles['Custom_LLA'] ?? angles['LLA'] ?? 160.0;
    final double tka = angles['Custom_TKA'] ?? angles['TKA'] ?? 150.0;
    final double swayRatio = angles['SwayRatio'] ?? 0.0;

    String? typeName;
    String? desc;
    String? recommend;

    if (swayRatio > THRESHOLD_SWAY_RATIO && pta < THRESHOLD_PTA_POSTERIOR) {
      typeName = l10n.typeSwayBack;
      desc = l10n.descSwayBack;
      recommend = 'swayback_ex';
    } else if (pta < THRESHOLD_PTA_POSTERIOR && lla > 170.0) {
      typeName = l10n.typeFlatBack;
      desc = l10n.descFlatBack;
      recommend = 'flatback_ex';
    } else if (pta > THRESHOLD_PTA_ANTERIOR && tka < 140.0) {
      typeName = l10n.typeKyphosisLordosis;
      desc = l10n.descKyphosisLordosis;
      recommend = 'kypholordosis_ex';
    } else if (pta > THRESHOLD_PTA_ANTERIOR && tka > 160.0) {
      typeName = l10n.typeMilitary;
      desc = l10n.descMilitary;
      recommend = 'military_ex';
    }

    if (typeName != null) {
      return AnalysisResult(
        diseaseName: typeName,
        recommendation: recommend ?? 'default_ex',
        description: desc ?? '',
        calculatedAngle: 0.0,
        angleName: l10n.postureTypeTitle,
        isCorrected: isCorrected,
        correctedLandmarks: correctedLandmarks,
        imagePath: '',
        adjustedLandmarks: {},
      );
    }
    return null;
  }
  // [New Modified] OHSA 임상 기준을 적용한 오버헤드 스쿼트 정밀 분석 로직
  static List<SquatAnalysisResult> diagnoseOverheadSquat(Map<String, double?> angles, AppLocalizations l10n) {
    final List<SquatAnalysisResult> results = [];

    // 0단계: 스쿼트 깊이 확인 (보조 정보 - UI 알림 및 정확도 향상용)
    final hipFlexion = angles['HipFlexionDepth'] ?? 100.0;
    if (hipFlexion < THRESHOLD_SQUAT_DEPTH_MIN) {
      // (참고) 깊이가 충분하지 않을 시 경고 처리 공간
    }

    // =========================================================
    // 1단계: 발목 (Ankle) 및 발 (Foot) - 최우선 평가
    // =========================================================
    final dorsiflexionRight = angles['Dorsiflexion_RIGHT'];
    final dorsiflexionLeft = angles['Dorsiflexion_LEFT'];
    final heelRiseRight = angles['HeelRise_RIGHT'] ?? 0;
    final heelRiseLeft = angles['HeelRise_LEFT'] ?? 0;

    if ((dorsiflexionRight != null && dorsiflexionRight < THRESHOLD_DORSIFLEXION_MIN) || heelRiseRight > THRESHOLD_HEEL_RISE_RATIO) {
      results.add(_buildSquatResult('Heels Rise Off Floor', l10n, value: dorsiflexionRight ?? heelRiseRight, side: 'Right'));
    }
    if ((dorsiflexionLeft != null && dorsiflexionLeft < THRESHOLD_DORSIFLEXION_MIN) || heelRiseLeft > THRESHOLD_HEEL_RISE_RATIO) {
      results.add(_buildSquatResult('Heels Rise Off Floor', l10n, value: dorsiflexionLeft ?? heelRiseLeft, side: 'Left'));
    }

    final faRight = angles['FA_RIGHT'] ?? 0;
    final faLeft = angles['FA_LEFT'] ?? 0;
    if (faRight > THRESHOLD_FEET_TURN_OUT) results.add(_buildSquatResult('Feet Turn Out', l10n, value: faRight, side: 'Right'));
    if (faLeft > THRESHOLD_FEET_TURN_OUT) results.add(_buildSquatResult('Feet Turn Out', l10n, value: faLeft, side: 'Left'));

    final ahaRight = angles['AHA_RIGHT'];
    final ahaLeft = angles['AHA_LEFT'];
    if (ahaRight == 1.0) results.add(_buildSquatResult('Feet Flatten', l10n, value: ahaRight, side: 'Right'));
    if (ahaLeft == 1.0) results.add(_buildSquatResult('Feet Flatten', l10n, value: ahaLeft, side: 'Left'));

    // =========================================================
    // 2단계: 무릎 (Knee) - FPPA 각도 기반 판단
    // =========================================================
    final fppaRight = angles['FPPA_RIGHT'];
    final fppaLeft = angles['FPPA_LEFT'];

    if (fppaRight != null && fppaRight >= THRESHOLD_FPPA_VALGUS) {
      results.add(_buildSquatResult('Knees Move Inward', l10n, value: fppaRight, side: 'Right'));
    } else if (fppaRight != null && fppaRight <= -THRESHOLD_FPPA_VALGUS) {
      results.add(_buildSquatResult('Knees Move Outward', l10n, value: fppaRight, side: 'Right'));
    }

    if (fppaLeft != null && fppaLeft >= THRESHOLD_FPPA_VALGUS) {
      results.add(_buildSquatResult('Knees Move Inward', l10n, value: fppaLeft, side: 'Left'));
    } else if (fppaLeft != null && fppaLeft <= -THRESHOLD_FPPA_VALGUS) {
      results.add(_buildSquatResult('Knees Move Outward', l10n, value: fppaLeft, side: 'Left'));
    }

    // =========================================================
    // 3단계: LPHC (골반/허리) 및 상체 (Torso)
    // =========================================================
    // 단순 고관절 각도가 아닌 정강이와 몸통의 평행도 차이 계산
    final torsoTibiaDiff = angles['TorsoTibiaDiff'] ?? 0.0;
    if (torsoTibiaDiff >= THRESHOLD_TORSO_TIBIA_DIFF) {
      results.add(_buildSquatResult('Excessive Forward Lean', l10n, value: torsoTibiaDiff));
    }

    // 비대칭 검사 (Asymmetry) - 가이드라인 기준 좌우 10도 이상 차이
    final hha = angles['HHA'] ?? 0.0;
    if (hha.abs() >= THRESHOLD_ASYMMETRY) {
      final shiftDirection = hha > 0 ? 'Left' : 'Right';
      results.add(_buildSquatResult('Asymmetric Weight Shift', l10n, value: hha.abs(), side: shiftDirection));
    }

    // 요추 분석 (기존 유지)
    final lla = angles['LLA'] ?? 180.0;
    if (lla < THRESHOLD_LUMBAR_ARCH) results.add(_buildSquatResult('Low Back Arches', l10n, value: lla));
    if (lla >= THRESHOLD_LUMBAR_ROUND) results.add(_buildSquatResult('Low Back Rounds', l10n, value: lla));

    // =========================================================
    // 4단계: 어깨 (Shoulder) 복합체
    // =========================================================
    // 어깨 굴곡 160도 미만 시 팔 떨어짐으로 간주
    final shoulderFlexion = angles['ShoulderFlexion'] ?? 180.0;
    if (shoulderFlexion < THRESHOLD_SHOULDER_FLEXION_MIN) {
      results.add(_buildSquatResult('Arms Fall Forward', l10n, value: shoulderFlexion));
    }

    return results;
  }

  // [New Modified] side 변수 처리 로직에 l10n 적용
  static SquatAnalysisResult _buildSquatResult(String compensationKey, AppLocalizations l10n, {double? value, String? side}) {
    const details = {
      'Feet Turn Out': {'view': 'Anterior', 'overactive': ['Biceps femoris (short head)', 'TFL', 'Lateral gastrocnemius', 'Soleus'], 'underactive': ['Gluteus medius/maximus', 'Medial hamstring', 'Gracilis', 'Sartorius', 'Popliteus']},
      'Feet Flatten': {'view': 'Anterior', 'overactive': ['TFL', 'Biceps femoris', 'Peroneal complex'], 'underactive': ['Gluteus medius', 'Tibialis anterior/posterior']},
      'Knees Move Inward': {'view': 'Anterior', 'overactive': ['Adductor complex', 'Biceps femoris (short head)', 'TFL', 'Vastus lateralis'], 'underactive': ['Gluteus medius/maximus', 'VMO']},
      'Knees Move Outward': {'view': 'Anterior', 'overactive': ['Gluteus minimus', 'Piriformis', 'Biceps femoris', 'TFL'], 'underactive': ['Adductor complex', 'Medial hamstring', 'Gluteus maximus']},
      'Excessive Forward Lean': {'view': 'Lateral', 'overactive': ['Rectus abdominus', 'External oblique', 'Hip flexor complex', 'Gastrocnemius'], 'underactive': ['Intrinsic core stabilizers', 'Erector spinae', 'Gluteus maximus']},
      'Low Back Arches': {'view': 'Lateral', 'overactive': ['Erector spinae', 'Latissimus dorsi', 'Hip flexor complex'], 'underactive': ['Intrinsic core stabilizers', 'Gluteus maximus', 'Hamstrings']},
      'Low Back Rounds': {'view': 'Lateral', 'overactive': ['Rectus abdominus', 'External oblique', 'Hamstrings'], 'underactive': ['Intrinsic core stabilizers', 'Gluteus maximus', 'Erector spinae']},
      'Arms Fall Forward': {'view': 'Lateral', 'overactive': ['Latissimus dorsi', 'Teres major', 'Pectoralis major/minor'], 'underactive': ['Middle/Lower trapezius', 'Rhomboids', 'Rotator cuff']},
      'Heels Rise Off Floor': {'view': 'Posterior', 'overactive': ['Soleus', 'Gastrocnemius'], 'underactive': ['Anterior tibialis']},
      'Asymmetric Weight Shift': {'view': 'Posterior', 'overactive': <String>[], 'underactive': <String>[]}
    };

    final detail = details[compensationKey]!;
    String compensationDisplay = _getSquatCompensationName(compensationKey, l10n);
    var overactive = (detail['overactive'] as List<String>).map((m) => _getLocalizedMuscleName(m, l10n)).toList();
    var underactive = (detail['underactive'] as List<String>).map((m) => _getLocalizedMuscleName(m, l10n)).toList();

    if (side != null) {
      final sideStr = side == 'Right' ? l10n.right : l10n.left;
      compensationDisplay += ' - $sideStr';
    }

    if (compensationKey == 'Asymmetric Weight Shift' && side != null) {
      final sideStr = side == 'Right' ? l10n.right : l10n.left;
      final oppositeSide = (side == 'Left') ? 'Right' : 'Left'; // 내부 로직용 영어 유지
      final oppositeSideStr = (side == 'Left') ? l10n.right : l10n.left; // 표시용 로컬라이징

      compensationDisplay = '${l10n.squatAsymmetricShift} ($sideStr)';
      overactive = ['${_getLocalizedMuscleName("Adductor complex", l10n)} ($sideStr)', '${_getLocalizedMuscleName("Gluteus medius", l10n)} ($oppositeSideStr)', '${_getLocalizedMuscleName("TFL", l10n)} ($sideStr)'];
      underactive = ['${_getLocalizedMuscleName("Adductor complex", l10n)} ($oppositeSideStr)', '${_getLocalizedMuscleName("Gluteus medius", l10n)} ($sideStr)'];
    }

    return SquatAnalysisResult(
      compensation: compensationDisplay,
      view: detail['view'] as String,
      overactiveMuscles: overactive,
      underactiveMuscles: underactive,
      value: value,
      side: side,
    );
  }

  // [New Modified] 근육명 다국어 지원 매핑
  static String _getLocalizedMuscleName(String englishName, AppLocalizations l10n) {
    switch (englishName) {
      case 'Biceps femoris (short head)': return l10n.m_biceps_femoris_short;
      case 'TFL': return l10n.m_tfl;
      case 'Lateral gastrocnemius': return l10n.m_lat_gastrocnemius;
      case 'Soleus': return l10n.m_soleus;
      case 'Gluteus medius/maximus': return l10n.m_gluteus_med_max;
      case 'Medial hamstring': return l10n.m_medial_hamstring;
      case 'Gracilis': return l10n.m_gracilis;
      case 'Sartorius': return l10n.m_sartorius;
      case 'Popliteus': return l10n.m_popliteus;
      case 'Biceps femoris': return l10n.m_biceps_femoris;
      case 'Peroneal complex': return l10n.m_peroneal;
      case 'Gluteus medius': return l10n.m_gluteus_medius;
      case 'Tibialis anterior/posterior': return l10n.m_tibialis_ant_post;
      case 'Adductor complex': return l10n.m_adductor;
      case 'Vastus lateralis': return l10n.m_vastus_lateralis;
      case 'Gluteus maximus': return l10n.m_gluteus_maximus;
      case 'VMO': return l10n.m_vmo;
      case 'Gluteus minimus': return l10n.m_gluteus_minimus;
      case 'Piriformis': return l10n.m_piriformis;
      case 'Rectus abdominus': return l10n.m_rectus_abdominis;
      case 'External oblique': return l10n.m_ext_oblique;
      case 'Hip flexor complex': return l10n.m_hip_flexor;
      case 'Gastrocnemius': return l10n.m_gastrocnemius;
      case 'Intrinsic core stabilizers': return l10n.m_core_stabilizers;
      case 'Erector spinae': return l10n.m_erector_spinae;
      case 'Hamstrings': return l10n.m_hamstrings;
      case 'Latissimus dorsi': return l10n.m_latissimus_dorsi;
      case 'Teres major': return l10n.m_teres_major;
      case 'Pectoralis major/minor': return l10n.m_pectoralis;
      case 'Middle/Lower trapezius': return l10n.m_mid_low_trapezius;
      case 'Rhomboids': return l10n.m_rhomboids;
      case 'Rotator cuff': return l10n.m_rotator_cuff;
      case 'Anterior tibialis': return l10n.m_ant_tibialis;
      default: return englishName;
    }
  }

  // [New Modified] 스쿼트 보상작용 명칭 다국어 지원 매핑
  static String _getSquatCompensationName(String key, AppLocalizations l10n) {
    switch (key) {
      case 'Feet Turn Out': return l10n.squatFeetTurnOut;
      case 'Feet Flatten': return l10n.squatFeetFlatten;
      case 'Knees Move Inward': return l10n.squatKneesInward;
      case 'Knees Move Outward': return l10n.squatKneesOutward;
      case 'Excessive Forward Lean': return l10n.squatExcessiveLean;
      case 'Low Back Arches': return l10n.squatLowBackArches;
      case 'Low Back Rounds': return l10n.squatLowBackRounds;
      case 'Arms Fall Forward': return l10n.squatArmsFallForward;
      case 'Heels Rise Off Floor': return l10n.squatHeelsRise;
      case 'Asymmetric Weight Shift': return l10n.squatAsymmetricShift;
      default: return key;
    }
  }

  // [New Modified] 권고 텍스트 다국어 지원 매핑
  static String _getRecommendationText(String key, AppLocalizations l10n) {
    switch (key) {
      case 'CFS': return l10n.descCFS;
      case 'MILD_CFS': return l10n.descMildCFS;
      case 'CES': return l10n.descCES;
      case 'CRS': return l10n.descCRS;
      case 'TFS': return l10n.descTFS;
      case 'TES': return l10n.descTES;
      case 'LES': return l10n.descLES;
      case 'LFS': return l10n.descLFS;
      case 'LRS': return l10n.descLRS;
      case 'PAT': return l10n.descPAT;
      case 'PPT': return l10n.descPPT;
      case 'KVAL': return l10n.descKVAL;
      case 'KVAR': return l10n.descKVAR;
      case 'HADDS': return l10n.descHADDS;
      case 'HABDS': return l10n.descHABDS;
      case 'PS': return l10n.descPS;
      case 'SS': return l10n.descSS;
      case 'IDS': return l10n.descIDS;
      case 'WESA_INCREASE': return l10n.descWesaIncrease;
      case 'WESA_DECREASE': return l10n.descWesaDecrease;
      default: return l10n.descNoDetail;
    }
  }
}