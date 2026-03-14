// lib/screens/edit_image_screen.dart
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:google_mlkit_selfie_segmentation/google_mlkit_selfie_segmentation.dart';
import 'package:hpe/providers/analysis_provider.dart';
import 'package:hpe/providers/latest_analysis_provider.dart';
import 'package:hpe/services/diagnosis_service.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/services/static_painter_render_service.dart';
import 'package:hpe/utils/angle_calculator.dart';
import 'package:hpe/widgets/analysis_painter.dart';
import 'package:hpe/widgets/custom_analysis_painter.dart';
import 'package:image/image.dart' as img;
import 'package:image_cropper/image_cropper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:flutter/services.dart';

class EditImageScreen extends StatefulWidget {
  final String imagePath;
  final AnalysisViewType analysisType;
  final String viewName;
  // Map<PoseLandmarkType, Offset>? 대신 int 키를 사용하는 맵 지원 (커스텀 포인트 포함)
  final Map<int, Offset>? correctedLandmarksMap;

  const EditImageScreen({
    super.key,
    required this.imagePath,
    required this.analysisType,
    required this.viewName,
    this.correctedLandmarksMap,
  });

  @override
  State<EditImageScreen> createState() => _EditImageScreenState();
}

class _EditImageScreenState extends State<EditImageScreen> {
  final GlobalKey _repaintKey = GlobalKey();
  File? _processedImage;
  bool _isBusy = false;
  bool _isAnalyzing = false;
  bool _isAnalysisStarted = false;

  Size? _imageSize;
  ui.Image? _originalUiImage;
  ui.Image? _maskImage;
  bool _backgroundRemoved = false;
  PoseAnalysisResult? _analysisResult;

  final _segmenter =
      SelfieSegmenter(mode: SegmenterMode.single, enableRawSizeMask: true);
  final _faceDetector = FaceDetector(options: FaceDetectorOptions());
  final _mlKitService = MlKitService();
  final _painterRenderService = StaticPainterRenderService();

  ui.Image? _logoImage;

  @override
  void initState() {
    super.initState();
    _processedImage = File(widget.imagePath);
    _loadImageAndAutoAnalyze(_processedImage!);
    _loadLogoImage();
  }

  @override
  void dispose() {
    _segmenter.close();
    _faceDetector.close();
    _mlKitService.dispose();
    super.dispose();
  }

