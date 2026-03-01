// lib/utils/angle_calculator.dart
import 'dart:math' as math; // [Fix] math 별칭 사용
import 'dart:ui'; // Offset 사용을 위해 추가
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

/// ML Kit Pose 랜드마크 또는 사용자 보정 좌표를 기반으로 신체 각도를 계산하는 유틸리티 클래스
class AngleCalculator {
  // 커스텀 랜드마크 ID 상수 정의 (사용자 보정용)
  static const int P_PSIS = 33; // 후상장골극
  static const int P_ASIS = 34; // 전상장골극

  //  척추 정밀 분석용 커스텀 랜드마크 추가
  static const int P_C7 = 35;   // 목뼈 아래 (Cervical 7)
  static const int P_T12 = 36;  // 등-허리 경계 (Thoracic 12)
  static const int P_L3 = 37;   // 허리 가장 들어간 곳 (Lumbar 3 - Apex)
  static const int P_S1 = 38;   // 꼬리뼈 상단 (Sacrum 1)

  // 1. 데이터 소스 (둘 중 하나는 반드시 존재해야 함)
  final Map<PoseLandmarkType, PoseLandmark>? _poseLandmarks;
  final Map<int, Offset>? _correctedLandmarks;

  // 2. ML Kit PoseLandmark 맵 생성자 (기본 모드)
  AngleCalculator(Map<PoseLandmarkType, PoseLandmark> landmarks)
      : _poseLandmarks = landmarks,
        _correctedLandmarks = null;

  // 3. 사용자 보정 좌표(Offset) 맵 생성자 (수정 모드)
  //  Map<PoseLandmarkType, Offset> -> Map<int, Offset> 호환
  AngleCalculator.fromCorrection(Map<int, Offset> correctedLandmarks)
      : _poseLandmarks = null,
        _correctedLandmarks = correctedLandmarks;

