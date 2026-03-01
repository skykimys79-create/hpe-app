// //lib/services/gait_analyzer.dart
import 'dart:math';
import 'package:collection/collection.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/models/gait_analysis_result.dart';
import 'package:hpe/models/gait_summary.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/utils/angle_calculator.dart';

/// 보행 이벤트(발꿈치 닿기 등) 감지를 위한 내부 데이터 클래스
class _GaitEvent {
  final int frameIndex;
  final PoseLandmarkType foot;
  final Pose pose;
  final int timestampMs;

  _GaitEvent(this.frameIndex, this.foot, this.pose, this.timestampMs);
}

/// [New Modified] 보행 분석 원칙(촬영면별 항목 분리 및 5단계 주기)을 완벽히 반영한 분석 클래스
class GaitAnalyzer {
  final List<Pose> poses;
  final List<int> timestamps;
  final MlKitService mlKitService;
  final AnalysisViewType viewType;

  GaitAnalyzer(this.poses, this.timestamps, this.mlKitService, this.viewType);

  /// [New Modified] 보행 요약 데이터 계산 (속도, 보폭, 케이던스 등)
  GaitSummary? calculateSummary() {
    final heelStrikes = _detectHeelStrikes();
    if (heelStrikes.length < 3) return null;

    // 픽셀 당 실제 거리(m) 환산 (평균 어깨 너비 40cm 기준)
    double pixelsPerMeter = 0;
    int count = 0;
    for (final pose in poses) {
      final lS = pose.landmarks[PoseLandmarkType.leftShoulder];
      final rS = pose.landmarks[PoseLandmarkType.rightShoulder];
      if (lS != null && rS != null && lS.likelihood > 0.5 && rS.likelihood > 0.5) {
        pixelsPerMeter += (lS.x - rS.x).abs() / 0.40;
        count++;
      }
    }
    pixelsPerMeter = (count == 0 || pixelsPerMeter == 0) ? 1.0 : pixelsPerMeter / count;

    final List<double> strideTimes = [];
    final List<double> strideLengths = [];
    final List<double> stepTimes = [];
    final List<double> stepLengths = [];
    final List<double> stepWidths = [];

    // 1. Step(한 발짝) 데이터 계산
    for (int i = 0; i < heelStrikes.length - 1; i++) {
      final s1 = heelStrikes[i];
      final s2 = heelStrikes[i + 1];
      stepTimes.add((s2.timestampMs - s1.timestampMs) / 1000.0);

      final p1 = s1.pose.landmarks[s1.foot]!;
      final p2 = s2.pose.landmarks[s2.foot]!;
      stepLengths.add(sqrt(pow(p2.y - p1.y, 2) + pow(p2.x - p1.x, 2)) / pixelsPerMeter);

      final oppFoot = s1.pose.landmarks[s1.foot == PoseLandmarkType.rightHeel ? PoseLandmarkType.leftHeel : PoseLandmarkType.rightHeel];
      if (oppFoot != null) {
        stepWidths.add((p1.x - oppFoot.x).abs() / pixelsPerMeter);
      }
    }

    // 2. Stride(한 걸음) 데이터 계산
    for (int i = 0; i < heelStrikes.length - 2; i++) {
      final s1 = heelStrikes[i];
      final s3 = heelStrikes[i + 2];
      if (s1.foot == s3.foot) {
        strideTimes.add((s3.timestampMs - s1.timestampMs) / 1000.0);
        final p1 = s1.pose.landmarks[s1.foot]!;
        final p3 = s3.pose.landmarks[s3.foot]!;
        strideLengths.add(sqrt(pow(p3.y - p1.y, 2) + pow(p3.x - p1.x, 2)) / pixelsPerMeter);
      }
    }

    final totalDuration = (heelStrikes.last.timestampMs - heelStrikes.first.timestampMs) / 1000.0;
    if (totalDuration <= 0 || stepTimes.isEmpty) return null;

    return GaitSummary(
      totalStrides: (stepLengths.length / 2).floor(),
      totalSteps: stepLengths.length,
      avgStrideLengthCm: (strideLengths.isNotEmpty ? strideLengths.average : stepLengths.average * 2) * 100,
      avgStepLengthCm: stepLengths.average * 100,
      avgStepWidthCm: stepWidths.isNotEmpty ? stepWidths.average * 100 : 0.0,
      avgStepRateStepsPerMin: (heelStrikes.length - 1) / totalDuration * 60,
      avgStrideTimeSec: strideTimes.isNotEmpty ? strideTimes.average : stepTimes.average * 2,
      avgStepTimeSec: stepTimes.average,
      avgWalkingSpeedMps: strideLengths.isNotEmpty && strideTimes.isNotEmpty ? strideLengths.average / strideTimes.average : 0.0,
    );
  }

