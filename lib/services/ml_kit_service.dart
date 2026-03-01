// lib/services/ml_kit_service.dart
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/utils/angle_calculator.dart';

enum AnalysisViewType {
  postureFront, postureBack, postureSide,
  headneckFront, headneckBack, headneckSide, headneckBending,
  hiplegBack, hiplegSquatFront,
  hiplegOneLegBackRight,
  hiplegOneLegBackLeft,
  hiplegProneKneeBendingRight,
  hiplegProneKneeBendingLeft,

  scoliosisFront, scoliosisBack, scoliosisBending,
  squatFront, squatBack, squatSide,
  movement, movementFront, movementBack, movementSide,
  gaitFront, gaitBack, gaitSide,
  golfFront, golfBack, golfSide,
  slrRight, slrLeft,
}

class PoseAnalysisResult {
  final Pose? pose;
  final Map<String, double?> angles;
  PoseAnalysisResult({this.pose, required this.angles});
}

class MlKitService {
  final _poseDetector = PoseDetector(options: PoseDetectorOptions(
    model: PoseDetectionModel.accurate,
    mode: PoseDetectionMode.single,
  ));

  Map<String, double?> getAllAnglesForPose(Pose pose, AngleCalculator calculator) {
    final angles = <String, double?>{};
    final isLeftVisible = (pose.landmarks[PoseLandmarkType.leftAnkle]?.likelihood ?? 0) > 0.5;

    // 모든 수평/수직 각도 계산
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
    angles['VA(norse)'] = calculator.calculateVA_norse();
    angles['LHA'] = calculator.calculateLHA();
    angles['HeadLevel'] = calculator.calculateHeadLevelAngle(useLeft: isLeftVisible);

    // 모든 3점 각도 계산
    angles['WESA'] = calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
    angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
    angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
    angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
    angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);

    // 좌/우 구분된 3점 각도 계산
    angles['WESA_LEFT'] = calculator.calculateWESA(useLeft: true, rawAngle: true);
    angles['WESA_RIGHT'] = calculator.calculateWESA(useLeft: false, rawAngle: true);
    angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
    angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
    angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
    angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
    angles['KVA_LEFT'] = calculator.calculateKVA(useLeft: true);
    angles['KVA_RIGHT'] = calculator.calculateKVA(useLeft: false);
    angles['KAFA_LEFT'] = calculator.calculateKAFA(useLeft: true);
    angles['KAFA_RIGHT'] = calculator.calculateKAFA(useLeft: false);
    angles['SLR_Angle_LEFT'] = calculator.calculateSLRAngle(useLeft: true);
    angles['SLR_Angle_RIGHT'] = calculator.calculateSLRAngle(useLeft: false);

    // [New Added] 오버헤드 스쿼트 전용 정밀 지표 추가 (동영상/모든 분석에서 공통으로 추출)
    angles['FPPA_LEFT'] = calculator.calculateFPPA(useLeft: true);
    angles['FPPA_RIGHT'] = calculator.calculateFPPA(useLeft: false);
    angles['TorsoTibiaDiff'] = calculator.calculateTorsoTibiaDiff(useLeft: isLeftVisible);
    angles['HipFlexionDepth'] = calculator.calculateHipFlexionDepth(useLeft: isLeftVisible);
    angles['ShoulderFlexion'] = calculator.calculateShoulderFlexion(useLeft: isLeftVisible);
    angles['Dorsiflexion_LEFT'] = calculator.calculateAnkleDorsiflexion(useLeft: true);
    angles['Dorsiflexion_RIGHT'] = calculator.calculateAnkleDorsiflexion(useLeft: false);

