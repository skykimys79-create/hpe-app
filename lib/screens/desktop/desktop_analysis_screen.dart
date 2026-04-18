// lib/screens/desktop/desktop_analysis_screen.dart
// 데스크톱 전용 분석 화면 - Split Screen UI
// 좌측: 이미지 + 랜드마크 오버레이 + 마우스 드래그 보정
// 우측: 파일 선택, 뷰 타입, 분석 결과, 정밀보정, PDF 생성

import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:open_filex/open_filex.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/utils/angle_calculator.dart';
import 'package:hpe/services/diagnosis_service.dart';
import 'package:hpe/services/server_connection_service.dart';
import 'package:hpe/services/pose_detection/pose_service_desktop.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/services/desktop_video_analysis_service.dart';
import 'package:hpe/models/analysis_result.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/models/movement_cycle_result.dart';
import 'package:hpe/screens/landmark_edit_screen.dart';
import 'package:hpe/screens/video_trimmer_screen.dart';
import 'package:hpe/services/static_painter_render_service.dart';
import 'package:hpe/widgets/analysis_painter.dart';
import 'package:hpe/widgets/custom_analysis_painter.dart';
import 'package:hpe/widgets/movement_pose_painter.dart';
import 'package:hpe/screens/golf_result_screen.dart';
import 'package:hpe/screens/gait_result_screen.dart';
import 'package:hpe/models/golf_analysis_result.dart';
import 'package:hpe/models/report_model.dart';
import 'package:hpe/models/squat_analysis_result.dart';
import 'package:hpe/models/static_analysis_result.dart';
import 'package:hpe/models/static_interpretation_result.dart';
import 'package:hpe/services/database_service.dart';
import 'package:hpe/services/sls/claude_api_service.dart';
import 'package:hpe/services/static_analysis/static_interpretation_service.dart';
import 'dart:convert';

/// PDF 그래프 데이터 포인트 (움직임 분석 평균 주기 그래프용)
class _PdfChartPoint extends pw.PointChartValue {
  _PdfChartPoint(double x, double y) : super(x, y);
}

/// 데스크톱 분석 모드
enum DesktopAnalysisMode {
  static, // 정적 자세 분석 (이미지)
  gait, // 보행 분석 (영상)
  golf, // 골프 스윙 분석 (영상)
}

/// 뷰별 분석 결과 저장용 클래스
class DesktopViewResult {
  final String viewKey;
  final String viewLabel;
  final Map<String, double?> angles;
  final Uint8List? analyzedImageBytes;
  final Map<int, Offset> landmarks;
  final File? loadedFile;
  final ui.Image? decodedImage;
  final List<AnalysisResult>? diagnosisResults;

  DesktopViewResult({
    required this.viewKey,
    required this.viewLabel,
    required this.angles,
    this.analyzedImageBytes,
    required this.landmarks,
    this.loadedFile,
    this.decodedImage,
    this.diagnosisResults,
  });
}

class DesktopAnalysisScreen extends StatefulWidget {
  final DesktopAnalysisMode analysisMode;
  final String
      analysisType; // 'posture', 'headneck', 'hipleg', 'scoliosis', 'overheadSquat', 'slr'

  const DesktopAnalysisScreen({
    super.key,
    required this.analysisMode,
    this.analysisType = 'posture',
  });

  @override
  State<DesktopAnalysisScreen> createState() => _DesktopAnalysisScreenState();
}

class _DesktopAnalysisScreenState extends State<DesktopAnalysisScreen> {
  // 서비스
  late PoseServiceDesktop _poseService;
  final StaticInterpretationService _interpretationService =
      StaticInterpretationService();

  // 상태
  File? _loadedFile;
  ui.Image? _decodedImage;
  bool _isAnalyzing = false;
  bool _isProcessing = false;
  String? _errorMessage;

  // A+C Hybrid — AI 임상 해석 상태
  StaticInterpretationResult? _interpretation;
  bool _isInterpretationLoading = false;
  String? _interpretationError;

  // 랜드마크 데이터
  Map<int, Offset>? _currentLandmarks;
  Map<String, double?>? _angles;
  List<AnalysisResult>? _diagnosisResults;

  // 원본 AI 분석 결과 (세부조정 전 스냅샷 — 병합용)
  Map<int, Offset>? _originalLandmarks;
  Map<String, double?>? _originalAngles;
  List<AnalysisResult>? _originalDiagnosisResults;

  // 마우스 드래그 보정 상태
  int? _draggingLandmarkId;
  Offset _dragTouchOffset = Offset.zero;
  final double _touchThreshold = 20.0;
  double _poseCenterX = 0.0;

  // 분석 뷰 타입
  late String _selectedViewType;

  // 다중 뷰 결과 저장
  final Map<String, DesktopViewResult> _viewResults = {};

  // 환자 정보 (PDF 생성 시 다이얼로그에서 입력)
  String _patientName = '-';
  String _patientGender = 'male';

  // RepaintBoundary 키 (이미지 캡처용)
  final GlobalKey _repaintKey = GlobalKey();
  bool _captureMode = false; // 캡처 모드: landmark 점 숨기고 오버레이만 렌더링

  @override
  void initState() {
    super.initState();
    final serverService = context.read<ServerConnectionService>();
    _poseService = PoseServiceDesktop(serverUrl: serverService.serverUrl);
    // 분석 타입에 따른 기본 뷰 설정
    _selectedViewType = _getAvailableViewTypes().first['key']!;
  }

  @override
  void didUpdateWidget(covariant DesktopAnalysisScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 분석 모드가 변경되면 모든 상태를 초기화
    if (oldWidget.analysisMode != widget.analysisMode ||
        oldWidget.analysisType != widget.analysisType) {
      setState(() {
        _loadedFile = null;
        _decodedImage = null;
        _isAnalyzing = false;
        _isProcessing = false;
        _errorMessage = null;
        _currentLandmarks = null;
        _angles = null;
        _diagnosisResults = null;
        _originalLandmarks = null;
        _originalAngles = null;
        _originalDiagnosisResults = null;
        _draggingLandmarkId = null;
        _dragTouchOffset = Offset.zero;
        _poseCenterX = 0.0;
        _viewResults.clear();
        _patientName = '-';
        _patientGender = 'male';
        // AI 해석 초기화
        _interpretation = null;
        _isInterpretationLoading = false;
        _interpretationError = null;
        // 새 모드에 맞는 기본 뷰 타입 설정
        _selectedViewType = _getAvailableViewTypes().first['key']!;
      });
    }
  }

  @override
  void dispose() {
    _poseService.dispose();
    _interpretationService.dispose();
    super.dispose();
  }

  // =========================================================================
  // 분석 타입별 사용 가능한 뷰 목록
  // =========================================================================

  List<Map<String, String>> _getAvailableViewTypes() {
    if (widget.analysisMode == DesktopAnalysisMode.gait) {
      return [
        {'key': 'front', 'label': 'Front'},
        {'key': 'back', 'label': 'Back'},
        {'key': 'side', 'label': 'Side'},
      ];
    }
    if (widget.analysisMode == DesktopAnalysisMode.golf) {
      return [
        {'key': 'front', 'label': 'Front'},
        {'key': 'back', 'label': 'Back'},
        {'key': 'side', 'label': 'Side'},
      ];
    }

    switch (widget.analysisType) {
      case 'posture':
        return [
          {'key': 'front', 'label': 'Front'},
          {'key': 'back', 'label': 'Back'},
          {'key': 'rightSide', 'label': 'Right Side'},
          {'key': 'leftSide', 'label': 'Left Side'},
        ];
      case 'headneck':
        return [
          {'key': 'front', 'label': 'Front'},
          {'key': 'back', 'label': 'Back'},
          {'key': 'rightSide', 'label': 'Right Side'},
          {'key': 'leftSide', 'label': 'Left Side'},
          {'key': 'rightBending', 'label': 'Right Bending'},
          {'key': 'leftBending', 'label': 'Left Bending'},
        ];
      case 'hipleg':
        return [
          {'key': 'back', 'label': 'Back (Lumbopelvis)'},
          {'key': 'squatFront', 'label': 'Squat Front'},
          {'key': 'oneLegBackRight', 'label': 'One Leg Back (Right)'},
          {'key': 'oneLegBackLeft', 'label': 'One Leg Back (Left)'},
          {'key': 'pkbRight', 'label': 'Prone Knee Bending (Right)'},
          {'key': 'pkbLeft', 'label': 'Prone Knee Bending (Left)'},
        ];
      case 'scoliosis':
        return [
          {'key': 'front', 'label': 'Front'},
          {'key': 'back', 'label': 'Back'},
          {'key': 'bending', 'label': 'Forward Bending'},
        ];
      case 'overheadSquat':
        return [
          {'key': 'front', 'label': 'Front'},
          {'key': 'back', 'label': 'Back'},
          {'key': 'rightSide', 'label': 'Right Side'},
          {'key': 'leftSide', 'label': 'Left Side'},
        ];
      case 'slr':
        return [
          {'key': 'rightSide', 'label': 'Right Leg'},
          {'key': 'leftSide', 'label': 'Left Leg'},
        ];
      default:
        return [
          {'key': 'front', 'label': 'Front'},
          {'key': 'back', 'label': 'Back'},
          {'key': 'rightSide', 'label': 'Right Side'},
          {'key': 'leftSide', 'label': 'Left Side'},
        ];
    }
  }

  // =========================================================================
  // 뷰 타입 → AnalysisViewType enum 매핑
  // (analysis_screen.dart의 _getAnalysisTypeFromPath 로직 재사용)
  // =========================================================================

  AnalysisViewType _getAnalysisViewType() {
    if (widget.analysisMode == DesktopAnalysisMode.gait) {
      switch (_selectedViewType) {
        case 'front':
          return AnalysisViewType.gaitFront;
        case 'back':
          return AnalysisViewType.gaitBack;
        case 'rightSide':
        case 'leftSide':
        case 'side':
        default:
          return AnalysisViewType.gaitSide;
      }
    }
    if (widget.analysisMode == DesktopAnalysisMode.golf) {
      switch (_selectedViewType) {
        case 'front':
          return AnalysisViewType.golfFront;
        case 'back':
          return AnalysisViewType.golfBack;
        case 'rightSide':
        case 'leftSide':
        case 'side':
        default:
          return AnalysisViewType.golfSide;
      }
    }

    switch (widget.analysisType) {
      case 'posture':
        switch (_selectedViewType) {
          case 'front':
            return AnalysisViewType.postureFront;
          case 'back':
            return AnalysisViewType.postureBack;
          case 'rightSide':
          case 'leftSide':
            return AnalysisViewType.postureSide;
        }
        return AnalysisViewType.postureFront;
      case 'headneck':
        switch (_selectedViewType) {
          case 'front':
            return AnalysisViewType.headneckFront;
          case 'back':
            return AnalysisViewType.headneckBack;
          case 'rightSide':
          case 'leftSide':
            return AnalysisViewType.headneckSide;
          case 'rightBending':
          case 'leftBending':
            return AnalysisViewType.headneckBending;
        }
        return AnalysisViewType.headneckFront;
      case 'hipleg':
        switch (_selectedViewType) {
          case 'back':
            return AnalysisViewType.hiplegBack;
          case 'squatFront':
            return AnalysisViewType.hiplegSquatFront;
          case 'oneLegBackRight':
            return AnalysisViewType.hiplegOneLegBackRight;
          case 'oneLegBackLeft':
            return AnalysisViewType.hiplegOneLegBackLeft;
          case 'pkbRight':
            return AnalysisViewType.hiplegProneKneeBendingRight;
          case 'pkbLeft':
            return AnalysisViewType.hiplegProneKneeBendingLeft;
        }
        return AnalysisViewType.hiplegBack;
      case 'scoliosis':
        switch (_selectedViewType) {
          case 'front':
            return AnalysisViewType.scoliosisFront;
          case 'back':
            return AnalysisViewType.scoliosisBack;
          case 'bending':
            return AnalysisViewType.scoliosisBending;
        }
        return AnalysisViewType.scoliosisBack;
      case 'overheadSquat':
        switch (_selectedViewType) {
          case 'front':
            return AnalysisViewType.squatFront;
          case 'back':
            return AnalysisViewType.squatBack;
          case 'rightSide':
          case 'leftSide':
            return AnalysisViewType.squatSide;
        }
        return AnalysisViewType.squatFront;
      case 'slr':
        switch (_selectedViewType) {
          case 'rightSide':
            return AnalysisViewType.slrRight;
          case 'leftSide':
            return AnalysisViewType.slrLeft;
        }
        return AnalysisViewType.slrRight;
      default:
        return AnalysisViewType.postureFront;
    }
  }

  // =========================================================================
  // 파일 선택
  // =========================================================================

  Future<void> _pickFile() async {
    final isVideo = widget.analysisMode != DesktopAnalysisMode.static;

    final result = await FilePicker.platform.pickFiles(
      type: isVideo ? FileType.video : FileType.image,
      allowMultiple: false,
    );

    if (result == null || result.files.single.path == null) return;

    if (isVideo) {
      final trimResult =
          await _openVideoTrimmer(File(result.files.single.path!));
      if (trimResult == null) return;

      setState(() {
        _loadedFile = trimResult.file;
        _currentLandmarks = null;
        _angles = null;
        _diagnosisResults = null;
        _errorMessage = null;
        _decodedImage = null;
        _interpretation = null;
        _interpretationError = null;
      });
      return;
    }

    setState(() {
      _loadedFile = File(result.files.single.path!);
      _currentLandmarks = null;
      _angles = null;
      _diagnosisResults = null;
      _errorMessage = null;
      _decodedImage = null;
      _interpretation = null;
      _interpretationError = null;
    });

    await _loadAndDecodeImage(_loadedFile!);
  }

  Future<VideoTrimResult?> _openVideoTrimmer(File originalFile) async {
    try {
      return await Navigator.push<VideoTrimResult?>(
        context,
        MaterialPageRoute(
          builder: (context) => VideoTrimmerScreen(file: originalFile),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _errorMessage = 'Video trim failed: $e');
      }
      return null;
    }
  }

  Future<void> _loadAndDecodeImage(File file) async {
    try {
      final data = await file.readAsBytes();
      final image = await decodeImageFromList(data);
      if (mounted) {
        setState(() => _decodedImage = image);
      }
    } catch (e) {
      setState(() => _errorMessage = 'Failed to load image: $e');
    }
  }

