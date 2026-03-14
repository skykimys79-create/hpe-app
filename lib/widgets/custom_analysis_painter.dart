// lib/widgets/custom_analysis_painter.dart
import 'dart:ui' as ui;
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/services/ml_kit_service.dart'; // AnalysisViewType
import 'package:hpe/utils/angle_calculator.dart'; // 상수 사용 (P_C7, P_ASIS 등)

class CustomAnalysisPainter extends CustomPainter {
  /// Pose 객체는 이제 nullable입니다. (보정 데이터만 있을 수 있음)
  final Pose? pose;

  /// 사용자가 수정한 랜드마크 (우선순위 높음)
  final Map<int, Offset> correctedLandmarks;

  /// 계산된 각도 데이터
  final Map<String, double?> angles;

  final AnalysisViewType viewType;
  final Size imageSize;
  final AppLocalizations l10n;
  final bool showLabels;
  final ui.Image? logoImage;

  /// 데스크톱 캔버스 축소 비율 보상용 (기본 1.0 = 모바일)
  final double displayScale;

  /// 우측 뷰 강제 지정 (null이면 자동 감지)
  final bool? forceRightSide;

  // 선으로 그려진 랜드마크만 추적하기 위한 Set (중복 그리기 방지 및 스타일링)
  final Set<PoseLandmarkType> _drawnLandmarks = {};

  // 생성자
  CustomAnalysisPainter({
    this.pose,
    required this.correctedLandmarks,
    required this.angles,
    required this.viewType,
    required this.imageSize,
    required this.l10n,
    this.showLabels = true,
    this.logoImage,
    this.displayScale = 1.0,
    this.forceRightSide,
  });

  // =========================================================
  // 0. 다국어 및 헬퍼 함수
  // =========================================================

  String _getLocalizedTitle(String key) {
    final Map<String, String> names = {
      // 1. 수평 (Levels)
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
      // 높이 라벨
      'heightLabel': l10n.heightLabel,

      // 2. 관절 각도 (Angles)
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
      'HeelRise': l10n.heelRise,
      'SLR_Angle': l10n.slrTest,
      'SwayRatio': l10n.swayRatio,

      // 3. 자세 지표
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

      // 4. 커스텀 지표
      'Custom_CVA': '${l10n.cvaName} (Custom)',
      'Custom_CLA': '${l10n.claName} (Custom)',
      'Custom_TKA': '${l10n.tkaName} (Custom)',
      'Custom_LLA': '${l10n.llaName} (Custom)',
    };

    final baseKey = key.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');
    final displayName = names[baseKey] ?? key;
    if (key.endsWith('_LEFT')) return '$displayName ${l10n.leftSide}';
    if (key.endsWith('_RIGHT')) return '$displayName ${l10n.rightSide}';
    return displayName;
  }

  // 좌표 가져오기 (보정 데이터 우선)
  Offset? _getOffset(dynamic type) {
    // 1. 커스텀 ID (int) 확인
    if (type is int) {
      if (correctedLandmarks.containsKey(type)) {
        return correctedLandmarks[type];
      }
    }

    // 2. PoseLandmarkType 확인
    if (type is PoseLandmarkType) {
      // 커스텀 맵에 해당 인덱스가 있는지 확인 (ML Kit Enum Index)
      if (correctedLandmarks.containsKey(type.index)) {
        return correctedLandmarks[type.index];
      }
      // 없으면 Pose 객체에서 확인
      if (pose != null) {
        final landmark = pose!.landmarks[type];
        if (landmark != null && landmark.likelihood > 0.4) {
          return Offset(landmark.x, landmark.y);
        }
      }
    }

    // 3. int 타입이지만 Pose 객체의 인덱스로 접근하는 경우 (0~32)
    if (type is int && pose != null && type >= 0 && type <= 32) {
      // 보정된 값이 없고 Pose 객체가 있을 때
      if (!correctedLandmarks.containsKey(type)) {
        final landmarkType = PoseLandmarkType.values[type];
        final landmark = pose!.landmarks[landmarkType];
        if (landmark != null && landmark.likelihood > 0.4) {
          return Offset(landmark.x, landmark.y);
        }
      }
    }

    return null;
  }

  // 그리기 헬퍼 함수들
  double _landmarkRadiusSmall() {
    final r = imageSize.width * 0.006;
    return r.clamp(3.0, 6.0);
  }

  double _landmarkRadius() {
    return (imageSize.width * 0.008).clamp(4.0, 10.0);
  }

