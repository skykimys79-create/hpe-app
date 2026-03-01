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
import 'package:hpe/screens/golf_result_screen.dart';
import 'package:hpe/screens/gait_result_screen.dart';
import 'package:hpe/models/golf_analysis_result.dart';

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

  DesktopViewResult({
    required this.viewKey,
    required this.viewLabel,
    required this.angles,
    this.analyzedImageBytes,
    required this.landmarks,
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

  // 상태
  File? _loadedFile;
  ui.Image? _decodedImage;
  bool _isAnalyzing = false;
  bool _isProcessing = false;
  String? _errorMessage;

  // 랜드마크 데이터
  Map<int, Offset>? _currentLandmarks;
  Map<String, double?>? _angles;
  List<AnalysisResult>? _diagnosisResults;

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

  @override
  void initState() {
    super.initState();
    final serverService = context.read<ServerConnectionService>();
    _poseService = PoseServiceDesktop(serverUrl: serverService.serverUrl);
    // 분석 타입에 따른 기본 뷰 설정
    _selectedViewType = _getAvailableViewTypes().first['key']!;
  }

  @override
  void dispose() {
    _poseService.dispose();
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
      setState(() => _errorMessage =
          'Server is not connected. Please start the server first.');
      return;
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
            _errorMessage = 'No pose detected. Please try a clearer image.';
          });
          return;
        }

        setState(() {
          _currentLandmarks = result.toOffsetMap();
          _calculatePoseCenter();
        });

        _recalculateAngles();
      } else {
        await _ensureVideoThumbnailAvailable(_loadedFile!.path);

        final result = await _poseService.detectPoseVideo(
          _loadedFile!.path,
          fps: widget.analysisMode == DesktopAnalysisMode.golf ? 10 : 5,
        );

        if (result == null || result.framesWithPose.isEmpty) {
          setState(() {
            _isAnalyzing = false;
            _errorMessage = 'No pose detected in the video.';
          });
          return;
        }

        final firstPose = result.framesWithPose.first.poseResult!;
        setState(() {
          _currentLandmarks = firstPose.toOffsetMap();
          _calculatePoseCenter();
        });

        _recalculateAngles();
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

  /// edit_image_screen.dart 166~531행의 _calculateAngles() 로직 완전 이식
  Map<String, double?> _calculateViewSpecificAngles(
    AngleCalculator calculator,
    AnalysisViewType viewType,
    Map<int, Offset>? customLandmarks,
  ) {
    final angles = <String, double?>{};

    // isLeftVisible 판별 (edit_image_screen.dart 동일 로직)
    bool isLeftVisible = true;
    final leftShoulder =
        _currentLandmarks?[11]; // PoseLandmarkType.leftShoulder.index
    final rightShoulder =
        _currentLandmarks?[12]; // PoseLandmarkType.rightShoulder.index
    if (leftShoulder != null && rightShoulder != null) {
      // 데스크톱에서는 서버 결과이므로 visibility 없음 → 좌표 위치로 판별
      // 측면뷰에서 더 멀리 보이는 쪽이 카메라에 가까운 쪽
      isLeftVisible = true; // 기본값, 사용자가 뷰 타입으로 구분
    }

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
        if (customLandmarks != null) {
          final customAngles =
              AngleCalculator.calculateAllAngles(customLandmarks);
          angles.addAll(customAngles);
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
        if (customLandmarks != null) {
          final customAngles =
              AngleCalculator.calculateAllAngles(customLandmarks);
          if (customAngles.containsKey('Custom_CVA'))
            angles['Custom_CVA'] = customAngles['Custom_CVA'];
          if (customAngles.containsKey('Custom_CLA'))
            angles['Custom_CLA'] = customAngles['Custom_CLA'];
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
      AppLocalizations l10n, Size imageSize) {
    if (_angles == null || _currentLandmarks == null) return null;

    final viewType = _getAnalysisViewType();
    final correctedLm = Map<int, Offset>.from(_currentLandmarks!);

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
      );
    }

    return AnalysisPainter(
      angles: _angles!,
      viewType: viewType,
      imageSize: imageSize,
      l10n: l10n,
      correctedLandmarks: correctedLm,
      showLabels: true,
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

    // StaticPainterRenderService를 사용하여 Android와 동일한 분석 오버레이 렌더링
    Uint8List? imageBytes;
    try {
      final l10n = AppLocalizations.of(context)!;
      final renderService = StaticPainterRenderService();
      final viewType = _getAnalysisViewType();

      final analysisResult = PoseAnalysisResult(
        angles: Map<String, double?>.from(_angles!),
      );

      final renderedImage = await renderService.renderAnalyzedImage(
        baseUiImage: _decodedImage!,
        analysisResult: analysisResult,
        viewType: viewType,
        l10n: l10n,
        correctedLandmarks: Map<int, Offset>.from(_currentLandmarks!),
        showLabels: true,
      );

      final byteData = await renderedImage.toByteData(
        format: ui.ImageByteFormat.png,
      );
      imageBytes = byteData?.buffer.asUint8List();
    } catch (e) {
      debugPrint('Image render failed: $e');
    }

    setState(() {
      _viewResults[_selectedViewType] = DesktopViewResult(
        viewKey: _selectedViewType,
        viewLabel: currentView['label']!,
        angles: Map<String, double?>.from(_angles!),
        analyzedImageBytes: imageBytes,
        landmarks: Map<int, Offset>.from(_currentLandmarks!),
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

  /// 해부학적 순서 정렬 (movement_result_screen.dart 동일)
  static const List<String> _anatomicalAngleOrder = [
    'HeadLevel', 'AAA(ear)', 'WESA', 'WESA_RIGHT', 'WESA_LEFT', 'ESHA',
    'ESHA_RIGHT', 'ESHA_LEFT', 'SSA', 'EEA(elbow)', 'WWA', 'SHKA',
    'SHKA_RIGHT', 'SHKA_LEFT', 'HHA', 'HHK_RIGHT', 'HHK_LEFT', 'HKAA',
    'HKAA_RIGHT', 'HKAA_LEFT', 'KVA', 'KVA_RIGHT', 'KVA_LEFT', 'KKA',
    'KAFA', 'KAFA_RIGHT', 'KAFA_LEFT', 'AAA(ankle)', 'AHA_RIGHT', 'AHA_LEFT',
    'FA_RIGHT', 'FA_LEFT', 'FFA',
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

  Future<void> _generateAndSavePdf() async {
    if (_viewResults.isEmpty && (_angles == null || _angles!.isEmpty)) return;

    final l10n = AppLocalizations.of(context)!;

    // 1. 환자 정보 입력
    final proceed = await _showPatientInfoDialog(l10n);
    if (!proceed) return;

    setState(() => _isProcessing = true);

    try {
      final pdf = pw.Document();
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
        if (mounted) {
          setState(() => _isProcessing = false);
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GolfResultScreen(
                analysisResult: movementResult.golfResult!,
                patientName: _patientName,
                patientSex: _patientGender == 'male' ? l10n.genderMale : l10n.genderFemale,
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
        if (mounted) {
          setState(() => _isProcessing = false);
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GaitResultScreen(
                analysisResult: movementResult,
                patientName: _patientName,
                patientSex: _patientGender == 'male' ? l10n.genderMale : l10n.genderFemale,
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
                  d.diseaseName, d.angleName,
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
                    // ── 분석 완료 이미지 ────────────────────────────────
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
      } // end else (static mode)

      // ── PDF 저장 ───────────────────────────────────────────────────────────
      final docsDir = await getApplicationDocumentsDirectory();
      final hpeDir = Directory('${docsDir.path}/HPE_Reports');
      if (!await hpeDir.exists()) await hpeDir.create(recursive: true);
      final fileName =
          'HPE_${widget.analysisType}_${_patientName}_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.pdf';
      final file = File('${hpeDir.path}/$fileName');
      await file.writeAsBytes(await pdf.save());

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
            child: CustomPaint(
              size: displaySize,
              painter: _DesktopLandmarkPainter(
                image: _decodedImage!,
                landmarks: _currentLandmarks ?? {},
                draggingId: _draggingLandmarkId,
                poseCenterX: _poseCenterX,
                // Android 동일 분석 오버레이 (분석 완료 시 적용)
                overlayPainter:
                    _buildAnalysisOverlayPainter(l10n, imageSize),
                imageSize: imageSize,
              ),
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
            ..._diagnosisResults!.map(_buildDiagnosisCard),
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
            // 저장된 뷰라면 해당 뷰의 결과를 불러오기
            if (_viewResults.containsKey(value)) {
              final saved = _viewResults[value]!;
              _currentLandmarks = Map<int, Offset>.from(saved.landmarks);
              _angles = Map<String, double?>.from(saved.angles);
              _calculatePoseCenter();
              _recalculateAngles();
            }
          });
        }
      },
    );
  }

  Widget _buildAnglesTable() {
    final l10n = AppLocalizations.of(context)!;
    final validAngles = _angles!.entries.where((e) => e.value != null).toList()
      ..sort((a, b) => a.key.compareTo(b.key));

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
              DataCell(Text(entry.key, style: const TextStyle(fontSize: 13))),
              DataCell(Text('${entry.value!.toStringAsFixed(1)}°',
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500))),
            ]);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDiagnosisCard(AnalysisResult result) {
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
                  '${result.angleName}: ${result.calculatedAngle.toStringAsFixed(1)}°',
                  style: TextStyle(color: Colors.grey[700], fontSize: 13)),
            if (result.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(result.description,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            ],
            if (result.recommendation.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.fitness_center,
                        size: 16, color: Colors.blue),
                    const SizedBox(width: 6),
                    Expanded(
                        child: Text(result.recommendation,
                            style: TextStyle(
                                color: Colors.blue[800], fontSize: 12))),
                  ],
                ),
              ),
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

  _DesktopLandmarkPainter({
    required this.image,
    required this.landmarks,
    this.draggingId,
    required this.poseCenterX,
    this.overlayPainter,
    this.imageSize,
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