  /// [New Modified] 좌/우 보행 주기를 각각 독립적으로 분석하여 리포트 기반 마련
  List<GaitCycleResult> analyzeCycles() {
    if (poses.length < 10) return [];
    final heelStrikes = _detectHeelStrikes();
    if (heelStrikes.length < 3) return [];

    final List<GaitCycleResult> cycles = [];

    // 우측발 주기 (Heel Strike -> 다음 Heel Strike)
    final rStrikes = heelStrikes.where((s) => s.foot == PoseLandmarkType.rightHeel).toList();
    if (rStrikes.length >= 2) {
      final c = _buildCycle(rStrikes[0], rStrikes[1], 'Right');
      if (c != null) cycles.add(c);
    }

    // 좌측발 주기
    final lStrikes = heelStrikes.where((s) => s.foot == PoseLandmarkType.leftHeel).toList();
    if (lStrikes.length >= 2) {
      final c = _buildCycle(lStrikes[0], lStrikes[1], 'Left');
      if (c != null) cycles.add(c);
    }
    return cycles;
  }

  /// [New Modified] 1주기를 5단계(HS, TO, MS, MSw, CE)로 나누고 그래프 데이터를 촬영면에 맞게 수집
  GaitCycleResult? _buildCycle(_GaitEvent start, _GaitEvent end, String foot) {
    final Map<String, List<double>> graphData = {};
    final isLeft = foot == 'Left';

    // 1주기 내의 모든 프레임에서 그래프용 각도 데이터 수집
    for (int i = start.frameIndex; i <= end.frameIndex; i++) {
      if (i >= poses.length) break;
      final calc = AngleCalculator(poses[i].landmarks);
      // [핵심] 촬영면에 최적화된 그래프용 항목 추출
      final frameAngles = _getAnglesForGraph(calc, isLeft);
      frameAngles.forEach((key, value) {
        if (value != null) graphData.putIfAbsent(key, () => []).add(value);
      });
    }

    final Map<GaitPhase, GaitPhaseResult> phases = {};

    // 1. 발꿈치 닿기 (Heel Strike)
    phases[GaitPhase.heelStrike] = _createPhaseResult(start.frameIndex);

    // 2. 발가락 떼기 (Toe Off) - 수직 속도 기반 탐색
    final toeOffIdx = _findToeOff(start.frameIndex, end.frameIndex, isLeft ? PoseLandmarkType.leftFootIndex : PoseLandmarkType.rightFootIndex);
    if (toeOffIdx == -1) return null;
    phases[GaitPhase.toeOff] = _createPhaseResult(toeOffIdx);

    // 3. 중간 디딤기 (Mid Stance) - HS와 TO 사이
    phases[GaitPhase.midStance] = _createPhaseResult(start.frameIndex + ((toeOffIdx - start.frameIndex) * 0.5).round());

    // 4. 중간 흔들기 (Mid Swing) - TO와 CE 사이
    phases[GaitPhase.midSwing] = _createPhaseResult(toeOffIdx + ((end.frameIndex - toeOffIdx) * 0.5).round());

    // 5. 주기 완료 (Cycle End)
    phases[GaitPhase.cycleEnd] = _createPhaseResult(end.frameIndex);

    return GaitCycleResult(
      foot: foot,
      cycleDuration: Duration(milliseconds: end.timestampMs - start.timestampMs),
      phases: phases,
      graphData: graphData,
      kneeAngles: graphData['HKAA'] ?? [],
      ankleAngles: graphData['KAFA'] ?? [],
      hipAngles: graphData['SHKA'] ?? [],
      footAngles: graphData['FA'] ?? [],
    );
  }

  /// [New Modified] 촬영면(Front/Back/Side)에 따른 그래프용 각도 목록 정의
  Map<String, double?> _getAnglesForGraph(AngleCalculator calc, bool isLeft) {
    final Map<String, double?> angles = {};
    switch (viewType) {
      case AnalysisViewType.gaitFront:
      case AnalysisViewType.gaitBack:
      // 정면/후면은 수평 밸런스(SSA, HHA)와 무릎 정렬(HKAA/KVA) 중심
        angles['SSA'] = calc.calculateSSA();
        angles['HHA'] = calc.calculateHHA();
        angles['HKAA'] = calc.calculateKVA(useLeft: isLeft);
        break;
      case AnalysisViewType.gaitSide:
      default:
      // 측면은 관절 굴곡(Hip, Knee, Ankle) 중심
        angles['SHKA'] = calc.calculateSHKA(useLeft: isLeft);
        angles['HKAA'] = calc.calculateHKAA(useLeft: isLeft);
        angles['KAFA'] = calc.calculateKAFA(useLeft: isLeft);
        angles['FA'] = calc.calculateFA(useLeft: isLeft);
        break;
    }
    return angles;
  }

