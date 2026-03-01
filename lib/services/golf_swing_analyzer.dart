// lib/services/golf_swing_analyzer.dart
import 'dart:math';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/models/golf_analysis_result.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/utils/angle_calculator.dart';

class GolfSwingAnalyzer {
  final List<Pose> poses;
  final List<int> timestamps;
  final AnalysisViewType viewType;

  GolfSwingAnalyzer(this.poses, this.timestamps, this.viewType);

  GolfAnalysisResult? analyze() {
    // 데이터가 너무 적으면 분석 불가
    if (poses.length < 20) return null;

    // 1. 양쪽 손목의 중점(Wrist Point) 궤적 추출
    final wristPoints = poses.map((pose) {
      final lWrist = pose.landmarks[PoseLandmarkType.leftWrist];
      final rWrist = pose.landmarks[PoseLandmarkType.rightWrist];
      if (lWrist != null && rWrist != null && lWrist.likelihood > 0.5 && rWrist.likelihood > 0.5) {
        return Point((lWrist.x + rWrist.x) / 2, (lWrist.y + rWrist.y) / 2);
      }
      // 한쪽만 보일 경우
      if (lWrist != null && lWrist.likelihood > 0.5) return Point(lWrist.x, lWrist.y);
      if (rWrist != null && rWrist.likelihood > 0.5) return Point(rWrist.x, rWrist.y);
      return null;
    }).toList();

    // 2. 손목 속도 계산 (임팩트/피니시 감지 보조용)
    final wristVelocities = <double>[];
    for (int i = 0; i < wristPoints.length - 1; i++) {
      final p1 = wristPoints[i];
      final p2 = wristPoints[i + 1];
      if (p1 != null && p2 != null) {
        wristVelocities.add(p1.distanceTo(p2));
      } else {
        wristVelocities.add(0.0);
      }
    }

    // 3. 프레임 초기화
    final addressFrame = wristPoints.indexWhere((p) => p != null);
    if (addressFrame == -1) return null;

    int topFrame = -1;
    int impactFrame = -1;
    int finishFrame = -1;
    int takeawayFrame = -1;
    int backswingFrame = -1;
    int downswingFrame = -1;
    int followThroughFrame = -1;

    // ================= [핵심 로직: 임팩트 우선 감지] =================

    // 1. 임팩트 (Impact) 감지: 속도가 가장 빠른 지점을 먼저 찾음
    impactFrame = _findMaxVelocityFrame(wristVelocities, addressFrame);

    // 2. 백스윙 탑 (Top) 감지: 어드레스 ~ 임팩트 사이에서 가장 높은(Y값이 작은) 지점
    if (impactFrame != -1) {
      topFrame = _findMinYFrame(wristPoints, addressFrame, impactFrame);
    } else {
      // 임팩트를 못 찾은 경우(매우 느린 스윙 등) 기존 방식대로 80% 구간 탐색
      topFrame = _findMinYFrame(wristPoints, addressFrame, (wristPoints.length * 0.8).toInt());
      // 탑 이후 가장 빠른 곳을 다시 임팩트로 추정
      impactFrame = _findMaxVelocityFrame(wristVelocities, topFrame);
    }

    // 3. 피니시 (Finish) 감지: 임팩트 이후 가장 높은(Y값이 작은) 지점 또는 안정화 지점
    if (impactFrame != -1 && impactFrame < wristPoints.length - 1) {
      finishFrame = _findFinishFrame(wristPoints, wristVelocities, impactFrame);
    }

    // 오류 방지: 프레임을 찾지 못한 경우 보정
    if (topFrame == -1) topFrame = (addressFrame + (impactFrame - addressFrame) / 2).toInt();
    if (finishFrame == -1) finishFrame = wristPoints.length - 1;

    // --- 중간 단계 계산 (Y축 높이 비율 기반) ---
    if (addressFrame < wristPoints.length && topFrame < wristPoints.length && wristPoints[addressFrame] != null && wristPoints[topFrame] != null) {
      final double addressY = wristPoints[addressFrame]!.y;
      final double topY = wristPoints[topFrame]!.y;
      final double heightRange = addressY - topY; // 높이 차이 (양수)

      // 2단계: 테이크어웨이 (Level 2)
      final double takeawayTargetY = addressY - (heightRange * (2.0 / 6.0));
      takeawayFrame = _findFrameByTargetY(wristPoints, addressFrame, topFrame, takeawayTargetY);
      if (takeawayFrame == -1) takeawayFrame = addressFrame + (topFrame - addressFrame) ~/ 3;

      // 3단계: 백스윙 (Level 4)
      final double backswingTargetY = addressY - (heightRange * (4.0 / 6.0));
      backswingFrame = _findFrameByTargetY(wristPoints, addressFrame, topFrame, backswingTargetY);
      if (backswingFrame == -1) backswingFrame = addressFrame + (topFrame - addressFrame) * 2 ~/ 3;

      // 5단계: 다운스윙 (Level 4)
      downswingFrame = _findFrameByTargetY(wristPoints, topFrame, impactFrame, backswingTargetY);
      if (downswingFrame == -1) downswingFrame = topFrame + (impactFrame - topFrame) ~/ 2;

      // 7단계: 팔로우스루 (Level 4~5)
      final double followTargetY = addressY - (heightRange * (4.5 / 6.0));
      followThroughFrame = _findFrameByTargetY(wristPoints, impactFrame, finishFrame, followTargetY);
      if (followThroughFrame == -1) followThroughFrame = impactFrame + (finishFrame - impactFrame) ~/ 2;
    } else {
      // 좌표 데이터가 부족한 경우 단순 등분
      takeawayFrame = addressFrame + (topFrame - addressFrame) ~/ 4;
      backswingFrame = addressFrame + (topFrame - addressFrame) * 3 ~/ 4;
      downswingFrame = topFrame + (impactFrame - topFrame) ~/ 2;
      followThroughFrame = impactFrame + (finishFrame - impactFrame) ~/ 2;
    }

    // ================= [로직 종료] =================

    // 어드레스 프레임에서 기준점(골반 중심)과 척도(어깨 너비) 계산
    double addressHipCenterX = 0.0;
    double shoulderWidth = 1.0; // 0으로 나누기 방지용 기본값

    if (addressFrame != -1 && addressFrame < poses.length) {
      final addressPose = poses[addressFrame];
      final leftHip = addressPose.landmarks[PoseLandmarkType.leftHip];
      final rightHip = addressPose.landmarks[PoseLandmarkType.rightHip];
      final leftShoulder = addressPose.landmarks[PoseLandmarkType.leftShoulder];
      final rightShoulder = addressPose.landmarks[PoseLandmarkType.rightShoulder];

      if (leftHip != null && rightHip != null && leftShoulder != null && rightShoulder != null) {
        // 골반 중심 X 좌표 (기준점)
        addressHipCenterX = (leftHip.x + rightHip.x) / 2;
        // 어깨 너비 (정규화를 위한 척도)
        shoulderWidth = sqrt(pow(leftShoulder.x - rightShoulder.x, 2) + pow(leftShoulder.y - rightShoulder.y, 2));
        if (shoulderWidth == 0) shoulderWidth = 1.0;
      }
    }

    final Map<GolfSwingPhase, int> phaseFrames = {
      GolfSwingPhase.address: addressFrame,
      GolfSwingPhase.takeaway: takeawayFrame,
      GolfSwingPhase.backswing: backswingFrame,
      GolfSwingPhase.top: topFrame,
      GolfSwingPhase.downswing: downswingFrame,
      GolfSwingPhase.impact: impactFrame,
      GolfSwingPhase.followThrough: followThroughFrame,
      GolfSwingPhase.finish: finishFrame,
    };

    final Map<GolfSwingPhase, GolfPhaseResult> phaseResults = {};
    phaseFrames.forEach((phase, frameIndex) {
      if (frameIndex >= 0 && frameIndex < poses.length) {
        final pose = poses[frameIndex];
        final calculator = AngleCalculator(pose.landmarks);

        final angles = _calculateAnglesForPhase(
            pose,
            calculator,
            addressHipCenterX,
            shoulderWidth
        );

        phaseResults[phase] = GolfPhaseResult(
          frameIndex: frameIndex,
          angles: angles,
        );
      }
    });

    return GolfAnalysisResult(phases: phaseResults);
  }