  Future<void> _ensureVideoThumbnailAvailable(String videoPath) async {
    try {
      final testBytes = await VideoThumbnail.thumbnailData(
        video: videoPath,
        imageFormat: ImageFormat.JPEG,
        maxWidth: 32,
        timeMs: 0,
        quality: 30,
      );
      if (testBytes == null) {
        throw StateError('video_thumbnail returned no data.');
      }
    } on MissingPluginException {
      throw StateError(
          'video_thumbnail plugin is required for video analysis.');
    }
  }

  // =========================================================================
  // 포즈 분석 (서버 통신)
  // =========================================================================

  Future<void> _analyzePose() async {
    if (_loadedFile == null) return;

    final serverService = context.read<ServerConnectionService>();
    if (!serverService.isConnected) {
      // 서버 미연결 시 한 번 더 즉시 확인
      final connected = await serverService.checkNow();
      if (!connected) {
        setState(() => _errorMessage =
            'AI 서버에 연결할 수 없습니다.\n\n'
            '가능한 원인:\n'
            '• hpe-server.exe가 백신(Windows Defender)에 의해 차단됨\n'
            '• Visual C++ 재배포 패키지가 설치되지 않음\n'
            '• 서버가 아직 시작되지 않음 (잠시 후 다시 시도)\n\n'
            '해결 방법: Windows 보안 → 바이러스 및 위협 방지 → 제외 항목에 hpe-server 폴더 추가');
        return;
      }
    }

    setState(() {
      _isAnalyzing = true;
      _errorMessage = null;
    });

    try {
      if (widget.analysisMode == DesktopAnalysisMode.static) {
        final result = await _poseService.detectPose(_loadedFile!.path);

        if (result == null || !result.hasLandmarks) {
          setState(() {
            _isAnalyzing = false;
            _errorMessage = '포즈를 감지하지 못했습니다.\n사람이 잘 보이는 선명한 이미지를 사용해주세요.';
          });
          return;
        }

        setState(() {
          _currentLandmarks = result.toOffsetMap();
          _calculatePoseCenter();
        });

        _recalculateAngles();

        // 원본 AI 분석 결과 스냅샷 (세부조정 전 보존)
        _originalLandmarks = Map<int, Offset>.from(_currentLandmarks!);
        _originalAngles = _angles != null ? Map<String, double?>.from(_angles!) : null;
        _originalDiagnosisResults = _diagnosisResults != null
            ? List<AnalysisResult>.from(_diagnosisResults!)
            : null;
      } else {
        await _ensureVideoThumbnailAvailable(_loadedFile!.path);

        final result = await _poseService.detectPoseVideo(
          _loadedFile!.path,
          fps: widget.analysisMode == DesktopAnalysisMode.golf ? 10 : 5,
        );

        if (result == null || result.framesWithPose.isEmpty) {
          setState(() {
            _isAnalyzing = false;
            _errorMessage = '영상에서 포즈를 감지하지 못했습니다.\n사람이 잘 보이는 영상을 사용해주세요.';
          });
          return;
        }

        final firstPose = result.framesWithPose.first.poseResult!;
        setState(() {
          _currentLandmarks = firstPose.toOffsetMap();
          _calculatePoseCenter();
        });

        _recalculateAngles();

        // 원본 AI 분석 결과 스냅샷 (세부조정 전 보존)
        _originalLandmarks = Map<int, Offset>.from(_currentLandmarks!);
        _originalAngles = _angles != null ? Map<String, double?>.from(_angles!) : null;
        _originalDiagnosisResults = _diagnosisResults != null
            ? List<AnalysisResult>.from(_diagnosisResults!)
            : null;
      }
    } catch (e) {
      final message = e is StateError ? e.message : 'Analysis failed: $e';
      setState(() => _errorMessage = message);
    } finally {
      if (mounted) {
        setState(() => _isAnalyzing = false);
      }
    }
  }

  void _calculatePoseCenter() {
    if (_currentLandmarks == null || _currentLandmarks!.isEmpty) return;
    double minX = double.infinity;
    double maxX = double.negativeInfinity;
    _currentLandmarks!.forEach((_, offset) {
      if (offset.dx < minX) minX = offset.dx;
      if (offset.dx > maxX) maxX = offset.dx;
    });
    _poseCenterX = (minX == double.infinity) ? 0.0 : (minX + maxX) / 2;
  }

  // =========================================================================
  // 방향별 각도 계산 & 진단
  // (edit_image_screen.dart의 _calculateAngles 메서드를 그대로 이식)
  // =========================================================================

  void _recalculateAngles() {
    if (_currentLandmarks == null || _currentLandmarks!.isEmpty) return;

    final calculator = AngleCalculator.fromCorrection(_currentLandmarks!);
    final viewType = _getAnalysisViewType();
    final angles =
        _calculateViewSpecificAngles(calculator, viewType, _currentLandmarks);

    final l10n = AppLocalizations.of(context);
    List<AnalysisResult>? diagnosis;
    if (l10n != null) {
      diagnosis = DiagnosisService.diagnose(
        angles,
        l10n,
        isCorrected: true,
        correctedLandmarks: _currentLandmarks,
      );
    }

    setState(() {
      _angles = angles;
      _diagnosisResults = diagnosis;
    });
  }

  /// 원본 AI 분석 결과(result_table/photo) + 세부조정 결과(control_result_table/photo) 병합.
  /// 1. 병합 랜드마크로 해당 뷰의 모든 표준 각도를 완전히 재계산
  /// 2. 커스텀 랜드마크(33+) 존재 시 커스텀 각도 추가
  /// 3. 커스텀 값 존재 시 대응 표준 값 제거 (중복 방지)
  /// 4. 커스텀 없으면 기존 표준 값 그대로 사용
  ({
    Map<int, Offset> mergedLandmarks,
    Map<String, double?> mergedAngles,
    List<AnalysisResult>? mergedDiagnosis,
  }) _mergeResults() {
    // 원본이 없으면 (분석시작 후 바로 완료) 현재 상태 그대로 반환
    if (_originalLandmarks == null || _originalAngles == null) {
      return (
        mergedLandmarks: Map<int, Offset>.from(_currentLandmarks ?? {}),
        mergedAngles: Map<String, double?>.from(_angles ?? {}),
        mergedDiagnosis: _diagnosisResults != null
            ? List<AnalysisResult>.from(_diagnosisResults!)
            : null,
      );
    }

    // ── 랜드마크 병합: 원본(0-32) + 현재(세부조정 좌표 + 커스텀 33+) ──
    final mergedLandmarks = Map<int, Offset>.from(_originalLandmarks!);
    if (_currentLandmarks != null) {
      mergedLandmarks.addAll(_currentLandmarks!); // 현재가 덮어쓰기
    }

    // ── 각도 병합: 병합 랜드마크로 모든 표준 각도를 완전히 재계산 ──
    // _calculateViewSpecificAngles 는 표준 각도 + 커스텀 각도 + 중복 제거를 모두 처리
    final calculator = AngleCalculator.fromCorrection(mergedLandmarks);
    final viewType = _getAnalysisViewType();
    final mergedAngles = _calculateViewSpecificAngles(
      calculator, viewType, mergedLandmarks,
    );

    // ── 진단 재계산 ──
    final l10n = AppLocalizations.of(context);
    List<AnalysisResult>? mergedDiagnosis;
    if (l10n != null) {
      mergedDiagnosis = DiagnosisService.diagnose(
        mergedAngles,
        l10n,
        isCorrected: true,
        correctedLandmarks: mergedLandmarks,
      );
    }

    return (
      mergedLandmarks: mergedLandmarks,
      mergedAngles: mergedAngles,
      mergedDiagnosis: mergedDiagnosis,
    );
  }

  /// edit_image_screen.dart 166~531행의 _calculateAngles() 로직 완전 이식
  Map<String, double?> _calculateViewSpecificAngles(
    AngleCalculator calculator,
    AnalysisViewType viewType,
    Map<int, Offset>? customLandmarks,
  ) {
    final angles = <String, double?>{};

    // isLeftVisible 판별: 선택된 뷰 타입에 따라 결정
    // leftSide = 좌측이 카메라에 보임 → 좌측 랜드마크 사용 (useLeft: true)
    // rightSide = 우측이 카메라에 보임 → 우측 랜드마크 사용 (useLeft: false)
    final bool isLeftVisible = _selectedViewType == 'leftSide' ||
        _selectedViewType == 'leftBending' ||
        _selectedViewType == 'oneLegBackLeft' ||
        _selectedViewType == 'pkbLeft';

    switch (viewType) {
      case AnalysisViewType.postureFront:
        angles['EEA(eye)'] = calculator.calculateEEA_eye();
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['MMA'] = calculator.calculateMMA();
        angles['SSA'] = calculator.calculateSSA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['WESA_LEFT'] = calculator.calculateCarryingAngle(useLeft: true);
        angles['WESA_RIGHT'] =
            calculator.calculateCarryingAngle(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        break;

      case AnalysisViewType.postureBack:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['WESA_LEFT'] = calculator.calculateCarryingAngle(useLeft: true);
        angles['WESA_RIGHT'] =
            calculator.calculateCarryingAngle(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['KAHA_LEFT'] = calculator.calculateKAHA(useLeft: true);
        angles['KAHA_RIGHT'] = calculator.calculateKAHA(useLeft: false);
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        break;

      case AnalysisViewType.postureSide:
        angles['CVA'] = calculator.calculateCVA();
        angles['CMA'] = calculator.calculateCMA();
        angles['CLA'] = calculator.calculateCLA();
        angles['TKA'] = calculator.calculateTKA();
        angles['LLA'] = calculator.calculateLLA();
        angles['PTA'] = calculator.calculatePTA();
        angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
        angles['WESA'] =
            calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
        angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
        angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
        angles['KAFA(AA)'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        angles['FA'] = calculator.calculateFA(useLeft: isLeftVisible);
        // 커스텀 랜드마크(33+)가 실제 존재할 때만 해당 각도 추가
        if (customLandmarks != null &&
            customLandmarks.keys.any((k) => k >= 33)) {
          final customAngles =
              AngleCalculator.calculateAllAngles(customLandmarks);
          // 자세분석 측면에 관련된 커스텀 각도만 필터
          const postureSideCustomKeys = {
            'PelvicTilt', 'Custom_LLA', 'Custom_TKA',
            'Custom_CVA', 'Custom_CLA', 'SwayRatio',
          };
          for (final key in postureSideCustomKeys) {
            if (customAngles.containsKey(key)) {
              angles[key] = customAngles[key];
            }
          }
          // 커스텀 값이 있으면 대응하는 표준 값 제거 (중복 방지)
          if (angles.containsKey('Custom_CVA')) angles.remove('CVA');
          if (angles.containsKey('Custom_CLA')) angles.remove('CLA');
          if (angles.containsKey('Custom_LLA')) angles.remove('LLA');
          if (angles.containsKey('Custom_TKA')) angles.remove('TKA');
        }
        break;

      case AnalysisViewType.headneckFront:
        angles['NMA'] = calculator.calculateNMA();
        angles['EEA(eye)'] = calculator.calculateEEA_eye();
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['MMA'] = calculator.calculateMMA();
        angles['SSA'] = calculator.calculateSSA();
        break;

      case AnalysisViewType.headneckBack:
        angles['ASA_LEFT'] = calculator.calculateASA(useLeft: true);
        angles['ASA_RIGHT'] = calculator.calculateASA(useLeft: false);
        break;

      case AnalysisViewType.headneckSide:
        angles['CVA'] = calculator.calculateCVA();
        angles['CMA'] = calculator.calculateCMA();
        angles['CLA'] = calculator.calculateCLA();
        // 커스텀 랜드마크(33+)가 실제 존재할 때만 해당 각도 추가
        if (customLandmarks != null &&
            customLandmarks.keys.any((k) => k >= 33)) {
          final customAngles =
              AngleCalculator.calculateAllAngles(customLandmarks);
          if (customAngles.containsKey('Custom_CVA')) {
            angles['Custom_CVA'] = customAngles['Custom_CVA'];
            angles.remove('CVA'); // 중복 방지
          }
          if (customAngles.containsKey('Custom_CLA')) {
            angles['Custom_CLA'] = customAngles['Custom_CLA'];
            angles.remove('CLA'); // 중복 방지
          }
        }
        break;

      case AnalysisViewType.headneckBending:
        angles['HNA'] = calculator.calculateHNA();
        angles['ASA_LEFT'] = calculator.calculateASA(useLeft: true);
        angles['ASA_RIGHT'] = calculator.calculateASA(useLeft: false);
        break;

      case AnalysisViewType.hiplegBack:
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        angles['FA_LEFT'] = calculator.calculateFPA(useLeft: true);
        angles['FA_RIGHT'] = calculator.calculateFPA(useLeft: false);
        break;

      case AnalysisViewType.hiplegSquatFront:
        angles['WWA'] = calculator.calculateWWA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['VA(norse)'] = calculator.calculateVA_norse();
        angles['HAA_LEFT'] = calculator.calculateHAA(useLeft: true);
        angles['HAA_RIGHT'] = calculator.calculateHAA(useLeft: false);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['KAFA(AA)_LEFT'] = calculator.calculateKAFA(useLeft: true);
        angles['KAFA(AA)_RIGHT'] = calculator.calculateKAFA(useLeft: false);
        angles['Q_ANGLE_LEFT'] = calculator.calculateQAngle(useLeft: true);
        angles['Q_ANGLE_RIGHT'] = calculator.calculateQAngle(useLeft: false);
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        break;

      case AnalysisViewType.hiplegOneLegBackRight:
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        angles['FemurRotation_RIGHT'] =
            calculator.calculateFemurRotation(useLeft: false);
        break;

      case AnalysisViewType.hiplegOneLegBackLeft:
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        angles['FemurRotation_LEFT'] =
            calculator.calculateFemurRotation(useLeft: true);
        break;

      case AnalysisViewType.hiplegProneKneeBendingRight:
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        break;

      case AnalysisViewType.hiplegProneKneeBendingLeft:
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        break;

      case AnalysisViewType.scoliosisFront:
        angles['EEA(eye)'] = calculator.calculateEEA_eye();
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        break;

      case AnalysisViewType.scoliosisBack:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        break;

      case AnalysisViewType.scoliosisBending:
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['LHA'] = calculator.calculateLHA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        break;

      case AnalysisViewType.squatFront:
        angles['VA(norse)'] = calculator.calculateVA_norse();
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['WWA'] = calculator.calculateWWA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['HAA_LEFT'] = calculator.calculateHAA(useLeft: true);
        angles['HAA_RIGHT'] = calculator.calculateHAA(useLeft: false);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['KneePosition_LEFT'] =
            calculator.calculateKneePosition(useLeft: true);
        angles['KneePosition_RIGHT'] =
            calculator.calculateKneePosition(useLeft: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['KAFA(AA)_LEFT'] = calculator.calculateKAFA(useLeft: true);
        angles['KAFA(AA)_RIGHT'] = calculator.calculateKAFA(useLeft: false);
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        angles['FPPA_LEFT'] = calculator.calculateFPPA(useLeft: true);
        angles['FPPA_RIGHT'] = calculator.calculateFPPA(useLeft: false);
        break;

      case AnalysisViewType.squatBack:
        angles['WWA'] = calculator.calculateWWA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['HAA_LEFT'] = calculator.calculateHAA(useLeft: true);
        angles['HAA_RIGHT'] = calculator.calculateHAA(useLeft: false);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['PelvicTilt_LEFT'] =
            calculator.calculatePelvicTiltBackView(useLeft: true);
        angles['PelvicTilt_RIGHT'] =
            calculator.calculatePelvicTiltBackView(useLeft: false);
        angles['KAFA(AA)_LEFT'] = calculator.calculateKAFA(useLeft: true);
        angles['KAFA(AA)_RIGHT'] = calculator.calculateKAFA(useLeft: false);
        angles['HeelRise_LEFT'] = calculator.calculateHeelRise(useLeft: true);
        angles['HeelRise_RIGHT'] = calculator.calculateHeelRise(useLeft: false);
        if (angles['HeelRise_LEFT'] != null &&
            angles['HeelRise_RIGHT'] != null) {
          angles['HeelRise'] =
              (angles['HeelRise_LEFT']! + angles['HeelRise_RIGHT']!) / 2;
        }
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        break;

      case AnalysisViewType.squatSide:
        angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
        angles['LLA'] = calculator.calculateLLA();
        angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
        angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
        angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        angles['HipFlexionDepth'] =
            calculator.calculateHipFlexionDepth(useLeft: isLeftVisible);
        angles['ShoulderFlexion'] =
            calculator.calculateShoulderFlexion(useLeft: isLeftVisible);
        angles['TorsoTibiaDiff_LEFT'] =
            calculator.calculateTorsoTibiaDiff(useLeft: true);
        angles['TorsoTibiaDiff_RIGHT'] =
            calculator.calculateTorsoTibiaDiff(useLeft: false);
        if (isLeftVisible) {
          angles['Dorsiflexion_LEFT'] =
              calculator.calculateAnkleDorsiflexion(useLeft: true);
        } else {
          angles['Dorsiflexion_RIGHT'] =
              calculator.calculateAnkleDorsiflexion(useLeft: false);
        }
        if (customLandmarks != null) {
          angles['PelvicTilt'] =
              AngleCalculator.calculatePelvicTiltAngle(customLandmarks);
        }
        break;

      case AnalysisViewType.slrRight:
        angles['SLR_Angle_RIGHT'] =
            calculator.calculateSLRAngle(useLeft: false);
        break;

      case AnalysisViewType.slrLeft:
        angles['SLR_Angle_LEFT'] = calculator.calculateSLRAngle(useLeft: true);
        break;

      // 동적 분석 뷰 타입들 (보행/골프/움직임)
      case AnalysisViewType.movementFront:
      case AnalysisViewType.golfFront:
      case AnalysisViewType.golfBack:
      case AnalysisViewType.golfSide:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['WESA_LEFT'] =
            calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] =
            calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        break;

      case AnalysisViewType.movementBack:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['WESA_LEFT'] =
            calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] =
            calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['KAFA_LEFT'] = calculator.calculateKAFA(useLeft: true);
        angles['KAFA_RIGHT'] = calculator.calculateKAFA(useLeft: false);
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        break;

      case AnalysisViewType.movementSide:
        angles['HeadLevel'] =
            calculator.calculateHeadLevelAngle(useLeft: isLeftVisible);
        angles['WESA'] =
            calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
        angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
        angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
        angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
        angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        break;

      case AnalysisViewType.gaitFront:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['WESA_LEFT'] =
            calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] =
            calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        break;

      case AnalysisViewType.gaitBack:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['WESA_LEFT'] =
            calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] =
            calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['KAFA_LEFT'] = calculator.calculateKAFA(useLeft: true);
        angles['KAFA_RIGHT'] = calculator.calculateKAFA(useLeft: false);
        angles['AHA_LEFT'] = calculator.calculateAHA(useLeft: true);
        angles['AHA_RIGHT'] = calculator.calculateAHA(useLeft: false);
        break;

      case AnalysisViewType.gaitSide:
        angles['WESA'] =
            calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
        angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
        angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
        angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
        angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        break;

      default:
        final allAngles =
            AngleCalculator.calculateAllAngles(_currentLandmarks!);
        angles.addAll(allAngles.map((k, v) => MapEntry(k, v as double?)));
        break;
    }

    return angles;
  }