  /// [New Modified] 리포트 테이블(Key Frames)용 측정 데이터 생성 (누락 없는 무결성 확보)
  GaitPhaseResult _createPhaseResult(int frameIndex) {
    final pose = poses[frameIndex];
    final calc = AngleCalculator(pose.landmarks);
    final Map<String, double?> angles = {};
    bool isLeftVisible = (pose.landmarks[PoseLandmarkType.leftAnkle]?.likelihood ?? 0) > 0.5;

    // [New Modified] 뷰 타입별 항목 선정 로직 통합
    if (viewType == AnalysisViewType.gaitFront || viewType == AnalysisViewType.gaitBack) {
      // 정면/후면: 수평각 지표 (SSA, HHA, KKA, AAA, FFA) 최우선 배치
      angles['SSA'] = calc.calculateSSA();
      angles['HHA'] = calc.calculateHHA();
      angles['KKA'] = calc.calculateKKA();
      angles['AAA(ankle)'] = calc.calculateAAA_ankle();
      angles['FFA'] = calc.calculateFFA();
      angles['AAA(ear)'] = calc.calculateAAA_auricle();

      // 정면 보행 분석에서 무릎 정렬(Q-angle)은 좌우 모두 표시
      angles['HKAA_LEFT'] = calc.calculateKVA(useLeft: true);
      angles['HKAA_RIGHT'] = calc.calculateKVA(useLeft: false);
    } else {
      // 측면: 관절 가동성 지표 (Hip, Knee, Ankle, Foot, Shoulder, Elbow)
      angles['SHKA'] = calc.calculateSHKA(useLeft: isLeftVisible);
      angles['HKAA'] = calc.calculateHKAA(useLeft: isLeftVisible);
      angles['KAFA'] = calc.calculateKAFA(useLeft: isLeftVisible);
      angles['FA'] = calc.calculateFA(useLeft: isLeftVisible);
      angles['ESHA'] = calc.calculateESHA(useLeft: isLeftVisible);
      angles['WESA'] = calc.calculateWESA(useLeft: isLeftVisible, rawAngle: true);
    }

    return GaitPhaseResult(
      frameIndex: frameIndex,
      timestampMs: timestamps[frameIndex],
      instantaneousAngles: angles,
    );
  }

  /// [New Modified] 발꿈치 닿기(Heel Strike) 검출 - 발뒤꿈치 Y속도의 0-Crossing 지점
  List<_GaitEvent> _detectHeelStrikes() {
    final strikes = <_GaitEvent>[];
    final lVels = <double>[];
    final rVels = <double>[];

    for (int i = 0; i < poses.length - 1; i++) {
      final l1 = poses[i].landmarks[PoseLandmarkType.leftHeel];
      final l2 = poses[i + 1].landmarks[PoseLandmarkType.leftHeel];
      final r1 = poses[i].landmarks[PoseLandmarkType.rightHeel];
      final r2 = poses[i + 1].landmarks[PoseLandmarkType.rightHeel];
      lVels.add((l2 != null && l1 != null) ? l2.y - l1.y : 0);
      rVels.add((r2 != null && r1 != null) ? r2.y - r1.y : 0);
    }

    for (int i = 1; i < lVels.length; i++) {
      // 하강(>0.5)하다가 멈추거나 상승 지점(<=0.5)을 HS로 간주
      if (lVels[i - 1] > 0.5 && lVels[i] <= 0.5) {
        if (strikes.isEmpty || strikes.last.foot != PoseLandmarkType.leftHeel) {
          strikes.add(_GaitEvent(i, PoseLandmarkType.leftHeel, poses[i], timestamps[i]));
        }
      }
      if (rVels[i - 1] > 0.5 && rVels[i] <= 0.5) {
        if (strikes.isEmpty || strikes.last.foot != PoseLandmarkType.rightHeel) {
          strikes.add(_GaitEvent(i, PoseLandmarkType.rightHeel, poses[i], timestamps[i]));
        }
      }
    }
    return strikes;
  }

  /// [New Modified] 발가락 떼기(Toe Off) 프레임 검출 - 발가락 위쪽 속도 최대 지점
  int _findToeOff(int start, int end, PoseLandmarkType type) {
    double maxUp = -double.infinity;
    int idx = -1;
    for (int i = start + 1; i < end && i < poses.length; i++) {
      final p1 = poses[i - 1].landmarks[type];
      final p2 = poses[i].landmarks[type];
      if (p1 != null && p2 != null) {
        final vel = p1.y - p2.y; // 위쪽 방향 속도
        if (vel > maxUp) {
          maxUp = vel;
          idx = i;
        }
      }
    }
    return idx;
  }
}