  // =========================================================================
  // 정밀 분석용 통합 계산 메서드 (재분석 시 호출됨)
  // [New Modified] 수동 보정 후 재분석 시 스쿼트(OHSA) 지표들이 날아가지 않도록 모두 추가
  // =========================================================================
  static Map<String, double> calculateAllAngles(Map<int, Offset> landmarks) {
    final Map<String, double> angles = {};

    // 계산기 인스턴스 생성 (사용자 보정 좌표 기준)
    final calc = AngleCalculator.fromCorrection(landmarks);

    // 1. PelvicTilt
    angles['PelvicTilt'] = calculatePelvicTiltAngle(landmarks);

    // 2. LLA
    final customLLA = calc.calculateCustomLLA();
    if (customLLA != null) angles['Custom_LLA'] = customLLA;

    // 3. TKA
    final customTKA = calc.calculateCustomTKA_Inclination();
    if (customTKA != null) angles['Custom_TKA'] = customTKA;

    // 4. Custom CVA (Ear - C7)
    if (landmarks.containsKey(P_C7)) {
      Offset? ear = landmarks[7] ?? landmarks[8];
      Offset c7 = landmarks[P_C7]!;
      if (ear != null) {
        double dy = ear.dy - c7.dy;
        double dx = ear.dx - c7.dx;
        double angleDeg = math.atan2(dy, dx.abs()) * (180 / math.pi);
        angles['Custom_CVA'] = angleDeg.abs();
      }
    }

    // 5. Custom CLA (C7 - Ear - Nose)
    if (landmarks.containsKey(P_C7) && landmarks.containsKey(0) && (landmarks.containsKey(7) || landmarks.containsKey(8))) {
      Offset c7 = landmarks[P_C7]!;
      Offset nose = landmarks[0]!;
      Offset? ear = landmarks[7] ?? landmarks[8];
      if (ear != null) {
        double angle1 = math.atan2(c7.dy - ear.dy, c7.dx - ear.dx);
        double angle2 = math.atan2(nose.dy - ear.dy, nose.dx - ear.dx);
        double diff = (angle2 - angle1) * 180 / math.pi;
        double degrees = diff.abs();
        if (degrees > 180) degrees = 360 - degrees;
        angles['Custom_CLA'] = degrees;
      }
    }

    // 6. Sway Ratio
    final swayRatio = calc.calculateSwayRatio(useLeft: true);
    if (swayRatio != null) {
      angles['SwayRatio'] = swayRatio;
    }

    // =========================================================
    // [핵심 해결 포인트] 오버헤드 스쿼트(OHSA) 지표 재계산 로직 추가
    // =========================================================

    // (1) 정강이-몸통 각도 차이 (Tibia-Torso Angle Difference)
    final torsoDiffL = calc.calculateTorsoTibiaDiff(useLeft: true);
    if (torsoDiffL != null) {
      angles['TorsoTibiaDiff_LEFT'] = torsoDiffL;
      angles['TorsoTibiaDiff'] = torsoDiffL; // 공통 키에 매핑
    }
    final torsoDiffR = calc.calculateTorsoTibiaDiff(useLeft: false);
    if (torsoDiffR != null) {
      angles['TorsoTibiaDiff_RIGHT'] = torsoDiffR;
      if (angles['TorsoTibiaDiff'] == null) angles['TorsoTibiaDiff'] = torsoDiffR;
    }

    // (2) 고관절 스쿼트 깊이 (Hip Flexion Depth)
    final hipFlexL = calc.calculateHipFlexionDepth(useLeft: true);
    if (hipFlexL != null) {
      angles['HipFlexionDepth_LEFT'] = hipFlexL;
      angles['HipFlexionDepth'] = hipFlexL;
    }
    final hipFlexR = calc.calculateHipFlexionDepth(useLeft: false);
    if (hipFlexR != null) {
      angles['HipFlexionDepth_RIGHT'] = hipFlexR;
      if (angles['HipFlexionDepth'] == null) angles['HipFlexionDepth'] = hipFlexR;
    }

    // (3) 발목 배측굴곡 (Dorsiflexion)
    final dfL = calc.calculateAnkleDorsiflexion(useLeft: true);
    if (dfL != null) angles['Dorsiflexion_LEFT'] = dfL;
    final dfR = calc.calculateAnkleDorsiflexion(useLeft: false);
    if (dfR != null) angles['Dorsiflexion_RIGHT'] = dfR;

    // (4) 무릎 정렬 편차 (FPPA)
    final fppaL = calc.calculateFPPA(useLeft: true);
    if (fppaL != null) angles['FPPA_LEFT'] = fppaL;
    final fppaR = calc.calculateFPPA(useLeft: false);
    if (fppaR != null) angles['FPPA_RIGHT'] = fppaR;

    // (5) 어깨 굴곡 (Shoulder Flexion)
    final shoulderFlexL = calc.calculateShoulderFlexion(useLeft: true);
    if (shoulderFlexL != null) {
      angles['ShoulderFlexion_LEFT'] = shoulderFlexL;
      angles['ShoulderFlexion'] = shoulderFlexL;
    }
    final shoulderFlexR = calc.calculateShoulderFlexion(useLeft: false);
    if (shoulderFlexR != null) {
      angles['ShoulderFlexion_RIGHT'] = shoulderFlexR;
      if (angles['ShoulderFlexion'] == null) angles['ShoulderFlexion'] = shoulderFlexR;
    }
    // (6) 비대칭 체중 중심 (HHA)
    final hha = calc.calculateHHA();
    if (hha != null) angles['HHA'] = hha;
    return angles;
  }

  // ============== 내부 헬퍼 함수 (Coordinate Access) ==============

  /// 랜드마크 타입에 따른 좌표(Offset) 반환
  /// _correctedLandmarks가 있으면 우선 사용합니다.
  Offset? _getCoordinate(PoseLandmarkType type) {
    if (_correctedLandmarks != null) {
      // [Modified] PoseLandmarkType.index를 사용하여 int 키로 접근
      return _correctedLandmarks![type.index];
    } else if (_poseLandmarks != null) {
      final landmark = _poseLandmarks![type];
      if (landmark == null) return null;
      return Offset(landmark.x, landmark.y);
    }
    return null;
  }

  // 커스텀 ID로 좌표 가져오기 (수동 보정 데이터 전용, 예: 33번 이상)
  Offset? _getCustomCoordinate(int id) {
    if (_correctedLandmarks != null && _correctedLandmarks!.containsKey(id)) {
      return _correctedLandmarks![id];
    }
    return null;
  }

  /// 좌/우 랜드마크의 2D 중앙점 계산
  Offset? _getMidPoint(PoseLandmarkType t1, PoseLandmarkType t2) {
    final p1 = _getCoordinate(t1);
    final p2 = _getCoordinate(t2);

    if (p1 != null && p2 != null) {
      return Offset((p1.dx + p2.dx) / 2, (p1.dy + p2.dy) / 2);
    }
    return p1 ?? p2;
  }