  double _arcRadiusSmall() {
    final r = imageSize.width * 0.02;
    return r.clamp(10.0, 22.0);
  }

  void _drawLine(Canvas canvas, Paint p, PoseLandmarkType p1, PoseLandmarkType p2) {
    final o1 = _getOffset(p1);
    final o2 = _getOffset(p2);
    if (o1 != null && o2 != null) {
      canvas.drawLine(o1, o2, p);
      _drawnLandmarks.add(p1);
      _drawnLandmarks.add(p2);
    }
  }

  void _drawDashedLine(Canvas canvas, Offset p1, Offset p2, {required Color color}) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final path = ui.Path()..moveTo(p1.dx, p1.dy);
    final distance = (p2 - p1).distance;
    final dashWidth = 5.0;
    final dashSpace = 5.0;
    double currentDistance = 0.0;
    final dx = p2.dx - p1.dx;
    final dy = p2.dy - p1.dy;

    while (currentDistance < distance) {
      double len = (currentDistance + dashWidth > distance)
          ? distance - currentDistance
          : dashWidth;
      path.relativeLineTo(len * (dx / distance), len * (dy / distance));
      currentDistance += dashWidth + dashSpace;
      path.relativeMoveTo(dashSpace * (dx / distance), dashSpace * (dy / distance));
    }
    canvas.drawPath(path, paint);
  }

  void _drawAngleArc(Canvas canvas, Paint paint, Offset center, Offset start, Offset end, {double? radius}) {
    final r = radius ?? (imageSize.width * 0.03).clamp(15.0, 30.0);
    final startAngle = math.atan2(start.dy - center.dy, start.dx - center.dx);
    final endAngle = math.atan2(end.dy - center.dy, end.dx - center.dx);
    double sweep = endAngle - startAngle;

    if (sweep > math.pi) sweep -= 2 * math.pi;
    if (sweep < -math.pi) sweep += 2 * math.pi;

    canvas.drawArc(
        Rect.fromCircle(center: center, radius: r),
        startAngle,
        sweep,
        false,
        paint
    );
  }

  void _drawJointArc(Canvas canvas, Paint paint, dynamic p1, dynamic center, dynamic p2) {
    final c = _getOffset(center);
    final o1 = _getOffset(p1);
    final o2 = _getOffset(p2);
    if (c != null && o1 != null && o2 != null) {
      _drawAngleArc(canvas, paint, c, o1, o2, radius: _arcRadiusSmall());
    }
  }

  void _drawLogo(Canvas canvas) {
    if (logoImage == null) return;
    final double logoWidth = math.max(100.0, imageSize.width * 0.15);
    final double scale = logoWidth / logoImage!.width;
    final double logoHeight = logoImage!.height * scale;
    final double padding = 20.0;

    final rect = Rect.fromLTWH(
        imageSize.width - logoWidth - padding,
        imageSize.height - logoHeight - padding,
        logoWidth,
        logoHeight
    );
    canvas.drawImageRect(
        logoImage!,
        Rect.fromLTWH(0, 0, logoImage!.width.toDouble(), logoImage!.height.toDouble()),
        rect,
        Paint()..filterQuality = FilterQuality.high
    );
  }

  // =========================================================
  // 1. Paint 메인 로직
  // =========================================================
  @override
  void paint(Canvas canvas, Size size) {
    // 캔버스 스케일링
    canvas.scale(size.width / imageSize.width, size.height / imageSize.height);

    if (logoImage != null) {
      _drawLogo(canvas);
    }

    final double baseStrokeWidth = imageSize.width * 0.003;
    final Paint linePaint = Paint()..color = Colors.amber..strokeWidth = baseStrokeWidth..style = PaintingStyle.stroke;
    final Paint pointPaint = Paint()..color = Colors.amber..style = PaintingStyle.fill;
    final Paint arcPaint = Paint()..color = Colors.cyanAccent..strokeWidth = baseStrokeWidth..style = PaintingStyle.stroke;
    final Paint standardLinePaint = Paint()..color = Colors.orange..strokeWidth = baseStrokeWidth..style = PaintingStyle.stroke;
    final Paint standardPointPaint = Paint()..color = Colors.red.withValues(alpha: 0.9)..style = PaintingStyle.fill;

    switch (viewType) {
      case AnalysisViewType.postureSide:
      case AnalysisViewType.headneckSide:
        _drawCustomPostureSide(canvas, linePaint, arcPaint, standardLinePaint);
        break;
      default:
      // 다른 뷰 타입 처리 (필요 시 추가)
        break;
    }

    // 1. PoseLandmarkType으로 정의된 기본 랜드마크 그리기 (이미 선으로 연결된 점들)
    for (final type in _drawnLandmarks) {
      final offset = _getOffset(type);
      if (offset != null) {
        final isLeft = type.toString().toLowerCase().contains('left');
        final r = _landmarkRadiusSmall();
        canvas.drawCircle(offset, r, isLeft ? (Paint()..color = Colors.blue.withValues(alpha: 0.9)) : standardPointPaint);
      }
    }

    // 2. 커스텀 포인트만 그리기 (33번 이상의 사용자 추가 포인트, C7/T12 등)
    // 표준 랜드마크(0~32)는 section 1에서 이미 처리되므로 여기서는 스킵
    // (양측 모두 그리면 선택한 뷰 반대쪽 점도 표시되어 혼란 유발)
    correctedLandmarks.forEach((id, offset) {
      if (id > 32) {
        canvas.drawCircle(offset, _landmarkRadius(), pointPaint..color = Colors.greenAccent);
      }
    });
  }

  // =========================================================
  // 2. 측면(Side) 커스텀 분석 그리기
  // =========================================================
  void _drawCustomPostureSide(Canvas canvas, Paint linePaint, Paint arcPaint, Paint standardLinePaint) {
    // 좌/우 측면 판단 로직 — forceRightSide가 지정되면 그것을 우선 사용
    bool isRightSide;
    if (forceRightSide != null) {
      isRightSide = forceRightSide!;
    } else if (_getOffset(PoseLandmarkType.leftShoulder) != null) {
      isRightSide = false;
    } else if (_getOffset(PoseLandmarkType.rightShoulder) != null) {
      isRightSide = true;
    } else {
      if (_getOffset(PoseLandmarkType.leftEar) != null) {
        isRightSide = false;
      } else {
        isRightSide = true;
      }
    }

    // 주요 관절 포인트 정의 (Left/Right 자동 선택)
    final eye = isRightSide ? PoseLandmarkType.rightEye : PoseLandmarkType.leftEye; // [Check] Eye (Pupil) 사용
    final ear = isRightSide ? PoseLandmarkType.rightEar : PoseLandmarkType.leftEar;
    final shoulder = isRightSide ? PoseLandmarkType.rightShoulder : PoseLandmarkType.leftShoulder;
    final elbow = isRightSide ? PoseLandmarkType.rightElbow : PoseLandmarkType.leftElbow;
    final wrist = isRightSide ? PoseLandmarkType.rightWrist : PoseLandmarkType.leftWrist;
    final hip = isRightSide ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip;
    final knee = isRightSide ? PoseLandmarkType.rightKnee : PoseLandmarkType.leftKnee;
    final ankle = isRightSide ? PoseLandmarkType.rightAnkle : PoseLandmarkType.leftAnkle;
    final foot = isRightSide ? PoseLandmarkType.rightFootIndex : PoseLandmarkType.leftFootIndex;

    final labelsToDraw = <Map<String, dynamic>>[];

    // --- 기본 스켈레톤 라인 그리기 ---
    _drawLine(canvas, standardLinePaint, eye, ear);
    _drawLine(canvas, standardLinePaint, ear, shoulder);
    _drawLine(canvas, standardLinePaint, shoulder, elbow);
    _drawLine(canvas, standardLinePaint, elbow, wrist);
    _drawLine(canvas, standardLinePaint, shoulder, hip);
    _drawLine(canvas, standardLinePaint, hip, knee);
    _drawLine(canvas, standardLinePaint, knee, ankle);
    _drawLine(canvas, standardLinePaint, ankle, foot);

    // ================== [Joint Angle Arcs] ==================
    final jointArcPaint = Paint()..color = Colors.orangeAccent..strokeWidth = 2.0..style = PaintingStyle.stroke;

    _drawJointArc(canvas, jointArcPaint, wrist, elbow, shoulder);
    _drawJointArc(canvas, jointArcPaint, elbow, shoulder, hip);
    _drawJointArc(canvas, jointArcPaint, shoulder, hip, knee);
    _drawJointArc(canvas, jointArcPaint, hip, knee, ankle);
    _drawJointArc(canvas, jointArcPaint, knee, ankle, foot);

    // ================== [Custom Logic - Head/Neck & Spine/Pelvis] ==================

    // --- (1) Custom CVA ---
    final earOffset = _getOffset(isRightSide ? 8 : 7);
    final c7 = _getOffset(AngleCalculator.P_C7);

    if (earOffset != null && c7 != null && angles['Custom_CVA'] != null) {
      canvas.drawLine(c7, earOffset, linePaint);
      final direction = (earOffset.dx >= c7.dx) ? 1.0 : -1.0;
      final horizonEnd = Offset(c7.dx + (150 * direction), c7.dy);
      _drawDashedLine(canvas, c7, horizonEnd, color: Colors.white.withValues(alpha: 0.7));
      _drawAngleArc(canvas, arcPaint, c7, horizonEnd, earOffset);

      labelsToDraw.add({
        'name': '${l10n.cvaName} (Custom)',
        'angle': angles['Custom_CVA'],
        'color': Colors.amber,
        'textColor': Colors.black,
        'pos': earOffset,
      });
    }

    // --- (2) Custom CLA ---
    final noseOffset = _getOffset(0);
    if (angles['Custom_CLA'] != null && noseOffset != null && earOffset != null && c7 != null) {
      canvas.drawLine(noseOffset, earOffset, linePaint);
      canvas.drawLine(earOffset, c7, linePaint);
      _drawAngleArc(canvas, arcPaint, earOffset, noseOffset, c7);

      labelsToDraw.add({
        'name': '${l10n.claName} (Custom)',
        'angle': angles['Custom_CLA'],
        'color': Colors.amber,
        'textColor': Colors.black,
        'pos': earOffset.translate(0, -30),
      });
    }

    // --- (3) CMA (Cranio-Mandibular Angle) - Standard Logic [Modified] ---
    final eyeOffsetCma = _getOffset(eye); // 위에서 정의된 eye (눈동자) 사용

    // [Modified] 'CMA' 키를 사용하여 일반 로직으로 그리기 (보정된 눈 좌표 반영됨)
    if (earOffset != null && eyeOffsetCma != null && angles['CMA'] != null) {
      canvas.drawLine(earOffset, eyeOffsetCma, linePaint);

      final direction = (eyeOffsetCma.dx >= earOffset.dx) ? 1.0 : -1.0;
      final horizonEnd = Offset(earOffset.dx + (100 * direction), earOffset.dy);

      _drawDashedLine(canvas, earOffset, horizonEnd, color: Colors.white.withValues(alpha: 0.7));
      _drawAngleArc(canvas, arcPaint, earOffset, horizonEnd, eyeOffsetCma);

      labelsToDraw.add({
        'name': l10n.cmaName, // 일반 이름 사용
        'angle': angles['CMA'], // 일반 키 사용
        'color': Colors.amber,
        'textColor': Colors.black,
        'pos': eyeOffsetCma.translate(0, -30),
      });
    }

    // --- (4) Custom TKA ---
    final t12 = _getOffset(AngleCalculator.P_T12);
    if (c7 != null && t12 != null && angles['Custom_TKA'] != null) {
      canvas.drawLine(c7, t12, linePaint);
      final verticalEnd = Offset(c7.dx, c7.dy + 150);
      _drawDashedLine(canvas, c7, verticalEnd, color: Colors.white.withValues(alpha: 0.7));
      _drawAngleArc(canvas, arcPaint, c7, verticalEnd, t12);

      labelsToDraw.add({
        'name': '${l10n.tkaName} (Custom)',
        'angle': angles['Custom_TKA'],
        'color': Colors.green,
        'pos': Offset((c7.dx + t12.dx) / 2, (c7.dy + t12.dy) / 2),
      });
    }

    // --- (5) Custom LLA ---
    final l3 = _getOffset(AngleCalculator.P_L3);
    final s1 = _getOffset(AngleCalculator.P_S1);

    if (t12 != null && l3 != null && s1 != null && angles['Custom_LLA'] != null) {
      canvas.drawLine(t12, l3, linePaint);
      canvas.drawLine(l3, s1, linePaint);
      _drawAngleArc(canvas, arcPaint, l3, t12, s1);

      labelsToDraw.add({
        'name': '${l10n.llaName} (Custom)',
        'angle': angles['Custom_LLA'],
        'color': Colors.amber,
        'textColor': Colors.black,
        'pos': l3,
      });
    }

    // --- (6) Custom Pelvic Tilt ---
    final asis = _getOffset(AngleCalculator.P_ASIS);
    final psis = _getOffset(AngleCalculator.P_PSIS);

    if (asis != null && psis != null && angles['PelvicTilt'] != null) {
      canvas.drawLine(psis, asis, linePaint);
      final direction = (asis.dx >= psis.dx) ? 1.0 : -1.0;
      final horizonEnd = Offset(psis.dx + (100 * direction), psis.dy);
      _drawDashedLine(canvas, psis, horizonEnd, color: Colors.white.withValues(alpha: 0.7));
      _drawAngleArc(canvas, arcPaint, psis, horizonEnd, asis);

      final angle = angles['PelvicTilt']!;
      String status = l10n.neutral;
      if (angle > 15) status = l10n.pat;
      else if (angle < 0) status = l10n.ppt;

      labelsToDraw.add({
        'name': l10n.pelvicTiltPosterior,
        'angle': angle,
        'color': Colors.cyan,
        'textColor': Colors.black,
        'pos': asis,
        'extraInfo': status
      });
    }

    // --- (7) Sway Ratio ---
    final hipOffset = _getOffset(isRightSide ? 24 : 23);
    final ankleOffset = _getOffset(isRightSide ? 28 : 27);

    if (hipOffset != null && ankleOffset != null && angles['SwayRatio'] != null) {
      final verticalEnd = Offset(ankleOffset.dx, hipOffset.dy);
      _drawDashedLine(canvas, ankleOffset, verticalEnd, color: Colors.red.withValues(alpha: 0.6));
      canvas.drawLine(hipOffset, Offset(ankleOffset.dx, hipOffset.dy), Paint()..color = Colors.red..strokeWidth = 2);

      labelsToDraw.add({
        'name': l10n.swayRatio,
        'angle': angles['SwayRatio'],
        'color': Colors.red,
        'textColor': Colors.white,
        'pos': Offset(hipOffset.dx, hipOffset.dy - 40),
        'isRatio': true,
      });
    }

    // ================== [Standard Angles Labeling] ==================
    // KAFA(AA)
    final anklePos = _getOffset(ankle);
    if (angles['KAFA(AA)'] != null && anklePos != null) {
      labelsToDraw.add({
        'name': _getLocalizedTitle('KAFA(AA)'),
        'angle': angles['KAFA(AA)'],
        'color': Colors.green,
        'textColor': Colors.white,
        'pos': anklePos,
      });
    }

    // ESHA
    final shoulderPos = _getOffset(shoulder);
    if (angles['ESHA'] != null && shoulderPos != null) {
      labelsToDraw.add({
        'name': _getLocalizedTitle('ESHA'),
        'angle': angles['ESHA'],
        'color': Colors.orange,
        'pos': shoulderPos,
      });
    }

    // WESA
    final elbowPos = _getOffset(elbow);
    if (angles['WESA'] != null && elbowPos != null) {
      labelsToDraw.add({
        'name': _getLocalizedTitle('WESA'),
        'angle': angles['WESA'],
        'color': Colors.orange,
        'pos': elbowPos,
      });
    }

    // SHKA
    final hipPos = _getOffset(hip);
    if (angles['SHKA'] != null && hipPos != null) {
      labelsToDraw.add({
        'name': _getLocalizedTitle('SHKA'),
        'angle': angles['SHKA'],
        'color': Colors.orange,
        'pos': hipPos,
      });
    }

    // HKAA
    final kneePos = _getOffset(knee);
    if (angles['HKAA'] != null && kneePos != null) {
      labelsToDraw.add({
        'name': _getLocalizedTitle('HKAA'),
        'angle': angles['HKAA'],
        'color': Colors.orange,
        'pos': kneePos,
      });
    }

    // FA
    final anklePos2 = _getOffset(ankle);
    if (angles['FA'] != null && anklePos2 != null) {
      labelsToDraw.add({
        'name': _getLocalizedTitle('FA'),
        'angle': angles['FA'],
        'color': Colors.orange,
        'pos': anklePos2,
      });
    }

    _drawLabels(canvas, labelsToDraw, isRightSide);
  }

  // ... (Label 그리기 헬퍼 함수들 유지)
  void _drawLabels(Canvas canvas, List<Map<String, dynamic>> labels, bool isRightSide) {
    if (!showLabels || labels.isEmpty) return;

    labels.sort((a, b) => (a['pos'] as Offset).dy.compareTo((b['pos'] as Offset).dy));

    final List<TextPainter> painters = [];
    final List<Rect> labelRects = [];
    final double padding = 8.0;

    final shoulder = _getOffset(isRightSide ? 12 : 11) ?? Offset(imageSize.width / 2, 0);
    final hip = _getOffset(isRightSide ? 24 : 23) ?? Offset(imageSize.width / 2, 0);
    final bodyX = (shoulder.dx + hip.dx) / 2;

    double labelX;
    if (isRightSide) {
      labelX = (bodyX + 50 + imageSize.width) / 2;
      if (labelX < bodyX + 20) labelX = bodyX + 60;
      if (labelX > imageSize.width - 60) labelX = imageSize.width - 60;
    } else {
      labelX = (bodyX - 50) / 2;
      if (labelX > bodyX - 20) labelX = bodyX - 60;
      if (labelX < 60) labelX = 60;
    }

    double currentY = -1000.0;

    for (var label in labels) {
      final painter = _createPainterForLabel(label);
      painters.add(painter);

      final originPos = label['pos'] as Offset;
      double boxHeight = painter.height + 16.0;
      double boxWidth = painter.width + 16.0;
      double drawY = originPos.dy;

      if (drawY - boxHeight / 2 < currentY + padding) {
        drawY = currentY + padding + boxHeight / 2;
      }
      if (drawY - boxHeight / 2 < 20) {
        drawY = 20 + boxHeight / 2;
      }

      labelRects.add(Rect.fromCenter(
          center: Offset(labelX, drawY),
          width: boxWidth,
          height: boxHeight
      ));
      currentY = drawY + boxHeight / 2;
    }

    if (labelRects.isNotEmpty) {
      double bottomEdge = labelRects.last.bottom;
      double screenBottom = imageSize.height - 20;
      if (bottomEdge > screenBottom) {
        double shiftY = screenBottom - bottomEdge;
        for (int i = 0; i < labelRects.length; i++) {
          labelRects[i] = labelRects[i].shift(Offset(0, shiftY));
        }
      }
    }

    for (int i = 0; i < labels.length; i++) {
      final rect = labelRects[i];
      final painter = painters[i];
      final color = labels[i]['color'] as Color;
      final originPos = labels[i]['pos'] as Offset;

      Offset linkPoint = isRightSide
          ? Offset(rect.left, rect.center.dy)
          : Offset(rect.right, rect.center.dy);

      if ((originPos - linkPoint).distance < imageSize.width * 0.8) {
        canvas.drawLine(originPos, linkPoint, Paint()..color = color.withValues(alpha: 0.5)..strokeWidth = 1.0);
        canvas.drawCircle(originPos, 3.0, Paint()..color = color);
      }

      canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(8)),
          Paint()..color = color.withValues(alpha: 0.8)
      );
      painter.paint(canvas, rect.center - Offset(painter.width / 2, painter.height / 2));
    }
  }

  TextPainter _createPainterForLabel(Map<String, dynamic> labelInfo) {
    final name = labelInfo['name'] as String;
    final value = labelInfo['angle'];
    final textColor = labelInfo['textColor'] as Color? ?? Colors.white;
    final extra = labelInfo['extraInfo'] as String?;
    final isRatio = labelInfo['isRatio'] == true;

    String valueText;
    if (value is double) {
      if (isRatio) {
        valueText = value.toStringAsFixed(2);
      } else if (name.contains('PelvicTilt')) {
        if (value >= 1.0) valueText = l10n.pat;
        else if (value <= -1.0) valueText = l10n.ppt;
        else if (value == 0.0) valueText = l10n.neutral;
        else valueText = "${value.toStringAsFixed(1)}°";
      } else {
        valueText = "${value.abs().toStringAsFixed(1)}°";
      }
    } else {
      valueText = "N/A";
    }

    String displayText = '$name: $valueText';
    if (extra != null && extra.isNotEmpty) displayText += '\n$extra';

    final textSpan = TextSpan(
      text: displayText,
      style: TextStyle(
        color: textColor,
        fontSize: (imageSize.width * 0.025 / (displayScale < 1.0 ? displayScale : 1.0)).clamp(12.0, 80.0),
        fontWeight: FontWeight.bold,
        shadows: [Shadow(blurRadius: 2, color: Colors.black)],
      ),
    );

    return TextPainter(
      text: textSpan,
      textAlign: TextAlign.center,
      textDirection: ui.TextDirection.ltr,
    )..layout(minWidth: 0, maxWidth: imageSize.width * 0.45);
  }

  @override
  bool shouldRepaint(covariant CustomAnalysisPainter oldDelegate) => true;
}