  // --- 헬퍼 함수들 ---

  int _findMaxVelocityFrame(List<double> velocities, int start) {
    int maxFrame = -1;
    double maxVel = -1.0;
    for (int i = start; i < velocities.length; i++) {
      if (velocities[i] > maxVel) {
        maxVel = velocities[i];
        maxFrame = i;
      }
    }
    return maxFrame;
  }

  int _findMinYFrame(List<Point<double>?> points, int start, int end) {
    int minFrame = -1;
    double minY = double.infinity;
    final safeEnd = min(end, points.length - 1);

    for (int i = start; i <= safeEnd; i++) {
      final p = points[i];
      if (p != null && p.y < minY) {
        minY = p.y;
        minFrame = i;
      }
    }
    return minFrame;
  }

  int _findFinishFrame(List<Point<double>?> points, List<double> velocities, int impactFrame) {
    int highestFrame = _findMinYFrame(points, impactFrame, points.length - 1);
    int stableFrame = -1;
    const double velocityThreshold = 5.0;
    for (int i = impactFrame + 5; i < velocities.length - 5; i++) {
      if (velocities[i] < velocityThreshold && velocities[i+1] < velocityThreshold) {
        stableFrame = i;
        break;
      }
    }
    if (stableFrame != -1 && highestFrame != -1) {
      return max(stableFrame, highestFrame);
    }
    return highestFrame != -1 ? highestFrame : points.length - 1;
  }

