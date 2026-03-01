// lib/services/golf_diagnosis_service.dart
import 'package:hpe/models/golf_analysis_result.dart';
import 'package:hpe/l10n/app_localizations.dart';

class GolfCriteria {
  // 1. Address
  final double addressSpineTiltMin;
  final double addressSpineTiltMax;

  final double addressKneeFlexMin;
  final double addressKneeFlexMax;

  // 2. Backswing & Top
  final double topShoulderTurnMin;
  final double topXFactorMin;

  // 3. Impact
  final double impactHipTurnMin;

  // Sway & Slide 판단 기준 (어깨 너비 대비 이동 비율)
  final double swayThreshold;
  final double slideThreshold;

  const GolfCriteria({
    this.addressSpineTiltMin = 25.0,
    this.addressSpineTiltMax = 50.0,
    this.addressKneeFlexMin = 15.0,
    this.addressKneeFlexMax = 35.0,
    this.topShoulderTurnMin = 85.0,
    this.topXFactorMin = 35.0,
    this.impactHipTurnMin = 35.0,
    this.swayThreshold = 0.15,
    this.slideThreshold = 0.30,
  });

  factory GolfCriteria.pro() {
    return const GolfCriteria(
      addressSpineTiltMin: 30.0,
      addressSpineTiltMax: 45.0,
      addressKneeFlexMin: 20.0,
      addressKneeFlexMax: 30.0,
      topShoulderTurnMin: 90.0,
      topXFactorMin: 45.0,
      impactHipTurnMin: 40.0,
      swayThreshold: 0.10,
      slideThreshold: 0.25,
    );
  }
}

class GolfDiagnosisService {
  final GolfCriteria criteria;

  GolfDiagnosisService({GolfCriteria? criteria})
      : criteria = criteria ?? const GolfCriteria();

  // ▼▼▼ [수정] l10n 객체 추가 ▼▼▼
  List<GolfDiagnosis> diagnose(GolfAnalysisResult result, AppLocalizations l10n, {required bool isSideView}) {
    final diagnoses = <GolfDiagnosis>[];

    if (isSideView) {
      // 측면 분석: 어드레스 자세
      final addressAngles = result.phases[GolfSwingPhase.address]?.angles;
      if (addressAngles != null) {
        _checkAddress(addressAngles, diagnoses, l10n);
      }
    } else {
      // 정면/후면 분석
      // 1. Backswing & Top
      final topAngles = result.phases[GolfSwingPhase.top]?.angles;
      if (topAngles != null) {
        _checkBackswing(topAngles, diagnoses, l10n);
        _checkSway(topAngles, diagnoses, l10n);
      }

      // 2. Impact
      final impactAngles = result.phases[GolfSwingPhase.impact]?.angles;
      if (impactAngles != null) {
        _checkImpact(impactAngles, diagnoses, l10n);
        _checkSlide(impactAngles, diagnoses, l10n);
      }
    }

    return diagnoses;
  }

  void _addDiagnosis(
      List<GolfDiagnosis> list,
      GolfSwingPhase phase,
      String issue,
      String desc,
      String valueText,
      String rangeText
      ) {
    list.add(GolfDiagnosis(
      phase: phase,
      issue: issue,
      description: desc,
      measuredValue: valueText,
      normalRange: rangeText,
    ));
  }