  //  좌우 높이 비교 함수 (비대칭 분석용)
  int compareHeight(PoseLandmarkType leftType, PoseLandmarkType rightType) {
    final left = _getCoordinate(leftType);
    final right = _getCoordinate(rightType);
    if (left == null || right == null) return 0;

    const double threshold = 1.0;
    final diff = left.dy - right.dy;

    if (diff.abs() < threshold) return 0;
    return diff > 0 ? 1 : -1;
  }

  // ============== 기본 기하학 헬퍼 (Geometry Helpers) ==============

  /// 세 점(p1-p2-p3) 사이의 내각(Inner Angle, 0~180도)을 계산합니다. (p2가 중심점)
  double? _getAngle(Offset? p1, Offset? p2, Offset? p3) {
    if (p1 == null || p2 == null || p3 == null) return null;

    //math.atan2 사용
    final double angle1 = math.atan2(p1.dy - p2.dy, p1.dx - p2.dx);
    final double angle2 = math.atan2(p3.dy - p2.dy, p3.dx - p2.dx);

    double diff = angle2 - angle1;

    // math.pi 사용
    double degrees = diff * 180 / math.pi;

    degrees = degrees.abs();
    if (degrees > 180) {
      degrees = 360 - degrees;
    }

    return degrees;
  }

  /// 두 점을 잇는 선과 수평선 사이의 예각 (0~90도)
  double? _getHorizontalAngle(Offset? p1, Offset? p2) {
    if (p1 == null || p2 == null) return null;

    final double dy = p2.dy - p1.dy;
    final double dx = p2.dx - p1.dx;
    // math.atan2, math.pi 사용
    final double angleRad = math.atan2(dy, dx);
    double angleDeg = angleRad * 180 / math.pi;

    angleDeg = -angleDeg;

    if (angleDeg.abs() > 90) {
      if (angleDeg > 0) {
        angleDeg = 180 - angleDeg;
      } else {
        angleDeg = -180 - angleDeg;
      }
    }

    return angleDeg;
  }

  /// 두 점(p1-p2)을 잇는 선과 p1을 지나는 수직선 사이의 예각 (0~90도)
  double? _getVerticalAngle(Offset? p1, Offset? p2) {
    if (p1 == null || p2 == null) return null;

    final double dy = p2.dy - p1.dy;
    final double dx = p2.dx - p1.dx;

    // math.atan2, math.pi 사용
    final double angleRad = math.atan2(dx, dy);
    double angleDeg = angleRad * 180 / math.pi;

    angleDeg = angleDeg.abs();

    if (angleDeg > 90) {
      angleDeg = 180 - angleDeg;
    }

    return angleDeg;
  }
  // =========================================================================
  // [New Added] OHSA 임상 가이드라인 정밀 분석 로직 (Overhead Squat Assessment)
  // =========================================================================

  /// [1단계: 발목] 배측굴곡(Dorsiflexion) 각도 계산
  /// 정상 20도 이상 (최소 15도 유지), 비정상 15도 미만
  double? calculateAnkleDorsiflexion({required bool useLeft}) {
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);
    final foot = _getCoordinate(useLeft ? PoseLandmarkType.leftFootIndex : PoseLandmarkType.rightFootIndex);

    final angle = _getAngle(knee, ankle, foot);
    if (angle == null) return null;