  Future<void> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/logo.png');
      final Uint8List bytes = data.buffer.asUint8List();
      final ui.Image image = await decodeImageFromList(bytes);
      if (mounted) {
        setState(() {
          _logoImage = image;
        });
      }
    } catch (e) {
      debugPrint('로고 이미지 로드 실패: $e');
    }
  }

  Future<void> _loadImageAndAutoAnalyze(File imageFile) async {
    if (!mounted) return;
    setState(() => _isBusy = true);

    try {
      Uint8List imageBytes = await imageFile.readAsBytes();
      img.Image? originalImage = img.decodeImage(imageBytes);
      if (originalImage == null) throw Exception("이미지를 디코딩할 수 없습니다.");

      const int maxSize = 1280;
      if (originalImage.width > maxSize || originalImage.height > maxSize) {
        originalImage = originalImage.width > originalImage.height
            ? img.copyResize(originalImage, width: maxSize)
            : img.copyResize(originalImage, height: maxSize);
        imageBytes =
            Uint8List.fromList(img.encodeJpg(originalImage, quality: 95));
        await imageFile.writeAsBytes(imageBytes);
      }

      final decodedUiImage = await decodeImageFromList(imageBytes);

      if (!mounted) return;
      setState(() {
        _originalUiImage = decodedUiImage;
        _imageSize = Size(
            decodedUiImage.width.toDouble(), decodedUiImage.height.toDouble());
        _maskImage = null;
        _backgroundRemoved = false;
      });

      if (widget.correctedLandmarksMap != null) {
        _applyCorrectedAnalysis();
      }
    } catch (e) {
      debugPrint("이미지 로드 실패: $e");
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  void _applyCorrectedAnalysis() {
    if (widget.correctedLandmarksMap == null) return;

    try {
      final Map<PoseLandmarkType, PoseLandmark> landmarks = {};
      widget.correctedLandmarksMap!.forEach((key, offset) {
        if (key >= 0 && key < PoseLandmarkType.values.length) {
          final type = PoseLandmarkType.values[key];
          landmarks[type] = PoseLandmark(
            type: type,
            x: offset.dx,
            y: offset.dy,
            z: 0.0,
            likelihood: 1.0,
          );
        }
      });
      final correctedPose = Pose(landmarks: landmarks);
      final calculator =
          AngleCalculator.fromCorrection(widget.correctedLandmarksMap!);
      final angles = _calculateAngles(calculator, widget.analysisType,
          correctedPose, widget.correctedLandmarksMap);

      setState(() {
        _analysisResult =
            PoseAnalysisResult(pose: correctedPose, angles: angles);
        _isAnalyzing = false;
        _isAnalysisStarted = true;
      });
    } catch (e) {
      debugPrint("보정 데이터 분석 실패: $e");
    }
  }

  Map<String, double?> _calculateAngles(
      AngleCalculator calculator, AnalysisViewType viewType, Pose pose,
      [Map<int, Offset>? customLandmarks]) {
    final angles = <String, double?>{};

    bool isLeftVisible = true;
    final leftShoulder = pose.landmarks[PoseLandmarkType.leftShoulder];
    final rightShoulder = pose.landmarks[PoseLandmarkType.rightShoulder];

    if (leftShoulder != null && rightShoulder != null) {
      isLeftVisible = leftShoulder.likelihood >= rightShoulder.likelihood;
    } else if (leftShoulder != null) {
      isLeftVisible = true;
    } else if (rightShoulder != null) {
      isLeftVisible = false;
    }

    // 각도 계산 로직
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

        // [New Added] 오버헤드 스쿼트 정면 전용 지표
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

        // [New Added] 오버헤드 스쿼트 측면 전용 정밀 지표 추가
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
        // 스쿼트 측면 뷰에서도 골반 경사 계산 적용
        if (customLandmarks != null) {
          angles['PelvicTilt'] =
              AngleCalculator.calculatePelvicTiltAngle(customLandmarks);
        }
        break;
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
      case AnalysisViewType.slrRight:
        angles['SLR_Angle_RIGHT'] =
            calculator.calculateSLRAngle(useLeft: false);
        break;
      case AnalysisViewType.slrLeft:
        angles['SLR_Angle_LEFT'] = calculator.calculateSLRAngle(useLeft: true);
        break;
      default:
        break;
    }
    return angles;
  }

  Future<void> _reloadImage(File imageFile) async {
    await _loadImageAndAutoAnalyze(imageFile);
  }

  Future<void> _cropImage() async {
    if (_processedImage == null || _isBusy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isBusy = true);
    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: _processedImage!.path,
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: l10n.cropImage,
              toolbarColor: Colors.deepPurple,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false,
              aspectRatioPresets: [
                CropAspectRatioPreset.original,
                CropAspectRatioPreset.square,
                CropAspectRatioPreset.ratio3x2,
                CropAspectRatioPreset.ratio4x3,
                CropAspectRatioPreset.ratio16x9
              ]),
          IOSUiSettings(
            title: l10n.cropImage,
            aspectRatioPresets: [
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9
            ],
          ),
        ],
      );
      if (croppedFile != null && mounted) {
        _processedImage = File(croppedFile.path);
        setState(() {
          _analysisResult = null;
          _isAnalysisStarted = false;
        });
        await _reloadImage(_processedImage!);
      }
    } catch (e) {
      debugPrint("이미지 자르기 실패: $e");
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _mosaicFace() async {
    if (_processedImage == null || _isBusy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isBusy = true);
    try {
      final inputImage = InputImage.fromFilePath(_processedImage!.path);
      final faces = await _faceDetector.processImage(inputImage);

      if (faces.isEmpty) {
        if (mounted)
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.faceNotFound)));
        setState(() => _isBusy = false);
        return;
      }

      final bytes = await _processedImage!.readAsBytes();
      img.Image? imageToProcess = img.decodeImage(bytes);

      if (imageToProcess != null) {
        for (final face in faces) {
          final rect = face.boundingBox;
          final faceCrop = img.copyCrop(
            imageToProcess,
            x: rect.left.toInt(),
            y: rect.top.toInt(),
            width: rect.width.toInt(),
            height: rect.height.toInt(),
          );
          final pixelatedFace = img.pixelate(
            faceCrop,
            size: (rect.width / 15).round().clamp(1, 100),
          );
          img.compositeImage(
            imageToProcess,
            pixelatedFace,
            dstX: rect.left.toInt(),
            dstY: rect.top.toInt(),
          );
        }
        final newBytes = img.encodePng(imageToProcess);
        final tempDir = await getTemporaryDirectory();
        final newFile = await File(
                '${tempDir.path}/mosaic_${DateTime.now().millisecondsSinceEpoch}.png')
            .writeAsBytes(newBytes);
        if (mounted) {
          _processedImage = newFile;
          await _reloadImage(newFile);
        }
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _startAnalysis() async {
    if (_processedImage == null || _isBusy) return;

    if (widget.correctedLandmarksMap != null) {
      _applyCorrectedAnalysis();
      setState(() {
        _isAnalysisStarted = true;
      });
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _isBusy = true;
      _isAnalyzing = true;
    });
    try {
      final result = await _mlKitService.processPoseImage(
          _processedImage!.path, widget.analysisType);
      if (mounted) {
        if (result == null || result.pose == null || result.pose!.landmarks.isEmpty) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.poseNotFound)));
        } else {
          setState(() {
            _analysisResult = result;
            _isAnalysisStarted = true;
          });
        }
      }
    } finally {
      if (mounted)
        setState(() {
          _isBusy = false;
          _isAnalyzing = false;
        });
    }
  }

  Future<void> _saveAndExit() async {
    if (_processedImage == null ||
        _analysisResult == null ||
        _originalUiImage == null) return;

    final l10n = AppLocalizations.of(context)!;

    setState(() => _isBusy = true);
    try {
      final image = await _painterRenderService.renderAnalyzedImage(
        baseUiImage: _originalUiImage!,
        maskUiImage: _maskImage,
        applyMask: _backgroundRemoved,
        analysisResult: _analysisResult!,
        viewType: widget.analysisType,
        l10n: l10n,
        correctedLandmarks: widget.correctedLandmarksMap,
        logoImage: _logoImage,
        showLabels: _isAnalysisStarted,
      );

      final analysisProvider =
          Provider.of<AnalysisProvider>(context, listen: false);

      if (widget.correctedLandmarksMap != null) {
        analysisProvider.updateViewData(
            widget.viewName, _processedImage!, _analysisResult!, image);
        analysisProvider.updateAnalysisWithCorrection(
            widget.viewName, widget.correctedLandmarksMap!, _analysisResult!);
      } else {
        analysisProvider.updateViewData(
            widget.viewName, _processedImage!, _analysisResult!, image);
      }

      if (analysisProvider.isAnalysisComplete) {
        final allDiagnosedResults = DiagnosisService.diagnose(
            analysisProvider.allAngles, l10n,
            isCorrected: widget.correctedLandmarksMap != null,
            correctedLandmarks: widget.correctedLandmarksMap);
        Provider.of<LatestAnalysisProvider>(context, listen: false)
            .updateResults(allDiagnosedResults);
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      debugPrint("분석 이미지 렌더 및 저장 실패: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorOccurred('분석 완료 이미지 생성 실패: $e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _removeBackground() async {
    if (_processedImage == null || _isBusy || _originalUiImage == null) return;
    setState(() => _isBusy = true);
    try {
      final inputImage = InputImage.fromFilePath(_processedImage!.path);
      final mask = await _segmenter.processImage(inputImage);
      if (mask != null && mounted) {
        final newMaskImage = await _convertMaskToImage(mask);
        setState(() {
          _maskImage = newMaskImage;
          _backgroundRemoved = true;
          _analysisResult = null;
          _isAnalysisStarted = false;
        });
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editAndAnalyzeImage),
        actions: [
          IconButton(
              onPressed: (_analysisResult != null && _isAnalysisStarted)
                  ? _saveAndExit
                  : null,
              icon: const Icon(Icons.check_circle),
              tooltip: l10n.complete),
        ],
      ),
      body: Stack(
        children: [
          Center(
            child: (_originalUiImage == null || _imageSize == null)
                ? const CircularProgressIndicator()
                : InteractiveViewer(
                    maxScale: 5.0,
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: SizedBox(
                        width: _imageSize!.width,
                        height: _imageSize!.height,
                        child: RepaintBoundary(
                          key: _repaintKey,
                          // [Modified] Painter 선택 로직 수정
                          // 커스텀 랜드마크가 있고 + 측면 분석인 경우에만 CustomAnalysisPainter 사용
                          // 그 외에는 기존 AnalysisPainter 사용 (보정된 랜드마크 전달)
                          child: CustomPaint(
                            size: _imageSize!,
                            foregroundPainter: _analysisResult != null &&
                                    !_isAnalyzing
                                ? (widget.correctedLandmarksMap != null &&
                                        (widget.analysisType ==
                                                AnalysisViewType.postureSide ||
                                            widget.analysisType ==
                                                AnalysisViewType.headneckSide))
                                    ? CustomAnalysisPainter(
                                        pose: _analysisResult!.pose,
                                        correctedLandmarks:
                                            widget.correctedLandmarksMap!,
                                        angles: _analysisResult!.angles,
                                        viewType: widget.analysisType,
                                        imageSize: _imageSize!,
                                        l10n: l10n,
                                        showLabels: _isAnalysisStarted,
                                        logoImage: _logoImage,
                                      )
                                    : AnalysisPainter(
                                        pose: _analysisResult!.pose,
                                        angles: _analysisResult!.angles,
                                        viewType: widget.analysisType,
                                        imageSize: _imageSize!,
                                        l10n: l10n,
                                        // 보정된 랜드마크가 있으면 이를 사용해 기존 로직으로 그림
                                        correctedLandmarks:
                                            widget.correctedLandmarksMap,
                                        showLabels: _isAnalysisStarted,
                                        logoImage: _logoImage,
                                      )
                                : null,
                            painter: _backgroundRemoved && _maskImage != null
                                ? _MaskPainter(_originalUiImage!, _maskImage!)
                                : _ImagePainter(_originalUiImage!),
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildToolButton(
                      icon: Icons.crop, label: l10n.crop, onTap: _cropImage),
                  const SizedBox(height: 24),
                  _buildToolButton(
                      icon: Icons.layers_clear,
                      label: l10n.removeBackground,
                      onTap: _removeBackground),
                  const SizedBox(height: 24),
                  _buildToolButton(
                      icon: Icons.blur_on,
                      label: l10n.blurFace,
                      onTap: _mosaicFace),
                  const SizedBox(height: 24),
                  _buildToolButton(
                    icon: Icons.science,
                    label: l10n.startAnalysis,
                    onTap: _startAnalysis,
                    isPrimary: true,
                  ),
                ],
              ),
            ),
          ),
          if (_isBusy)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: Center(
                child: _isAnalyzing
                    ? Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: _PulsingText(
                          text: l10n.analyzingMessage,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : const CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildToolButton(
      {required IconData icon,
      required String label,
      required VoidCallback? onTap,
      bool isPrimary = false}) {
    return Column(children: [
      Material(
        color: isPrimary ? Colors.deepPurple : Colors.white,
        elevation: 4.0,
        shadowColor: Colors.black54,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: _isBusy ? null : onTap,
          customBorder: const CircleBorder(),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Icon(
              icon,
              color: _isBusy || onTap == null
                  ? Colors.grey
                  : (isPrimary ? Colors.white : Colors.deepPurple),
            ),
          ),
        ),
      ),
      const SizedBox(height: 6),
      Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: _isBusy || onTap == null ? Colors.grey : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    ]);
  }

  Future<ui.Image> _convertMaskToImage(SegmentationMask mask) {
    final completer = Completer<ui.Image>();
    final maskBytes = Uint8List(mask.width * mask.height * 4);
    for (int y = 0; y < mask.height; y++) {
      for (int x = 0; x < mask.width; x++) {
        final index = y * mask.width + x;
        final alpha = (mask.confidences[index] * 255).toInt();
        final byteIndex = index * 4;
        maskBytes[byteIndex + 3] = alpha;
      }
    }
    ui.decodeImageFromPixels(maskBytes, mask.width, mask.height,
        ui.PixelFormat.rgba8888, completer.complete);
    return completer.future;
  }
}

class _ImagePainter extends CustomPainter {
  final ui.Image image;
  _ImagePainter(this.image);

  @override
  void paint(Canvas canvas, Size size) {
    final src =
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
    final dst = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawImageRect(image, src, dst, Paint());
  }

  @override
  bool shouldRepaint(covariant _ImagePainter oldDelegate) =>
      image != oldDelegate.image;
}

class _MaskPainter extends CustomPainter {
  final ui.Image image;
  final ui.Image maskImage;
  _MaskPainter(this.image, this.maskImage);

  @override
  void paint(Canvas canvas, Size size) {
    final dst = Rect.fromLTWH(0, 0, size.width, size.height);
    final bgPaint = Paint()..color = Colors.white;
    canvas.drawRect(dst, bgPaint);
    final gridPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1.0;
    final gridSpacing = size.width / 20;
    for (double i = 0; i < size.width; i += gridSpacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), gridPaint);
    }
    for (double i = 0; i < size.height; i += gridSpacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), gridPaint);
    }
    canvas.saveLayer(dst, Paint());
    final imageSrc =
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
    canvas.drawImageRect(image, imageSrc, dst, Paint());
    final maskSrc = Rect.fromLTWH(
        0, 0, maskImage.width.toDouble(), maskImage.height.toDouble());
    canvas.drawImageRect(
        maskImage, maskSrc, dst, Paint()..blendMode = BlendMode.dstIn);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MaskPainter oldDelegate) =>
      image != oldDelegate.image || maskImage != oldDelegate.maskImage;
}

class _PulsingText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final TextAlign textAlign;

  const _PulsingText({
    required this.text,
    required this.style,
    this.textAlign = TextAlign.center,
  });

  @override
  State<_PulsingText> createState() => _PulsingTextState();
}

class _PulsingTextState extends State<_PulsingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Text(
        widget.text,
        style: widget.style,
        textAlign: widget.textAlign,
      ),
    );
  }
}