  // =========================================================================
  // 마우스 드래그 보정
  // =========================================================================

  int? _findNearestLandmark(Offset position, Size displaySize, Size imageSize) {
    if (_currentLandmarks == null || _decodedImage == null) return null;

    double minDistance = double.infinity;
    int? nearestId;

    final double scaleX = displaySize.width / imageSize.width;
    final double scaleY = displaySize.height / imageSize.height;
    final double scale = min(scaleX, scaleY);
    final double offsetX = (displaySize.width - imageSize.width * scale) / 2;
    final double offsetY = (displaySize.height - imageSize.height * scale) / 2;

    for (var entry in _currentLandmarks!.entries) {
      final p = entry.value;
      final screenPoint =
          Offset(p.dx * scale + offsetX, p.dy * scale + offsetY);
      final dist = (position - screenPoint).distance;

      if (dist < minDistance && dist <= _touchThreshold) {
        minDistance = dist;
        nearestId = entry.key;
      }
    }
    return nearestId;
  }

  void _updateLandmarkPosition(
    Offset targetScreenPosition,
    Size displaySize,
    Size imageSize,
  ) {
    if (_draggingLandmarkId == null) return;

    final double scaleX = displaySize.width / imageSize.width;
    final double scaleY = displaySize.height / imageSize.height;
    final double scale = min(scaleX, scaleY);
    final double offsetX = (displaySize.width - imageSize.width * scale) / 2;
    final double offsetY = (displaySize.height - imageSize.height * scale) / 2;

    final double newImageX = (targetScreenPosition.dx - offsetX) / scale;
    final double newImageY = (targetScreenPosition.dy - offsetY) / scale;

    setState(() {
      _currentLandmarks![_draggingLandmarkId!] = Offset(newImageX, newImageY);
    });

    _recalculateAngles();
  }

  // =========================================================================
  // 정밀보정 (LandmarkEditScreen으로 이동)
  // =========================================================================