  int _findFrameByTargetY(List<Point<double>?> points, int start, int end, double targetY) {
    if (start >= end) return -1;
    int closestFrame = -1;
    double minDiff = double.infinity;
    for (int i = start; i <= end; i++) {
      final p = points[i];
      if (p != null) {
        double diff = (p.y - targetY).abs();
        if (diff < minDiff) {
          minDiff = diff;
          closestFrame = i;
        }
      }
    }
    return closestFrame;
  }

  // [수정]
  Map<String, double?> _calculateAnglesForPhase(
      Pose pose,
      AngleCalculator calculator,
      double addressHipCenterX,
      double shoulderWidth
      ) {
    final angles = <String, double?>{};

    // [오류 수정] calculator.landmarks 대신 pose.landmarks 사용
    // AngleCalculator 내부의 landmarks는 private이거나 더 이상 접근 불가능할 수 있음
    final isLeftVisible = (pose.landmarks[PoseLandmarkType.leftAnkle]?.likelihood ?? 0) > 0.5;

    switch (viewType) {
      case AnalysisViewType.golfFront:
      case AnalysisViewType.golfBack:
      case AnalysisViewType.golfSide:
        angles['AAA(ear)'] = calculator.calculateAAA_auricle();
        angles['EEA(elbow)'] = calculator.calculateEEA_elbow();
        angles['WWA'] = calculator.calculateWWA();
        angles['SSA'] = calculator.calculateSSA();
        angles['HHA'] = calculator.calculateHHA();
        angles['KKA'] = calculator.calculateKKA();
        angles['FFA'] = calculator.calculateFFA();

        angles['ESHA_LEFT'] = calculator.calculateESHA(useLeft: true);
        angles['ESHA_RIGHT'] = calculator.calculateESHA(useLeft: false);
        angles['WESA_LEFT'] = calculator.calculateWESA(useLeft: true, rawAngle: true);
        angles['WESA_RIGHT'] = calculator.calculateWESA(useLeft: false, rawAngle: true);
        angles['SHKA_LEFT'] = calculator.calculateSHKA(useLeft: true);
        angles['SHKA_RIGHT'] = calculator.calculateSHKA(useLeft: false);
        angles['HHK_LEFT'] = calculator.calculateHHK(isLeftTarget: true);
        angles['HHK_RIGHT'] = calculator.calculateHHK(isLeftTarget: false);
        angles['HKAA_LEFT'] = calculator.calculateKVA(useLeft: true);
        angles['HKAA_RIGHT'] = calculator.calculateKVA(useLeft: false);

        if(viewType == AnalysisViewType.golfSide) {
          angles['HeadLevel'] = calculator.calculateHeadLevelAngle(useLeft: isLeftVisible);
          angles['LLA'] = calculator.calculateLLA();
          angles['PTA'] = calculator.calculatePTA();
          angles['WESA'] = calculator.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
          angles['ESHA'] = calculator.calculateESHA(useLeft: isLeftVisible);
          angles['SHKA'] = calculator.calculateSHKA(useLeft: isLeftVisible);
          angles['HKAA'] = calculator.calculateKVA(useLeft: isLeftVisible);
          angles['KAFA'] = calculator.calculateKAFA(useLeft: isLeftVisible);
        }
        break;
      default:
        break;
    }

    angles['Spine Forward Tilt'] = calculator.calculateTKA();
    angles['Knee Flex'] = calculator.calculateKVA(useLeft: isLeftVisible);

    // Z축 3D 회전 분석
    final shoulderTilt = calculator.calculateSSA();
    final hipTilt = calculator.calculateHHA();
    final shoulderRotation = calculator.calculateShoulderRotation();
    final hipRotation = calculator.calculateHipRotation();
    final xFactor = calculator.calculateXFactor();

    angles['Shoulder Turn'] = shoulderRotation ?? shoulderTilt;
    angles['Hip Turn'] = hipRotation ?? hipTilt;
    angles['Shoulder Rotation'] = shoulderRotation;
    angles['Hip Rotation'] = hipRotation;
    angles['X-Factor'] = xFactor;
    angles['Shoulder Tilt'] = shoulderTilt;
    angles['Hip Tilt'] = hipTilt;

    // 골반의 좌우 이동량 계산 (Sway/Slide 분석용)
    final leftHip = pose.landmarks[PoseLandmarkType.leftHip];
    final rightHip = pose.landmarks[PoseLandmarkType.rightHip];

    if (leftHip != null && rightHip != null && shoulderWidth > 0) {
      final currentHipCenterX = (leftHip.x + rightHip.x) / 2;

      // 이동량 = (현재위치 - 기준위치) / 어깨너비
      double shiftRatio = (currentHipCenterX - addressHipCenterX) / shoulderWidth;

      // 데이터를 맵에 저장
      angles['Hip Lateral Shift'] = shiftRatio;
    }

    return angles;
  }
}