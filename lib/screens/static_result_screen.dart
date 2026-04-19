import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/models/analysis_result.dart';
import 'package:hpe/models/static_analysis_result.dart';
import 'package:hpe/models/squat_analysis_result.dart';
import 'package:hpe/models/static_interpretation_result.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/services/diagnosis_service.dart';
import 'package:hpe/screens/exercise_list_screen.dart';
import 'package:hpe/services/exercise_data_service.dart';
import 'package:hpe/services/static_analysis/static_interpretation_service.dart';
import 'package:hpe/services/sls/claude_api_service.dart';
import 'package:hpe/widgets/movement_pose_painter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:url_launcher/url_launcher.dart';

class StaticResultScreen extends StatefulWidget {
  final StaticAnalysisResult result;

  const StaticResultScreen({
    super.key,
    required this.result,
  });

  @override
  State<StaticResultScreen> createState() => _StaticResultScreenState();
}

class _StaticResultScreenState extends State<StaticResultScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final ExerciseDataService _exerciseDataService = ExerciseDataService();
  final StaticInterpretationService _interpretationService = StaticInterpretationService();
  bool _isProcessing = false;

  // A+C Hybrid — AI 임상 해석 상태
  StaticInterpretationResult? _interpretation;
  bool _isInterpretationLoading = false;
  String? _interpretationError;
  String _llmProviderLabel = 'Claude Haiku';

  // 분석방향 탭 좌/우 네비게이션
  late final PageController _viewPageController;
  int _currentViewPage = 0;

  late final Map<String, double?> _allAngles;
  List<dynamic> _diagnoses = [];

  static const List<String> _anatomicalAngleOrder = [
    'HeadLevel', 'EEA(eye)', 'AAA(ear)', 'MMA', 'CMA', 'NMA', 'VA(norse)', 'CMA',
    'Custom_CVA', 'CVA', 'Custom_CLA', 'CLA', 'HNA',
    'SSA', 'ASA', 'Custom_TKA', 'TKA', 'ESHA', 'HAA',
    'EEA(elbow)', 'WESA', 'WWA',
    'Custom_LLA', 'LLA', 'LHA', 'PelvicTilt', 'PTA', 'SwayRatio', 'HHA', 'SHKA',
    'HHK', 'FemurRotation', 'SLR_Angle',
    'KKA', 'HKAA', 'KVA', 'Q_ANGLE', 'KneePosition',
    'AAA(ankle)', 'KAFA', 'KAFA(AA)', 'KAHA', 'AHA', 'HeelRise', 'FA', 'FFA',
  ];

  Map<String, double?> _getCombinedAngles() {
    Map<String, double?> combined = {};
    for (var view in widget.result.viewDataList) {
      combined.addAll(view.angles);
    }
    return combined;
  }

  // =========================================================
  // [New Modified] OHSA 정량 분석 표 다국어 완벽 지원
  // =========================================================
  List<Map<String, dynamic>> _generateOhsaReport(Map<String, double?> angles, AppLocalizations l10n) {
    List<Map<String, dynamic>> report = [];

    void addMetric(String item, double? value, String unit, String normalStr, bool isAbnormal, String status) {
      report.add({
        'item': item,
        'measured': value != null ? '${value.toStringAsFixed(1)}$unit' : 'N/A',
        'normal': normalStr,
        'status': value != null ? status : l10n.statusNotMeasurable,
        'isAbnormal': value != null && isAbnormal,
      });
    }

    // 1. 스쿼트 깊이 (고관절 굽힘 각도)
    double? depth = angles['HipFlexionDepth'] ?? angles['HipFlexionDepth_LEFT'] ?? angles['HipFlexionDepth_RIGHT'];
    addMetric(l10n.ohsaHipFlexionDepth, depth, '°', '95° ~ 120°', depth != null && depth < 90.0, depth != null ? (depth < 90.0 ? l10n.ohsaDepthInsufficient : l10n.normalState) : 'N/A');

    // 2. 좌우 발의 dorsiflexion (KAFA 삭제 및 무조건 절대값 처리)
    double? rawDfL = angles['Dorsiflexion_LEFT'];
    double? dfL = rawDfL?.abs(); // 음수 방지: 값이 있으면 무조건 양수로 변환
    addMetric(l10n.ohsaDorsiflexionLeft, dfL, '°', l10n.ohsaDorsiflexionNormal, dfL != null && dfL < 15.0, dfL != null ? (dfL < 15.0 ? l10n.ohsaMobilityLacking : l10n.normalState) : 'N/A');

    double? rawDfR = angles['Dorsiflexion_RIGHT'];
    double? dfR = rawDfR?.abs(); // 음수 방지: 값이 있으면 무조건 양수로 변환
    addMetric(l10n.ohsaDorsiflexionRight, dfR, '°', l10n.ohsaDorsiflexionNormal, dfR != null && dfR < 15.0, dfR != null ? (dfR < 15.0 ? l10n.ohsaMobilityLacking : l10n.normalState) : 'N/A');

    // =======================================================
    // 3. 좌우 무릎의 바깥쪽 벌어짐과 안쪽 모임
    // =======================================================
    double? fppaL = angles['FPPA_LEFT'];
    if (fppaL != null) {
      // [Fix] 표의 텍스트(-5°~5°)에 맞게 진단 기준을 10.0 -> 5.0으로 수정
      bool isAb = fppaL >= 5.0 || fppaL <= -5.0;
      String stat = l10n.normalState;
      if (fppaL >= 5.0) stat = l10n.inward;
      else if (fppaL <= -5.0) stat = l10n.outward;
      addMetric(l10n.ohsaKneeAlignmentLeft, fppaL, '°', '-5° ~ 5°', isAb, stat);
    }

    double? fppaR = angles['FPPA_RIGHT']; // KVA 대체 로직 삭제
    if (fppaR != null) {
      // [Fix] 표의 텍스트에 맞게 진단 기준을 10.0 -> 5.0으로 수정
      bool isAb = fppaR >= 5.0 || fppaR <= -5.0;
      String stat = l10n.normalState;
      if (fppaR >= 5.0) stat = l10n.inward;
      else if (fppaR <= -5.0) stat = l10n.outward;
      addMetric(l10n.ohsaKneeAlignmentRight, fppaR, '°', '-5° ~ 5°', isAb, stat);
    }

    // 4. 상체-정강이 평행도 차이
    double? torsoDiff = angles['TorsoTibiaDiff'] ?? angles['TorsoTibiaDiff_LEFT'] ?? angles['TorsoTibiaDiff_RIGHT'];
    addMetric(l10n.ohsaTorsoTibiaDiff, torsoDiff, '°', '0° ~ 10°', torsoDiff != null && torsoDiff >= 15.0, torsoDiff != null ? (torsoDiff >= 15.0 ? l10n.ohsaTorsoExcessiveLean : l10n.normalState) : 'N/A');

    // 5. 좌 우 체중 쏠림 (HHA)
    double? hha = angles['HHA'];
    String statHha = l10n.normalState;
    if (hha != null) {
      if (hha >= 5.0) statHha = l10n.ohsaWeightShiftLeft;
      else if (hha <= -5.0) statHha = l10n.ohsaWeightShiftRight;
    }
    addMetric(l10n.ohsaWeightShift, hha?.abs(), '°', l10n.under10Degrees, hha != null && hha.abs() >= 10.0, statHha);

    // 6. 어깨 굽힘각도 (Shoulder Flexion)
    double? shoulder = angles['ShoulderFlexion'] ?? angles['ShoulderFlexion_LEFT'] ?? angles['ShoulderFlexion_RIGHT'];
    addMetric(l10n.ohsaShoulderFlexion, shoulder, '°', '170° ~ 180°', shoulder != null && shoulder < 160.0, shoulder != null ? (shoulder < 160.0 ? l10n.ohsaArmsFallForward : l10n.normalState) : 'N/A');

    return report;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _viewPageController = PageController();

    _allAngles = {};
    for (var viewData in widget.result.viewDataList) {
      _allAngles.addAll(viewData.angles);
    }
    _loadLlmProviderLabel();
  }

  Future<void> _loadLlmProviderLabel() async {
    final provider = await ClaudeApiConfig.getProvider();
    if (!mounted) return;
    String label;
    switch (provider) {
      case LlmProvider.gemini:
        final gm = await ClaudeApiConfig.getGeminiModel();
        label = gm.isNotEmpty ? gm : ClaudeApiConfig.defaultGeminiModel;
      case LlmProvider.openai:
        final om = await ClaudeApiConfig.getOpenAiModel();
        label = om.isNotEmpty ? om : ClaudeApiConfig.defaultOpenAiModel;
      case LlmProvider.claude:
        final cm = await ClaudeApiConfig.getModel();
        label = cm.isNotEmpty ? cm : ClaudeApiConfig.defaultModel;
    }
    if (mounted) setState(() => _llmProviderLabel = label);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l10n = AppLocalizations.of(context)!;

    if (widget.result.analysisTypeKey == 'overheadSquat') {
      _diagnoses = DiagnosisService.diagnoseOverheadSquat(_allAngles, l10n);
    } else if (widget.result.analysisTypeKey == 'scoliosis') {
      _diagnoses = DiagnosisService.diagnoseScoliosisBending(_allAngles, l10n);
    } else {
      _diagnoses = DiagnosisService.diagnose(_allAngles, l10n);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _viewPageController.dispose();
    _interpretationService.dispose();
    super.dispose();
  }

  String _getLocalizedAnalysisTitle(AppLocalizations l10n) {
    switch (widget.result.analysisTypeKey) {
      case 'scoliosis': return l10n.scoliosisAnalysis;
      case 'hipleg': return l10n.pelvisAndLegs;
      case 'overheadSquat': return l10n.overheadSquat;
      case 'slr': return l10n.slrTest;
      case 'posture': return l10n.postureAnalysis;
      case 'headneck': return l10n.headAndNeck;
      default: return widget.result.analysisTitle;
    }
  }

  // =========================================================
  // [New Modified] 기존의 문자열 비교 방식(다국어에서 깨짐)을 버리고,
  // 고유 recommendation 키 값을 직접 사용하여 매핑 (버튼 부활)
  // =========================================================
  Map<String, String>? _getExerciseInfo(AnalysisResult diagnosis, AppLocalizations l10n) {
    final lowerName = diagnosis.diseaseName.toLowerCase();

    if (lowerName.contains('정상') || lowerName.contains('normal')) return null;
    if (lowerName.contains('elbow') || lowerName.contains('팔꿈치') || lowerName.contains('wesa') || lowerName.contains('carrying') || lowerName.contains('운반각') || lowerName.contains('cubitus')) return null;

    final rec = diagnosis.recommendation;
    if (rec != null && rec.isNotEmpty && rec != 'default_ex') {
      switch (rec) {
        case 'ces_ex': return {'id': 'ces_ex', 'name': l10n.ex_ces};
        case 'cfs_ex': return {'id': 'cfs_ex', 'name': l10n.ex_cfs};
        case 'tes_ex': return {'id': 'tes_ex', 'name': l10n.ex_tes};
        case 'tfs_ex': return {'id': 'tfs_ex', 'name': l10n.ex_tfs};
        case 'les_ex': return {'id': 'les_ex', 'name': l10n.ex_les};
        case 'lfs_ex': return {'id': 'lfs_ex', 'name': l10n.ex_lfs};
        case 'pat_ex': return {'id': 'pat_ex', 'name': l10n.ex_pat};
        case 'ppt_ex': return {'id': 'ppt_ex', 'name': l10n.ex_ppt};
        case 'hadds_ex': return {'id': 'hadds_ex', 'name': l10n.ex_hadds};
        case 'habds_ex': return {'id': 'habds_ex', 'name': l10n.ex_habds};
        case 'kval_ex': return {'id': 'genukval_ex', 'name': l10n.ex_kval};
        case 'kvar_ex': return {'id': 'genukvar_ex', 'name': l10n.ex_kvar};
        case 'ps_ex': return {'id': 'ps_ex', 'name': l10n.ex_ps};
        case 'ss_ex': return {'id': 'ss_ex', 'name': l10n.ex_ss};
      }
    }
    return null;
  }

  // =========================================================
  // [New Modified] 스쿼트 보상작용 다국어 완벽 지원 매핑
  // =========================================================
  Map<String, String>? _getSquatExerciseInfo(String compensation, AppLocalizations l10n) {
    final comp = compensation.toLowerCase();

    if (comp.contains(l10n.squatFeetTurnOut.toLowerCase()) ||
        comp.contains(l10n.squatFeetFlatten.toLowerCase()) ||
        comp.contains(l10n.squatHeelsRise.toLowerCase()) ||
        comp.contains(l10n.outtoeingName.toLowerCase()) ||
        comp.contains('turn out') || comp.contains('flatten') || comp.contains('heels rise')) {
      return {'id': 'ps_ex', 'name': l10n.ex_ps};
    }
    if (comp.contains(l10n.squatKneesInward.toLowerCase()) ||
        comp.contains(l10n.kvalName.toLowerCase()) ||
        comp.contains('inward') || comp.contains('valgus')) {
      return {'id': 'genukval_ex', 'name': l10n.ex_kval};
    }
    if (comp.contains(l10n.squatKneesOutward.toLowerCase()) ||
        comp.contains(l10n.kvarName.toLowerCase()) ||
        comp.contains('outward') || comp.contains('varus')) {
      return {'id': 'genukvar_ex', 'name': l10n.ex_kvar};
    }
    if (comp.contains(l10n.squatLowBackArches.toLowerCase()) ||
        comp.contains(l10n.lesName.toLowerCase()) ||
        comp.contains('arches')) {
      return {'id': 'les_ex', 'name': l10n.ex_les};
    }
    if (comp.contains(l10n.squatLowBackRounds.toLowerCase()) ||
        comp.contains(l10n.lfsName.toLowerCase()) ||
        comp.contains('rounds')) {
      return {'id': 'lfs_ex', 'name': l10n.ex_lfs};
    }
    if (comp.contains(l10n.squatExcessiveLean.toLowerCase()) ||
        comp.contains(l10n.patName.toLowerCase()) ||
        comp.contains('forward lean')) {
      return {'id': 'pat_ex', 'name': l10n.ex_pat};
    }
    if (comp.contains(l10n.squatArmsFallForward.toLowerCase()) ||
        comp.contains(l10n.tfsName.toLowerCase()) ||
        comp.contains('arms fall')) {
      return {'id': 'tfs_ex', 'name': l10n.ex_tfs};
    }
    if (comp.contains(l10n.squatAsymmetricShift.toLowerCase()) ||
        comp.contains('asymmetric')) {
      return {'id': 'hadds_ex', 'name': l10n.ex_hadds};
    }
    return null;
  }

  void _navigateToExercise(String categoryId, String categoryName) {
    final exercises = _exerciseDataService.getExercisesForPattern(categoryId);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ExerciseListScreen(
          title: categoryName,
          exercises: exercises,
        ),
      ),
    );
  }

  List<String> _filterAndSortKeys(Map<String, double?> angles, AppLocalizations l10n) {
    final keys = angles.keys.toList();
    final filteredKeys = <String>[];

    const overrides = {
      'Custom_CVA': 'CVA',
      'Custom_CLA': 'CLA',
      'Custom_TKA': 'TKA',
      'Custom_LLA': 'LLA',
      'PelvicTilt': 'PTA',
    };

    for (var key in keys) {
      bool shouldHide = false;
      for (var entry in overrides.entries) {
        if (key == entry.value) {
          if (angles.containsKey(entry.key) && angles[entry.key] != null) {
            shouldHide = true;
            break;
          }
        }
      }

      if (!shouldHide) {
        filteredKeys.add(key);
      }
    }

    return _sortKeysAnatomically(filteredKeys, l10n);
  }

  List<String> _sortKeysAnatomically(List<String> keys, AppLocalizations l10n) {
    final keySet = keys.toSet();
    final sortedKeys = <String>[];

    for (final anatomicalKey in _anatomicalAngleOrder) {
      if (keySet.contains(anatomicalKey)) {
        sortedKeys.add(anatomicalKey);
        keySet.remove(anatomicalKey);
      }
      final leftKey = '${anatomicalKey}_LEFT';
      if (keySet.contains(leftKey)) {
        sortedKeys.add(leftKey);
        keySet.remove(leftKey);
      }
      final rightKey = '${anatomicalKey}_RIGHT';
      if (keySet.contains(rightKey)) {
        sortedKeys.add(rightKey);
        keySet.remove(rightKey);
      }
    }

    final remainingKeys = keySet.toList();
    remainingKeys.sort((a, b) =>
        _getAngleDisplayName(l10n, a).compareTo(_getAngleDisplayName(l10n, b)));
    sortedKeys.addAll(remainingKeys);

    return sortedKeys;
  }

  // =========================================================
  // [New Modified] 스쿼트 신규 지표(FPPA, Dorsiflexion 등) 다국어 매핑 추가
  // =========================================================
  String _getAngleDisplayName(AppLocalizations l10n, String key) {
    // [New Added] FPPA는 자동 꼬리표(왼쪽/오른쪽)를 붙이지 않고, 정의된 다국어 키를 즉시 반환합니다.
    if (key == 'FPPA_LEFT') return l10n.ohsaKneeAlignmentLeft;
    if (key == 'FPPA_RIGHT') return l10n.ohsaKneeAlignmentRight;
    if (key == 'FPPA') return l10n.ohsaKneeAlignmentLeft.replaceAll('좌측 ', '').replaceAll('L ', '').trim(); // 기본형 (방향 없을 때)

    final Map<String, String> names = {
      'HeadLevel': l10n.headLevel,
      'EEA(eye)': l10n.eyeLevel,
      'AAA(ear)': l10n.earLevel,
      'MMA': l10n.mouthLevel,
      'SSA': l10n.shoulderLevel,
      'EEA(elbow)': l10n.elbowLevel,
      'WWA': l10n.wristLevel,
      'LHA': l10n.lumbarLevel,
      'HHA': l10n.hipLevel,
      'KKA': l10n.kneeLevel,
      'AAA(ankle)': l10n.ankleLevel,
      'FFA': l10n.footLevel,
      'WESA': l10n.elbowAngle,
      'ESHA': l10n.shoulderAngle,
      'SHKA': l10n.hipAngle,
      'HHK': l10n.hipAdduction,
      'HKAA': l10n.kneeAngle,
      'KVA': l10n.kneeValgusAngle,
      'Q_ANGLE': l10n.qAngle,
      'KAFA': l10n.ankleAngle,
      'KAFA(AA)': l10n.ankleAngleAA,
      'KAHA': l10n.ankleHeelAngle,
      'AHA': l10n.heelAlignment,
      'FA': l10n.footDirection,
      'FemurRotation': l10n.femurRotation,
      'KneePosition': l10n.kneePosition,
      'PelvicTilt': l10n.pelvicTiltPosterior,
      'SwayRatio': l10n.swayRatio,
      'HeelRise': l10n.heelRise,
      'SLR_Angle': l10n.slrTest,
      'CVA': l10n.cvaName,
      'CMA': l10n.cmaName,
      'CLA': l10n.claName,
      'TKA': l10n.tkaName,
      'LLA': l10n.llaName,
      'PTA': l10n.ptaName,
      'NMA': l10n.nmaName,
      'ASA': l10n.asaName,
      'HNA': l10n.hnaName,
      'HAA': l10n.haaName,
      'VA(norse)': l10n.noseEarAngle,
      'Custom_CVA': '${l10n.cvaName} (Custom)',
      'Custom_CLA': '${l10n.claName} (Custom)',
      'Custom_TKA': '${l10n.tkaName} (Custom)',
      'Custom_LLA': '${l10n.llaName} (Custom)',

      // [새로 추가된 오버헤드 스쿼트 전용 정밀 지표들]
      'TorsoTibiaDiff': l10n.ohsaTorsoTibiaDiff,
      'HipFlexionDepth': l10n.ohsaHipFlexionDepth,
      'Dorsiflexion': l10n.ohsaDorsiflexionLeft.replaceAll('좌측 ', '').replaceAll('L ', '').trim(), // 공통 명칭 추출
      'ShoulderFlexion': l10n.ohsaShoulderFlexion,
    };

    // 정규식을 통해 _LEFT, _RIGHT 꼬리표를 분리하여 기본 키(baseKey)를 찾습니다.
    final baseKey = key.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');

    // 수동 예외 처리: Dorsiflexion은 이미 Left/Right가 붙어서 오는 경우가 있으므로 baseKey 변환 시 수동 개입
    String? displayName = names[baseKey];
    if (baseKey.contains('Dorsiflexion')) {
      displayName = l10n.ohsaDorsiflexionLeft.replaceAll('좌측 ', '').replaceAll('L ', '').trim();
    }

    displayName ??= key; // 맵에 없으면 변수명 그대로 출력 (에러 방지)

    // 방향에 따른 꼬리표(Left/Right)를 번역하여 붙여줍니다.
    if (key.endsWith('_LEFT')) return '$displayName (${l10n.left})';
    if (key.endsWith('_RIGHT')) return '$displayName (${l10n.right})';

    return displayName;
  }

  String _formatSpecialValue(AppLocalizations l10n, String key, double? value, {String viewName = ''}) {
    if (value == null) return 'N/A';

    String formattedValue = '${value.toStringAsFixed(1)}°';

    final bool isFrontOrBackOrBending =
        viewName.toLowerCase().contains('front') ||
            viewName.toLowerCase().contains('back') ||
            viewName.toLowerCase().contains('bending') ||
            (viewName.isEmpty && (key.contains('Level') || key.contains('SSA') || key.contains('HHA')));

    if (isFrontOrBackOrBending && (
        key.contains('Level') ||
            key.contains('EEA(eye)') ||
            key.contains('AAA(ear)') ||
            key.contains('MMA') ||
            key.contains('SSA') ||
            key.contains('EEA(elbow)') ||
            key.contains('WWA') ||
            key.contains('HHA') ||
            key.contains('KKA') ||
            (key.contains('AAA(ankle)') && !key.contains('Heel')) ||
            key.contains('FFA'))) {

      String comparisonText = "";
      if (value > 1.0) comparisonText = " (R > L)";
      else if (value < -1.0) comparisonText = " (L > R)";
      formattedValue = '${value.abs().toStringAsFixed(1)}°$comparisonText';
    }

    if (key.contains('AHA')) {
      if (value == 1.0) return l10n.outside;
      if (value == -1.0) return l10n.inside;
      return l10n.neutral;
    }
    if (key.contains('FemurRotation')) {
      if (value > 1.0) return "IR";
      if (value < -1.0) return "ER";
      return l10n.neutral;
    }
    if (key.contains('KneePosition')) {
      if (value == -1.0) return l10n.inward;
      if (value == 1.0) return l10n.outward;
      return l10n.neutral;
    }

    if (key.contains('PelvicTilt')) {
      if (viewName.toLowerCase().contains('back') && (value == 1.0 || value == -1.0 || value == 0.0)) {
        if (value == 1.0) return l10n.pat;
        if (value == -1.0) return l10n.ppt;
        return l10n.neutral;
      }
      String status = "";
      if (value >= 15.0) status = " (${l10n.pat})";
      else if (value <= 0.0) status = " (${l10n.ppt})";
      else status = " (${l10n.neutral})";

      formattedValue = '${value.toStringAsFixed(1)}°$status';
    }

    if (key.contains('SwayRatio')) {
      formattedValue = value.toStringAsFixed(2);
    }

    String normalRange = DiagnosisService.getNormalRange(key);
    if (normalRange.isNotEmpty) {
      String normalLabel = l10n.normalState;
      formattedValue += "\n($normalLabel: $normalRange)";
    }

    return formattedValue;
  }

  Future<void> _shareResult() async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);
    try {
      final l10n = AppLocalizations.of(context)!;
      final String localizedTitle = _getLocalizedAnalysisTitle(l10n);
      final pdfPath = await _generatePdf(localizedTitle);
      await Share.shareXFiles([XFile(pdfPath)], text: '$localizedTitle ${l10n.diagnosisResult} (${widget.result.patientName})');
    } catch (e) {
      debugPrint("Error sharing PDF result: $e");
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _saveToDevice() async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);
    try {
      final l10n = AppLocalizations.of(context)!;
      final localizedTitle = _getLocalizedAnalysisTitle(l10n);
      final pdfPath = await _generatePdf(localizedTitle);
      final fileName = pdfPath.replaceAll('\\', '/').split('/').last;
      Directory? directory;
      if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
        directory = await getDownloadsDirectory();
      } else if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          try { directory = await getDownloadsDirectory(); } catch(e) { directory = await getExternalStorageDirectory(); }
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }
      if (directory != null) {
        if (!await directory.exists()) await directory.create(recursive: true);
        final savePath = '${directory.path}/$fileName';
        await File(pdfPath).copy(savePath);
      } else {
        throw Exception("저장 가능한 경로를 찾을 수 없습니다.");
      }
    } catch (e) {
      debugPrint("Error saving PDF: $e");
    } finally {
      setState(() => _isProcessing = false);
    }
  }

  /// 현재 선택된 AI 프로바이더에 API 키가 설정됐는지 확인.
  Future<bool> _checkApiKeyConfigured() async {
    final provider = await ClaudeApiConfig.getProvider();
    switch (provider) {
      case LlmProvider.claude:
        return (await ClaudeApiConfig.getApiKey())?.isNotEmpty == true;
      case LlmProvider.gemini:
        return (await ClaudeApiConfig.getGeminiApiKey())?.isNotEmpty == true;
      case LlmProvider.openai:
        return (await ClaudeApiConfig.getOpenAiApiKey())?.isNotEmpty == true;
    }
  }

  /// AI 임상 해석 요청 (posture / overheadSquat 전용).
  Future<void> _requestAiInterpretation() async {
    if (_isInterpretationLoading) return;

    setState(() {
      _isInterpretationLoading = true;
      _interpretationError = null;
      _interpretation = null;
    });
    try {
      StaticInterpretationResult result;
      final viewKey = widget.result.viewDataList.isNotEmpty
          ? widget.result.viewDataList.first.viewName
          : 'front';
      if (widget.result.analysisTypeKey == 'overheadSquat' &&
          _diagnoses.isNotEmpty &&
          _diagnoses.first is SquatAnalysisResult) {
        result = await _interpretationService.interpretOverheadSquat(
          angles: _allAngles,
          sqResults: _diagnoses.cast<SquatAnalysisResult>(),
          viewKey: viewKey,
        );
      } else {
        result = await _interpretationService.interpretPosture(
          angles: _allAngles,
          findings: _diagnoses.whereType<AnalysisResult>().toList(),
          viewKey: viewKey,
        );
      }
      if (mounted) setState(() => _interpretation = result);
    } catch (e) {
      if (mounted) setState(() => _interpretationError = 'AI 해석 실패: $e');
    } finally {
      if (mounted) setState(() => _isInterpretationLoading = false);
    }
  }

  Future<String> _generatePdf(String localizedTitle) async {
    final l10n = AppLocalizations.of(context)!;
    // 성별 다국어화
    final String genderDisplay =
        (widget.result.patientSex == 'Male' || widget.result.patientSex == '남성')
            ? l10n.genderMale
            : l10n.genderFemale;
    final pdf = pw.Document();
    final pdfDoc = pdf.document; // PdfDocument 참조 (PdfFont 생성용)
    final fontData = await rootBundle.load("assets/fonts/NanumGothicRegular.ttf");
    final ttf = pw.Font.ttf(fontData);
    final theme = pw.ThemeData.withFont(base: ttf, bold: ttf, icons: ttf);

    final Map<String, pw.ImageProvider?> viewImages = {};
    for (final viewData in widget.result.viewDataList) {
      if (File(viewData.analyzedImagePath).existsSync()) {
        final bytes = await File(viewData.analyzedImagePath).readAsBytes();
        viewImages[viewData.viewName] = pw.MemoryImage(bytes);
      } else {
        viewImages[viewData.viewName] = null;
      }
    }

    pw.MemoryImage? backgroundImage;
    try {
      final ByteData imageBytes = await rootBundle.load('assets/images/logo.png');
      backgroundImage = pw.MemoryImage(imageBytes.buffer.asUint8List());
    } catch (e) {
      debugPrint('Failed to load background image: $e');
    }

    pw.MemoryImage? qrCodeImage;
    try {
      final ByteData qrBytes = await rootBundle.load('assets/images/qrcode.png');
      qrCodeImage = pw.MemoryImage(qrBytes.buffer.asUint8List());
    } catch (e) {
      debugPrint('Failed to load QR code image: $e');
    }

    pw.Widget buildBackground(pw.Context context) {
      if (backgroundImage != null) {
        return pw.Center(
          child: pw.Opacity(
            opacity: 0.1,
            child: pw.Image(backgroundImage, width: PdfPageFormat.a4.width * 0.7),
          ),
        );
      }
      return pw.SizedBox();
    }

    final pageTheme = pw.PageTheme(
      pageFormat: PdfPageFormat.a4,
      theme: theme,
      margin: const pw.EdgeInsets.all(30.0),
      buildBackground: buildBackground,
    );

    pdf.addPage(
      pw.MultiPage(
        pageTheme: pageTheme,
        header: (pw.Context context) => _buildPdfHeader(context, theme, l10n, localizedTitle, qrCodeImage, genderDisplay),
        footer: (pw.Context context) => _buildPdfFooter(context, theme),
        build: (pw.Context context) {
          return _buildPdfDiagnosisWidgets(context, l10n, ttf);
        },
      ),
    );

    // ── AI 임상 해석 페이지 (결과 탭과 분석된 방향 탭 사이에 배치) ──
    if (_interpretation != null) {
      pdf.addPage(
        pw.MultiPage(
          pageTheme: pageTheme,
          header: (pw.Context context) => _buildPdfHeader(context, theme, l10n, localizedTitle, qrCodeImage, genderDisplay),
          footer: (pw.Context context) => _buildPdfFooter(context, theme),
          build: (pw.Context context) => _buildPdfAiInterpretationWidgets(ttf),
        ),
      );
    }

    if (widget.result.viewDataList.isNotEmpty) {
      pdf.addPage(
        pw.MultiPage(
          pageTheme: pageTheme,
          header: (pw.Context context) => _buildPdfHeader(context, theme, l10n, localizedTitle, qrCodeImage, genderDisplay),
          footer: (pw.Context context) => _buildPdfFooter(context, theme),
          build: (pw.Context context) {
            return _buildPdfKeyFramesWidgets(viewImages, l10n, ttf, pdfDoc);
          },
        ),
      );
    }

    final tempDir = await getTemporaryDirectory();
    final fileName = 'HPE_Static_${widget.result.analysisTypeKey}_${widget.result.patientName}_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.pdf';
    final file = File('${tempDir.path}/$fileName');
    await file.writeAsBytes(await pdf.save());
    return file.path;
  }

  pw.Widget _buildPdfHeader(pw.Context context, pw.ThemeData theme, AppLocalizations l10n, String localizedTitle, pw.MemoryImage? qrCodeImage, String genderDisplay) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 0),
      child: pw.Column(
        children: [
          pw.Stack(
            alignment: pw.Alignment.center,
            children: [
              if (qrCodeImage != null) pw.Align(alignment: pw.Alignment.centerLeft, child: pw.Container(width: 40, height: 40, child: pw.Image(qrCodeImage))),
              pw.Align(alignment: pw.Alignment.center, child: pw.Text('$localizedTitle ${l10n.diagnosisResult}', style: pw.Theme.of(context).header1)),
            ],
          ),
          pw.SizedBox(height: 8),
          pw.Align(alignment: pw.Alignment.centerRight, child: pw.Text('${l10n.nameLabel}: ${widget.result.patientName} ($genderDisplay)', style: pw.Theme.of(context).header3)),
          pw.SizedBox(height: 5),
          pw.Align(alignment: pw.Alignment.centerRight, child: pw.Text('${l10n.dateLabel}: ${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())}', style: pw.Theme.of(context).defaultTextStyle.copyWith(fontSize: 10))),
        ],
      ),
    );
  }

  pw.Widget _buildPdfFooter(pw.Context context, pw.ThemeData theme) {
    return pw.Container(
      alignment: pw.Alignment.centerRight,
      child: pw.Text('Page ${context.pageNumber} of ${context.pagesCount}', style: pw.Theme.of(context).defaultTextStyle.copyWith(fontSize: 9, color: PdfColors.grey600)),
    );
  }

  List<pw.Widget> _buildPdfDiagnosisWidgets(pw.Context context, AppLocalizations l10n, pw.Font ttf) {
    final List<pw.Widget> widgets = [];
    widgets.add(pw.Header(level: 1, text: '${l10n.diagnosisResult}'));

    if (_diagnoses.isEmpty) {
      widgets.add(pw.Center(child: pw.Column(children: [pw.Text(l10n.normalState, style: pw.Theme.of(context).header2), pw.Text(l10n.allAnglesNormal)])));
      return widgets;
    }

    if (_diagnoses.first is SquatAnalysisResult) {
      final headers = [l10n.diagnosis, l10n.measurementValue, l10n.overactiveMuscles, l10n.underactiveMuscles];
      final data = (_diagnoses as List<SquatAnalysisResult>).map((d) {
        return ['${d.compensation}\n(View: ${d.view})', d.value?.toStringAsFixed(1) ?? 'N/A', d.overactiveMuscles.join(',\n'), d.underactiveMuscles.join(',\n')];
      }).toList();

      // 근육 활성도 분석 결과 테이블
      widgets.add(pw.TableHelper.fromTextArray(
        headers: headers,
        data: data,
        headerStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
        headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
        cellStyle: pw.TextStyle(font: ttf, fontSize: 8),
        cellAlignment: pw.Alignment.centerLeft,
        border: pw.TableBorder.all(color: PdfColors.grey300, width: 1),
        columnWidths: {0: const pw.FlexColumnWidth(1.5), 1: const pw.FlexColumnWidth(0.5), 2: const pw.FlexColumnWidth(2.0), 3: const pw.FlexColumnWidth(2.0)},
      ));

      // [New Modified] PDF 출력 시에도 다국어 적용
      widgets.add(pw.SizedBox(height: 20));
      widgets.add(pw.Header(level: 2, text: l10n.ohsaDetailedMetrics, textStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12)));

      final combinedAngles = _getCombinedAngles();
      final ohsaReport = _generateOhsaReport(combinedAngles, l10n);

      widgets.add(
          pw.TableHelper.fromTextArray(
            headers: [l10n.measurementItem, l10n.measurementValue, l10n.normalRange, l10n.diagnosisResult],
            data: ohsaReport.map((data) => [
              data['item'].toString(),
              data['measured'].toString(),
              data['normal'].toString(),
              data['status'].toString()
            ]).toList(),
            border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
            headerStyle: pw.TextStyle(font: ttf, fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
            cellStyle: pw.TextStyle(font: ttf, fontSize: 8),
            cellPadding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 5),
            cellAlignment: pw.Alignment.centerLeft,
            columnWidths: {
              0: const pw.FlexColumnWidth(2.5),
              1: const pw.FlexColumnWidth(1.2),
              2: const pw.FlexColumnWidth(1.5),
              3: const pw.FlexColumnWidth(2.5),
            },
          )
      );

    } else {
      final allResults = _diagnoses.cast<AnalysisResult>();
      AnalysisResult? postureTypeResult;
      final otherResults = <AnalysisResult>[];

      for (var result in allResults) {
        if (result.angleName.contains("체형") || result.angleName.contains("Posture Type") || (l10n.postureTypeTitle.isNotEmpty && result.angleName == l10n.postureTypeTitle)) {
          postureTypeResult = result;
        } else {
          otherResults.add(result);
        }
      }

      if (postureTypeResult != null) {
        widgets.add(
            pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.all(10),
              margin: const pw.EdgeInsets.only(bottom: 15),
              decoration: pw.BoxDecoration(color: PdfColors.grey200, border: pw.Border.all(color: PdfColors.blue800, width: 1.5), borderRadius: pw.BorderRadius.circular(8)),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text("${l10n.postureTypeTitle}: ${postureTypeResult.diseaseName}", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14, color: PdfColors.blue900)),
                  pw.SizedBox(height: 5),
                  pw.Text(postureTypeResult.description, style: pw.TextStyle(font: ttf, fontSize: 10)),
                ],
              ),
            )
        );
      }

      final headers = [l10n.diagnosisResult, l10n.measurementItem, l10n.measurementValue, l10n.description];
      final data = otherResults.map((d) {
        return [d.diseaseName, _getAngleDisplayName(l10n, d.angleName), _formatSpecialValue(l10n, d.angleName, d.calculatedAngle), d.description];
      }).toList();

      if (data.isNotEmpty) {
        widgets.add(pw.TableHelper.fromTextArray(
          headers: headers,
          data: data,
          headerStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
          headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
          cellStyle: pw.TextStyle(font: ttf, fontSize: 8),
          cellAlignment: pw.Alignment.centerLeft,
          border: pw.TableBorder.all(color: PdfColors.grey300, width: 1),
          columnWidths: {0: const pw.FlexColumnWidth(1.5), 1: const pw.FlexColumnWidth(1.0), 2: const pw.FlexColumnWidth(0.8), 3: const pw.FlexColumnWidth(3.0)},
        ));
      }
    }
    return widgets;
  }

  // ══════════════════════════════════════════════════════════════════════
  //  AI 임상 해석 PDF 페이지
  //  — 결과 탭과 분석된 방향 탭 사이에 출력되는 독립 페이지
  // ══════════════════════════════════════════════════════════════════════
  List<pw.Widget> _buildPdfAiInterpretationWidgets(pw.Font ttf) {
    final r = _interpretation!;
    final widgets = <pw.Widget>[];

    final titleStyle = pw.TextStyle(font: ttf, fontSize: 16, fontWeight: pw.FontWeight.bold, color: PdfColors.deepPurple);
    final sectionStyle = pw.TextStyle(font: ttf, fontSize: 12, fontWeight: pw.FontWeight.bold, color: PdfColors.deepPurple800);
    final bodyStyle = pw.TextStyle(font: ttf, fontSize: 10, lineSpacing: 2);
    final itemStyle = pw.TextStyle(font: ttf, fontSize: 9.5, lineSpacing: 1.5);
    final linkStyle = pw.TextStyle(
      font: ttf, fontSize: 8.5, color: PdfColors.blue700,
      decoration: pw.TextDecoration.underline,
    );

    // 헤더
    widgets.add(pw.Row(children: [
      pw.Text('AI 임상 해석', style: titleStyle),
      pw.SizedBox(width: 8),
      pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: pw.BoxDecoration(
          color: PdfColors.deepPurple50,
          borderRadius: pw.BorderRadius.circular(4),
        ),
        child: pw.Text(_llmProviderLabel,
            style: pw.TextStyle(font: ttf, fontSize: 8, color: PdfColors.deepPurple)),
      ),
    ]));
    widgets.add(pw.SizedBox(height: 6));
    widgets.add(pw.Divider(color: PdfColors.deepPurple200, thickness: 1));
    widgets.add(pw.SizedBox(height: 10));

    // 패턴 분류 뱃지
    if (r.patternClassification.isNotEmpty) {
      widgets.add(pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: pw.BoxDecoration(
          color: PdfColors.deepPurple,
          borderRadius: pw.BorderRadius.circular(16),
        ),
        child: pw.Text(r.patternClassification,
            style: pw.TextStyle(font: ttf, fontSize: 11, color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
      ));
      widgets.add(pw.SizedBox(height: 12));
    }

    // 한국어 요약
    if (r.summaryKo.isNotEmpty) {
      widgets.add(pw.Text('임상 요약', style: sectionStyle));
      widgets.add(pw.SizedBox(height: 4));
      widgets.add(pw.Text(r.summaryKo, style: bodyStyle));
      widgets.add(pw.SizedBox(height: 10));
    }

    // 영어 요약
    if (r.summaryEn.isNotEmpty) {
      widgets.add(pw.Text('Clinical Summary (EN)', style: sectionStyle));
      widgets.add(pw.SizedBox(height: 4));
      widgets.add(pw.Text(r.summaryEn, style: bodyStyle));
      widgets.add(pw.SizedBox(height: 10));
    }

    // 핵심 소견
    if (r.keyFindings.isNotEmpty) {
      widgets.add(pw.Text('핵심 소견', style: sectionStyle));
      widgets.add(pw.SizedBox(height: 4));
      for (final f in r.keyFindings) {
        widgets.add(pw.Padding(
          padding: const pw.EdgeInsets.only(left: 8, bottom: 2),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('• ', style: itemStyle),
              pw.Expanded(child: pw.Text(f, style: itemStyle)),
            ],
          ),
        ));
      }
      widgets.add(pw.SizedBox(height: 10));
    }

    // 재활 우선순위 + YouTube 링크
    if (r.rehabilitationPriorities.isNotEmpty) {
      widgets.add(pw.Text('재활 우선순위 (5단계)', style: sectionStyle));
      widgets.add(pw.SizedBox(height: 4));
      for (int i = 0; i < r.rehabilitationPriorities.length; i++) {
        final priority = r.rehabilitationPriorities[i];
        final link = (i < r.rehabilitationYoutubeLinks.length)
            ? r.rehabilitationYoutubeLinks[i]
            : '';
        widgets.add(pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 6),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                width: 14, height: 14, margin: const pw.EdgeInsets.only(top: 1, right: 6),
                decoration: const pw.BoxDecoration(
                    color: PdfColors.deepPurple, shape: pw.BoxShape.circle),
                child: pw.Center(
                  child: pw.Text('${i + 1}',
                      style: pw.TextStyle(font: ttf, fontSize: 8, color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
                ),
              ),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(priority, style: itemStyle),
                    if (link.isNotEmpty)
                      pw.UrlLink(
                        destination: link,
                        child: pw.Text('▶ YouTube 교육영상: $link', style: linkStyle),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ));
      }
      widgets.add(pw.SizedBox(height: 10));
    }

    // 재평가 권고
    if (r.reassessmentNote.isNotEmpty) {
      widgets.add(pw.Container(
        padding: const pw.EdgeInsets.all(8),
        decoration: pw.BoxDecoration(
          color: PdfColors.amber50,
          borderRadius: pw.BorderRadius.circular(6),
          border: pw.Border.all(color: PdfColors.amber300, width: 0.8),
        ),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('재평가 권고: ',
                style: pw.TextStyle(font: ttf, fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.orange800)),
            pw.Expanded(child: pw.Text(r.reassessmentNote, style: bodyStyle)),
          ],
        ),
      ));
    }

    // 디스클레이머
    widgets.add(pw.SizedBox(height: 16));
    widgets.add(pw.Text(
      '본 AI 해석은 임상 의사결정을 보조하는 참고자료이며, 의료 진단이 아닙니다.',
      style: pw.TextStyle(font: ttf, fontSize: 8, color: PdfColors.grey600, fontStyle: pw.FontStyle.italic),
    ));

    return widgets;
  }

  List<pw.Widget> _buildPdfKeyFramesWidgets(Map<String, pw.ImageProvider?> viewImages, AppLocalizations l10n, pw.Font ttf, PdfDocument pdfDoc) {
    final List<pw.Widget> widgets = [];
    widgets.add(pw.Header(level: 1, text: '${l10n.analyzedViews}'));

    int viewIndex = 0;
    for (final viewData in widget.result.viewDataList) {
      if (viewIndex > 0) widgets.add(pw.NewPage());

      final image = viewImages[viewData.viewName];
      final sortedAngleKeys = _filterAndSortKeys(viewData.angles, l10n);

      final tableRows = sortedAngleKeys.where((key) {
        if (viewData.angles[key] == null) return false;
        if (viewData.viewName.toLowerCase().contains('bending')) {
          if (key == 'LHA') return false;
        }
        return true;
      }).map((key) {
        final value = viewData.angles[key];
        return [
          _getAngleDisplayName(l10n, key),
          _formatSpecialValue(l10n, key, value, viewName: viewData.viewName)
        ];
      }).toList();

      widgets.add(pw.Header(level: 2, text: viewData.viewTitle, textStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold, fontSize: 14)));
      widgets.add(pw.SizedBox(height: 10));

      // pw.Expanded 는 pw.MultiPage 내부에서 flex assertion 오류 발생 → SizedBox 명시 폭 사용
      // A4(595pt) - 양쪽 마진(60pt) = 535pt, 이미지 60% ≈ 310pt, 간격 15pt, 표 40% ≈ 210pt
      widgets.add(
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(
              width: 310,
              height: 370,
              child: pw.Container(
                decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey300)),
                child: image != null
                    ? pw.Image(image, fit: pw.BoxFit.contain)
                    : pw.Center(child: pw.Text(l10n.noImage, style: pw.TextStyle(font: ttf, color: PdfColors.grey))),
              ),
            ),
            pw.SizedBox(width: 15),
            pw.SizedBox(
              width: 210,
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                children: [
                  pw.Container(
                    alignment: pw.Alignment.centerLeft,
                    padding: const pw.EdgeInsets.only(bottom: 5),
                    child: pw.Text(l10n.measurementItem, style: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold, fontSize: 10)),
                  ),
                  pw.TableHelper.fromTextArray(
                    headers: [l10n.measurementItem, l10n.measurementValue],
                    data: tableRows,
                    headerStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
                    headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
                    cellStyle: pw.TextStyle(font: ttf, fontSize: 8),
                    cellPadding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 5),
                    cellAlignment: pw.Alignment.centerLeft,
                    cellAlignments: {1: pw.Alignment.centerRight},
                    border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
                    columnWidths: {0: const pw.FlexColumnWidth(2.2), 1: const pw.FlexColumnWidth(2.0)},
                  ),
                ],
              ),
            ),
          ],
        ),
      );
      viewIndex++;
    }
    return widgets;
  }

  // ── 정적 분석 PDF skeleton 오버레이 (점, 선, arc, 수치라벨) ─────────
  void _drawStaticPdfSkeleton(
    PdfGraphics canvas, PdfPoint size,
    Map<int, Offset> landmarks, Map<String, double?> angles,
    double imgPixelW, double imgPixelH,
    PdfDocument pdfDoc,
  ) {
    final double w = size.x;
    final double h = size.y;
    final double scaleX = w / imgPixelW;
    final double scaleY = h / imgPixelH;
    PdfPoint toPdf(Offset o) => PdfPoint(o.dx * scaleX, h - o.dy * scaleY);
    Offset? getOff(int index) => landmarks[index];
    final allDots = <PdfPoint>{};
    final double lineWidth = max(1.2, w / 150);
    final double dotRadius = max(2.0, w / 100);
    final double arcRadius = max(10.0, w / 18);
    final double labelFontSize = max(5.0, w / 45).clamp(5.0, 10.0);
    final angleLandmarks = MovementPosePainter.angleLandmarks;

    for (final angleKey in angles.keys) {
      final angleVal = angles[angleKey];
      if (angleVal == null) continue;
      final landmarkTypes = angleLandmarks[angleKey];
      if (landmarkTypes == null || landmarkTypes.isEmpty) continue;

      PdfPoint? vertex; // arc/label 위치

      if (landmarkTypes.length == 2) {
        final p1 = getOff(landmarkTypes[0].index);
        final p2 = getOff(landmarkTypes[1].index);
        if (p1 != null && p2 != null) {
          final pp1 = toPdf(p1); final pp2 = toPdf(p2);
          canvas.setStrokeColor(PdfColors.yellow);
          canvas.setLineWidth(lineWidth);
          canvas.drawLine(pp1.x, pp1.y, pp2.x, pp2.y);
          canvas.strokePath();
          allDots.addAll([pp1, pp2]);
          vertex = PdfPoint((pp1.x + pp2.x) / 2, (pp1.y + pp2.y) / 2);
        }
      } else if (landmarkTypes.length == 3) {
        final p1 = getOff(landmarkTypes[0].index);
        final p2 = getOff(landmarkTypes[1].index);
        final p3 = getOff(landmarkTypes[2].index);
        if (p1 != null && p2 != null && p3 != null) {
          final pp1 = toPdf(p1); final pp2 = toPdf(p2); final pp3 = toPdf(p3);
          _drawPdfArc(canvas, pp2, pp1, pp3, arcRadius);
          canvas.setStrokeColor(PdfColors.blue);
          canvas.setLineWidth(lineWidth);
          canvas.drawLine(pp1.x, pp1.y, pp2.x, pp2.y); canvas.strokePath();
          canvas.drawLine(pp2.x, pp2.y, pp3.x, pp3.y); canvas.strokePath();
          allDots.addAll([pp1, pp2, pp3]);
          vertex = pp2;
        }
      } else if (landmarkTypes.length == 6) {
        final leftShoulder = getOff(11);
        final rightShoulder = getOff(12);
        final isRight = (rightShoulder?.dx ?? 0) < (leftShoulder?.dx ?? 0);
        final si = isRight ? 3 : 0;
        final p1 = getOff(landmarkTypes[si].index);
        final p2 = getOff(landmarkTypes[si + 1].index);
        final p3 = getOff(landmarkTypes[si + 2].index);
        if (p1 != null && p2 != null && p3 != null) {
          final pp1 = toPdf(p1); final pp2 = toPdf(p2); final pp3 = toPdf(p3);
          _drawPdfArc(canvas, pp2, pp1, pp3, arcRadius);
          canvas.setStrokeColor(PdfColors.blue);
          canvas.setLineWidth(lineWidth);
          canvas.drawLine(pp1.x, pp1.y, pp2.x, pp2.y); canvas.strokePath();
          canvas.drawLine(pp2.x, pp2.y, pp3.x, pp3.y); canvas.strokePath();
          allDots.addAll([pp1, pp2, pp3]);
          vertex = pp2;
        }
      }

      // 수치 라벨 (PDF 좌표계: 좌하단 원점)
      if (vertex != null) {
        final valStr = '${angleVal.abs().toStringAsFixed(1)}°';
        final labelFont = PdfFont.helveticaBold(pdfDoc);
        canvas.saveContext();
        canvas.setFillColor(PdfColors.white);
        canvas.drawString(labelFont,
            labelFontSize, valStr, vertex.x + dotRadius * 2, vertex.y + dotRadius);
        canvas.restoreContext();
      }
    }
    // 점 그리기 (빨간색)
    canvas.setFillColor(PdfColors.red);
    for (final pt in allDots) {
      canvas.drawEllipse(pt.x, pt.y, dotRadius, dotRadius);
      canvas.fillPath();
    }
  }

  /// PDF arc(각호) 그리기 — 반투명 흰색 부채꼴
  void _drawPdfArc(PdfGraphics canvas, PdfPoint center, PdfPoint p1, PdfPoint p2, double radius) {
    final angle1 = atan2(p1.y - center.y, p1.x - center.x);
    final angle2 = atan2(p2.y - center.y, p2.x - center.x);
    double sweep = angle2 - angle1;
    if (sweep > pi) sweep -= 2 * pi;
    if (sweep < -pi) sweep += 2 * pi;
    canvas.saveContext();
    canvas.setFillColor(PdfColor.fromInt(0x80FFFFFF));
    canvas.moveTo(center.x, center.y);
    canvas.lineTo(center.x + radius * cos(angle1), center.y + radius * sin(angle1));
    const int segments = 20;
    for (int i = 1; i <= segments; i++) {
      final t = angle1 + sweep * i / segments;
      canvas.lineTo(center.x + radius * cos(t), center.y + radius * sin(t));
    }
    canvas.closePath();
    canvas.fillPath();
    canvas.setStrokeColor(PdfColors.white);
    canvas.setLineWidth(0.8);
    canvas.moveTo(center.x, center.y);
    canvas.lineTo(center.x + radius * cos(angle1), center.y + radius * sin(angle1));
    for (int i = 1; i <= segments; i++) {
      final t = angle1 + sweep * i / segments;
      canvas.lineTo(center.x + radius * cos(t), center.y + radius * sin(t));
    }
    canvas.closePath();
    canvas.strokePath();
    canvas.restoreContext();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String genderDisplay = (widget.result.patientSex == 'Male' || widget.result.patientSex == '남성') ? l10n.genderMale : l10n.genderFemale;
    String localizedTitle = _getLocalizedAnalysisTitle(l10n);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('${widget.result.patientName} ($genderDisplay) - $localizedTitle'),
        actions: [
          // AI 임상 해석 버튼 (자세분석 / 오버헤드스쿼트 + Pro 전용)
          if (widget.result.analysisTypeKey == 'posture' ||
              widget.result.analysisTypeKey == 'overheadSquat')
            if (_isInterpretationLoading)
              const Padding(
                padding: EdgeInsets.all(12),
                child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2)),
              )
            else
              FutureBuilder<bool>(
                future: _checkApiKeyConfigured(),
                builder: (ctx, snap) {
                  final hasKey = snap.data ?? false;
                  return Tooltip(
                    message: hasKey
                        ? 'AI 임상 해석'
                        : '설정 화면에서 AI API 키를 먼저 입력하세요',
                    child: IconButton(
                      icon: Icon(
                        Icons.psychology,
                        color: !hasKey
                            ? Colors.grey
                            : (_interpretation != null
                                ? Colors.deepPurple
                                : null),
                      ),
                      onPressed: hasKey ? _requestAiInterpretation : null,
                    ),
                  );
                },
              ),
          IconButton(icon: const Icon(Icons.download), onPressed: _isProcessing ? null : _saveToDevice, tooltip: l10n.saveToDevice),
          IconButton(icon: const Icon(Icons.share), onPressed: _isProcessing ? null : _shareResult, tooltip: l10n.shareResult),
        ],
        bottom: TabBar(controller: _tabController, tabs: [Tab(icon: const Icon(Icons.assessment), text: l10n.diagnosisResult), Tab(icon: const Icon(Icons.camera_alt), text: l10n.analyzedViews)]),
      ),
      body: Stack(children: [
        SafeArea(top: false, bottom: true, child: TabBarView(controller: _tabController, children: [Container(color: Colors.white, child: _buildDiagnosisTab(l10n)), _buildViewsTab(l10n)])),
        if (_isProcessing) Container(color: Colors.black.withOpacity(0.5), child: Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16), decoration: BoxDecoration(color: Colors.black.withOpacity(0.8), borderRadius: BorderRadius.circular(12)), child: Column(mainAxisSize: MainAxisSize.min, children: [const CircularProgressIndicator(color: Colors.white), const SizedBox(height: 16), Text(l10n.pdfGeneratingMessage, style: const TextStyle(color: Colors.white, fontSize: 16))])))),
      ]),
    );
  }

  Widget _buildDiagnosisTab(AppLocalizations l10n) {
    Widget diagnosisContent;
    if (_diagnoses.isEmpty) {
      diagnosisContent = Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.check_circle_outline, color: Colors.green, size: 80), const SizedBox(height: 16), Text(l10n.normalState, style: Theme.of(context).textTheme.headlineMedium), Text(l10n.allAnglesNormal)]));
    } else if (_diagnoses.first is SquatAnalysisResult) {
      diagnosisContent = _buildSquatDiagnosisTab(l10n, _diagnoses.cast<SquatAnalysisResult>());
    } else {
      diagnosisContent = _buildStaticDiagnosisTab(l10n, _diagnoses.cast<AnalysisResult>());
    }

    // AI 해석 결과가 있거나 에러가 있으면 진단 탭 하단에 추가
    final bool showAiSection = (widget.result.analysisTypeKey == 'posture' ||
        widget.result.analysisTypeKey == 'overheadSquat') &&
        (_interpretation != null || _interpretationError != null);

    if (!showAiSection) return diagnosisContent;

    return Column(
      children: [
        Expanded(child: diagnosisContent),
        _buildAiResultPanel(l10n),
      ],
    );
  }

  /// AI 해석 결과 패널 (진단 탭 하단 고정)
  Widget _buildAiResultPanel(AppLocalizations l10n) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 480),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple.shade50, Colors.indigo.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(top: BorderSide(color: Colors.deepPurple.shade200, width: 1.5)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 헤더
            Row(children: [
              const Icon(Icons.auto_awesome, size: 16, color: Colors.deepPurple),
              const SizedBox(width: 6),
              const Text('AI 임상 해석',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(_llmProviderLabel,
                    style: const TextStyle(fontSize: 10, color: Colors.deepPurple)),
              ),
            ]),
            const SizedBox(height: 10),

            if (_interpretationError != null)
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 16),
                  const SizedBox(width: 6),
                  Expanded(child: Text(_interpretationError!,
                      style: const TextStyle(color: Colors.red, fontSize: 12))),
                ]),
              ),

            if (_interpretation != null) ...[
              // 패턴 뱃지
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: Colors.deepPurple, borderRadius: BorderRadius.circular(20)),
                child: Text(_interpretation!.patternClassification,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              const SizedBox(height: 8),
              // 한국어 요약
              Text(_interpretation!.summaryKo,
                  style: const TextStyle(fontSize: 12, height: 1.6)),
              if (_interpretation!.keyFindings.isNotEmpty) ...[
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.search, size: 13, color: Colors.deepPurple),
                  const SizedBox(width: 4),
                  const Text('핵심 소견',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                ]),
                const SizedBox(height: 4),
                ..._interpretation!.keyFindings.map((f) => Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('• ', style: TextStyle(color: Colors.deepPurple)),
                    Expanded(child: Text(f, style: const TextStyle(fontSize: 11, height: 1.4))),
                  ]),
                )),
              ],
              if (_interpretation!.rehabilitationPriorities.isNotEmpty) ...[
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.fitness_center, size: 13, color: Colors.deepPurple),
                  const SizedBox(width: 4),
                  const Text('재활 우선순위',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                ]),
                const SizedBox(height: 4),
                ..._interpretation!.rehabilitationPriorities.asMap().entries.map((e) {
                  final links = _interpretation!.rehabilitationYoutubeLinks;
                  final url = (e.key < links.length) ? links[e.key] : '';
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        width: 16, height: 16,
                        margin: const EdgeInsets.only(top: 1, right: 5),
                        decoration: const BoxDecoration(color: Colors.deepPurple, shape: BoxShape.circle),
                        child: Center(child: Text('${e.key + 1}',
                            style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold))),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.value, style: const TextStyle(fontSize: 11, height: 1.4)),
                            if (url.isNotEmpty)
                              InkWell(
                                onTap: () async {
                                  final uri = Uri.tryParse(url);
                                  if (uri != null) {
                                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 1),
                                  child: Row(children: [
                                    const Icon(Icons.play_circle_outline,
                                        size: 12, color: Colors.redAccent),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        'YouTube 교육영상 보기',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.blue.shade800,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                  ]),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ]),
                  );
                }),
              ],
            ],
          ],
        ),
      ),
    );
  }

  // [New Modified] 정적 분석 운동 버튼 노출 버그 완벽 수정
  Widget _buildStaticDiagnosisTab(AppLocalizations l10n, List<AnalysisResult> diagnoses) {
    AnalysisResult? postureTypeResult;
    final otherResults = <AnalysisResult>[];
    for (var result in diagnoses) {
      if (result.angleName.contains("체형") || result.angleName.contains("Posture Type") || (l10n.postureTypeTitle.isNotEmpty && result.angleName == l10n.postureTypeTitle)) {
        postureTypeResult = result;
      } else {
        otherResults.add(result);
      }
    }

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        if (postureTypeResult != null)
          Card(
            color: Colors.blue[50],
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 20.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.blue.shade200, width: 1.5)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [const Icon(Icons.accessibility_new, color: Colors.blue, size: 28), const SizedBox(width: 10), Expanded(child: Text(postureTypeResult.diseaseName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue[900])))]),
                  const Divider(height: 24, thickness: 1.2),
                  Text(postureTypeResult.description, style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.5)),

                  if (!Platform.isWindows && _getExerciseInfo(postureTypeResult, l10n) != null) ...[
                    const SizedBox(height: 16),
                    SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () {
                      final info = _getExerciseInfo(postureTypeResult!, l10n);
                      if (info != null) _navigateToExercise(info['id']!, info['name']!);
                    }, icon: const Icon(Icons.fitness_center), label: Text(l10n.viewCustomExercise), style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[700], foregroundColor: Colors.white)))
                  ]
                ],
              ),
            ),
          ),
        ...otherResults.map((diagnosis) {
          final exerciseInfo = _getExerciseInfo(diagnosis, l10n);

          Widget? scoliosisBadge;
          if (diagnosis.recommendation == 'scoliosis_correction_ex' && diagnosis.side != null) {
            final bool isRightHigh = diagnosis.side == 'Right';
            String label = "Height"; try { label = l10n.heightLabel; } catch (e) { }
            final String text = isRightHigh ? "$label : R > L" : "$label : L > R";
            final Color color = isRightHigh ? Colors.orange : Colors.blue;
            scoliosisBadge = Container(margin: const EdgeInsets.only(top: 8.0), padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8), border: Border.all(color: color)), child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)));
          }
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text('· ${diagnosis.diseaseName}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.red[700], fontWeight: FontWeight.bold))), if (scoliosisBadge != null) scoliosisBadge]), Padding(padding: const EdgeInsets.only(top: 4.0, left: 8.0), child: Text('${l10n.measurementItem} (${_getAngleDisplayName(l10n, diagnosis.angleName)}): ${_formatSpecialValue(l10n, diagnosis.angleName, diagnosis.calculatedAngle)}', style: TextStyle(color: Colors.grey[600], fontSize: 12))), const Divider(), Text(diagnosis.description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4)),

                if (!Platform.isWindows && exerciseInfo != null) ...[
                  const SizedBox(height: 16),
                  SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () => _navigateToExercise(exerciseInfo['id']!, exerciseInfo['name']!), icon: const Icon(Icons.fitness_center, size: 18), label: Text(l10n.viewCustomExercise, style: const TextStyle(fontWeight: FontWeight.bold)), style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)))))
                ]
              ]),
            ),
          );
        }).toList(),
      ],
    );
  }

  // [New Modified] 스쿼트 결과 탭 표 헤더도 다국어 적용
  Widget _buildSquatDiagnosisTab(AppLocalizations l10n, List<SquatAnalysisResult> diagnoses) {
    final combinedAngles = _getCombinedAngles();
    final ohsaReport = _generateOhsaReport(combinedAngles, l10n);
    final Size screenSize = MediaQuery.of(context).size;

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        ...diagnoses.map((diagnosis) {
          final exerciseInfo = _getSquatExerciseInfo(diagnosis.compensation, l10n);

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('· ${diagnosis.compensation} (Value: ${diagnosis.value?.toStringAsFixed(1) ?? 'N/A'})', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.red[700], fontWeight: FontWeight.bold)),
                  const Divider(),
                  _buildMuscleList(context, '${l10n.overactiveMuscles}:', diagnosis.overactiveMuscles, Colors.orange[800]!),
                  const SizedBox(height: 12),
                  _buildMuscleList(context, '${l10n.underactiveMuscles}:', diagnosis.underactiveMuscles, Colors.blue[800]!),

                  // 맞춤운동보기 버튼 제거됨
                ],
              ),
            ),
          );
        }).toList(),

        const SizedBox(height: 24),

        Text(l10n.ohsaDetailedMetrics, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: screenSize.width - 64),
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(Colors.blueGrey),
                columns: [
                  DataColumn(label: Text(l10n.measurementItem, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                  DataColumn(label: Text(l10n.measurementValue, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), numeric: true),
                  DataColumn(label: Text(l10n.normalRange, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                  DataColumn(label: Text(l10n.diagnosisResult, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                ],
                rows: ohsaReport.map((data) {
                  return DataRow(cells: [
                    DataCell(Text(data['item'], style: const TextStyle(fontSize: 12))),
                    DataCell(Text(data['measured'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
                    DataCell(Text(data['normal'], style: const TextStyle(fontSize: 12, color: Colors.blueGrey))),
                    DataCell(
                      Text(
                        data['status'],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: data['isAbnormal'] ? Colors.redAccent : Colors.green,
                        ),
                      ),
                    ),
                  ]);
                }).toList(),
                headingRowHeight: 40,
                dataRowMinHeight: 35,
                dataRowMaxHeight: 35,
                columnSpacing: 20,
                horizontalMargin: 15,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildMuscleList(BuildContext context, String title, List<String> muscles, Color titleColor) {
    if (muscles.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold, color: titleColor)),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: muscles.map((muscle) => Chip(label: Text(muscle, style: const TextStyle(fontSize: 12)), backgroundColor: Colors.grey[200], padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0), visualDensity: VisualDensity.compact)).toList(),
        ),
      ],
    );
  }

  Widget _buildViewsTab(AppLocalizations l10n) {
    if (widget.result.viewDataList.isEmpty) {
      return Center(child: Text(l10n.noImage));
    }
    final totalPages = widget.result.viewDataList.length;
    return Column(
      children: [
        // ── 좌/우 네비게이션 바 ──
        if (totalPages > 1)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.chevron_left, size: 32,
                      color: _currentViewPage > 0 ? Colors.deepPurple : Colors.grey.shade400),
                  onPressed: _currentViewPage > 0
                      ? () => _viewPageController.previousPage(
                          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                      : null,
                ),
                Text(
                  '${widget.result.viewDataList[_currentViewPage].viewTitle}'
                  '  (${_currentViewPage + 1} / $totalPages)',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: Icon(Icons.chevron_right, size: 32,
                      color: _currentViewPage < totalPages - 1 ? Colors.deepPurple : Colors.grey.shade400),
                  onPressed: _currentViewPage < totalPages - 1
                      ? () => _viewPageController.nextPage(
                          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                      : null,
                ),
              ],
            ),
          ),
        // ── PageView ──
        Expanded(
          child: PageView.builder(
            controller: _viewPageController,
            onPageChanged: (index) => setState(() => _currentViewPage = index),
            itemCount: totalPages,
            itemBuilder: (context, index) {
              final viewData = widget.result.viewDataList[index];
              return _buildStaticViewPage(viewData, l10n);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStaticViewPage(StaticAnalysisViewData viewData, AppLocalizations l10n) {
    final sortedAngleKeys = _filterAndSortKeys(viewData.angles, l10n);

    final Size screenSize = MediaQuery.of(context).size;
    final double dynamicImageHeight = screenSize.height * 0.45;

    final tableRows = sortedAngleKeys.where((key) {
      if (viewData.angles[key] == null) return false;
      if (viewData.viewName.toLowerCase().contains('bending')) {
        if (key == 'LHA') return false;
      }
      return true;
    }).map((key) {
      final value = viewData.angles[key];
      return DataRow(cells: [
        DataCell(Text(_getAngleDisplayName(l10n, key), style: const TextStyle(fontSize: 11))),
        DataCell(Text(_formatSpecialValue(l10n, key, value, viewName: viewData.viewName), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)))
      ]);
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(viewData.viewTitle, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (File(viewData.analyzedImagePath).existsSync())
                  SizedBox(
                    height: dynamicImageHeight,
                    width: double.infinity,
                    child: Image.file(
                      File(viewData.analyzedImagePath),
                      fit: BoxFit.contain,
                      errorBuilder: (c, e, s) => Container(
                        color: Colors.grey[200],
                        child: Center(child: Text(l10n.imageLoadFailed)),
                      ),
                    ),
                  )
                else
                  Container(height: dynamicImageHeight, color: Colors.grey[200], child: Center(child: Text(l10n.noImage))),
                SizedBox(
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: screenSize.width - 64),
                      child: DataTable(
                        headingRowColor: MaterialStateProperty.all(Colors.blueGrey),
                        columns: [
                          DataColumn(label: Text(l10n.measurementItem, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white))),
                          DataColumn(label: Text(l10n.measurementValue, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)), numeric: true)
                        ],
                        rows: tableRows,
                        headingRowHeight: 40,
                        dataRowMinHeight: 35,
                        dataRowMaxHeight: 35,
                        columnSpacing: screenSize.width * 0.1,
                        horizontalMargin: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 과거 리포트에서 이미지 위에 skeleton(점, 선, arc, 수치라벨) 오버레이를 그리는 Painter
class _StaticSkeletonOverlayPainter extends CustomPainter {
  final Map<int, Offset> landmarks;
  final Map<String, double?> angles;
  final Size imageSize;

  _StaticSkeletonOverlayPainter({
    required this.landmarks,
    required this.angles,
    required this.imageSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final imageAspect = imageSize.width / imageSize.height;
    final canvasAspect = size.width / size.height;
    double drawW, drawH, offsetX, offsetY;
    if (imageAspect > canvasAspect) {
      drawW = size.width;
      drawH = size.width / imageAspect;
      offsetX = 0;
      offsetY = (size.height - drawH) / 2;
    } else {
      drawH = size.height;
      drawW = size.height * imageAspect;
      offsetX = (size.width - drawW) / 2;
      offsetY = 0;
    }
    final scaleX = drawW / imageSize.width;
    final scaleY = drawH / imageSize.height;

    Offset toCanvas(Offset o) =>
        Offset(o.dx * scaleX + offsetX, o.dy * scaleY + offsetY);
    Offset? getOff(int index) => landmarks[index];

    final double lineW = max(1.5, drawW / 200);
    final double dotRadius = max(2.5, drawW / 120);
    final double arcRadius = max(12.0, drawW / 15);
    final double fontSize = max(8.0, drawW / 30).clamp(8.0, 16.0);

    final linePaintYellow = Paint()..color = Colors.yellow..strokeWidth = lineW..style = PaintingStyle.stroke;
    final linePaintBlue = Paint()..color = Colors.blue..strokeWidth = lineW..style = PaintingStyle.stroke;
    final arcPaint = Paint()..color = Colors.white.withAlpha(180)..strokeWidth = lineW..style = PaintingStyle.stroke;
    final dotPaint = Paint()..color = Colors.red..style = PaintingStyle.fill;

    final allDots = <Offset>{};
    final angleLandmarks = MovementPosePainter.angleLandmarks;

    for (final angleKey in angles.keys) {
      final angleVal = angles[angleKey];
      if (angleVal == null) continue;
      final landmarkTypes = angleLandmarks[angleKey];
      if (landmarkTypes == null || landmarkTypes.isEmpty) continue;

      // 3점/6점 꼭짓점 좌표 (arc + label 위치)
      Offset? vertex;

      if (landmarkTypes.length == 2) {
        final p1 = getOff(landmarkTypes[0].index);
        final p2 = getOff(landmarkTypes[1].index);
        if (p1 != null && p2 != null) {
          final cp1 = toCanvas(p1); final cp2 = toCanvas(p2);
          canvas.drawLine(cp1, cp2, linePaintYellow);
          allDots.addAll([cp1, cp2]);
          vertex = Offset((cp1.dx + cp2.dx) / 2, (cp1.dy + cp2.dy) / 2);
        }
      } else if (landmarkTypes.length == 3) {
        final p1 = getOff(landmarkTypes[0].index);
        final p2 = getOff(landmarkTypes[1].index);
        final p3 = getOff(landmarkTypes[2].index);
        if (p1 != null && p2 != null && p3 != null) {
          final cp1 = toCanvas(p1); final cp2 = toCanvas(p2); final cp3 = toCanvas(p3);
          canvas.drawLine(cp1, cp2, linePaintBlue);
          canvas.drawLine(cp2, cp3, linePaintBlue);
          // arc
          _drawArc(canvas, arcPaint, cp2, cp1, cp3, arcRadius);
          allDots.addAll([cp1, cp2, cp3]);
          vertex = cp2;
        }
      } else if (landmarkTypes.length == 6) {
        final leftShoulder = getOff(11);
        final rightShoulder = getOff(12);
        final isRight = (rightShoulder?.dx ?? 0) < (leftShoulder?.dx ?? 0);
        final si = isRight ? 3 : 0;
        final p1 = getOff(landmarkTypes[si].index);
        final p2 = getOff(landmarkTypes[si + 1].index);
        final p3 = getOff(landmarkTypes[si + 2].index);
        if (p1 != null && p2 != null && p3 != null) {
          final cp1 = toCanvas(p1); final cp2 = toCanvas(p2); final cp3 = toCanvas(p3);
          canvas.drawLine(cp1, cp2, linePaintBlue);
          canvas.drawLine(cp2, cp3, linePaintBlue);
          _drawArc(canvas, arcPaint, cp2, cp1, cp3, arcRadius);
          allDots.addAll([cp1, cp2, cp3]);
          vertex = cp2;
        }
      }

      // 수치 라벨
      if (vertex != null) {
        final valStr = '${angleVal.abs().toStringAsFixed(1)}°';
        final tp = TextPainter(
          text: TextSpan(
            text: valStr,
            style: TextStyle(color: Colors.white, fontSize: fontSize,
                fontWeight: FontWeight.bold,
                shadows: const [Shadow(blurRadius: 2, color: Colors.black87, offset: Offset(1, 1))]),
          ),
          textDirection: ui.TextDirection.ltr,
        )..layout();
        final labelPos = Offset(vertex.dx + dotRadius * 2, vertex.dy - tp.height / 2);
        // 배경 박스
        final bgRect = RRect.fromRectAndRadius(
          Rect.fromLTWH(labelPos.dx - 3, labelPos.dy - 2, tp.width + 6, tp.height + 4),
          const Radius.circular(3),
        );
        canvas.drawRRect(bgRect, Paint()..color = Colors.black54);
        tp.paint(canvas, labelPos);
      }
    }

    for (final dot in allDots) {
      canvas.drawCircle(dot, dotRadius, dotPaint);
    }
  }

  /// Flutter Canvas arc 그리기 (꼭짓점 center, 두 팔 p1/p2)
  void _drawArc(Canvas canvas, Paint paint, Offset center, Offset p1, Offset p2, double radius) {
    final startAngle = atan2(p1.dy - center.dy, p1.dx - center.dx);
    final endAngle = atan2(p2.dy - center.dy, p2.dx - center.dx);
    double sweep = endAngle - startAngle;
    if (sweep > pi) sweep -= 2 * pi;
    if (sweep < -pi) sweep += 2 * pi;
    // 반투명 채우기
    final fillPaint = Paint()..color = Colors.white.withAlpha(80)..style = PaintingStyle.fill;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, sweep, true, fillPaint);
    // 테두리
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, sweep, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}