  Future<void> _openPreciseCorrection() async {
    if (_loadedFile == null || _currentLandmarks == null) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LandmarkEditScreen(
          imageFile: _loadedFile!,
          initialLandmarks: _currentLandmarks,
        ),
      ),
    );

    if (result != null && result is Map<int, Offset> && mounted) {
      setState(() {
        _currentLandmarks = result;
        _calculatePoseCenter();
      });
      _recalculateAngles();
    }
  }

  // =========================================================================
  // Android 동일 분석 overlay painter 생성 (live 화면용)
  // =========================================================================

  /// 분석 결과가 있을 때 AnalysisPainter / CustomAnalysisPainter 를 생성하여 반환.
  /// _DesktopLandmarkPainter 의 overlayPainter 에 전달 → 안드로이드와 동일한 오버레이 렌더링.
  CustomPainter? _buildAnalysisOverlayPainter(
      AppLocalizations l10n, Size imageSize, {double displayScale = 1.0}) {
    if (_angles == null || _currentLandmarks == null) return null;

    final viewType = _getAnalysisViewType();
    final correctedLm = Map<int, Offset>.from(_currentLandmarks!);

    // 우측 뷰 여부 판별 (painter에 전달하여 올바른 랜드마크 사용)
    final bool? forceRightSide = (_selectedViewType == 'rightSide' ||
            _selectedViewType == 'rightBending' ||
            _selectedViewType == 'oneLegBackRight' ||
            _selectedViewType == 'pkbRight')
        ? true
        : (_selectedViewType == 'leftSide' ||
                _selectedViewType == 'leftBending' ||
                _selectedViewType == 'oneLegBackLeft' ||
                _selectedViewType == 'pkbLeft')
            ? false
            : null; // front/back 등은 자동 감지

    // 측면 커스텀 뷰에서는 CustomAnalysisPainter 사용 (Android와 동일)
    final shouldUseCustomPainter = correctedLm.isNotEmpty &&
        (viewType == AnalysisViewType.postureSide ||
            viewType == AnalysisViewType.headneckSide);

    if (shouldUseCustomPainter) {
      return CustomAnalysisPainter(
        correctedLandmarks: correctedLm,
        angles: _angles!,
        viewType: viewType,
        imageSize: imageSize,
        l10n: l10n,
        showLabels: true,
        displayScale: displayScale,
        forceRightSide: forceRightSide,
      );
    }

    return AnalysisPainter(
      angles: _angles!,
      viewType: viewType,
      imageSize: imageSize,
      l10n: l10n,
      correctedLandmarks: correctedLm,
      showLabels: true,
      displayScale: displayScale,
      forceRightSide: forceRightSide,
    );
  }

  // =========================================================================
  // 현재 뷰 결과 저장
  // =========================================================================

  Future<void> _saveCurrentView() async {
    if (_currentLandmarks == null || _angles == null) return;
    if (_decodedImage == null) return;

    final viewTypes = _getAvailableViewTypes();
    final currentView = viewTypes.firstWhere(
      (v) => v['key'] == _selectedViewType,
      orElse: () => viewTypes.first,
    );

    // ── 원본 + 세부조정 결과 병합 ──
    final merged = _mergeResults();

    // ── RepaintBoundary 캡처: 병합된 오버레이 포함 이미지 ──
    // 1) 병합 데이터로 임시 교체 (오버레이가 병합 결과로 렌더링되도록)
    // 2) captureMode ON → landmark 점/라벨 숨김
    // 3) RepaintBoundary.toImage() 로 캡처
    // 4) 원래 live 상태 복원
    final savedLandmarks = _currentLandmarks;
    final savedAngles = _angles;
    final savedDiagnosis = _diagnosisResults;

    Uint8List? imageBytes;
    try {
      setState(() {
        _currentLandmarks = merged.mergedLandmarks;
        _angles = merged.mergedAngles;
        _diagnosisResults = merged.mergedDiagnosis;
        _captureMode = true;
      });
      await Future.delayed(const Duration(milliseconds: 150)); // repaint 대기

      final boundary = _repaintKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary != null) {
        final capturedImage = await boundary.toImage(pixelRatio: 2.0);
        final byteData =
            await capturedImage.toByteData(format: ui.ImageByteFormat.png);
        if (byteData != null) {
          imageBytes = byteData.buffer.asUint8List();
        }
      }
    } catch (e) {
      debugPrint('RepaintBoundary capture failed: $e');
    } finally {
      if (mounted) {
        setState(() {
          // live 상태 복원
          _currentLandmarks = savedLandmarks;
          _angles = savedAngles;
          _diagnosisResults = savedDiagnosis;
          _captureMode = false;
        });
      }
    }

    // 캡처 실패 시 원본 파일 바이트로 폴백
    if (imageBytes == null) {
      try {
        if (_loadedFile != null && _loadedFile!.existsSync()) {
          imageBytes = await _loadedFile!.readAsBytes();
        }
      } catch (e) {
        debugPrint('Image read fallback failed: $e');
      }
    }

    setState(() {
      _viewResults[_selectedViewType] = DesktopViewResult(
        viewKey: _selectedViewType,
        viewLabel: currentView['label']!,
        angles: merged.mergedAngles,
        analyzedImageBytes: imageBytes,
        landmarks: merged.mergedLandmarks,
        loadedFile: _loadedFile,
        decodedImage: _decodedImage,
        diagnosisResults: merged.mergedDiagnosis,
      );
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${currentView['label']} saved'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // =========================================================================
  // PDF 생성 — 안드로이드 앱과 동일한 레이아웃
  // 구조: [1] 환자 정보 다이얼로그 → [2] 진단 결과 페이지 (체형 박스+표) → [3] 분석 이미지 뷰 페이지
  // 움직임 분석 구조: [1] 각도 범위 요약 → [2] 주요 장면 → [3] 평균 주기 그래프
  // =========================================================================

  // ── 움직임 분석 PDF 생성 (Android movement_result_screen.dart 동일 구조) ─

  /// 해부학적 순서 정렬 (머리→목→어깨→팔꿈치→허리→골반→무릎→발목→발)
  static const List<String> _anatomicalAngleOrder = [
    // 머리·목
    'HeadLevel', 'EEA(eye)', 'AAA(ear)', 'MMA', 'NMA', 'VA(norse)',
    'CMA', 'Custom_CVA', 'CVA', 'Custom_CLA', 'CLA', 'HNA',
    // 어깨
    'SSA', 'ASA',
    // 등·허리 (표준+커스텀)
    'Custom_TKA', 'TKA', 'ESHA', 'ESHA_RIGHT', 'ESHA_LEFT',
    'HAA', 'HAA_LEFT', 'HAA_RIGHT',
    'EEA(elbow)', 'WESA', 'WESA_RIGHT', 'WESA_LEFT', 'WWA',
    // 허리·골반
    'Custom_LLA', 'LLA', 'LHA', 'PelvicTilt', 'PTA', 'SwayRatio',
    // 엉덩이·고관절
    'HHA', 'SHKA', 'SHKA_RIGHT', 'SHKA_LEFT',
    'HHK', 'HHK_RIGHT', 'HHK_LEFT',
    'FemurRotation', 'SLR_Angle',
    // 무릎
    'KKA', 'HKAA', 'HKAA_RIGHT', 'HKAA_LEFT',
    'KVA', 'KVA_RIGHT', 'KVA_LEFT',
    'Q_ANGLE', 'Q_ANGLE_LEFT', 'Q_ANGLE_RIGHT', 'KneePosition',
    // 발목·발
    'AAA(ankle)', 'KAFA', 'KAFA_RIGHT', 'KAFA_LEFT',
    'KAFA(AA)', 'KAFA(AA)_LEFT', 'KAFA(AA)_RIGHT',
    'KAHA', 'AHA', 'AHA_RIGHT', 'AHA_LEFT',
    'HeelRise', 'FA', 'FA_RIGHT', 'FA_LEFT', 'FFA',
  ];

  static const List<String> _graphAngleOrder = ['WESA', 'ESHA', 'SHKA', 'HKAA', 'KAFA'];

  List<String> _sortKeysAnatomically(List<String> keys, AppLocalizations l10n) {
    final keySet = keys.toSet();
    final sorted = <String>[];
    for (final a in _anatomicalAngleOrder) {
      if (keySet.remove(a)) sorted.add(a);
    }
    final remaining = keySet.toList()
      ..sort((a, b) => _getAngleDisplayNameDesktop(l10n, a)
          .compareTo(_getAngleDisplayNameDesktop(l10n, b)));
    sorted.addAll(remaining);
    return sorted;
  }

  List<String> _sortGraphAngleKeys(List<String> keys) {
    final sorted = <String>[];
    for (final k in _graphAngleOrder) {
      if (keys.contains(k)) sorted.add(k);
    }
    final rest = keys.where((k) => !_graphAngleOrder.contains(k)).toList()..sort();
    sorted.addAll(rest);
    return sorted;
  }

  /// 움직임 PDF 용 각도 값 포맷 (movement_result_screen.dart 동일)
  String _formatMovementAngleValueDesktop(AppLocalizations l10n, String key, double? value) {
    if (value == null) return 'N/A';
    if (key.contains('Level') || key.contains('EEA(eye)') || key.contains('AAA(ear)') ||
        key.contains('MMA') || key.contains('SSA') || key.contains('EEA(elbow)') ||
        key.contains('WWA') || key.contains('HHA') || key.contains('KKA') ||
        (key.contains('AAA(ankle)') && !key.contains('Heel')) || key.contains('FFA')) {
      final cmp = value > 1.0 ? ' (R > L)' : value < -1.0 ? ' (L > R)' : '';
      return '${value.abs().toStringAsFixed(1)}°$cmp';
    }
    if (key.contains('AHA')) {
      return value == 1.0 ? l10n.outside : value == -1.0 ? l10n.inside : l10n.neutral;
    }
    return '${value.toStringAsFixed(1)}°';
  }

  /// 평균 주기 계산 (movement_result_screen.dart 동일)
  Map<String, List<double>> _calculateAverageCyclesDesktop(
      List<MovementCycleResult>? cycles) {
    if (cycles == null || cycles.isEmpty) return {};
    final allKeys = cycles.first.angleSeries.keys.toList();
    final result = <String, List<double>>{};
    for (final key in allKeys) {
      final maxLen = cycles
          .map((c) => c.angleSeries[key]?.length ?? 0)
          .reduce(max);
      if (maxLen == 0) continue;
      final normalized = <List<double>>[];
      for (final cycle in cycles) {
        final original = cycle.angleSeries[key];
        if (original == null || original.isEmpty) continue;
        final norm = List<double>.filled(maxLen, 0.0);
        for (int i = 0; i < maxLen; i++) {
          final t = maxLen > 1 ? i / (maxLen - 1) : 0.0;
          final idx = (t * (original.length - 1)).round();
          norm[i] = original[idx];
        }
        normalized.add(norm);
      }
      if (normalized.isEmpty) continue;
      final avg = List<double>.filled(maxLen, 0.0);
      for (int i = 0; i < maxLen; i++) {
        avg[i] = normalized.map((n) => n[i]).reduce((a, b) => a + b) / normalized.length;
      }
      result[key] = avg;
    }
    return result;
  }

  /// 움직임 분석 PDF 페이지 빌드 (Android PDF 와 동일한 구조)
  /// - 페이지 1: 각도 범위 요약 (min/max 3열 표)
  /// - 페이지 2+: 주요 장면 (키프레임 2×2 그리드, 4장/페이지)
  /// - 마지막 페이지: 평균 주기 그래프 (2개/페이지)
  Future<void> _buildMovementPdfPages(
    pw.Document pdf,
    pw.Font ttf,
    pw.PageTheme pageTheme,
    pw.BuildCallback buildHeader,
    pw.BuildCallback buildFooter,
    AppLocalizations l10n,
  ) async {
    final serverService = context.read<ServerConnectionService>();
    final videoService = DesktopVideoAnalysisService();

    final movementResult = await videoService.analyzeVideo(
      videoPath: _loadedFile!.path,
      viewType: _getAnalysisViewType(),
      exerciseId: widget.analysisType,
      serverUrl: serverService.serverUrl,
      l10n: l10n,
      fps: widget.analysisMode == DesktopAnalysisMode.golf ? 10 : 5,
    );

    if (movementResult == null) {
      throw StateError('Movement analysis failed. Cannot generate PDF.');
    }

    if (movementResult.failedKeys.isNotEmpty) {
      // Don't await this, just show the dialog and continue
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.keyframeGenerationFailed),
          content: Text(
            '${l10n.keyframeGenerationFailedMessage}\n\n'
            'Failed for: ${movementResult.failedKeys.join(', ')}',
          ),
          actions: [
            TextButton(
              child: Text(l10n.ok),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      );
    }

    // 정렬된 각도 키
    final allAngleKeys = {
      ...movementResult.minAngles.keys,
      ...movementResult.maxAngles.keys,
    }.toList();
    final sortedKeys = _sortKeysAnatomically(allAngleKeys, l10n);

    // 키프레임 이미지 사전 로드
    final Map<String, pw.ImageProvider?> keyframeImages = {};
    for (final key in sortedKeys) {
      final minPath = movementResult.minAngleFramePaths[key];
      if (minPath != null && minPath.isNotEmpty) {
        try {
          keyframeImages['min_$key'] =
              pw.MemoryImage(await File(minPath).readAsBytes());
        } catch (_) {}
      }
      final maxPath = movementResult.maxAngleFramePaths[key];
      if (maxPath != null && maxPath.isNotEmpty) {
        try {
          keyframeImages['max_$key'] =
              pw.MemoryImage(await File(maxPath).readAsBytes());
        } catch (_) {}
      }
    }

    // 평균 주기 계산
    final avgCycles = _calculateAverageCyclesDesktop(movementResult.movementCycles);
    final graphKeys = _sortGraphAngleKeys(avgCycles.keys.toList());

    // ── 카드 레이아웃 상수 (A4 기준) ────────────────────────────────────
    // A4 가용폭 535pt, 카드 2열 → 카드폭 ≈ 252pt, 높이 = 폭 / 0.8
    const double cardWidth = 252.0;
    const double cardHeight = cardWidth / 0.8; // ≈ 315pt (이미지+텍스트)

    // ── 페이지 1: 각도 범위 요약 ─────────────────────────────────────────
    pdf.addPage(pw.MultiPage(
      pageTheme: pageTheme,
      header: buildHeader,
      footer: buildFooter,
      build: (pw.Context ctx) {
        final data = sortedKeys.map((key) => [
              _getAngleDisplayNameDesktop(l10n, key),
              _formatMovementAngleValueDesktop(
                  l10n, key, movementResult.minAngles[key]),
              _formatMovementAngleValueDesktop(
                  l10n, key, movementResult.maxAngles[key]),
            ]).toList();

        return [
          pw.Header(
            level: 1,
            text: l10n.angleRangeSummary,
            textStyle: pw.TextStyle(
                font: ttf, fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.TableHelper.fromTextArray(
            headers: [l10n.measurementItem, l10n.minAngle, l10n.maxAngle],
            data: data,
            headerStyle: pw.TextStyle(
                font: ttf,
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
                color: PdfColors.white),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
            cellStyle: pw.TextStyle(font: ttf, fontSize: 9),
            cellAlignment: pw.Alignment.centerLeft,
            cellAlignments: {
              1: pw.Alignment.centerRight,
              2: pw.Alignment.centerRight,
            },
            border:
                pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
            columnWidths: {
              0: const pw.FlexColumnWidth(2.5),
              1: const pw.FlexColumnWidth(1.5),
              2: const pw.FlexColumnWidth(1.5),
            },
          ),
        ];
      },
    ));

    // ── 페이지 2+: 주요 장면 (2×2 그리드 카드) ───────────────────────────
    // 키마다 min / max 카드 생성 → 페이지당 4장
    final List<pw.Widget> allCards = [];
    for (final key in sortedKeys) {
      final minTitle = '${_getAngleDisplayNameDesktop(l10n, key)} (Min)';
      final maxTitle = '${_getAngleDisplayNameDesktop(l10n, key)} (Max)';
      final minValText = _formatMovementAngleValueDesktop(
          l10n, key, movementResult.minAngles[key]);
      final maxValText = _formatMovementAngleValueDesktop(
          l10n, key, movementResult.maxAngles[key]);

      allCards.add(_buildMovementKeyFrameCard(
          minTitle, keyframeImages['min_$key'], minValText, ttf, l10n,
          width: cardWidth, height: cardHeight));
      allCards.add(_buildMovementKeyFrameCard(
          maxTitle, keyframeImages['max_$key'], maxValText, ttf, l10n,
          width: cardWidth, height: cardHeight));
    }

    if (allCards.isNotEmpty) {
      // 4장씩 페이지 분할
      final pages = <List<pw.Widget>>[];
      for (int i = 0; i < allCards.length; i += 4) {
        pages.add(allCards.sublist(i, min(i + 4, allCards.length)));
      }

      pdf.addPage(pw.MultiPage(
        pageTheme: pageTheme,
        header: buildHeader,
        footer: buildFooter,
        build: (pw.Context ctx) {
          final widgets = <pw.Widget>[];
          widgets.add(pw.Header(
            level: 1,
            text: l10n.keyFramesTitle,
            textStyle: pw.TextStyle(
                font: ttf, fontSize: 18, fontWeight: pw.FontWeight.bold),
          ));

          for (int p = 0; p < pages.length; p++) {
            if (p > 0) widgets.add(pw.NewPage());
            final pageCards = pages[p];
            // 2열 그리드: 2장씩 Row
            for (int r = 0; r < pageCards.length; r += 2) {
              widgets.add(pw.Align(
                alignment: pw.Alignment.center,
                child: pw.Row(
                  mainAxisSize: pw.MainAxisSize.min,
                  children: [
                    pageCards[r],
                    if (r + 1 < pageCards.length) ...[
                      pw.SizedBox(width: 8),
                      pageCards[r + 1],
                    ],
                  ],
                ),
              ));
              widgets.add(pw.SizedBox(height: 8));
            }
          }
          return widgets;
        },
      ));
    }

    // ── 마지막 페이지: 평균 주기 그래프 ──────────────────────────────────
    if (graphKeys.isNotEmpty) {
      pdf.addPage(pw.MultiPage(
        pageTheme: pageTheme,
        header: buildHeader,
        footer: buildFooter,
        build: (pw.Context ctx) {
          final widgets = <pw.Widget>[];
          widgets.add(pw.Header(
            level: 1,
            text: l10n.averageCycleGraphs,
            textStyle: pw.TextStyle(
                font: ttf, fontSize: 18, fontWeight: pw.FontWeight.bold),
          ));

          for (final key in graphKeys) {
            final avgData = avgCycles[key];
            if (avgData == null || avgData.isEmpty) continue;

            // SHKA, KAFA 앞에 페이지 브레이크 (Android 동일)
            if (key.contains('SHKA') || key.contains('KAFA')) {
              widgets.add(pw.NewPage());
            }

            double minY = avgData.reduce(min);
            double maxY = avgData.reduce(max);
            if (minY == maxY) { minY -= 10; maxY += 10; }
            else { minY = (minY / 5).floor() * 5.0 - 5; maxY = (maxY / 5).ceil() * 5.0 + 5; }
            double interval = ((maxY - minY) / 4).ceilToDouble();
            if (interval <= 0) interval = 1;

            final spots = avgData.asMap().entries.map((e) => _PdfChartPoint(
                (e.key / max(1, avgData.length - 1)) * 100, e.value)).toList();

            widgets.add(pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 20),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    _getAngleDisplayNameDesktop(l10n, key),
                    style: pw.TextStyle(
                        font: ttf,
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 14),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Container(
                    height: 200,
                    child: pw.Chart(
                      grid: pw.CartesianGrid(
                        xAxis: pw.FixedAxis([0, 25, 50, 75, 100],
                            divisions: true, format: (v) => '${v.toInt()}%'),
                        yAxis: pw.FixedAxis([
                          minY, minY + interval, minY + interval * 2,
                          minY + interval * 3, maxY,
                        ], divisions: true, format: (v) => v.toStringAsFixed(0)),
                      ),
                      datasets: [
                        pw.LineDataSet<_PdfChartPoint>(
                          data: spots,
                          color: PdfColors.purple,
                          lineWidth: 2,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ));
          }
          return widgets;
        },
      ));
    }
  }

  /// 움직임 분석 키프레임 카드 위젯
  pw.Widget _buildMovementKeyFrameCard(
    String title,
    pw.ImageProvider? image,
    String valueText,
    pw.Font ttf,
    AppLocalizations l10n, {
    required double width,
    required double height,
  }) {
    const double textAreaHeight = 48.0;
    return pw.SizedBox(
      width: width,
      height: height,
      child: pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey300, width: 1),
          borderRadius: pw.BorderRadius.circular(4),
        ),
        child: pw.Column(
          children: [
            // 이미지 영역 (카드 높이 - 텍스트 영역)
            pw.SizedBox(
              width: width - 2,
              height: height - textAreaHeight - 2,
              child: image != null
                  ? pw.Image(image, fit: pw.BoxFit.contain)
                  : pw.Center(
                      child: pw.Text(l10n.noImage,
                          style: pw.TextStyle(font: ttf, color: PdfColors.grey))),
            ),
            // 텍스트 영역
            pw.Container(
              height: textAreaHeight,
              padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(title,
                      style: pw.TextStyle(
                          font: ttf,
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 9),
                      textAlign: pw.TextAlign.center),
                  pw.SizedBox(height: 2),
                  pw.Text(valueText,
                      style: pw.TextStyle(
                          font: ttf,
                          color: PdfColors.purple,
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 11),
                      textAlign: pw.TextAlign.center),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 그래프 데이터 포인트 클래스
  // ignore: avoid_classes_with_only_static_members

  /// 각도 키 → 다국어 표시명 변환 (static_result_screen.dart 와 동일한 로직)
  String _getAngleDisplayNameDesktop(AppLocalizations l10n, String key) {
    if (key == 'FPPA_LEFT') return l10n.ohsaKneeAlignmentLeft;
    if (key == 'FPPA_RIGHT') return l10n.ohsaKneeAlignmentRight;
    if (key == 'FPPA') return l10n.ohsaKneeAlignmentLeft.replaceAll('좌측 ', '').replaceAll('L ', '').trim();
    final Map<String, String> names = {
      'HeadLevel': l10n.headLevel, 'EEA(eye)': l10n.eyeLevel,
      'AAA(ear)': l10n.earLevel,   'MMA': l10n.mouthLevel,
      'SSA': l10n.shoulderLevel,   'EEA(elbow)': l10n.elbowLevel,
      'WWA': l10n.wristLevel,      'LHA': l10n.lumbarLevel,
      'HHA': l10n.hipLevel,        'KKA': l10n.kneeLevel,
      'AAA(ankle)': l10n.ankleLevel, 'FFA': l10n.footLevel,
      'WESA': l10n.elbowAngle,     'ESHA': l10n.shoulderAngle,
      'SHKA': l10n.hipAngle,       'HHK': l10n.hipAdduction,
      'HKAA': l10n.kneeAngle,      'KVA': l10n.kneeValgusAngle,
      'Q_ANGLE': l10n.qAngle,      'KAFA': l10n.ankleAngle,
      'KAFA(AA)': l10n.ankleAngleAA, 'KAHA': l10n.ankleHeelAngle,
      'AHA': l10n.heelAlignment,   'FA': l10n.footDirection,
      'FemurRotation': l10n.femurRotation, 'KneePosition': l10n.kneePosition,
      'PelvicTilt': l10n.pelvicTiltPosterior, 'SwayRatio': l10n.swayRatio,
      'HeelRise': l10n.heelRise,   'SLR_Angle': l10n.slrTest,
      'CVA': l10n.cvaName, 'CMA': l10n.cmaName, 'CLA': l10n.claName,
      'TKA': l10n.tkaName, 'LLA': l10n.llaName, 'PTA': l10n.ptaName,
      'NMA': l10n.nmaName, 'ASA': l10n.asaName, 'HNA': l10n.hnaName,
      'HAA': l10n.haaName, 'VA(norse)': l10n.noseEarAngle,
      'Custom_CVA': '${l10n.cvaName} (Custom)', 'Custom_CLA': '${l10n.claName} (Custom)',
      'Custom_TKA': '${l10n.tkaName} (Custom)', 'Custom_LLA': '${l10n.llaName} (Custom)',
      'TorsoTibiaDiff': l10n.ohsaTorsoTibiaDiff, 'HipFlexionDepth': l10n.ohsaHipFlexionDepth,
      'Dorsiflexion': l10n.ohsaDorsiflexionLeft.replaceAll('좌측 ', '').replaceAll('L ', '').trim(),
      'ShoulderFlexion': l10n.ohsaShoulderFlexion,
    };
    final baseKey = key.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');
    String? displayName = names[baseKey];
    if (baseKey.contains('Dorsiflexion')) {
      displayName = l10n.ohsaDorsiflexionLeft.replaceAll('좌측 ', '').replaceAll('L ', '').trim();
    }
    displayName ??= key;
    if (key.endsWith('_LEFT')) return '$displayName (${l10n.left})';
    if (key.endsWith('_RIGHT')) return '$displayName (${l10n.right})';
    return displayName;
  }

  /// 값 포맷 — L>R/R>L 표시, 특수 키 처리 (static_result_screen.dart 와 동일한 로직)
  /// OHSA 상세측정지표 리포트 생성 (static_result_screen.dart _generateOhsaReport 동일 로직)
  List<Map<String, dynamic>> _generateOhsaReportDesktop(
      Map<String, double?> angles, AppLocalizations l10n) {
    final report = <Map<String, dynamic>>[];

    void addMetric(String item, double? value, String unit, String normalStr,
        bool isAbnormal, String status) {
      report.add({
        'item': item,
        'measured': value != null ? '${value.toStringAsFixed(1)}$unit' : 'N/A',
        'normal': normalStr,
        'status': value != null ? status : l10n.statusNotMeasurable,
        'isAbnormal': value != null && isAbnormal,
      });
    }

    // 1. 스쿼트 깊이 (고관절 굽힘)
    double? depth = angles['HipFlexionDepth'] ??
        angles['HipFlexionDepth_LEFT'] ??
        angles['HipFlexionDepth_RIGHT'];
    addMetric(l10n.ohsaHipFlexionDepth, depth, '°', '95° ~ 120°',
        depth != null && depth < 90.0,
        depth != null ? (depth < 90.0 ? l10n.ohsaDepthInsufficient : l10n.normalState) : 'N/A');

    // 2. 좌우 발목 배굴
    double? dfL = angles['Dorsiflexion_LEFT']?.abs();
    addMetric(l10n.ohsaDorsiflexionLeft, dfL, '°', l10n.ohsaDorsiflexionNormal,
        dfL != null && dfL < 15.0,
        dfL != null ? (dfL < 15.0 ? l10n.ohsaMobilityLacking : l10n.normalState) : 'N/A');

    double? dfR = angles['Dorsiflexion_RIGHT']?.abs();
    addMetric(l10n.ohsaDorsiflexionRight, dfR, '°', l10n.ohsaDorsiflexionNormal,
        dfR != null && dfR < 15.0,
        dfR != null ? (dfR < 15.0 ? l10n.ohsaMobilityLacking : l10n.normalState) : 'N/A');

    // 3. 좌우 무릎 정렬 (FPPA)
    double? fppaL = angles['FPPA_LEFT'];
    if (fppaL != null) {
      bool isAb = fppaL >= 5.0 || fppaL <= -5.0;
      String stat = l10n.normalState;
      if (fppaL >= 5.0) stat = l10n.inward;
      else if (fppaL <= -5.0) stat = l10n.outward;
      addMetric(l10n.ohsaKneeAlignmentLeft, fppaL, '°', '-5° ~ 5°', isAb, stat);
    }

    double? fppaR = angles['FPPA_RIGHT'];
    if (fppaR != null) {
      bool isAb = fppaR >= 5.0 || fppaR <= -5.0;
      String stat = l10n.normalState;
      if (fppaR >= 5.0) stat = l10n.inward;
      else if (fppaR <= -5.0) stat = l10n.outward;
      addMetric(l10n.ohsaKneeAlignmentRight, fppaR, '°', '-5° ~ 5°', isAb, stat);
    }

    // 4. 상체-정강이 평행도
    double? torsoDiff = angles['TorsoTibiaDiff'] ??
        angles['TorsoTibiaDiff_LEFT'] ??
        angles['TorsoTibiaDiff_RIGHT'];
    addMetric(l10n.ohsaTorsoTibiaDiff, torsoDiff, '°', '0° ~ 10°',
        torsoDiff != null && torsoDiff >= 15.0,
        torsoDiff != null ? (torsoDiff >= 15.0 ? l10n.ohsaTorsoExcessiveLean : l10n.normalState) : 'N/A');

    // 5. 체중 쏠림 (HHA)
    double? hha = angles['HHA'];
    String statHha = l10n.normalState;
    if (hha != null) {
      if (hha >= 5.0) statHha = l10n.ohsaWeightShiftLeft;
      else if (hha <= -5.0) statHha = l10n.ohsaWeightShiftRight;
    }
    addMetric(l10n.ohsaWeightShift, hha?.abs(), '°', l10n.under10Degrees,
        hha != null && hha.abs() >= 10.0, statHha);

    // 6. 어깨 굽힘각도
    double? shoulder = angles['ShoulderFlexion'] ??
        angles['ShoulderFlexion_LEFT'] ??
        angles['ShoulderFlexion_RIGHT'];
    addMetric(l10n.ohsaShoulderFlexion, shoulder, '°', '170° ~ 180°',
        shoulder != null && shoulder < 160.0,
        shoulder != null ? (shoulder < 160.0 ? l10n.ohsaArmsFallForward : l10n.normalState) : 'N/A');

    return report;
  }

  String _formatSpecialValueDesktop(AppLocalizations l10n, String key, double? value, {String viewName = ''}) {
    if (value == null) return 'N/A';
    String fmt = '${value.toStringAsFixed(1)}°';
    final bool isFrontBack = viewName.toLowerCase().contains('front') ||
        viewName.toLowerCase().contains('back') ||
        viewName.toLowerCase().contains('bending') ||
        (viewName.isEmpty && (key.contains('Level') || key.contains('SSA') || key.contains('HHA')));
    if (isFrontBack && (key.contains('Level') || key.contains('EEA(eye)') || key.contains('AAA(ear)') ||
        key.contains('MMA') || key.contains('SSA') || key.contains('EEA(elbow)') ||
        key.contains('WWA') || key.contains('HHA') || key.contains('KKA') ||
        (key.contains('AAA(ankle)') && !key.contains('Heel')) || key.contains('FFA'))) {
      String cmp = value > 1.0 ? ' (R > L)' : value < -1.0 ? ' (L > R)' : '';
      fmt = '${value.abs().toStringAsFixed(1)}°$cmp';
    }
    if (key.contains('AHA')) { return value == 1.0 ? l10n.outside : value == -1.0 ? l10n.inside : l10n.neutral; }
    if (key.contains('FemurRotation')) { return value > 1.0 ? 'IR' : value < -1.0 ? 'ER' : l10n.neutral; }
    if (key.contains('KneePosition')) { return value == -1.0 ? l10n.inward : value == 1.0 ? l10n.outward : l10n.neutral; }
    if (key.contains('PelvicTilt')) {
      if (viewName.toLowerCase().contains('back') && (value == 1.0 || value == -1.0 || value == 0.0)) {
        return value == 1.0 ? l10n.pat : value == -1.0 ? l10n.ppt : l10n.neutral;
      }
      final s = value >= 15.0 ? ' (${l10n.pat})' : value <= 0.0 ? ' (${l10n.ppt})' : ' (${l10n.neutral})';
      fmt = '${value.toStringAsFixed(1)}°$s';
    }
    if (key.contains('SwayRatio')) fmt = value.toStringAsFixed(2);
    final nr = DiagnosisService.getNormalRange(key);
    if (nr.isNotEmpty) fmt += '\n(${l10n.normalState}: $nr)';
    return fmt;
  }

  /// PDF 생성 전 환자 이름/성별 입력 다이얼로그
  Future<bool> _showPatientInfoDialog(AppLocalizations l10n) async {
    final nameCtrl = TextEditingController();
    String selectedGender = 'male';
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          title: Text('${l10n.nameLabel} / ${l10n.genderMale}·${l10n.genderFemale}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: l10n.nameLabel, hintText: '-'),
                autofocus: true,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ChoiceChip(
                    label: Text(l10n.genderMale),
                    selected: selectedGender == 'male',
                    onSelected: (_) => setS(() => selectedGender = 'male'),
                  ),
                  const SizedBox(width: 12),
                  ChoiceChip(
                    label: Text(l10n.genderFemale),
                    selected: selectedGender == 'female',
                    onSelected: (_) => setS(() => selectedGender = 'female'),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(child: const Text('취소'), onPressed: () => Navigator.pop(ctx, false)),
            ElevatedButton(
              child: const Text('PDF 생성'),
              onPressed: () {
                _patientName = nameCtrl.text.trim().isEmpty ? '-' : nameCtrl.text.trim();
                _patientGender = selectedGender;
                Navigator.pop(ctx, true);
              },
            ),
          ],
        ),
      ),
    );
    return result ?? false;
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
      PdfPoint? vertex;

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
          _drawPdfAngleArcStatic(canvas, pp2, pp1, pp3, arcRadius);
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
          _drawPdfAngleArcStatic(canvas, pp2, pp1, pp3, arcRadius);
          canvas.setStrokeColor(PdfColors.blue);
          canvas.setLineWidth(lineWidth);
          canvas.drawLine(pp1.x, pp1.y, pp2.x, pp2.y); canvas.strokePath();
          canvas.drawLine(pp2.x, pp2.y, pp3.x, pp3.y); canvas.strokePath();
          allDots.addAll([pp1, pp2, pp3]);
          vertex = pp2;
        }
      }
      // 수치 라벨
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
    canvas.setFillColor(PdfColors.red);
    for (final pt in allDots) {
      canvas.drawEllipse(pt.x, pt.y, dotRadius, dotRadius);
      canvas.fillPath();
    }
  }

  /// PDF arc(각호) 그리기 — 반투명 흰색 부채꼴
  void _drawPdfAngleArcStatic(PdfGraphics canvas, PdfPoint center, PdfPoint p1, PdfPoint p2, double radius) {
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

  Future<void> _generateAndSavePdf() async {
    if (_viewResults.isEmpty && (_angles == null || _angles!.isEmpty)) return;

    final l10n = AppLocalizations.of(context)!;

    // 1. 환자 정보 입력
    final proceed = await _showPatientInfoDialog(l10n);
    if (!proceed) return;

    setState(() => _isProcessing = true);

    try {
      final pdf = pw.Document();
      final pdfDoc = pdf.document; // PdfDocument 참조 (PdfFont 생성용)
      final fontData = await rootBundle.load("assets/fonts/NanumGothicRegular.ttf");
      final ttf = pw.Font.ttf(fontData);
      final theme = pw.ThemeData.withFont(base: ttf, bold: ttf, icons: ttf);

      pw.MemoryImage? backgroundImage;
      try {
        backgroundImage = pw.MemoryImage((await rootBundle.load('assets/images/logo.png')).buffer.asUint8List());
      } catch (_) {}

      pw.MemoryImage? qrCodeImage;
      try {
        qrCodeImage = pw.MemoryImage((await rootBundle.load('assets/images/qrcode.png')).buffer.asUint8List());
      } catch (_) {}

      final pageTheme = pw.PageTheme(
        pageFormat: PdfPageFormat.a4,
        theme: theme,
        margin: const pw.EdgeInsets.all(30.0),
        buildBackground: (pw.Context ctx) => backgroundImage != null
            ? pw.Center(child: pw.Opacity(opacity: 0.1, child: pw.Image(backgroundImage!, width: PdfPageFormat.a4.width * 0.7)))
            : pw.SizedBox(),
      );

      final String title = _getModeTitle(l10n);
      final String dateStr = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());
      final String genderDisplay = _patientGender == 'male' ? l10n.genderMale : l10n.genderFemale;

      // 분석 뷰 목록
      final viewsToInclude = _viewResults.isNotEmpty
          ? _viewResults.values.toList()
          : [DesktopViewResult(viewKey: _selectedViewType, viewLabel: _selectedViewType, angles: _angles!, landmarks: _currentLandmarks ?? {})];

      // 통합 각도 + 진단
      final Map<String, double?> combinedAngles = {};
      for (final v in viewsToInclude) { combinedAngles.addAll(v.angles); }
      final diagnoses = DiagnosisService.diagnose(combinedAngles, l10n, isCorrected: true, correctedLandmarks: _currentLandmarks);

      // 체형 분류 박스와 기타 진단 분리
      AnalysisResult? postureTypeResult;
      final otherDiagnoses = <AnalysisResult>[];
      for (final d in diagnoses) {
        if (d.angleName.contains('체형') || d.angleName.contains('Posture Type') ||
            (l10n.postureTypeTitle.isNotEmpty && d.angleName == l10n.postureTypeTitle)) {
          postureTypeResult = d;
        } else {
          otherDiagnoses.add(d);
        }
      }

      // ── 공통 헤더 (안드로이드 앱과 동일) ───────────────────────────────
      pw.Widget buildHeader(pw.Context ctx) => pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 10),
        child: pw.Column(children: [
          pw.Stack(alignment: pw.Alignment.center, children: [
            if (qrCodeImage != null)
              pw.Align(alignment: pw.Alignment.centerLeft,
                  child: pw.Container(width: 40, height: 40, child: pw.Image(qrCodeImage!))),
            pw.Align(alignment: pw.Alignment.center,
                child: pw.Text('$title ${l10n.diagnosisResult}',
                    style: pw.TextStyle(font: ttf, fontSize: 18, fontWeight: pw.FontWeight.bold))),
          ]),
          pw.SizedBox(height: 8),
          pw.Align(alignment: pw.Alignment.centerRight,
              child: pw.Text('${l10n.nameLabel}: $_patientName ($genderDisplay)',
                  style: pw.TextStyle(font: ttf, fontSize: 11, fontWeight: pw.FontWeight.bold))),
          pw.Align(alignment: pw.Alignment.centerRight,
              child: pw.Text('${l10n.dateLabel}: $dateStr',
                  style: pw.TextStyle(font: ttf, fontSize: 10))),
        ]),
      );

      pw.Widget buildFooter(pw.Context ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text('Page ${ctx.pageNumber} of ${ctx.pagesCount}',
            style: pw.TextStyle(font: ttf, fontSize: 9)),
      );

      // ── 골프 분석 모드: GolfResultScreen으로 이동 ──────────────────────
      if (widget.analysisMode == DesktopAnalysisMode.golf && _loadedFile != null) {
        final serverService = context.read<ServerConnectionService>();
        final videoService = DesktopVideoAnalysisService();
        final movementResult = await videoService.analyzeVideo(
          videoPath: _loadedFile!.path,
          viewType: _getAnalysisViewType(),
          exerciseId: 'golf',
          serverUrl: serverService.serverUrl,
          l10n: l10n,
          fps: 10,
        );
        if (movementResult == null || movementResult.golfResult == null) {
          throw StateError('Golf analysis failed. Cannot generate PDF.');
        }
        final viewType = _getAnalysisViewType();
        final isSideView = (viewType == AnalysisViewType.golfSide);
        // DB에 리포트 저장
        final golfDisplaySex = _patientGender == 'male' ? l10n.genderMale : l10n.genderFemale;
        final golfReport = Report(
          title: '${l10n.golfAnalysis};$_patientName;$golfDisplaySex',
          date: DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
          analysisType: 'golf',
          analysisData: jsonEncode(movementResult.golfResult!.toJson()),
        );
        await DatabaseService.instance.create(golfReport);
        if (mounted) {
          setState(() => _isProcessing = false);
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GolfResultScreen(
                analysisResult: movementResult.golfResult!,
                patientName: _patientName,
                patientSex: golfDisplaySex,
                isSideView: isSideView,
              ),
            ),
          );
        }
        return;
      }

      // ── 보행 분석 모드: GaitResultScreen으로 이동 ──────────────────────
      if (widget.analysisMode == DesktopAnalysisMode.gait && _loadedFile != null) {
        final serverService = context.read<ServerConnectionService>();
        final videoService = DesktopVideoAnalysisService();
        final movementResult = await videoService.analyzeVideo(
          videoPath: _loadedFile!.path,
          viewType: _getAnalysisViewType(),
          exerciseId: 'gait',
          serverUrl: serverService.serverUrl,
          l10n: l10n,
          fps: 10,
        );
        if (movementResult == null || movementResult.gaitCycles == null) {
          throw StateError('Gait analysis failed. Cannot generate report.');
        }
        final viewType = _getAnalysisViewType();
        // DB에 리포트 저장
        final gaitDisplaySex = _patientGender == 'male' ? l10n.genderMale : l10n.genderFemale;
        final gaitReport = Report(
          title: '${l10n.gaitAnalysis};$_patientName;$gaitDisplaySex',
          date: DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
          analysisType: 'gait',
          analysisData: jsonEncode(movementResult.toJson()),
        );
        await DatabaseService.instance.create(gaitReport);
        if (mounted) {
          setState(() => _isProcessing = false);
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GaitResultScreen(
                analysisResult: movementResult,
                patientName: _patientName,
                patientSex: gaitDisplaySex,
                viewType: viewType,
              ),
            ),
          );
        }
        return;
      }

      // ── 움직임 분석 모드 (movement): Android 와 동일한 PDF 구조 ──────────
      if (widget.analysisMode != DesktopAnalysisMode.static && _loadedFile != null) {
        await _buildMovementPdfPages(pdf, ttf, pageTheme, buildHeader, buildFooter, l10n);
      } else {

      // ── 페이지 1: 진단 결과 ──────────────────────────────────────────────
      pdf.addPage(pw.MultiPage(
        pageTheme: pageTheme,
        header: buildHeader,
        footer: buildFooter,
        build: (pw.Context ctx) {
          final widgets = <pw.Widget>[];
          widgets.add(pw.Header(level: 1, text: l10n.diagnosisResult));

          if (diagnoses.isEmpty) {
            widgets.add(pw.Center(child: pw.Column(children: [
              pw.Text(l10n.normalState, style: pw.TextStyle(font: ttf, fontSize: 16, fontWeight: pw.FontWeight.bold)),
              pw.Text(l10n.allAnglesNormal, style: pw.TextStyle(font: ttf, fontSize: 12)),
            ])));
          } else {
            // 체형 박스 (안드로이드 앱과 동일)
            if (postureTypeResult != null) {
              widgets.add(pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10),
                margin: const pw.EdgeInsets.only(bottom: 15),
                decoration: pw.BoxDecoration(
                    color: PdfColors.grey200,
                    border: pw.Border.all(color: PdfColors.blue800, width: 1.5),
                    borderRadius: pw.BorderRadius.circular(8)),
                child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  pw.Text('${l10n.postureTypeTitle}: ${postureTypeResult.diseaseName}',
                      style: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold, fontSize: 14, color: PdfColors.blue900)),
                  pw.SizedBox(height: 5),
                  pw.Text(postureTypeResult.description, style: pw.TextStyle(font: ttf, fontSize: 10)),
                ]),
              ));
            }
            // 진단 테이블
            if (otherDiagnoses.isNotEmpty) {
              widgets.add(pw.TableHelper.fromTextArray(
                headers: [l10n.diagnosisResult, l10n.measurementItem, l10n.measurementValue, l10n.description],
                data: otherDiagnoses.map((d) => [
                  d.diseaseName, _getAngleDisplayNameDesktop(l10n, d.angleName),
                  '${d.calculatedAngle.toStringAsFixed(1)}°', d.description,
                ]).toList(),
                headerStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
                headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
                cellStyle: pw.TextStyle(font: ttf, fontSize: 8),
                cellAlignment: pw.Alignment.centerLeft,
                border: pw.TableBorder.all(color: PdfColors.grey300, width: 1),
                columnWidths: {
                  0: const pw.FlexColumnWidth(1.5), 1: const pw.FlexColumnWidth(1.0),
                  2: const pw.FlexColumnWidth(0.8), 3: const pw.FlexColumnWidth(3.0),
                },
              ));
            }
          }
          return widgets;
        },
      ));

      // ── 페이지 2+: 뷰당 1페이지 — 가운데 정렬 (Android PDF와 동일 구조) ─
      // 규칙: pw.Expanded 금지(flex assertion 방지) → SizedBox 고정폭 사용
      // 레이아웃: A4 535pt, 콘텐츠 510pt(이미지290+간격15+표205) → 양쪽 12.5pt 여백으로 가운데 정렬
      final viewsWithImages = viewsToInclude.where((v) => v.analyzedImageBytes != null).toList();
      if (viewsWithImages.isNotEmpty) {
        pdf.addPage(pw.MultiPage(
          pageTheme: pageTheme,
          header: buildHeader,
          footer: buildFooter,
          build: (pw.Context ctx) {
            final result = <pw.Widget>[];

            for (int i = 0; i < viewsWithImages.length; i++) {
              // 첫 뷰 이후 매 뷰마다 새 페이지 (Android PDF와 동일)
              if (i > 0) result.add(pw.NewPage());

              final view = viewsWithImages[i];
              final tableRows = view.angles.entries
                  .where((e) => e.value != null)
                  .map((e) => [
                        _getAngleDisplayNameDesktop(l10n, e.key),
                        _formatSpecialValueDesktop(l10n, e.key, e.value, viewName: view.viewKey),
                      ])
                  .toList();

              // 뷰 타이틀 (예: "Front Analysis", "Back Analysis" …)
              result.add(pw.Header(
                level: 2,
                text: view.viewLabel,
                textStyle: pw.TextStyle(font: ttf, fontSize: 14, fontWeight: pw.FontWeight.bold),
              ));
              result.add(pw.SizedBox(height: 10));

              // 이미지(290pt) + 간격(15pt) + 표(205pt) = 510pt → Align.center 로 가운데 정렬
              result.add(pw.Align(
                alignment: pw.Alignment.center,
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisSize: pw.MainAxisSize.min,
                  children: [
                    // ── 분석 완료 이미지 + skeleton 오버레이 ──────────────
                    pw.SizedBox(
                      width: 290,
                      height: 360,
                      child: pw.Container(
                        decoration: pw.BoxDecoration(
                            border: pw.Border.all(color: PdfColors.grey300)),
                        child: pw.Image(
                          pw.MemoryImage(view.analyzedImageBytes!),
                          fit: pw.BoxFit.contain,
                        ),
                      ),
                    ),
                    // ── 각도 측정 표 ────────────────────────────────────
                    if (tableRows.isNotEmpty) ...[
                      pw.SizedBox(width: 15),
                      pw.SizedBox(
                        width: 205,
                        child: pw.Column(
                          mainAxisAlignment: pw.MainAxisAlignment.start,
                          children: [
                            pw.Container(
                              alignment: pw.Alignment.centerLeft,
                              padding: const pw.EdgeInsets.only(bottom: 5),
                              child: pw.Text(
                                l10n.measurementItem,
                                style: pw.TextStyle(
                                    font: ttf,
                                    fontWeight: pw.FontWeight.bold,
                                    fontSize: 10),
                              ),
                            ),
                            pw.TableHelper.fromTextArray(
                              headers: [l10n.measurementItem, l10n.measurementValue],
                              data: tableRows,
                              headerStyle: pw.TextStyle(
                                  font: ttf,
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 9,
                                  color: PdfColors.white),
                              headerDecoration:
                                  const pw.BoxDecoration(color: PdfColors.blueGrey),
                              cellStyle: pw.TextStyle(font: ttf, fontSize: 8),
                              cellPadding: const pw.EdgeInsets.symmetric(
                                  horizontal: 4, vertical: 5),
                              cellAlignment: pw.Alignment.centerLeft,
                              cellAlignments: {1: pw.Alignment.centerRight},
                              border: pw.TableBorder.all(
                                  color: PdfColors.grey300, width: 0.5),
                              columnWidths: {
                                0: const pw.FlexColumnWidth(2.2),
                                1: const pw.FlexColumnWidth(2.0),
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ));
              result.add(pw.SizedBox(height: 10));
            }

            return result;
          },
        ));
      }
      // ── OHSA(오버헤드 스쿼트) 상세측정지표 페이지 ──────────────────────────
      if (widget.analysisType == 'overheadSquat') {
        final ohsaReport = _generateOhsaReportDesktop(combinedAngles, l10n);
        if (ohsaReport.isNotEmpty) {
          pdf.addPage(pw.MultiPage(
            pageTheme: pageTheme,
            header: buildHeader,
            footer: buildFooter,
            build: (pw.Context ctx) {
              return [
                pw.Header(
                  level: 1,
                  text: l10n.ohsaDetailedMetrics,
                  textStyle: pw.TextStyle(
                      font: ttf, fontSize: 16, fontWeight: pw.FontWeight.bold),
                ),
                pw.SizedBox(height: 10),
                pw.TableHelper.fromTextArray(
                  headers: [
                    l10n.measurementItem,
                    l10n.measurementValue,
                    l10n.normalRange,
                    l10n.diagnosisResult,
                  ],
                  data: ohsaReport
                      .map((d) => [
                            d['item'] as String,
                            d['measured'] as String,
                            d['normal'] as String,
                            d['status'] as String,
                          ])
                      .toList(),
                  headerStyle: pw.TextStyle(
                      font: ttf,
                      fontWeight: pw.FontWeight.bold,
                      fontSize: 10,
                      color: PdfColors.white),
                  headerDecoration:
                      const pw.BoxDecoration(color: PdfColors.blueGrey),
                  cellStyle: pw.TextStyle(font: ttf, fontSize: 9),
                  cellPadding: const pw.EdgeInsets.symmetric(
                      horizontal: 6, vertical: 6),
                  cellAlignment: pw.Alignment.centerLeft,
                  cellAlignments: {1: pw.Alignment.centerRight},
                  border:
                      pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
                  columnWidths: {
                    0: const pw.FlexColumnWidth(2.0),
                    1: const pw.FlexColumnWidth(1.2),
                    2: const pw.FlexColumnWidth(1.5),
                    3: const pw.FlexColumnWidth(2.0),
                  },
                ),
              ];
            },
          ));
        }
      }

      } // end else (static mode)

      // ── PDF 저장 ───────────────────────────────────────────────────────────
      final downloadsDir = await getDownloadsDirectory();
      final hpeDir = downloadsDir ?? Directory('C:\\Users\\${Platform.environment['USERNAME']}\\Downloads');
      if (!await hpeDir.exists()) await hpeDir.create(recursive: true);
      final fileName =
          'HPE_${widget.analysisType}_${_patientName}_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.pdf';
      final file = File('${hpeDir.path}/$fileName');
      await file.writeAsBytes(await pdf.save());

      // ── 각 뷰의 원본 이미지를 별도 파일로 저장 ─────────────────────────────
      final imagesDir = Directory('${hpeDir.path}/images');
      if (!await imagesDir.exists()) await imagesDir.create(recursive: true);
      final timestamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());

      final viewDataList = <StaticAnalysisViewData>[];
      for (final v in viewsToInclude) {
        String imagePath = '';
        if (v.analyzedImageBytes != null) {
          final imgFileName = 'HPE_${widget.analysisType}_${v.viewKey}_$timestamp.jpg';
          final imgFile = File('${imagesDir.path}/$imgFileName');
          await imgFile.writeAsBytes(v.analyzedImageBytes!);
          imagePath = imgFile.path;
        }
        viewDataList.add(StaticAnalysisViewData(
          viewName: v.viewKey,
          viewTitle: v.viewLabel,
          analyzedImagePath: imagePath,
          angles: Map<String, double?>.from(v.angles),
          landmarks: v.landmarks.isNotEmpty ? Map<int, Offset>.from(v.landmarks) : null,
          imageWidth: v.decodedImage?.width.toDouble(),
          imageHeight: v.decodedImage?.height.toDouble(),
        ));
      }
      final staticResult = StaticAnalysisResult(
        analysisTypeKey: widget.analysisType,
        analysisTitle: title,
        patientName: _patientName,
        patientSex: genderDisplay,
        viewDataList: viewDataList,
      );
      final staticReport = Report(
        title: '$title;$_patientName;$genderDisplay',
        date: dateStr,
        analysisType: widget.analysisType,
        analysisData: jsonEncode(staticResult.toJson()),
      );
      await DatabaseService.instance.create(staticReport);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.pdfSaved(file.path)),
          duration: const Duration(seconds: 5),
          action: SnackBarAction(label: 'Open', onPressed: () => OpenFilex.open(file.path)),
        ));
      }
    } catch (e) {
      debugPrint('PDF generation failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.pdfSaveFailed(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  // =========================================================================
  // UI 빌드
  // =========================================================================

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        // 좌측 패널: 이미지 + 랜드마크 보정
        Expanded(
          flex: 3,
          child: Container(
            color: Colors.grey[900],
            child: RepaintBoundary(
              key: _repaintKey,
              child: _buildImagePanel(l10n),
            ),
          ),
        ),
        // 우측 패널: 컨트롤 + 결과
        Expanded(
          flex: 2,
          child: Container(
            color: Colors.grey[50],
            child: _buildControlPanel(l10n),
          ),
        ),
      ],
    );
  }

  Widget _buildImagePanel(AppLocalizations l10n) {
    if (_loadedFile == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.analysisMode == DesktopAnalysisMode.static
                  ? Icons.add_photo_alternate_outlined
                  : Icons.video_file_outlined,
              size: 80,
              color: Colors.grey[600],
            ),
            const SizedBox(height: 16),
            Text(
              widget.analysisMode == DesktopAnalysisMode.static
                  ? l10n.selectImage
                  : l10n.selectVideo,
              style: TextStyle(color: Colors.grey[400], fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.desktopLoadFileHint,
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
          ],
        ),
      );
    }

    if (_decodedImage == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final displaySize = Size(constraints.maxWidth, constraints.maxHeight);
        final imageSize = Size(
          _decodedImage!.width.toDouble(),
          _decodedImage!.height.toDouble(),
        );

        return MouseRegion(
          cursor: _draggingLandmarkId != null
              ? SystemMouseCursors.grabbing
              : SystemMouseCursors.precise,
          child: GestureDetector(
            onPanStart: (details) {
              final id = _findNearestLandmark(
                details.localPosition,
                displaySize,
                imageSize,
              );
              if (id != null) {
                final scaleX = displaySize.width / imageSize.width;
                final scaleY = displaySize.height / imageSize.height;
                final scale = min(scaleX, scaleY);
                final offsetX =
                    (displaySize.width - imageSize.width * scale) / 2;
                final offsetY =
                    (displaySize.height - imageSize.height * scale) / 2;
                final lmPos = _currentLandmarks![id]!;
                final screenPos = Offset(
                  lmPos.dx * scale + offsetX,
                  lmPos.dy * scale + offsetY,
                );
                setState(() {
                  _draggingLandmarkId = id;
                  _dragTouchOffset = screenPos - details.localPosition;
                });
              }
            },
            onPanUpdate: (details) {
              if (_draggingLandmarkId != null) {
                _updateLandmarkPosition(
                  details.localPosition + _dragTouchOffset,
                  displaySize,
                  imageSize,
                );
              }
            },
            onPanEnd: (_) {
              setState(() {
                _draggingLandmarkId = null;
                _dragTouchOffset = Offset.zero;
              });
            },
            child: Builder(
              builder: (context) {
                final scaleX = displaySize.width / imageSize.width;
                final scaleY = displaySize.height / imageSize.height;
                final displayScale = min(scaleX, scaleY);
                return CustomPaint(
                  size: displaySize,
                  painter: _DesktopLandmarkPainter(
                    image: _decodedImage!,
                    landmarks: _currentLandmarks ?? {},
                    draggingId: _draggingLandmarkId,
                    poseCenterX: _poseCenterX,
                    // Android 동일 분석 오버레이 (분석 완료 시 적용)
                    overlayPainter: _buildAnalysisOverlayPainter(
                        l10n, imageSize, displayScale: displayScale),
                    imageSize: imageSize,
                    captureMode: _captureMode,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildControlPanel(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 제목
          Text(
            _getModeTitle(l10n),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // 서버 상태
          _buildServerStatusCard(),
          const SizedBox(height: 16),

          // 파일 선택 버튼
          ElevatedButton.icon(
            onPressed: _pickFile,
            icon: Icon(
              widget.analysisMode == DesktopAnalysisMode.static
                  ? Icons.photo_library
                  : Icons.video_library,
            ),
            label: Text(
              widget.analysisMode == DesktopAnalysisMode.static
                  ? l10n.selectImage
                  : l10n.selectVideo,
            ),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
          ),

          // 로드된 파일 정보
          if (_loadedFile != null) ...[
            const SizedBox(height: 8),
            Text(
              _loadedFile!.path.split(Platform.pathSeparator).last,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ],

          const SizedBox(height: 16),

          // 뷰 타입 선택 (분석 타입별 동적 생성)
          _buildViewTypeSelector(l10n),
          const SizedBox(height: 16),

          // 분석 시작 버튼
          ElevatedButton.icon(
            onPressed:
                (_loadedFile != null && !_isAnalyzing) ? _analyzePose : null,
            icon: _isAnalyzing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.analytics),
            label:
                Text(_isAnalyzing ? l10n.desktopAnalyzing : l10n.startAnalysis),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
          ),

          const SizedBox(height: 8),

          // 정밀보정 버튼
          ElevatedButton.icon(
            onPressed: (_currentLandmarks != null && !_isAnalyzing)
                ? _openPreciseCorrection
                : null,
            icon: const Icon(Icons.tune),
            label: Text(l10n.redDotCorrection),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
          ),

          const SizedBox(height: 8),

          // 현재 뷰 저장 버튼
          ElevatedButton.icon(
            onPressed: (_currentLandmarks != null && _angles != null)
                ? _saveCurrentView
                : null,
            icon: const Icon(Icons.save),
            label: Text(l10n.complete),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
          ),

          // 저장된 뷰 목록 표시
          if (_viewResults.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _viewResults.entries.map((entry) {
                return Chip(
                  avatar: const Icon(Icons.check_circle,
                      color: Colors.green, size: 18),
                  label: Text(entry.value.viewLabel,
                      style: const TextStyle(fontSize: 12)),
                  deleteIcon: const Icon(Icons.close, size: 16),
                  onDeleted: () {
                    setState(() => _viewResults.remove(entry.key));
                  },
                );
              }).toList(),
            ),
          ],

          // 에러 메시지
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(_errorMessage!,
                        style:
                            const TextStyle(color: Colors.red, fontSize: 13)),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          // 각도 결과 테이블
          if (_angles != null && _angles!.isNotEmpty) ...[
            Text(
              l10n.desktopAngleMeasurements,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildAnglesTable(),
            const SizedBox(height: 24),
          ],

          // 진단 결과
          if (_diagnosisResults != null && _diagnosisResults!.isNotEmpty) ...[
            Text(
              l10n.diagnosisResult,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ..._diagnosisResults!.map((r) => _buildDiagnosisCard(r, l10n)),
            const SizedBox(height: 16),
          ],

          // ── A+C Hybrid: AI 임상 해석 버튼 ──
          if (_angles != null &&
              widget.analysisMode == DesktopAnalysisMode.static &&
              (widget.analysisType == 'posture' ||
                  widget.analysisType == 'overheadSquat')) ...[
            _buildAiInterpretationSection(l10n),
            const SizedBox(height: 16),
          ],

          // PDF 생성 버튼
          if ((_angles != null && _angles!.isNotEmpty) ||
              _viewResults.isNotEmpty) ...[
            ElevatedButton.icon(
              onPressed: _isProcessing ? null : _generateAndSavePdf,
              icon: _isProcessing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Icon(Icons.picture_as_pdf),
              label: Text(
                  _isProcessing ? l10n.pdfGeneratingMessage : l10n.createPdf),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: Colors.red[700],
                foregroundColor: Colors.white,
              ),
            ),
          ],

          // 분석 전 안내
          if (_angles == null && !_isAnalyzing && _loadedFile == null) ...[
            _buildInstructionCard(l10n),
          ],
        ],
      ),
    );
  }

  String _getModeTitle(AppLocalizations l10n) {
    if (widget.analysisMode == DesktopAnalysisMode.gait) {
      return l10n.gaitAnalysis;
    }
    if (widget.analysisMode == DesktopAnalysisMode.golf) {
      return l10n.golfAnalysis;
    }

    switch (widget.analysisType) {
      case 'posture':
        return l10n.postureAnalysis;
      case 'headneck':
        return l10n.headAndNeck;
      case 'hipleg':
        return l10n.pelvisAndLegs;
      case 'scoliosis':
        return l10n.scoliosisAnalysis;
      case 'overheadSquat':
        return l10n.overheadSquat;
      case 'slr':
        return l10n.slrTest;
      default:
        return l10n.postureAnalysis;
    }
  }

  Widget _buildServerStatusCard() {
    final l10n = AppLocalizations.of(context)!;
    final serverService = context.watch<ServerConnectionService>();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: serverService.isConnected
            ? Colors.green.shade50
            : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: serverService.isConnected ? Colors.green : Colors.orange),
      ),
      child: Row(
        children: [
          Icon(
            serverService.isConnected ? Icons.cloud_done : Icons.cloud_off,
            color: serverService.isConnected ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  serverService.isConnected
                      ? l10n.desktopServerConnected
                      : l10n.desktopServerDisconnected,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: serverService.isConnected
                        ? Colors.green[800]
                        : Colors.orange[800],
                  ),
                ),
                if (!serverService.isConnected)
                  Text(l10n.desktopServerGuide,
                      style:
                          TextStyle(fontSize: 11, color: Colors.orange[700])),
              ],
            ),
          ),
          if (!serverService.isConnected)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => serverService.checkNow(),
              tooltip: 'Retry connection',
            ),
        ],
      ),
    );
  }

  Widget _buildViewTypeSelector(AppLocalizations l10n) {
    final viewTypes = _getAvailableViewTypes();

    // 현재 선택된 값이 유효한지 확인
    if (!viewTypes.any((v) => v['key'] == _selectedViewType)) {
      _selectedViewType = viewTypes.first['key']!;
    }

    return DropdownButtonFormField<String>(
      value: _selectedViewType,
      decoration: InputDecoration(
        labelText: l10n.desktopViewType,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      items: viewTypes.map((v) {
        final isSaved = _viewResults.containsKey(v['key']);
        return DropdownMenuItem(
          value: v['key'],
          child: Row(
            children: [
              if (isSaved) ...[
                const Icon(Icons.check_circle, color: Colors.green, size: 16),
                const SizedBox(width: 6),
              ],
              Text(v['label']!),
            ],
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedViewType = value;
            if (_viewResults.containsKey(value)) {
              // 저장된 뷰라면 모든 상태를 복원
              final saved = _viewResults[value]!;
              _loadedFile = saved.loadedFile;
              _decodedImage = saved.decodedImage;
              _currentLandmarks = Map<int, Offset>.from(saved.landmarks);
              _angles = Map<String, double?>.from(saved.angles);
              _diagnosisResults = saved.diagnosisResults != null
                  ? List<AnalysisResult>.from(saved.diagnosisResults!)
                  : null;
              // 이미 병합된 데이터이므로 원본 초기화 (이중 병합 방지)
              _originalLandmarks = null;
              _originalAngles = null;
              _originalDiagnosisResults = null;
              _errorMessage = null;
              _isAnalyzing = false;
              _isProcessing = false;
              _calculatePoseCenter();
              _recalculateAngles();
            } else {
              // 저장되지 않은 새 뷰 → 초기 화면으로 리셋
              _loadedFile = null;
              _decodedImage = null;
              _currentLandmarks = null;
              _angles = null;
              _diagnosisResults = null;
              _originalLandmarks = null;
              _originalAngles = null;
              _originalDiagnosisResults = null;
              _errorMessage = null;
              _isAnalyzing = false;
              _isProcessing = false;
              _draggingLandmarkId = null;
              _poseCenterX = 0.0;
            }
          });
        }
      },
    );
  }

  Widget _buildAnglesTable() {
    final l10n = AppLocalizations.of(context)!;
    final sortedKeys = _sortKeysAnatomically(
        _angles!.entries.where((e) => e.value != null).map((e) => e.key).toList(), l10n);
    final validAngles = sortedKeys
        .map((k) => MapEntry(k, _angles![k]))
        .where((e) => e.value != null)
        .toList();

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: DataTable(
          columnSpacing: 20,
          headingRowColor:
              WidgetStateColor.resolveWith((_) => Colors.deepPurple.shade50),
          columns: [
            DataColumn(
                label: Text(l10n.desktopAngle,
                    style: const TextStyle(fontWeight: FontWeight.bold))),
            DataColumn(
                label: Text(l10n.desktopValue,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                numeric: true),
          ],
          rows: validAngles.map((entry) {
            return DataRow(cells: [
              DataCell(Text(_getAngleDisplayNameDesktop(l10n, entry.key), style: const TextStyle(fontSize: 13))),
              DataCell(Text(_formatSpecialValueDesktop(l10n, entry.key, entry.value),
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500))),
            ]);
          }).toList(),
        ),
      ),
    );
  }

  // =========================================================================
  // A+C Hybrid — AI 임상 해석 섹션 위젯 + 요청 로직
  // =========================================================================

  /// 자세분석 / 오버헤드스쿼트 전용 AI 해석 버튼 + 결과 카드.
  Widget _buildAiInterpretationSection(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(),
        const SizedBox(height: 8),

        // 섹션 헤더
        Row(
          children: [
            const Icon(Icons.auto_awesome, size: 18, color: Colors.deepPurple),
            const SizedBox(width: 6),
            const Text(
              'AI 임상 해석',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('Claude Haiku',
                  style: TextStyle(fontSize: 10, color: Colors.deepPurple)),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '개별 소견을 종합하여 임상 패턴과 재활 우선순위를 분석합니다.',
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        const SizedBox(height: 10),

        // 요청 버튼
        ElevatedButton.icon(
          onPressed: _isInterpretationLoading ? null : _requestAiInterpretation,
          icon: _isInterpretationLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: Colors.white))
              : const Icon(Icons.psychology, size: 18),
          label: Text(
            _isInterpretationLoading ? 'AI 해석 중...' : 'AI 임상 해석 요청',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),

        // 오류 표시
        if (_interpretationError != null) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(_interpretationError!,
                      style:
                          const TextStyle(color: Colors.red, fontSize: 12)),
                ),
              ],
            ),
          ),
        ],

        // 결과 카드
        if (_interpretation != null) ...[
          const SizedBox(height: 12),
          _buildInterpretationResultCard(_interpretation!),
        ],
      ],
    );
  }

  /// AI 해석 결과 카드.
  Widget _buildInterpretationResultCard(StaticInterpretationResult result) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.deepPurple.shade50,
            Colors.indigo.shade50,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.deepPurple.shade200),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 패턴 분류 뱃지
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              result.patternClassification,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),

          // 한국어 요약
          Text(
            result.summaryKo,
            style: const TextStyle(fontSize: 13, height: 1.6),
          ),
          const SizedBox(height: 12),

          // 핵심 소견
          if (result.keyFindings.isNotEmpty) ...[
            _interpretSubtitle('핵심 소견', Icons.search),
            const SizedBox(height: 6),
            ...result.keyFindings.map((f) => _interpretBullet(f)),
            const SizedBox(height: 10),
          ],

          // 재활 우선순위
          if (result.rehabilitationPriorities.isNotEmpty) ...[
            _interpretSubtitle('재활 우선순위', Icons.fitness_center),
            const SizedBox(height: 6),
            ...result.rehabilitationPriorities.asMap().entries.map(
                  (e) => _interpretNumberedBullet(e.key + 1, e.value),
                ),
            const SizedBox(height: 10),
          ],

          // 재평가 권고
          if (result.reassessmentNote.isNotEmpty) ...[
            _interpretSubtitle('재평가 권고', Icons.event_note),
            const SizedBox(height: 4),
            Text(result.reassessmentNote,
                style: TextStyle(
                    fontSize: 12, color: Colors.grey[700], height: 1.5)),
          ],
        ],
      ),
    );
  }

  Widget _interpretSubtitle(String text, IconData icon) => Row(
        children: [
          Icon(icon, size: 14, color: Colors.deepPurple),
          const SizedBox(width: 4),
          Text(text,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
        ],
      );

  Widget _interpretBullet(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('• ', style: TextStyle(color: Colors.deepPurple)),
            Expanded(
                child: Text(text,
                    style: const TextStyle(fontSize: 12, height: 1.5))),
          ],
        ),
      );

  Widget _interpretNumberedBullet(int n, String text) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 18,
              height: 18,
              margin: const EdgeInsets.only(top: 1, right: 6),
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text('$n',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold)),
              ),
            ),
            Expanded(
                child: Text(text,
                    style: const TextStyle(fontSize: 12, height: 1.5))),
          ],
        ),
      );

  /// AI 임상 해석 요청 실행.
  Future<void> _requestAiInterpretation() async {
    if (_angles == null) return;

    // Claude API 키 또는 프록시 URL 설정 확인
    final apiKey = await ClaudeApiConfig.getApiKey();
    final proxyUrl = await ClaudeApiConfig.getProxyUrl();
    final hasConfig =
        (apiKey?.isNotEmpty == true) || (proxyUrl?.isNotEmpty == true);

    if (!hasConfig && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
              'Claude AI 키가 설정되지 않았습니다. 설정 화면에서 API 키를 입력해주세요.'),
          backgroundColor: Colors.orange[800],
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: '설정으로 이동',
            textColor: Colors.white,
            onPressed: () {
              // 좌측 NavigationRail 설정 탭(index 11)으로 이동
              // desktop_main_screen 의 _selectedIndex 를 직접 변경할 수 없으므로
              // 스낵바 안내로 충분히 전달
            },
          ),
        ),
      );
      return;
    }

    setState(() {
      _isInterpretationLoading = true;
      _interpretationError = null;
      _interpretation = null;
    });

    try {
      StaticInterpretationResult result;

      if (widget.analysisType == 'posture') {
        result = await _interpretationService.interpretPosture(
          angles: _angles!,
          findings: _diagnosisResults ?? [],
          viewKey: _selectedViewType,
          patientAge: 0,
          patientGender: _patientGender == 'male' ? '남성' : '여성',
        );
      } else {
        // overheadSquat
        final l10n = AppLocalizations.of(context);
        final sqResults = l10n != null
            ? DiagnosisService.diagnoseOverheadSquat(_angles!, l10n)
            : <SquatAnalysisResult>[];
        result = await _interpretationService.interpretOverheadSquat(
          angles: _angles!,
          sqResults: sqResults,
          viewKey: _selectedViewType,
          patientAge: 0,
          patientGender: _patientGender == 'male' ? '남성' : '여성',
        );
      }

      if (mounted) {
        setState(() => _interpretation = result);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _interpretationError = 'AI 해석 실패: $e');
      }
    } finally {
      if (mounted) setState(() => _isInterpretationLoading = false);
    }
  }

  Widget _buildDiagnosisCard(AnalysisResult result, AppLocalizations l10n) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.medical_information,
                  color: Colors.deepPurple, size: 20),
              const SizedBox(width: 8),
              Expanded(
                  child: Text(result.diseaseName,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold))),
            ]),
            const SizedBox(height: 8),
            if (result.angleName.isNotEmpty)
              Text(
                  '${_getAngleDisplayNameDesktop(l10n, result.angleName)}: ${result.calculatedAngle.toStringAsFixed(1)}°',
                  style: TextStyle(color: Colors.grey[700], fontSize: 13)),
            if (result.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(result.description,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionCard(AppLocalizations l10n) {
    return Card(
      color: Colors.deepPurple.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          const Icon(Icons.info_outline, size: 40, color: Colors.deepPurple),
          const SizedBox(height: 12),
          Text(l10n.desktopHowToUse,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            '${l10n.desktopHowToUseStep1}\n'
            '${l10n.desktopHowToUseStep2}\n'
            '${l10n.desktopHowToUseStep3}\n'
            '${l10n.desktopHowToUseStep4}',
            style: TextStyle(color: Colors.grey[700], height: 1.6),
          ),
        ]),
      ),
    );
  }
}