    return angles;
  }

  List<PoseLandmarkType> getRelevantLandmarkTypesForAngle(String angleKey) {
    final key = angleKey.replaceAll(RegExp(r'^(min_|max_)|(_(LEFT|RIGHT))?$'), '');

    bool useLeft = angleKey.contains('_LEFT');
    bool useRight = angleKey.contains('_RIGHT');
    bool isUnilateral = useLeft || useRight;

    switch (key) {
      case 'WESA':
        return isUnilateral
            ? (useLeft ? [PoseLandmarkType.leftWrist, PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder] : [PoseLandmarkType.rightWrist, PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder])
            : [PoseLandmarkType.leftWrist, PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder];
      case 'ESHA':
        return isUnilateral
            ? (useLeft ? [PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip] : [PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip])
            : [PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip];
      case 'SHKA':
        return isUnilateral
            ? (useLeft ? [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee] : [PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee])
            : [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee];
      case 'HKAA':
      case 'KVA':
        return isUnilateral
            ? (useLeft ? [PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle] : [PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle])
            : [PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle];
      case 'KAFA':
        return isUnilateral
            ? (useLeft ? [PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle, PoseLandmarkType.leftFootIndex] : [PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle, PoseLandmarkType.rightFootIndex])
            : [PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle, PoseLandmarkType.leftFootIndex];
      case 'SLR_Angle':
        return isUnilateral
            ? (useLeft ? [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee] : [PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee])
            : [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee];
      default:
        return [];
    }
  }

  Future<PoseAnalysisResult?> processPoseImage(String imagePath, AnalysisViewType viewType) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final List<Pose> poses = await _poseDetector.processImage(inputImage);
    if (poses.isEmpty) return null;

    final pose = poses.first;
    final calculator = AngleCalculator(pose.landmarks);
    final Map<String, double?> angles = {};

    bool isLeftVisible = (pose.landmarks[PoseLandmarkType.leftAnkle]?.likelihood ?? 0) > 0.5;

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
        angles['WESA_RIGHT'] = calculator.calculateCarryingAngle(useLeft: false);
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
        angles['WESA_RIGHT'] = calculator.calculateCarryingAngle(useLeft: false);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);
        angles['KAHA_LEFT'] = calculator.calculateKAHA(useLeft: true);
        angles['KAHA_RIGHT'] = calculator.calculateKAHA(useLeft: true);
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
        angles['WESA'] = calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
        angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
        angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
        angles['KAFA(AA)'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        angles['FA'] = calculator.calculateFA(useLeft: isLeftVisible);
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

        // [New Added] 정면 스쿼트 측정 시 FPPA 추가
        angles['FPPA_LEFT'] = calculator.calculateFPPA(useLeft: true);
        angles['FPPA_RIGHT'] = calculator.calculateFPPA(useLeft: false);
        break;

      case AnalysisViewType.hiplegOneLegBackRight:
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        angles['FemurRotation_RIGHT'] = calculator.calculateFemurRotation(useLeft: false);
        break;
      case AnalysisViewType.hiplegOneLegBackLeft:
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        angles['FemurRotation_LEFT'] = calculator.calculateFemurRotation(useLeft: true);
        break;

      case AnalysisViewType.hiplegProneKneeBendingRight:
        angles['FA_RIGHT'] = calculator.calculateFA(useLeft: false);
        break;
      case AnalysisViewType.hiplegProneKneeBendingLeft:
        angles['FA_LEFT'] = calculator.calculateFA(useLeft: true);
        break;

      case AnalysisViewType.scoliosisFront:
        angles['EEA(eye)'] = calculator.calculateEEA_eye();
        angles['MMA'] = calculator.calculateMMA();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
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
        angles['KneePosition_LEFT'] = calculator.calculateKneePosition(useLeft: true);
        angles['KneePosition_RIGHT'] = calculator.calculateKneePosition(useLeft: false);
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
        angles['PelvicTilt_LEFT'] = calculator.calculatePelvicTiltBackView(useLeft: true);
        angles['PelvicTilt_RIGHT'] = calculator.calculatePelvicTiltBackView(useLeft: false);
        angles['KAFA(AA)_LEFT'] = calculator.calculateKAFA(useLeft: true);
        angles['KAFA(AA)_RIGHT'] = calculator.calculateKAFA(useLeft: false);
        angles['HeelRise_LEFT'] = calculator.calculateHeelRise(useLeft: true);
        angles['HeelRise_RIGHT'] = calculator.calculateHeelRise(useLeft: false);
        if (angles['HeelRise_LEFT'] != null && angles['HeelRise_RIGHT'] != null) {
          angles['HeelRise'] = (angles['HeelRise_LEFT']! + angles['HeelRise_RIGHT']!) / 2;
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
        angles['HipFlexionDepth'] = calculator.calculateHipFlexionDepth(useLeft: isLeftVisible);
        angles['ShoulderFlexion'] = calculator.calculateShoulderFlexion(useLeft: isLeftVisible);
        angles['TorsoTibiaDiff'] = calculator.calculateTorsoTibiaDiff(useLeft: isLeftVisible);
        angles['TorsoTibiaDiff_LEFT'] = calculator.calculateTorsoTibiaDiff(useLeft: true);
        angles['TorsoTibiaDiff_RIGHT'] = calculator.calculateTorsoTibiaDiff(useLeft: false);
        if (isLeftVisible) {
          angles['Dorsiflexion_LEFT'] = calculator.calculateAnkleDorsiflexion(useLeft: true);
        } else {
          angles['Dorsiflexion_RIGHT'] = calculator.calculateAnkleDorsiflexion(useLeft: false);
        }
        break;
      case AnalysisViewType.movement:
        angles.addAll(getAllAnglesForPose(pose, calculator));
        break;
      case AnalysisViewType.golfFront:
      case AnalysisViewType.golfBack:
      case AnalysisViewType.golfSide:
      case AnalysisViewType.movementFront:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['SSA'] = calculator.calculateSSA();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['AAA(ankle)'] = calculator.calculateAAA_ankle();
        angles['FFA'] = calculator.calculateFFA();
        angles['WESA_LEFT'] = calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] = calculator.calculateWESA(useLeft: false, rawAngle: true);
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
        angles['WESA_LEFT'] = calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] = calculator.calculateWESA(useLeft: false, rawAngle: true);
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
        angles['HeadLevel'] = calculator.calculateHeadLevelAngle(useLeft: isLeftVisible);
        angles['WESA'] = calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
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
        angles['WESA_LEFT'] = calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] = calculator.calculateWESA(useLeft: false, rawAngle: true);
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
        angles['WESA_LEFT'] = calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] = calculator.calculateWESA(useLeft: false, rawAngle: true);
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
        angles['WESA'] = calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
        angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
        angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
        angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
        angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        break;
      case AnalysisViewType.slrRight:
        angles['SLR_Angle_RIGHT'] = calculator.calculateSLRAngle(useLeft: false);
        break;
      case AnalysisViewType.slrLeft:
        angles['SLR_Angle_LEFT'] = calculator.calculateSLRAngle(useLeft: true);
        break;
    }
    return PoseAnalysisResult(pose: pose, angles: angles);
  }

  void dispose() {
    _poseDetector.close();
  }
}