    // 선 자세(약 90도)를 기준으로 정강이가 발등 쪽으로 기울어진 예각 편차를 구함
    // 예: 스쿼트 시 무릎이 굽어 내각이 70도가 되면, 배측굴곡은 90 - 70 = 20도
    return 90.0 - angle;
  }

  /// [2단계: 무릎] FPPA (Frontal Plane Projection Angle) - 전면 뷰 무릎 내반/외반 편차
  /// 정상 0~5도, 비정상 10도 이상 (Valgus)
  double? calculateFPPA({required bool useLeft}) {
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);

    final angle = _getAngle(hip, knee, ankle);
    if (angle == null || hip == null || knee == null || ankle == null) return null;

    // 180도(완전 직선) 기준 편차
    double deviation = 180.0 - angle;

    // 내반/외반 방향 판별 (Cross Product 활용)
    final crossProduct = (ankle.dx - hip.dx) * (knee.dy - hip.dy) - (ankle.dy - hip.dy) * (knee.dx - hip.dx);

    if (useLeft) {
      // 좌측 다리 (화면 우측): crossProduct > 0 이면 안쪽(Valgus)으로 무너짐
      return crossProduct > 0 ? deviation : -deviation;
    } else {
      // 우측 다리 (화면 좌측): crossProduct < 0 이면 안쪽(Valgus)으로 무너짐
      return crossProduct < 0 ? deviation : -deviation;
    }
  }

  /// [3단계: 몸통] 정강이-몸통 각도 차이 (Tibia-Torso Angle Difference)
  /// 정상 0~10도 차이, 비정상 15도 이상 차이
  double? calculateTorsoTibiaDiff({required bool useLeft}) {
    final shoulder = _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder);
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);

    final torsoAngle = _getVerticalAngle(shoulder, hip);
    final tibiaAngle = _getVerticalAngle(knee, ankle);

    if (torsoAngle == null || tibiaAngle == null) return null;

    // 상체 기울기와 정강이 기울기의 절대적 평행도 차이 계산
    return (torsoAngle - tibiaAngle).abs();
  }

  /// [4단계: 스쿼트 깊이] 고관절 굴곡 각도 (Hip Flexion Depth)
  /// 정상 95~120도, 비정상 90도 미만 (가동성 부족)
  double? calculateHipFlexionDepth({required bool useLeft}) {
    final shoulder = _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder);
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);

    // 어깨-고관절-무릎이 이루는 내각
    return _getAngle(shoulder, hip, knee);
  }

  /// [5단계: 어깨] 어깨 굴곡 각도 (Shoulder Flexion)
  /// 정상 170~180도, 비정상 160도 미만 (팔 떨어짐)
  double? calculateShoulderFlexion({required bool useLeft}) {
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final shoulder = _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder);
    final elbow = _getCoordinate(useLeft ? PoseLandmarkType.leftElbow : PoseLandmarkType.rightElbow);

    // 고관절-어깨-팔꿈치가 이루는 내각
    return _getAngle(hip, shoulder, elbow);
  }

  // ============== 분석 로직 (Analysis Methods) ==============

  double? calculateHeadLevelAngle({required bool useLeft}) {
    final ear = _getCoordinate(useLeft ? PoseLandmarkType.leftEar : PoseLandmarkType.rightEar);
    final shoulder = _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder);
    return _getVerticalAngle(shoulder, ear);
  }

  double? calculateKneePosition({required bool useLeft}) {
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);

    if (hip == null || knee == null || ankle == null) return null;

    final crossProduct = (ankle.dx - hip.dx) * (knee.dy - hip.dy) -
        (ankle.dy - hip.dy) * (knee.dx - hip.dx);

    // math.sqrt, math.pow 사용
    final distance = math.sqrt(math.pow(ankle.dx - hip.dx, 2) + math.pow(ankle.dy - hip.dy, 2));
    final threshold = distance * 0.01;

    if (useLeft) {
      if (crossProduct > threshold) return -1.0;
      if (crossProduct < -threshold) return 1.0;
    } else {
      if (crossProduct > threshold) return 1.0;
      if (crossProduct < -threshold) return -1.0;
    }

    return 0.0;
  }

  double? calculatePelvicTiltBackView({required bool useLeft}) {
    final leftHip = _getCoordinate(PoseLandmarkType.leftHip);
    final rightHip = _getCoordinate(PoseLandmarkType.rightHip);

    if (leftHip == null || rightHip == null) return null;

    final diff = leftHip.dy - rightHip.dy;
    final threshold = (rightHip.dx - leftHip.dx).abs() * 0.02;

    if (diff.abs() < threshold) return 0.0;

    if (diff < 0) {
      return useLeft ? 1.0 : -1.0;
    } else {
      return useLeft ? -1.0 : 1.0;
    }
  }

  // 각 부위별 기본 수평/수직 각도 계산 (PoseLandmarkType 기준)
  double? calculateEEA_eye() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftEye), _getCoordinate(PoseLandmarkType.rightEye));
  double? calculateAAA_auricle() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftEar), _getCoordinate(PoseLandmarkType.rightEar));
  double? calculateMMA() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftMouth), _getCoordinate(PoseLandmarkType.rightMouth));
  double? calculateWWA() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftWrist), _getCoordinate(PoseLandmarkType.rightWrist));
  double? calculateEEA_elbow() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftElbow), _getCoordinate(PoseLandmarkType.rightElbow));
  double? calculateSSA() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftShoulder), _getCoordinate(PoseLandmarkType.rightShoulder));
  double? calculateHHA() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftHip), _getCoordinate(PoseLandmarkType.rightHip));
  double? calculateKKA() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftKnee), _getCoordinate(PoseLandmarkType.rightKnee));
  double? calculateAAA_ankle() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftAnkle), _getCoordinate(PoseLandmarkType.rightAnkle));
  double? calculateFFA() => _getHorizontalAngle(_getCoordinate(PoseLandmarkType.leftFootIndex), _getCoordinate(PoseLandmarkType.rightFootIndex));

  // 팔꿈치 각도 (WESA)
  double? calculateWESA({required bool useLeft, bool rawAngle = false}) {
    final angle = _getAngle(
        _getCoordinate(useLeft ? PoseLandmarkType.leftWrist : PoseLandmarkType.rightWrist),
        _getCoordinate(useLeft ? PoseLandmarkType.leftElbow : PoseLandmarkType.rightElbow),
        _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder));
    if (angle == null) return null;
    return rawAngle ? angle : 180 - angle;
  }

  // 운반각 (Carrying Angle)
  double? calculateCarryingAngle({required bool useLeft}) {
    final wrist = _getCoordinate(useLeft ? PoseLandmarkType.leftWrist : PoseLandmarkType.rightWrist);
    final elbow = _getCoordinate(useLeft ? PoseLandmarkType.leftElbow : PoseLandmarkType.rightElbow);
    final shoulder = _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder);

    final angle = _getAngle(wrist, elbow, shoulder);
    if (angle == null) return null;
    return 180 - angle;
  }

  // 어깨 각도 (ESHA)
  double? calculateESHA({required bool useLeft}) {
    return _getAngle(
        _getCoordinate(useLeft ? PoseLandmarkType.leftElbow : PoseLandmarkType.rightElbow),
        _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder),
        _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip));
  }

  // 고관절 각도 (SHKA)
  double? calculateSHKA({required bool useLeft}) => _getAngle(
      _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder),
      _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip),
      _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee));

  // 무릎 각도 (HKAA / KVA)
  double? calculateHKAA({required bool useLeft}) => calculateKVA(useLeft: useLeft);

  double? calculateKVA({required bool useLeft}) => _getAngle(
      _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip),
      _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee),
      _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle));

  // 발목 각도 (KAFA)
  double? calculateKAFA({required bool useLeft}) => _getAngle(
      _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee),
      _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle),
      _getCoordinate(useLeft ? PoseLandmarkType.leftFootIndex : PoseLandmarkType.rightFootIndex));

  // 발목-뒤꿈치 각도 (KAHA)
  double? calculateKAHA({required bool useLeft}) => _getAngle(
      _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee),
      _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle),
      _getCoordinate(useLeft ? PoseLandmarkType.leftHeel : PoseLandmarkType.rightHeel));

  // 고관절 내전/외전 (HHK)
  double? calculateHHK({required bool isLeftTarget}) => _getAngle(
      _getCoordinate(isLeftTarget ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip),
      _getCoordinate(isLeftTarget ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip),
      _getCoordinate(isLeftTarget ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee));

  // 머리 전방 자세 (CVA) - 일반 랜드마크 기준
  double? calculateCVA() {
    final shoulder = _getCoordinate(PoseLandmarkType.rightShoulder) ?? _getCoordinate(PoseLandmarkType.leftShoulder);
    final ear = _getCoordinate(PoseLandmarkType.rightEar) ?? _getCoordinate(PoseLandmarkType.leftEar);
    if (shoulder == null || ear == null) return null;
    return _getHorizontalAngle(shoulder, ear);
  }

  double? calculateCMA() {
    // 1. 귀 좌표 가져오기 (오른쪽 우선, 없으면 왼쪽)
    final ear = _getCoordinate(PoseLandmarkType.rightEar) ?? _getCoordinate(PoseLandmarkType.leftEar);

    // 2. 눈 좌표 가져오기 (Outer 대신 일반 Eye 사용)
    final eye = _getCoordinate(PoseLandmarkType.rightEye) ?? _getCoordinate(PoseLandmarkType.leftEye);

    if (ear == null || eye == null) return null;

    // 3. [중요] 좌/우 측면 모두 정상 각도(0~90도)가 나오도록 직접 계산
    // 기존 _getHorizontalAngle을 쓰면 왼쪽 볼 때 170도가 나올 수 있으므로 여기서 바로 계산하는 게 안전합니다.
    final double dy = eye.dy - ear.dy;
    final double dx = eye.dx - ear.dx;

    // dx.abs()를 사용하여 방향(좌/우)에 상관없이 수평선과의 기울기만 구함
    final double angleRad = math.atan2(dy, dx.abs());
    final double angleDeg = angleRad * 180 / math.pi;

    return angleDeg.abs();
  }

  // 경추 전만 각도 (CLA)
  double? calculateCLA() {
    final nose = _getCoordinate(PoseLandmarkType.nose);
    final ear = _getCoordinate(PoseLandmarkType.rightEar) ?? _getCoordinate(PoseLandmarkType.leftEar);
    final c7Proxy = _getMidPoint(PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder);

    if (nose == null || ear == null || c7Proxy == null) return null;
    final c2Proxy = Offset((nose.dx + ear.dx) / 2, (nose.dy + ear.dy) / 2);

    final angle = _getVerticalAngle(c7Proxy, c2Proxy);
    return angle != null ? 90 - angle : null;
  }

  // 흉추 후만 (TKA) - 일반 ML Kit 포인트 추정
  double? calculateTKA() {
    final t1Proxy = _getMidPoint(PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder);
    final t12Proxy = _getMidPoint(PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
    final s1Proxy = _getMidPoint(PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee);
    return _getAngle(t1Proxy, t12Proxy, s1Proxy);
  }

  // 요추 전만 (LLA) - 일반 ML Kit 포인트 추정
  double? calculateLLA() {
    final l1Proxy = _getMidPoint(PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder);
    final s1Proxy = _getMidPoint(PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
    final ankleProxy = _getMidPoint(PoseLandmarkType.leftAnkle, PoseLandmarkType.rightAnkle);
    return _getAngle(l1Proxy, s1Proxy, ankleProxy);
  }

  // 골반 경사 (PTA) - 일반
  double? calculatePTA() {
    final hip = _getCoordinate(PoseLandmarkType.rightHip) ?? _getCoordinate(PoseLandmarkType.leftHip);
    final shoulder = _getCoordinate(PoseLandmarkType.rightShoulder) ?? _getCoordinate(PoseLandmarkType.leftShoulder);
    final angle = _getVerticalAngle(hip, shoulder);
    return angle != null ? 90 - angle : null;
  }

  // 대퇴골 회전
  double? calculateFemurRotation({required bool useLeft}) {
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final heel = _getCoordinate(useLeft ? PoseLandmarkType.leftHeel : PoseLandmarkType.rightHeel);

    if (hip == null || knee == null || heel == null) return null;

    final crossProduct = (knee.dx - hip.dx) * (heel.dy - hip.dy) -
        (knee.dy - hip.dy) * (heel.dx - hip.dx);

    if (useLeft) {
      return crossProduct / 100.0;
    } else {
      return -crossProduct / 100.0;
    }
  }

  double? calculateNMA() {
    final nose = _getCoordinate(PoseLandmarkType.nose);
    final lMouth = _getCoordinate(PoseLandmarkType.leftMouth);
    final rMouth = _getCoordinate(PoseLandmarkType.rightMouth);
    if (nose == null || lMouth == null || rMouth == null) return null;

    final mouthCenter = Offset((lMouth.dx + rMouth.dx)/2, (lMouth.dy + rMouth.dy)/2);
    return _getVerticalAngle(nose, mouthCenter);
  }

  double? calculateASA({required bool useLeft}) {
    return _getAngle(
        _getCoordinate(useLeft ? PoseLandmarkType.leftEar : PoseLandmarkType.rightEar),
        _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder),
        _getCoordinate(useLeft ? PoseLandmarkType.rightShoulder : PoseLandmarkType.leftShoulder)
    );
  }

  double? calculateHNA() {
    final nose = _getCoordinate(PoseLandmarkType.nose);
    final lShoulder = _getCoordinate(PoseLandmarkType.leftShoulder);
    final rShoulder = _getCoordinate(PoseLandmarkType.rightShoulder);
    if (nose == null || lShoulder == null || rShoulder == null) return null;

    final c7Proxy = Offset((lShoulder.dx + rShoulder.dx) / 2, (lShoulder.dy + rShoulder.dy) / 2);
    return _getVerticalAngle(c7Proxy, nose);
  }

  double? calculateFPA({required bool useLeft}) {
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);
    final foot = _getCoordinate(useLeft ? PoseLandmarkType.leftFootIndex : PoseLandmarkType.rightFootIndex);

    if (knee == null || ankle == null || foot == null) return null;

    final tibiaExtension = Offset(
        ankle.dx + (ankle.dx - knee.dx),
        ankle.dy + (ankle.dy - knee.dy)
    );
    return _getAngle(tibiaExtension, ankle, foot);
  }

  double? calculateAHA({required bool useLeft}) {
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);
    final heel = _getCoordinate(useLeft ? PoseLandmarkType.leftHeel : PoseLandmarkType.rightHeel);

    if (ankle == null || heel == null) return null;

    final deviation = heel.dx - ankle.dx;
    const threshold = 5.0;

    if (useLeft) {
      if (deviation < -threshold) return 1.0;
      if (deviation > threshold) return -1.0;
    } else {
      if (deviation > threshold) return 1.0;
      if (deviation < -threshold) return -1.0;
    }
    return 0.0;
  }

  // Q-Angle (Quadriceps Angle)
  double? calculateQAngle({required bool useLeft}) {
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);

    if (hip == null || knee == null || ankle == null) return null;

    final tibialTubercleProxy = Offset(
        knee.dx + (ankle.dx - knee.dx) * 0.1,
        knee.dy + (ankle.dy - knee.dy) * 0.1
    );
    return _getAngle(hip, knee, tibialTubercleProxy);
  }

  double? calculateHeelRise({required bool useLeft}) {
    final heel = _getCoordinate(useLeft ? PoseLandmarkType.leftHeel : PoseLandmarkType.rightHeel);
    final footIndex = _getCoordinate(useLeft ? PoseLandmarkType.leftFootIndex : PoseLandmarkType.rightFootIndex);
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);

    if (heel == null || footIndex == null || hip == null) return null;

    final bodyHeight = (hip.dy - footIndex.dy).abs();
    if (bodyHeight < 1) return 0.0;

    final riseAmount = footIndex.dy - heel.dy;
    return riseAmount / bodyHeight;
  }

  double? calculateVA_norse() => _getAngle(
      _getCoordinate(PoseLandmarkType.leftEar),
      _getCoordinate(PoseLandmarkType.nose),
      _getCoordinate(PoseLandmarkType.rightEar));

  double? calculateHAA({required bool useLeft}) => _getVerticalAngle(
      _getCoordinate(useLeft ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder),
      _getCoordinate(useLeft ? PoseLandmarkType.leftElbow : PoseLandmarkType.rightElbow));

  double? calculateLHA() => _getHorizontalAngle(
      _getCoordinate(PoseLandmarkType.leftHip),
      _getCoordinate(PoseLandmarkType.rightHip));

  double? calculateFA({required bool useLeft}) {
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);
    final footIndex = _getCoordinate(useLeft ? PoseLandmarkType.leftFootIndex : PoseLandmarkType.rightFootIndex);

    final angle = _getVerticalAngle(ankle, footIndex);
    if (angle == null) return null;
    return angle;
  }

  double? _getTransverseRotation(PoseLandmarkType t1, PoseLandmarkType t2) {
    if (_poseLandmarks == null) return null;

    final leftPoint = _poseLandmarks![t1];
    final rightPoint = _poseLandmarks![t2];

    if (leftPoint == null || rightPoint == null) return null;

    double deltaZ = leftPoint.z - rightPoint.z;
    double deltaX = leftPoint.x - rightPoint.x;

    // [Fix] math.atan2, math.pi 사용
    double angleRadians = math.atan2(deltaZ.abs(), deltaX.abs());
    return angleRadians * (180 / math.pi);
  }

  double? calculateShoulderRotation() {
    return _getTransverseRotation(PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder);
  }

  double? calculateHipRotation() {
    return _getTransverseRotation(PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
  }

  double? calculateXFactor() {
    final shoulderRot = calculateShoulderRotation();
    final hipRot = calculateHipRotation();
    if (shoulderRot == null || hipRot == null) return null;
    return (shoulderRot - hipRot).abs();
  }

  // 하지 직거상 검사 (SLR) 각도
  double? calculateSLRAngle({required bool useLeft}) {
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);

    return _getHorizontalAngle(hip, ankle);
  }

  // 커스텀 골반 경사 각도 계산 (수평면 기준)
  // 정적 메서드 (Static) - Provider에서 직접 호출 가능
  static double calculatePelvicTiltAngle(Map<int, Offset> landmarks) {
    if (!landmarks.containsKey(P_PSIS) || !landmarks.containsKey(P_ASIS)) {
      return 0.0;
    }

    Offset psis = landmarks[P_PSIS]!;
    Offset asis = landmarks[P_ASIS]!;

    double dy = asis.dy - psis.dy;
    double dx = asis.dx - psis.dx;

    // 좌측 뷰(ASIS가 PSIS보다 왼쪽에 위치)일 경우 X축 방향 보정
    // 왼쪽을 보고 있을 때는 dx가 음수가 되어 atan2 결과가 둔각(예: 170도)으로 나옵니다.
    // 이를 "피사체의 앞쪽(Face Forward)"을 기준으로 계산하기 위해 dx의 부호를 반전시킵니다.
    // 결과: 170도 -> 10도 (전방경사), -170도 -> -10도 (후방경사)
    if (dx < 0) {
      dx = -dx;
    }

    // 아크탄젠트로 각도 계산 (라디안 -> 도)
    double angle = math.atan2(dy, dx) * (180 / math.pi);

    return angle;
  }

  /// 골반 스웨이 비율 계산 (Sway Ratio)
  /// 반환값 > 0.1 (10% 이상)이면 Sway-back 의심
  double? calculateSwayRatio({required bool useLeft}) {
    final hip = _getCoordinate(useLeft ? PoseLandmarkType.leftHip : PoseLandmarkType.rightHip);
    final knee = _getCoordinate(useLeft ? PoseLandmarkType.leftKnee : PoseLandmarkType.rightKnee);
    final ankle = _getCoordinate(useLeft ? PoseLandmarkType.leftAnkle : PoseLandmarkType.rightAnkle);

    if (hip == null || knee == null || ankle == null) return null;

    // 1. 기준 길이(다리 길이 또는 정강이 길이) 계산 - 정규화를 위해
    final legHeight = (hip.dy - ankle.dy).abs();
    if (legHeight == 0) return 0.0;

    // 2. 수평 이동 거리 (Sway Distance)
    double swayDistance = (hip.dx - ankle.dx).abs();

    return swayDistance / legHeight;
  }

  // =========================================================
  // 커스텀 랜드마크 기반 척추 각도 계산
  // =========================================================

  /// 커스텀 LLA (Lumbar Lordosis Angle): T12 - L3 - S1
  /// 정상 범위: 약 145° ~ 160° (측정 방식에 따라 다름)
  /// - < 145°: 과전만 (Hyper Lordosis)
  /// - > 170°: 편평등 (Flat Back)
  double? calculateCustomLLA() {
    final t12 = _getCustomCoordinate(P_T12);
    final l3 = _getCustomCoordinate(P_L3); // Apex (가장 들어간 점)
    final s1 = _getCustomCoordinate(P_S1);

    // 3점이 모두 있어야 계산 가능
    if (t12 != null && l3 != null && s1 != null) {
      return _getAngle(t12, l3, s1);
    }
    return null; // 데이터 부족 시 null
  }

  /// 커스텀 TKA (Thoracic Kyphosis Angle): C7 - T12의 수직 기울기
  /// 수정된 로직: 180도(완전 수직/펴짐)를 기준으로 각도를 반환
  double? calculateCustomTKA_Inclination() {
    final c7 = _getCustomCoordinate(P_C7);
    final t12 = _getCustomCoordinate(P_T12);

    if (c7 == null || t12 == null) return null;

    // 1. 수직선 기준 기울기(Deviation) 계산
    final double dy = t12.dy - c7.dy;
    final double dx = t12.dx - c7.dx;

    // 0도에 가까울수록 수직
    final double inclinationRad = math.atan2(dx.abs(), dy.abs());
    final double inclinationDeg = inclinationRad * 180 / math.pi;

    // [Fix] 2. 진단 로직과 맞추기 위해 180도 기준으로 변환
    // 결과: 완전히 펴지면 180도, 굽을수록 170, 160... 140도로 감소
    return 180.0 - inclinationDeg;
  }

  /// (옵션) 3점 방식 TKA: C7 - T7(Apex) - T12 (Apex 포인트가 있다면)
  /// 흉추의 후만 곡선 자체를 측정
  double? calculateCustomTKA_Curvature(Offset? tApex) {
    final c7 = _getCustomCoordinate(P_C7);
    final t12 = _getCustomCoordinate(P_T12);

    if (c7 != null && t12 != null && tApex != null) {
      return _getAngle(c7, tApex, t12);
    }
    return null;
  }
}