  void _checkAddress(Map<String, double?> angles, List<GolfDiagnosis> diagnoses, AppLocalizations l10n) {
    final rawSft = angles['Spine Forward Tilt'];
    if (rawSft != null) {
      final tiltAngle = 180 - rawSft;
      final rangeStr = "${criteria.addressSpineTiltMin.toStringAsFixed(0)}-${criteria.addressSpineTiltMax.toStringAsFixed(0)}° ${l10n.golfAddressForwardBendUnit}";

      if (tiltAngle > criteria.addressSpineTiltMax) {
        _addDiagnosis(
            diagnoses,
            GolfSwingPhase.address,
            l10n.golfExcessiveForwardBend,
            l10n.golfExcessiveForwardBendDesc,
            "${tiltAngle.toStringAsFixed(1)}° ${l10n.golfAddressForwardBendUnit}",
            rangeStr
        );
      } else if (tiltAngle < criteria.addressSpineTiltMin) {
        _addDiagnosis(
            diagnoses,
            GolfSwingPhase.address,
            l10n.golfInsufficientForwardBend,
            l10n.golfInsufficientForwardBendDesc,
            "${tiltAngle.toStringAsFixed(1)}° ${l10n.golfAddressForwardBendUnit}",
            rangeStr
        );
      }
    }

    final rawKf = angles['Knee Flex'];
    if (rawKf != null) {
      final flexAngle = 180 - rawKf;
      final rangeStr = "${criteria.addressKneeFlexMin.toStringAsFixed(0)}-${criteria.addressKneeFlexMax.toStringAsFixed(0)}° ${l10n.golfAddressKneeFlexUnit}";

      if (flexAngle > criteria.addressKneeFlexMax) {
        _addDiagnosis(
            diagnoses,
            GolfSwingPhase.address,
            l10n.golfExcessiveKneeFlex,
            l10n.golfExcessiveKneeFlexDesc,
            "${flexAngle.toStringAsFixed(1)}° ${l10n.golfAddressKneeFlexUnit}",
            rangeStr
        );
      } else if (flexAngle < criteria.addressKneeFlexMin) {
        _addDiagnosis(
            diagnoses,
            GolfSwingPhase.address,
            l10n.golfInsufficientKneeFlex,
            l10n.golfInsufficientKneeFlexDesc,
            "${flexAngle.toStringAsFixed(1)}° ${l10n.golfAddressKneeFlexUnit}",
            rangeStr
        );
      }
    }
  }

  void _checkBackswing(Map<String, double?> angles, List<GolfDiagnosis> diagnoses, AppLocalizations l10n) {
    final shoulderTurn = angles['Shoulder Turn'];
    if(shoulderTurn != null && shoulderTurn < criteria.topShoulderTurnMin) {
      _addDiagnosis(
          diagnoses,
          GolfSwingPhase.top,
          l10n.golfInsufficientShoulderTurn,
          l10n.golfInsufficientShoulderTurnDesc,
          "${shoulderTurn.toStringAsFixed(1)}°",
          l10n.golfTargetDegreeOver(criteria.topShoulderTurnMin.toStringAsFixed(0))
      );
    }

    final xFactor = angles['X-Factor'];
    if(xFactor != null && xFactor < criteria.topXFactorMin) {
      _addDiagnosis(
          diagnoses,
          GolfSwingPhase.top,
          l10n.golfInsufficientXFactor,
          l10n.golfInsufficientXFactorDesc,
          "${xFactor.toStringAsFixed(1)}°",
          l10n.golfTargetDegreeOver(criteria.topXFactorMin.toStringAsFixed(0))
      );
    }
  }

  void _checkImpact(Map<String, double?> angles, List<GolfDiagnosis> diagnoses, AppLocalizations l10n) {
    final hipRotation = angles['Hip Rotation'];
    if(hipRotation != null && hipRotation.abs() < criteria.impactHipTurnMin) {
      _addDiagnosis(
          diagnoses,
          GolfSwingPhase.impact,
          l10n.golfInsufficientPelvicRotation,
          l10n.golfInsufficientPelvicRotationDesc,
          "${hipRotation.abs().toStringAsFixed(1)}°",
          "${criteria.impactHipTurnMin.toStringAsFixed(0)}-50°"
      );
    }
  }

  void _checkSway(Map<String, double?> angles, List<GolfDiagnosis> diagnoses, AppLocalizations l10n) {
    final shift = angles['Hip Lateral Shift'];
    if (shift == null) return;

    if (shift.abs() > criteria.swayThreshold) {
      _addDiagnosis(
          diagnoses,
          GolfSwingPhase.top,
          l10n.golfSway,
          l10n.golfSwayDesc,
          "${(shift.abs() * 100).toStringAsFixed(1)}${l10n.golfShiftUnit}",
          "${(criteria.swayThreshold * 100).toStringAsFixed(0)}${l10n.golfShiftWithinUnit}"
      );
    }
  }

  void _checkSlide(Map<String, double?> angles, List<GolfDiagnosis> diagnoses, AppLocalizations l10n) {
    final shift = angles['Hip Lateral Shift'];
    if (shift == null) return;

    if (shift.abs() > criteria.slideThreshold) {
      _addDiagnosis(
          diagnoses,
          GolfSwingPhase.impact,
          l10n.golfSlide,
          l10n.golfSlideDesc,
          "${(shift.abs() * 100).toStringAsFixed(1)}${l10n.golfShiftUnit}",
          "${(criteria.slideThreshold * 100).toStringAsFixed(0)}${l10n.golfShiftWithinUnit}"
      );
    }
  }
}