// =========================================================================
// 데스크톱 전용 랜드마크 페인터
// =========================================================================

class _DesktopLandmarkPainter extends CustomPainter {
  final ui.Image image;
  final Map<int, Offset> landmarks;
  final int? draggingId;
  final double poseCenterX;

  /// Android 동일 분석 오버레이 painter (AnalysisPainter / CustomAnalysisPainter)
  /// null 이면 기존 단순 시안 스켈레톤을 사용
  final CustomPainter? overlayPainter;

  /// overlayPainter 에 전달할 원본 이미지 크기 (image coordinate space)
  final Size? imageSize;

  /// 캡처 모드: true이면 landmark 점/라벨 숨기고 분석 오버레이만 렌더링
  final bool captureMode;

  _DesktopLandmarkPainter({
    required this.image,
    required this.landmarks,
    this.draggingId,
    required this.poseCenterX,
    this.overlayPainter,
    this.imageSize,
    this.captureMode = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final srcSize = Size(image.width.toDouble(), image.height.toDouble());
    final double scaleX = size.width / srcSize.width;
    final double scaleY = size.height / srcSize.height;
    final double scale = min(scaleX, scaleY);
    final double offsetX = (size.width - srcSize.width * scale) / 2;
    final double offsetY = (size.height - srcSize.height * scale) / 2;

    canvas.save();
    canvas.translate(offsetX, offsetY);
    canvas.scale(scale);

    canvas.drawImage(image, Offset.zero, paint);

    // ── 분석 오버레이 ──────────────────────────────────────────────────────
    // overlayPainter(AnalysisPainter / CustomAnalysisPainter)가 있으면
    // 안드로이드와 동일한 각도·라벨 오버레이를 렌더링한다.
    // 두 painter 모두 paint() 첫 줄에서 canvas.scale(size/imageSize) 를 수행하므로
    // imageSize 를 size 로 전달하면 scale(1,1) = no-op → 이미지 좌표계 그대로 동작.
    if (overlayPainter != null && imageSize != null) {
      canvas.save();
      overlayPainter!.paint(canvas, imageSize!);
      canvas.restore();
    } else {
      // 분석 미완료 시 기존 단순 시안 스켈레톤 표시
      final skeletonPaint = Paint()
        ..color = Colors.cyanAccent.withOpacity(0.7)
        ..strokeWidth = 2.0 / scale
        ..style = PaintingStyle.stroke;
      _drawSkeletonLines(canvas, skeletonPaint);
    }
    // ─────────────────────────────────────────────────────────────────────

    // captureMode에서는 landmark 점/라벨 숨김 (분석 오버레이만 캡처)
    if (!captureMode) {
      final dotPaint = Paint()..style = PaintingStyle.fill;
      final selectedPaint = Paint()
        ..color = Colors.greenAccent
        ..style = PaintingStyle.fill;
      final customPaint = Paint()
        ..color = Colors.amber
        ..style = PaintingStyle.fill;
      final linePaint = Paint()
        ..color = Colors.white
        ..strokeWidth = 1.0 / scale
        ..style = PaintingStyle.stroke;

      final double dotRadius = 4.0 / scale;

      landmarks.forEach((index, offset) {
        Paint currentPaint;
        if (index == draggingId) {
          currentPaint = selectedPaint;
        } else if (index >= 33) {
          currentPaint = customPaint;
        } else {
          currentPaint = dotPaint
            ..color = (index % 2 == 0 ? Colors.red : Colors.blue);
        }

        canvas.drawCircle(
          offset,
          index == draggingId ? dotRadius * 1.8 : dotRadius,
          currentPaint,
        );

        _drawLabel(canvas, offset, index, scale, linePaint);
      });
    }

    canvas.restore();
  }

  void _drawSkeletonLines(Canvas canvas, Paint paint) {
    const connections = [
      [11, 12],
      [11, 13],
      [13, 15],
      [12, 14],
      [14, 16],
      [11, 23],
      [12, 24],
      [23, 24],
      [23, 25],
      [25, 27],
      [24, 26],
      [26, 28],
      [27, 29],
      [29, 31],
      [28, 30],
      [30, 32],
    ];
    for (final conn in connections) {
      final p1 = landmarks[conn[0]];
      final p2 = landmarks[conn[1]];
      if (p1 != null && p2 != null) canvas.drawLine(p1, p2, paint);
    }
  }

  void _drawLabel(
      Canvas canvas, Offset point, int index, double scale, Paint linePaint) {
    final text = _getLandmarkLabel(index);
    final bool isRightSide = point.dx > poseCenterX;
    final double xDir = isRightSide ? 1.0 : -1.0;
    final double distance = 30.0 / scale;
    final Offset anchorPos = point + Offset(xDir * distance, -15.0 / scale);

    canvas.drawLine(point, anchorPos, linePaint);

    final double fontSize = 10.0 / scale;
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        backgroundColor: Colors.black54,
      ),
    );
    final textPainter =
        TextPainter(text: textSpan, textDirection: ui.TextDirection.ltr);
    textPainter.layout();

    final double drawX =
        isRightSide ? anchorPos.dx : (anchorPos.dx - textPainter.width);
    final double drawY = anchorPos.dy - (textPainter.height / 2);
    textPainter.paint(canvas, Offset(drawX, drawY));
  }

  String _getLandmarkLabel(int index) {
    if (index == AngleCalculator.P_PSIS) return 'PSIS';
    if (index == AngleCalculator.P_ASIS) return 'ASIS';
    if (index == AngleCalculator.P_C7) return 'C7';
    if (index == AngleCalculator.P_T12) return 'T12';
    if (index == AngleCalculator.P_L3) return 'L3';
    if (index == AngleCalculator.P_S1) return 'S1';

    const labels = [
      'Nose',
      'LEyeIn',
      'LEye',
      'LEyeOut',
      'REyeIn',
      'REye',
      'REyeOut',
      'LEar',
      'REar',
      'LMouth',
      'RMouth',
      'LShoulder',
      'RShoulder',
      'LElbow',
      'RElbow',
      'LWrist',
      'RWrist',
      'LPinky',
      'RPinky',
      'LIndex',
      'RIndex',
      'LThumb',
      'RThumb',
      'LHip',
      'RHip',
      'LKnee',
      'RKnee',
      'LAnkle',
      'RAnkle',
      'LHeel',
      'RHeel',
      'LFoot',
      'RFoot',
    ];

    if (index >= 0 && index < labels.length) return labels[index];
    return 'P$index';
  }

  @override
  bool shouldRepaint(covariant _DesktopLandmarkPainter oldDelegate) {
    return oldDelegate.landmarks != landmarks ||
        oldDelegate.draggingId != draggingId ||
        oldDelegate.overlayPainter != overlayPainter;
  }
}
