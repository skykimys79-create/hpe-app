// lib/widgets/analysis_painter.dart
import 'dart:ui' as ui;
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/analysis/scoliosis/pose_painter_scoliosis.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/utils/angle_calculator.dart'; // 상수 사용을 위해 import

class AnalysisPainter extends CustomPainter {
  /// Pose 객체는 이제 nullable입니다. (보정 데이터만 있을 수 있음)
  final Pose? pose;
  final Map<String, double?> angles;
  final AnalysisViewType viewType;
  final Size imageSize;
  final AppLocalizations l10n;

  /// 사용자 보정 랜드마크 좌표 (우선순위 높음)
  /// PoseLandmarkType 뿐만 아니라 커스텀 int ID도 들어올 수 있도록 dynamic 키 사용 권장
  /// 여기서는 기존 타입 호환성을 위해 dynamic으로 받거나, 별도의 Map<int, Offset>을 받는 것이 좋음.
  /// 편의상 내부에서 int 키로 변환하여 사용하는 로직을 추가합니다.
  final Map<dynamic, Offset>? correctedLandmarks;

  /// 라벨 표시 여부 제어 (기본값 true)
  final bool showLabels;

  // 로고 이미지 필드 추가
  final ui.Image? logoImage;

  /// 데스크톱 캔버스 축소 비율 보상용 (기본 1.0 = 모바일)
  /// 값이 작을수록 (예: 0.3) 폰트를 더 크게 보상
  final double displayScale;

  /// 우측 뷰 강제 지정 (null이면 자동 감지)
  final bool? forceRightSide;

  // 선으로 그려진 랜드마크만 추적하기 위한 Set
  final Set<PoseLandmarkType> _drawnLandmarks = {};

  AnalysisPainter({
    this.pose,
    required this.angles,
    required this.viewType,
    required this.imageSize,
    required this.l10n,
    this.correctedLandmarks,
    this.showLabels = true,
    this.logoImage,
    this.displayScale = 1.0,
    this.forceRightSide,
  });

  // =============== 다국어 헬퍼 함수===============

  String _getLocalizedTitle(String key) {
    // 키 매핑 테이블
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
      'PelvicTilt': l10n.pelvicTiltPosterior, // 기본 펠빅 틸트(후면)
      'HeelRise': l10n.heelRise,
      'SLR_Angle': l10n.slrTest,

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
    };

    // _LEFT, _RIGHT 접미사 처리
    final baseKey = key.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');
    final displayName = names[baseKey] ?? key;
    if (key.endsWith('_LEFT')) return '$displayName ${l10n.leftSide}';
    if (key.endsWith('_RIGHT')) return '$displayName ${l10n.rightSide}';
    return displayName;
  }

  // =============== 헬퍼 함수 ===============
  static const double _faDashWidth = 6.0;
  static const double _faDashSpace = 4.0;

  double _arcRadiusSmall() {
    // 이미지 크기에 비례하되 너무 크거나 너무 작지 않게 제한
    final r = imageSize.width * 0.02; // 기존 /20(=0.05) 보다 더 작게 (0.03 권장)
    return r.clamp(10.0, 22.0);
  }

  double _landmarkRadiusSmall() {
    // 이미지 크기에 비례 + 너무 작아지지 않게 clamp
    final r = imageSize.width *
        0.006; // 기존 고정 8.0 대신 비율 // 더 작게 원하면 0.006 → 0.005, 더 크게 원하면 0.006 → 0.008
    return r.clamp(3.0, 6.0);
  }

  /// 랜드마크 좌표 가져오기 (보정 데이터 우선)
  /// int형 ID(커스텀)와 PoseLandmarkType(ML Kit) 모두 지원
  Offset? _getOffset(dynamic type) {
    // 1. 보정된 데이터 확인
    if (correctedLandmarks != null) {
      // type이 PoseLandmarkType이면 그대로 검색
      if (correctedLandmarks!.containsKey(type)) {
        return correctedLandmarks![type];
      }
      // type이 int(커스텀 ID)이면 그대로 검색
      if (type is int && correctedLandmarks!.containsKey(type)) {
        return correctedLandmarks![type];
      }
      // type이 PoseLandmarkType인데 키가 int로 저장되어 있을 경우 (index 매칭)
      if (type is PoseLandmarkType) {
        if (correctedLandmarks!.containsKey(type.index)) {
          return correctedLandmarks![type.index];
        }
      }
    }

    // 2. 원본 Pose 데이터 사용 (ML Kit 타입일 경우만)
    if (pose != null && type is PoseLandmarkType) {
      final landmark = pose!.landmarks[type];
      if (landmark == null || landmark.likelihood < 0.4) return null;
      return Offset(landmark.x, landmark.y);
    }

    return null;
  }

  // 각도 기반 높이 비교 텍스트 생성
  String _getComparisonTextFromAngle(double? angle) {
    if (angle == null) return '';
    String label = "Height";
    try {
      label = l10n.heightLabel;
    } catch (e) {
      label = "Height";
    }
    if (angle > 1.0) return '$label : R > L';
    if (angle < -1.0) return '$label : L > R';
    return '';
  }

  double? _getAngle(PoseLandmark? p1, PoseLandmark? p2, PoseLandmark? p3) {
    if (p1 == null || p2 == null || p3 == null) return null;
    final radians = math.atan2(p3.y - p2.y, p3.x - p2.x) -
        math.atan2(p1.y - p2.y, p1.x - p2.x);
    double degrees = radians.abs() * 180 / math.pi;
    if (degrees > 180) degrees = 360 - degrees;
    return degrees;
  }

  void _drawLine(
      Canvas canvas, Paint p, PoseLandmarkType p1, PoseLandmarkType p2) {
    final o1 = _getOffset(p1);
    final o2 = _getOffset(p2);
    if (o1 != null && o2 != null) {
      canvas.drawLine(o1, o2, p);
      _drawnLandmarks.add(p1);
      _drawnLandmarks.add(p2);
    }
  }

  void _drawDashedLine(
    Canvas canvas,
    Paint paint,
    Offset p1,
    Offset p2, {
    double dashWidth = 5.0,
    double dashSpace = 4.0,
  }) {
    final path = ui.Path()..moveTo(p1.dx, p1.dy);
    final dX = p2.dx - p1.dx;
    final dY = p2.dy - p1.dy;
    final distance = math.sqrt(dX * dX + dY * dY);
    if (distance == 0) return;

    double drawn = 0.0;
    while (drawn < distance) {
      final double dw = math.min(dashWidth, distance - drawn);
      path.relativeLineTo(dw * dX / distance, dw * dY / distance);
      drawn += dw;
      if (drawn >= distance) break;

      final double ds = math.min(dashSpace, distance - drawn);
      path.relativeMoveTo(ds * dX / distance, ds * dY / distance);
      drawn += ds;
    }
    canvas.drawPath(path, paint);
  }

  void _drawAngleArc(
    Canvas canvas,
    Paint paint,
    Offset center,
    Offset p1,
    Offset p2, {
    double radius = 15.0,
  }) {
    final startAngle = math.atan2(p1.dy - center.dy, p1.dx - center.dx);
    final endAngle = math.atan2(p2.dy - center.dy, p2.dx - center.dx);
    double sweepAngle = endAngle - startAngle;

    if (sweepAngle > math.pi) {
      sweepAngle -= 2 * math.pi;
    } else if (sweepAngle < -math.pi) {
      sweepAngle += 2 * math.pi;
    }

    final arcPaint = Paint()
      ..color = paint.color
      ..strokeWidth = paint.strokeWidth > 0 ? paint.strokeWidth : 2.0
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      arcPaint,
    );
  }

  TextPainter _createPainterForLabel(Map<String, dynamic> labelInfo) {
    final name = labelInfo['name'] as String;
    final value = labelInfo['angle'];
    final textColor = labelInfo['textColor'] as Color? ?? Colors.white;
    final extraInfo = labelInfo['extraInfo'] as String?;

    final scaleFactor = displayScale < 1.0 ? displayScale : 1.0;
    final baseFontSize = math.min(imageSize.width, imageSize.height) / 40 / scaleFactor;
    final fontSize = baseFontSize.clamp(10.0, 80.0);

    String valueText;

    if (value is double) {
      if (value == 1.0 &&
          (name.contains('AHA') ||
              name.contains('Heel') ||
              name.contains('Alignment'))) {
        valueText = l10n.outside;
      } else if (value == -1.0 &&
          (name.contains('AHA') ||
              name.contains('Heel') ||
              name.contains('Alignment'))) {
        valueText = l10n.inside;
      } else if (name.contains('Knee Position') || name.contains('무릎 위치')) {
        if (value == -1.0)
          valueText = l10n.inward;
        else if (value == 1.0)
          valueText = l10n.outward;
        else
          valueText = l10n.neutral;
      } else if (name.contains('PelvicTilt') || name.contains('골반 기울기')) {
        // 기존 후면 PelvicTilt와 측면 PelvicTilt(각도값) 구분 필요
        // 값이 1.0/-1.0과 같이 정수형 플래그라면 텍스트로, 아니면 각도 표시
        if (value == 1.0)
          valueText = l10n.pat;
        else if (value == -1.0)
          valueText = l10n.ppt;
        else if (value == 0.0)
          valueText = l10n.neutral;
        else
          valueText = "${value.toStringAsFixed(1)}°"; // 각도 값 표시
      } else if (name.contains('Femur') || name.contains('대퇴골')) {
        if (value > 1.0)
          valueText = "IR";
        else if (value < -1.0)
          valueText = "ER";
        else
          valueText = l10n.neutral;
      } else {
        valueText = value.abs().toStringAsFixed(1);
      }
    } else {
      valueText = "N/A";
    }

    String displayText = '$name: $valueText';
    if (extraInfo != null && extraInfo.isNotEmpty) {
      displayText += '\n$extraInfo';
    }

    final textSpan = TextSpan(
      text: displayText,
      style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          shadows: [
            const Shadow(
                blurRadius: 1.0,
                color: Colors.black54,
                offset: Offset(0.5, 0.5)),
          ]),
    );

    return TextPainter(
      text: textSpan,
      textAlign: TextAlign.center,
      textDirection: ui.TextDirection.ltr,
    )..layout(minWidth: 0, maxWidth: imageSize.width / 2.5);
  }

  void _drawAngleLabel(
      Canvas canvas, TextPainter textPainter, Offset position, Color bgColor) {
    final fontSize = textPainter.text!.style!.fontSize!;
    final padding = fontSize / 1.8;
    final rect = Rect.fromCenter(
      center: position,
      width: textPainter.width + padding,
      height: textPainter.height + padding,
    );
    final rrect =
        RRect.fromRectAndRadius(rect, Radius.circular(fontSize / 2.5));

    canvas.drawRRect(
        rrect, Paint()..color = bgColor.withAlpha((255 * 0.85).round()));
    textPainter.paint(canvas,
        position - Offset(textPainter.width / 2, textPainter.height / 2));
  }

  void _drawVerticalLine(Canvas canvas, Paint p, PoseLandmarkType point,
      {double startY = 0, double? endY}) {
    final offset = _getOffset(point);
    if (offset != null) {
      canvas.drawLine(Offset(offset.dx, startY),
          Offset(offset.dx, endY ?? imageSize.height), p);
      _drawnLandmarks.add(point);
    }
  }

  void _drawLabelWithCollisionAvoidance(
      Canvas canvas, List<Map<String, dynamic>> labelsToDraw, double xPos) {
    if (!showLabels) return;

    final validLabels = labelsToDraw
        .where((l) => l['pos'] != null && l['angle'] != null)
        .toList();
    if (validLabels.isEmpty) return;

    validLabels.sort(
        (a, b) => (a['pos'].dy as double).compareTo(b['pos'].dy as double));

    final List<Offset> calculatedPositions = [];
    final List<TextPainter> painters = [];
    double? lastBottomY;

    for (final labelInfo in validLabels) {
      final painter = _createPainterForLabel(labelInfo);
      painters.add(painter);

      final padding = (painter.text!.style!.fontSize!);
      final labelHeight = painter.height + padding / 1.5;
      double currentY = labelInfo['pos'].dy;

      if (lastBottomY != null && (currentY - labelHeight / 2) < lastBottomY) {
        currentY = lastBottomY + labelHeight / 2;
      }

      calculatedPositions.add(Offset(xPos, currentY));
      lastBottomY = currentY + labelHeight / 2 + 5.0;
    }

    if (calculatedPositions.isEmpty) return;

    double minY = double.infinity;
    double maxY = double.negativeInfinity;

    for (int i = 0; i < calculatedPositions.length; i++) {
      final position = calculatedPositions[i];
      final painter = painters[i];
      final padding = (painter.text!.style!.fontSize!);
      final labelHeight = painter.height + padding / 1.5;
      minY = math.min(minY, position.dy - labelHeight / 2);
      maxY = math.max(maxY, position.dy + labelHeight / 2);
    }

    double shiftY = 0;
    const screenPadding = 10.0;

    final blockHeight = maxY - minY;
    if (blockHeight > imageSize.height - 2 * screenPadding) {
      shiftY = screenPadding - minY;
    } else {
      if (maxY > imageSize.height - screenPadding) {
        shiftY = (imageSize.height - screenPadding) - maxY;
      }
      if (minY + shiftY < screenPadding) {
        shiftY = screenPadding - minY;
      }
    }

    for (int i = 0; i < validLabels.length; i++) {
      final labelInfo = validLabels[i];
      final painter = painters[i];
      final finalPosition = calculatedPositions[i].translate(0, shiftY);
      _drawAngleLabel(
        canvas,
        painter,
        finalPosition,
        labelInfo['color'],
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    _drawnLandmarks.clear();

    canvas.scale(size.width / imageSize.width, size.height / imageSize.height);

    if (viewType == AnalysisViewType.scoliosisBack ||
        viewType == AnalysisViewType.scoliosisBending) {
      if (pose != null) {
        final scoliosisPainter = PosePainterScoliosis(
          [pose!],
          imageSize,
          viewType == AnalysisViewType.scoliosisBack
              ? ScoliosisAnalysisType.back
              : ScoliosisAnalysisType.bending,
          l10n,
        );
        scoliosisPainter.paint(canvas, size);
      }
      return;
    }

    // [New Added] 이미지 너비의 약 0.6% ~ 0.8% 정도로 베이스 두께 계산
    final double baseStrokeWidth = imageSize.width * 0.003;

    final yellowPaint = Paint()
      ..color = const Color(0xFFFBC02D)
      ..strokeWidth = baseStrokeWidth;
    final purplePaint = Paint()
      ..color = const Color(0xFFAB47BC)
      ..strokeWidth = baseStrokeWidth * 1.0; // 주요 선은 약간 더 두껍게
    final greenPaint = Paint()
      ..color = const Color(0xFF2E7D32)
      ..strokeWidth = baseStrokeWidth;
    final orangePaint = Paint()
      ..color = const Color(0xFFF57C00)
      ..strokeWidth = baseStrokeWidth * 1.0;
    final bluePaint = Paint()
      ..color = const Color(0xFF1976D2)
      ..strokeWidth = baseStrokeWidth;
    final redPaint = Paint()
      ..color = const Color(0xFFC62828)
      ..strokeWidth = baseStrokeWidth;

    double minX = double.infinity;
    double maxX = double.negativeInfinity;

    // 랜드마크 범위 계산
    if (correctedLandmarks != null) {
      correctedLandmarks!.forEach((_, offset) {
        minX = math.min(minX, offset.dx);
        maxX = math.max(maxX, offset.dx);
      });
    } else if (pose != null) {
      pose!.landmarks.forEach((_, landmark) {
        if (landmark.likelihood > 0.3) {
          minX = math.min(minX, landmark.x);
          maxX = math.max(maxX, landmark.x);
        }
      });
    }
    if (logoImage != null) {
      _drawLogo(canvas);
    }
    if (minX.isInfinite) minX = imageSize.width * 0.2;
    if (maxX.isInfinite) maxX = imageSize.width * 0.8;

    final labelPadding = imageSize.width * 0.1;
    final leftLabelX = math.max(labelPadding, minX - labelPadding);
    final rightLabelX =
        math.min(imageSize.width - labelPadding, maxX + labelPadding);

    switch (viewType) {
      case AnalysisViewType.postureFront:
        _drawPostureFront(canvas, yellowPaint, purplePaint, redPaint,
            leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.postureBack:
        _drawPostureBack(
            canvas, yellowPaint, purplePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.postureSide:
        _drawPostureSide(
            canvas, greenPaint, orangePaint, leftLabelX, rightLabelX);
        _drawPelvicTilt(canvas, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.headneckFront:
        _drawHeadneckFront(
            canvas, yellowPaint, purplePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.headneckBack:
        _drawHeadneckBack(canvas, bluePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.headneckSide:
        _drawHeadneckSide(
            canvas, purplePaint, redPaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.headneckBending:
        _drawHeadneckBending(
            canvas, purplePaint, bluePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.hiplegBack:
        _drawHiplegBack(
            canvas, purplePaint, yellowPaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.hiplegSquatFront:
        _drawSquatFront(canvas, yellowPaint, purplePaint, greenPaint,
            leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.hiplegOneLegBackRight:
        _drawOneLegBack(
            canvas, purplePaint, yellowPaint, leftLabelX, rightLabelX,
            isRightLeg: true);
        break;
      case AnalysisViewType.hiplegOneLegBackLeft:
        _drawOneLegBack(
            canvas, purplePaint, yellowPaint, leftLabelX, rightLabelX,
            isRightLeg: false);
        break;
      case AnalysisViewType.hiplegProneKneeBendingRight:
        _drawPKBSide(canvas, yellowPaint, leftLabelX, rightLabelX,
            isRightLeg: true);
        break;
      case AnalysisViewType.hiplegProneKneeBendingLeft:
        _drawPKBSide(canvas, yellowPaint, leftLabelX, rightLabelX,
            isRightLeg: false);
        break;
      case AnalysisViewType.scoliosisFront:
        _drawPostureFront(canvas, yellowPaint, purplePaint, redPaint,
            leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.scoliosisBack:
      case AnalysisViewType.scoliosisBending:
        break;
      case AnalysisViewType.squatFront:
        _drawSquatFront(canvas, yellowPaint, purplePaint, greenPaint,
            leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.squatBack:
        _drawSquatBack(
            canvas, yellowPaint, purplePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.squatSide:
        _drawSquatSide(canvas, purplePaint, leftLabelX, rightLabelX);
        // 스쿼트 측면 뷰에서도 골반 경사 그리기
        _drawPelvicTilt(canvas, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.movement:
        _drawHiplegBack(
            canvas, purplePaint, yellowPaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.movementFront:
        _drawPostureFront(canvas, yellowPaint, purplePaint, redPaint,
            leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.movementBack:
        _drawPostureBack(
            canvas, yellowPaint, purplePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.movementSide:
        _drawPostureSide(
            canvas, greenPaint, orangePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.gaitFront:
        _drawPostureFront(canvas, yellowPaint, purplePaint, redPaint,
            leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.gaitBack:
        _drawPostureBack(
            canvas, yellowPaint, purplePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.gaitSide:
        _drawPostureSide(
            canvas, greenPaint, orangePaint, leftLabelX, rightLabelX);
        break;
      case AnalysisViewType.golfFront:
      case AnalysisViewType.golfBack:
      case AnalysisViewType.golfSide:
        break;
      case AnalysisViewType.slrRight:
        _drawSLRSide(canvas, orangePaint, leftLabelX, rightLabelX,
            isRightLeg: true);
        break;
      case AnalysisViewType.slrLeft:
        _drawSLRSide(canvas, orangePaint, leftLabelX, rightLabelX,
            isRightLeg: false);
        break;
    }

    final redPointPaint = Paint()..color = Colors.red.withValues(alpha: 0.9);
    final bluePointPaint = Paint()..color = Colors.blue.withValues(alpha: 0.9);
    //  커스텀 포인트용 Paint (노란색/골드)
    final customPointPaint = Paint()
      ..color = Colors.amber.withValues(alpha: 0.9);

    // 1. 기존 PoseLandmarkType 그리기
    for (final type in _drawnLandmarks) {
      final offset = _getOffset(type);
      if (offset != null) {
        final isLeft = type.toString().toLowerCase().contains('left');
        final r = _landmarkRadiusSmall();
        canvas.drawCircle(offset, r, isLeft ? bluePointPaint : redPointPaint);
      }
    }

    // 2. 커스텀 포인트(33, 34 등) 그리기
    // correctedLandmarks를 순회하며 dynamic key가 int이거나 33 이상인 경우 그림
    if (correctedLandmarks != null) {
      correctedLandmarks!.forEach((key, offset) {
        if (key is int && key >= 33) {
          // 33번 이상 커스텀 포인트
          final r = _landmarkRadiusSmall();
          canvas.drawCircle(offset, r, customPointPaint);
        }
      });
    }
  }

  // 골반 경사 (Pelvic Tilt) 그리기 - 다국어 지원 적용
  void _drawPelvicTilt(Canvas canvas, double leftLabelX, double rightLabelX) {
    // 1. 커스텀 포인트 가져오기
    final psis = _getOffset(AngleCalculator.P_PSIS);
    final asis = _getOffset(AngleCalculator.P_ASIS);

    if (psis != null && asis != null) {
      final paintLine = Paint()
        ..color = Colors.cyan
        ..strokeWidth = 4.0
        ..style = PaintingStyle.stroke;

      final paintHorizon = Paint()
        ..color = Colors.white.withValues(alpha: 0.7)
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke;

      // 2. PSIS -> ASIS 선 그리기
      canvas.drawLine(psis, asis, paintLine);

      // 3. 수평 기준선
      final direction = asis.dx >= psis.dx ? 1.0 : -1.0;
      final horizonEnd = Offset(psis.dx + (100.0 * direction), psis.dy);
      _drawDashedLine(canvas, paintHorizon, psis, horizonEnd);

      // 4. 각도 아크
      final arcRadius = _arcRadiusSmall();
      _drawAngleArc(canvas, paintLine, psis, horizonEnd, asis,
          radius: arcRadius);

      // 5. 각도 계산 (없으면 직접 계산)
      double? angle = angles['PelvicTilt'];
      if (angle == null) {
        final dy = asis.dy - psis.dy;
        final dx = asis.dx - psis.dx;
        // 좌측 뷰 보정 (이전 로직 반영)
        double adjustedDx = dx;
        if (adjustedDx < 0) adjustedDx = -adjustedDx;
        angle = math.atan2(dy, adjustedDx) * (180 / math.pi);
      }

      // 상태 텍스트 다국어 적용 l10n.pat (전방경사), l10n.ppt (후방경사), l10n.neutral (정상) 사용
      String extraInfo = "";
      if (angle > 15)
        extraInfo = l10n.pat;
      else if (angle < 0)
        extraInfo = l10n.ppt;
      else
        extraInfo = l10n.neutral;

      final labels = [
        {
          'name': _getLocalizedTitle('PelvicTilt'),
          'angle': angle,
          'color': Colors.cyan,
          'pos': asis,
          'extraInfo': extraInfo
        }
      ];

      // 라벨 위치 (엉덩이 뒤쪽)
      final labelX = (psis.dx > imageSize.width / 2) ? rightLabelX : leftLabelX;
      _drawLabelWithCollisionAvoidance(canvas, labels, labelX);
    }
  }

  void _drawLogo(Canvas canvas) {
    final double logoWidth = math.max(100.0, imageSize.width * 0.15);
    final double scale = logoWidth / logoImage!.width;
    final double logoHeight = logoImage!.height * scale;

    final double padding = 20.0;
    final double dx = imageSize.width - logoWidth - padding;
    final double dy = imageSize.height - logoHeight - padding;

    final Rect dstRect = Rect.fromLTWH(dx, dy, logoWidth, logoHeight);
    final Rect srcRect = Rect.fromLTWH(
        0, 0, logoImage!.width.toDouble(), logoImage!.height.toDouble());

    final Paint logoPaint = Paint()
      ..filterQuality = FilterQuality.high
      ..isAntiAlias = true;

    canvas.drawImageRect(logoImage!, srcRect, dstRect, logoPaint);
  }

  void _drawJointArc(Canvas canvas, Paint paint, PoseLandmarkType p1,
      PoseLandmarkType center, PoseLandmarkType p2,
      {double radius = 15.0}) {
    final c = _getOffset(center);
    final o1 = _getOffset(p1);
    final o2 = _getOffset(p2);
    if (c != null && o1 != null && o2 != null) {
      final arcPaintCopy = Paint()
        ..color = paint.color
        ..strokeWidth = paint.strokeWidth
        ..style = PaintingStyle.stroke;
      _drawAngleArc(canvas, arcPaintCopy, c, o1, o2, radius: radius);
    }
  }

  void _drawVerticalArc(Canvas canvas, Paint paint, PoseLandmarkType center,
      PoseLandmarkType target,
      {bool isUpper = true, double radius = 15.0}) {
    final c = _getOffset(center);
    final t = _getOffset(target);
    if (c != null && t != null) {
      final verticalPoint = Offset(c.dx, c.dy + (isUpper ? -100 : 100));
      final refPaint = Paint()
        ..color = paint.color.withValues(alpha: 0.5)
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke;
      _drawDashedLine(canvas, refPaint, c, verticalPoint);
      final arcPaintCopy = Paint()
        ..color = paint.color
        ..strokeWidth = paint.strokeWidth
        ..style = PaintingStyle.stroke;
      _drawAngleArc(canvas, arcPaintCopy, c, verticalPoint, t, radius: radius);
    }
  }

  void _drawPostureFront(Canvas canvas, Paint yellow, Paint purple, Paint red,
      double leftLabelX, double rightLabelX) {
    // 수직 중심선(Red Line) 길이 조절
    final noseOffset = _getOffset(PoseLandmarkType.nose);
    final lAnkleOffset = _getOffset(PoseLandmarkType.leftAnkle);
    final rAnkleOffset = _getOffset(PoseLandmarkType.rightAnkle);

    double lineStartY = 0;
    double lineEndY = imageSize.height;
    if (noseOffset != null) {
      lineStartY = math.max(0, noseOffset.dy - imageSize.height * 0.15);
    }
    if (lAnkleOffset != null || rAnkleOffset != null) {
      double maxAnkleY = 0;
      if (lAnkleOffset != null)
        maxAnkleY = math.max(maxAnkleY, lAnkleOffset.dy);
      if (rAnkleOffset != null)
        maxAnkleY = math.max(maxAnkleY, rAnkleOffset.dy);
      lineEndY = math.min(imageSize.height, maxAnkleY + imageSize.height * 0.1);
    }

    _drawVerticalLine(canvas, red, PoseLandmarkType.nose,
        startY: lineStartY, endY: lineEndY);
    _drawLine(canvas, yellow, PoseLandmarkType.leftEyeOuter,
        PoseLandmarkType.rightEyeOuter);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftEar, PoseLandmarkType.rightEar);
    _drawLine(canvas, yellow, PoseLandmarkType.leftMouth,
        PoseLandmarkType.rightMouth);
    _drawLine(canvas, yellow, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder);
    _drawLine(canvas, yellow, PoseLandmarkType.leftElbow,
        PoseLandmarkType.rightElbow);
    _drawLine(canvas, yellow, PoseLandmarkType.leftWrist,
        PoseLandmarkType.rightWrist);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee);
    _drawLine(canvas, yellow, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.rightAnkle);
    _drawLine(canvas, yellow, PoseLandmarkType.leftFootIndex,
        PoseLandmarkType.rightFootIndex);

    _drawLine(canvas, purple, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftElbow);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist);
    _drawLine(canvas, purple, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    _drawLine(canvas, purple, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex);

    _drawLine(canvas, purple, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightElbow);
    _drawLine(canvas, purple, PoseLandmarkType.rightElbow,
        PoseLandmarkType.rightWrist);
    _drawLine(canvas, purple, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawLine(canvas, purple, PoseLandmarkType.rightKnee,
        PoseLandmarkType.rightAnkle);
    _drawLine(canvas, purple, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex);

    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftWrist,
        PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftElbow,
        PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftHip,
        PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightHip,
        PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightWrist,
        PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightElbow,
        PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightHip,
        PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftHip,
        PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex,
        isUpper: false);
    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex,
        isUpper: false);

    final referenceLinePaint = Paint()
      ..color = Colors.red.withValues(alpha: 0.7)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;
    final arcRadius = _arcRadiusSmall();

    final lAnkle = _getOffset(PoseLandmarkType.leftAnkle);
    final lFoot = _getOffset(PoseLandmarkType.leftFootIndex);
    if (lAnkle != null && lFoot != null && angles['FA_LEFT'] != null) {
      final verticalPoint = Offset(lAnkle.dx, lAnkle.dy + 100);
      _drawDashedLine(canvas, referenceLinePaint, lAnkle, verticalPoint);
      _drawAngleArc(canvas, arcPaint, lAnkle, verticalPoint, lFoot,
          radius: arcRadius);
    }

    final rAnkle = _getOffset(PoseLandmarkType.rightAnkle);
    final rFoot = _getOffset(PoseLandmarkType.rightFootIndex);
    if (rAnkle != null && rFoot != null && angles['FA_RIGHT'] != null) {
      final verticalPoint = Offset(rAnkle.dx, rAnkle.dy + 100);
      _drawDashedLine(canvas, referenceLinePaint, rAnkle, verticalPoint);
      _drawAngleArc(canvas, arcPaint, rAnkle, verticalPoint, rFoot,
          radius: arcRadius);
    }

    final eyeHeight = _getComparisonTextFromAngle(angles['EEA(eye)']);
    final earHeight = _getComparisonTextFromAngle(angles['AAA(ear)']);
    final mouthHeight = _getComparisonTextFromAngle(angles['MMA']);
    final shoulderHeight = _getComparisonTextFromAngle(angles['SSA']);
    final elbowHeight = _getComparisonTextFromAngle(angles['EEA(elbow)']);
    final wristHeight = _getComparisonTextFromAngle(angles['WWA']);
    final hipHeight = _getComparisonTextFromAngle(angles['HHA']);
    final kneeHeight = _getComparisonTextFromAngle(angles['KKA']);
    final ankleHeight = _getComparisonTextFromAngle(angles['AAA(ankle)']);
    final footHeight = _getComparisonTextFromAngle(angles['FFA']);

    final leftLabels = [
      {
        'name': _getLocalizedTitle('EEA(eye)'),
        'angle': angles['EEA(eye)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftEye),
        'extraInfo': eyeHeight
      },
      {
        'name': _getLocalizedTitle('AAA(ear)'),
        'angle': angles['AAA(ear)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftEar),
        'extraInfo': earHeight
      },
      {
        'name': _getLocalizedTitle('MMA'),
        'angle': angles['MMA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftMouth),
        'extraInfo': mouthHeight
      },
      {
        'name': _getLocalizedTitle('SSA'),
        'angle': angles['SSA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftShoulder),
        'extraInfo': shoulderHeight
      },
      {
        'name': _getLocalizedTitle('EEA(elbow)'),
        'angle': angles['EEA(elbow)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftElbow),
        'extraInfo': elbowHeight
      },
      {
        'name': _getLocalizedTitle('WWA'),
        'angle': angles['WWA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftWrist),
        'extraInfo': wristHeight
      },
      {
        'name': _getLocalizedTitle('HHA'),
        'angle': angles['HHA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftHip),
        'extraInfo': hipHeight
      },
      {
        'name': _getLocalizedTitle('KKA'),
        'angle': angles['KKA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftKnee),
        'extraInfo': kneeHeight
      },
      {
        'name': _getLocalizedTitle('AAA(ankle)'),
        'angle': angles['AAA(ankle)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftAnkle),
        'extraInfo': ankleHeight
      },
      {
        'name': _getLocalizedTitle('FFA'),
        'angle': angles['FFA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftAnkle),
        'extraInfo': footHeight
      },
      {
        'name': _getLocalizedTitle('WESA_RIGHT'),
        'angle': angles['WESA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightElbow)
      },
      {
        'name': _getLocalizedTitle('ESHA_RIGHT'),
        'angle': angles['ESHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightShoulder)
      },
      {
        'name': _getLocalizedTitle('SHKA_RIGHT'),
        'angle': angles['SHKA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHip)
      },
      {
        'name': _getLocalizedTitle('HHK_RIGHT'),
        'angle': angles['HHK_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHip)
      },
      {
        'name': _getLocalizedTitle('HKAA_RIGHT'),
        'angle': angles['HKAA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightKnee)
      },
      {
        'name': _getLocalizedTitle('KAHA_RIGHT'),
        'angle': angles['KAHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightAnkle)
      },
      {
        'name': _getLocalizedTitle('FA_RIGHT'),
        'angle': angles['FA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightAnkle)
      },
    ];

    final rightLabels = [
      {
        'name': _getLocalizedTitle('WESA_LEFT'),
        'angle': angles['WESA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftElbow)
      },
      {
        'name': _getLocalizedTitle('ESHA_LEFT'),
        'angle': angles['ESHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('SHKA_LEFT'),
        'angle': angles['SHKA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('HHK_LEFT'),
        'angle': angles['HHK_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('HKAA_LEFT'),
        'angle': angles['HKAA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftKnee)
      },
      {
        'name': _getLocalizedTitle('KAHA_LEFT'),
        'angle': angles['KAHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
      {
        'name': _getLocalizedTitle('FA_LEFT'),
        'angle': angles['FA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
    ];

    _drawLabelWithCollisionAvoidance(canvas, leftLabels, leftLabelX);
    _drawLabelWithCollisionAvoidance(canvas, rightLabels, rightLabelX);
  }

  void _drawPostureBack(Canvas canvas, Paint yellow, Paint purple,
      double leftLabelX, double rightLabelX) {
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftEar, PoseLandmarkType.rightEar);
    _drawLine(canvas, yellow, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder);
    _drawLine(canvas, yellow, PoseLandmarkType.leftElbow,
        PoseLandmarkType.rightElbow);
    _drawLine(canvas, yellow, PoseLandmarkType.leftWrist,
        PoseLandmarkType.rightWrist);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee);
    _drawLine(canvas, yellow, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.rightAnkle);
    _drawLine(canvas, yellow, PoseLandmarkType.leftFootIndex,
        PoseLandmarkType.rightFootIndex);

    _drawLine(canvas, purple, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftElbow);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist);
    _drawLine(canvas, purple, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftAnkle, PoseLandmarkType.leftHeel);
    _drawLine(canvas, purple, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex);

    _drawLine(canvas, purple, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightElbow);
    _drawLine(canvas, purple, PoseLandmarkType.rightElbow,
        PoseLandmarkType.rightWrist);
    _drawLine(canvas, purple, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawLine(canvas, purple, PoseLandmarkType.rightKnee,
        PoseLandmarkType.rightAnkle);
    _drawLine(canvas, purple, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightHeel);
    _drawLine(canvas, purple, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex);

    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftWrist,
        PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftElbow,
        PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftHip,
        PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightHip,
        PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftKnee,
        PoseLandmarkType.leftAnkle, PoseLandmarkType.leftHeel);

    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightWrist,
        PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightElbow,
        PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightHip,
        PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftHip,
        PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightKnee,
        PoseLandmarkType.rightAnkle, PoseLandmarkType.rightHeel);

    final leftLabels = [
      {
        'name': _getLocalizedTitle('AAA(ear)'),
        'angle': angles['AAA(ear)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftEar)
      },
      {
        'name': _getLocalizedTitle('SSA'),
        'angle': angles['SSA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('EEA(elbow)'),
        'angle': angles['EEA(elbow)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftElbow)
      },
      {
        'name': _getLocalizedTitle('WWA'),
        'angle': angles['WWA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftWrist)
      },
      {
        'name': _getLocalizedTitle('HHA'),
        'angle': angles['HHA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('KKA'),
        'angle': angles['KKA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftKnee)
      },
      {
        'name': _getLocalizedTitle('AAA(ankle)'),
        'angle': angles['AAA(ankle)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
      {
        'name': _getLocalizedTitle('FFA'),
        'angle': angles['FFA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftFootIndex)
      },
      {
        'name': _getLocalizedTitle('ESHA_LEFT'),
        'angle': angles['ESHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('WESA_LEFT'),
        'angle': angles['WESA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftElbow)
      },
      {
        'name': _getLocalizedTitle('SHKA_LEFT'),
        'angle': angles['SHKA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('HHK_LEFT'),
        'angle': angles['HHK_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('HKAA_LEFT'),
        'angle': angles['HKAA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftKnee)
      },
      {
        'name': _getLocalizedTitle('KAHA_LEFT'),
        'angle': angles['KAHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
      {
        'name': _getLocalizedTitle('AHA_LEFT'),
        'angle': angles['AHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
    ];

    final rightLabels = [
      {
        'name': _getLocalizedTitle('ESHA_RIGHT'),
        'angle': angles['ESHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightShoulder)
      },
      {
        'name': _getLocalizedTitle('WESA_RIGHT'),
        'angle': angles['WESA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightElbow)
      },
      {
        'name': _getLocalizedTitle('SHKA_RIGHT'),
        'angle': angles['SHKA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHip)
      },
      {
        'name': _getLocalizedTitle('HHK_RIGHT'),
        'angle': angles['HHK_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHip)
      },
      {
        'name': _getLocalizedTitle('HKAA_RIGHT'),
        'angle': angles['HKAA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightKnee)
      },
      {
        'name': _getLocalizedTitle('KAHA_RIGHT'),
        'angle': angles['KAHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightAnkle)
      },
      {
        'name': _getLocalizedTitle('AHA_RIGHT'),
        'angle': angles['AHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightAnkle)
      },
    ];

    _drawLabelWithCollisionAvoidance(canvas, leftLabels, leftLabelX);
    _drawLabelWithCollisionAvoidance(canvas, rightLabels, rightLabelX);
  }

  void _drawPostureSide(Canvas canvas, Paint green, Paint orange,
      double leftLabelX, double rightLabelX) {
    bool isRightSide = forceRightSide ?? (_getOffset(PoseLandmarkType.leftShoulder) == null);

    final eye =
        isRightSide ? PoseLandmarkType.rightEye : PoseLandmarkType.leftEye;
    final ear =
        isRightSide ? PoseLandmarkType.rightEar : PoseLandmarkType.leftEar;
    final shoulder = isRightSide
        ? PoseLandmarkType.rightShoulder
        : PoseLandmarkType.leftShoulder;
    final elbow =
        isRightSide ? PoseLandmarkType.rightElbow : PoseLandmarkType.leftElbow;
    final wrist =
        isRightSide ? PoseLandmarkType.rightWrist : PoseLandmarkType.leftWrist;
    final hip =
        isRightSide ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip;
    final knee =
        isRightSide ? PoseLandmarkType.rightKnee : PoseLandmarkType.leftKnee;
    final ankle =
        isRightSide ? PoseLandmarkType.rightAnkle : PoseLandmarkType.leftAnkle;
    final foot = isRightSide
        ? PoseLandmarkType.rightFootIndex
        : PoseLandmarkType.leftFootIndex;

    final arcPaintGreen = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;
    final arcPaintOrange = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;

    _drawVerticalArc(canvas, arcPaintGreen, shoulder, ear, isUpper: true);
    _drawVerticalArc(canvas, arcPaintGreen, hip, shoulder, isUpper: true);
    _drawJointArc(canvas, arcPaintGreen, shoulder, hip, knee);
    _drawJointArc(canvas, arcPaintOrange, wrist, elbow, shoulder);
    _drawJointArc(canvas, arcPaintOrange, elbow, shoulder, hip);
    _drawJointArc(canvas, arcPaintOrange, shoulder, hip, knee);
    _drawJointArc(canvas, arcPaintOrange, hip, knee, ankle);
    _drawJointArc(canvas, arcPaintOrange, knee, ankle, foot);

    _drawLine(canvas, orange, eye, ear);
    _drawLine(canvas, orange, ear, shoulder);
    _drawLine(canvas, orange, shoulder, elbow);
    _drawLine(canvas, orange, elbow, wrist);
    _drawLine(canvas, orange, shoulder, hip);
    _drawLine(canvas, orange, hip, knee);
    _drawLine(canvas, orange, knee, ankle);
    _drawLine(canvas, orange, ankle, foot);

    final offsetShoulder = _getOffset(shoulder);
    final offsetEar = _getOffset(ear);
    final offsetHip = _getOffset(hip);
    final offsetAnkle = _getOffset(ankle);
    final offsetFoot = _getOffset(foot);
    final offsetEye = _getOffset(eye);

    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;
    // 잘 안보이는 점선을 빨간 실선으로 교체하기 위해 새로운 Paint 정의
    final referenceLinePaint = Paint()
      ..color = Colors.red.withValues(alpha: 0.7)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;
    final solidRedPaint = Paint()
      ..color = Colors.green
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final arcRadius = _arcRadiusSmall();

    // =========================================================
    //  전신 기준 수직선 (골반, 경추7번, 발목) - 빨간 실선 적용
    // =========================================================
    if (offsetEar != null && offsetFoot != null) {
      final double topY = offsetEar.dy - 150.0;
      final double bottomY = offsetFoot.dy + 50.0;

      // 2. 경추 7번 (C7) 기준 수직선
      if (offsetShoulder != null) {
        canvas.drawLine(
          Offset(offsetShoulder.dx, topY),
          Offset(offsetShoulder.dx, bottomY),
          solidRedPaint, // [Modified] 실선 Paint 사용
        );
      }

      // 3. 골반 (Hip) 기준 수직선
      if (offsetHip != null) {
        canvas.drawLine(
          Offset(offsetHip.dx, topY),
          Offset(offsetHip.dx, bottomY),
          solidRedPaint, // [Modified] 실선 Paint 사용
        );
      }

      // 4. 발목 (Ankle) 기준 수직선 (Plumb Line)
      if (offsetAnkle != null) {
        canvas.drawLine(
          Offset(offsetAnkle.dx, topY),
          Offset(offsetAnkle.dx, bottomY),
          solidRedPaint, // [Modified] 실선 Paint 사용
        );
      }
    }
    // =========================================================

//  CVA 시각화: 어깨점에서 눈(Eye Outer) 방향(앞쪽)으로 수평선 그리기
    if (offsetShoulder != null && offsetEar != null && angles['CVA'] != null) {
      // 1. "앞쪽(Forward)" 방향 판별 (눈 기준) 측면 뷰이므로 한쪽 눈만 보일 가능성이 높음. 둘 중 감지된 것을 사용.
      final offsetEye = _getOffset(PoseLandmarkType.leftEyeOuter) ??
          _getOffset(PoseLandmarkType.rightEyeOuter);
      double direction = 1.0;
      if (offsetEye != null) {
        direction = (offsetEye.dx >= offsetShoulder.dx)
            ? 1.0
            : -1.0; // 눈이 어깨보다 오른쪽에 있으면 오른쪽(+), 왼쪽에 있으면 왼쪽(-)이 앞쪽
      } else {
        direction = (offsetEar.dx >= offsetShoulder.dx) ? 1.0 : -1.0;
      }
      final horizontalPoint =
          Offset(offsetShoulder.dx + (100 * direction), offsetShoulder.dy);
      _drawDashedLine(
          canvas, referenceLinePaint, offsetShoulder, horizontalPoint);
      _drawAngleArc(
          canvas, arcPaint, offsetShoulder, horizontalPoint, offsetEar,
          radius: arcRadius);
    }

    if (offsetEar != null && offsetEye != null && angles['CMA'] != null) {
      final horizontalPoint = Offset(offsetEar.dx + 100, offsetEar.dy);
      _drawDashedLine(canvas, referenceLinePaint, offsetEar, horizontalPoint);
      _drawAngleArc(canvas, arcPaint, offsetEar, horizontalPoint, offsetEye,
          radius: arcRadius);
    }
    if (offsetHip != null && offsetShoulder != null && angles['PTA'] != null) {
      final verticalPoint = Offset(offsetHip.dx, offsetHip.dy - 100);
      _drawDashedLine(canvas, referenceLinePaint, offsetHip, verticalPoint);
      _drawAngleArc(canvas, arcPaint, offsetHip, verticalPoint, offsetShoulder,
          radius: arcRadius);
    }

    if (offsetAnkle != null && offsetFoot != null && angles['FA'] != null) {
      final verticalPoint = Offset(offsetAnkle.dx, offsetAnkle.dy + 70);

      final dashedPaint = Paint()
        ..color = orange.color
        ..strokeWidth = orange.strokeWidth
        ..style = PaintingStyle.stroke;
      final faArcPaint = Paint()
        ..color = orange.color
        ..strokeWidth = orange.strokeWidth
        ..style = PaintingStyle.stroke;

      _drawDashedLine(
        canvas,
        dashedPaint,
        offsetAnkle,
        verticalPoint,
        dashWidth: _faDashWidth,
        dashSpace: _faDashSpace,
      );
      _drawAngleArc(
        canvas,
        faArcPaint,
        offsetAnkle,
        verticalPoint,
        offsetFoot,
        radius: arcRadius * 0.8,
      );
    }

    final labelsData = [
      {
        'name': _getLocalizedTitle('CMA'),
        'angle': angles['CMA'],
        'color': green.color,
        'textColor': Colors.black,
        'pos': _getOffset(ear)
      },
      {
        'name': _getLocalizedTitle('CVA'),
        'angle': angles['CVA'],
        'color': green.color,
        'textColor': Colors.black,
        'pos': _getOffset(ear)
      },
      {
        'name': _getLocalizedTitle('CLA'),
        'angle': angles['CLA'],
        'color': green.color,
        'textColor': Colors.black,
        'pos': _getOffset(ear)
      },
      {
        'name': _getLocalizedTitle('TKA'),
        'angle': angles['TKA'],
        'color': green.color,
        'textColor': Colors.black,
        'pos': _getOffset(shoulder)
      },
      {
        'name': _getLocalizedTitle('LLA'),
        'angle': angles['LLA'],
        'color': green.color,
        'textColor': Colors.black,
        'pos': _getOffset(hip)
      },
      {
        'name': _getLocalizedTitle('PTA'),
        'angle': angles['PTA'],
        'color': green.color,
        'textColor': Colors.black,
        'pos': _getOffset(hip)
      },
      {
        'name': _getLocalizedTitle('KAFA(AA)'),
        'angle': angles['KAFA(AA)'],
        'color': green.color,
        'textColor': Colors.black,
        'pos': _getOffset(ankle)
      },
      {
        'name': _getLocalizedTitle('ESHA'),
        'angle': angles['ESHA'],
        'color': orange.color,
        'pos': _getOffset(shoulder)
      },
      {
        'name': _getLocalizedTitle('WESA'),
        'angle': angles['WESA'],
        'color': orange.color,
        'pos': _getOffset(elbow)
      },
      {
        'name': _getLocalizedTitle('SHKA'),
        'angle': angles['SHKA'],
        'color': orange.color,
        'pos': _getOffset(hip)
      },
      {
        'name': _getLocalizedTitle('HKAA'),
        'angle': angles['HKAA'],
        'color': orange.color,
        'pos': _getOffset(knee)
      },
      {
        'name': _getLocalizedTitle('FA'),
        'angle': angles['FA'],
        'color': orange.color,
        'pos': _getOffset(ankle)
      },
    ];

    _drawLabelWithCollisionAvoidance(
        canvas, labelsData, isRightSide ? rightLabelX : leftLabelX);
  }

  void _drawHeadneckFront(Canvas canvas, Paint yellow, Paint purple,
      double leftLabelX, double rightLabelX) {
    Offset? nose = _getOffset(PoseLandmarkType.nose);
    Offset? leftEye = _getOffset(PoseLandmarkType.leftEye);

    // 하체 랜드마크 가져오기 (전신 확인용)
    Offset? leftAnkle = _getOffset(PoseLandmarkType.leftAnkle);
    Offset? rightAnkle = _getOffset(PoseLandmarkType.rightAnkle);
    Offset? leftHip = _getOffset(PoseLandmarkType.leftHip);
    Offset? rightHip = _getOffset(PoseLandmarkType.rightHip);

    if (nose != null) {
      double startY = nose.dy; // 시작점 (머리 위)
      double endY = nose.dy + 300; // 끝점 (발 아래, 기본값)

      // 1. 머리 끝(Top of Head) 추정하기
      // 눈과 코 사이 거리의 약 3~4배만큼 위로 올리면 대략 정수리 위치가 됨
      if (leftEye != null) {
        double faceScale = (nose.dy - leftEye.dy).abs();
        startY = nose.dy - (faceScale * 4.0);
      } else {
        startY = nose.dy - 100.0; // 눈이 안 보이면 기본값 적용
      }

      // 2. 발 끝(Bottom) 위치 동적 결정
      if (leftAnkle != null && rightAnkle != null) {
        // Case A: 전신이 다 보이는 경우 -> 발목 중앙까지 그림
        double ankleCenterY = (leftAnkle.dy + rightAnkle.dy) / 2;
        endY = ankleCenterY + 20.0; // 발목보다 살짝 더 아래로 여유 있게
      } else if (leftHip != null && rightHip != null) {
        // Case B: 상반신만 보이는 경우 -> 골반 아래 허벅지 정도까지 그림
        double hipCenterY = (leftHip.dy + rightHip.dy) / 2;
        double torsoSize = (hipCenterY - nose.dy).abs();
        endY = hipCenterY + (torsoSize * 0.3); // 골반 아래로 조금 더 연장
      } else {
        // Case C: 얼굴/어깨만 보이는 경우 -> 화면 아래로 길게
        endY = nose.dy + 500.0;
      }

      // 3. 수직선 그리기 (중심축: 코의 X좌표 유지)
      // 코(Nose)를 기준으로 수직을 내리는 것이 자세 분석(Plumb Line)의 기본입니다.
      canvas.drawLine(Offset(nose.dx, startY), Offset(nose.dx, endY),
          purple..strokeWidth = 2.0 // 선 두께
          );
    }

    _drawLine(
        canvas, yellow, PoseLandmarkType.leftEye, PoseLandmarkType.rightEye);
    _drawLine(canvas, yellow, PoseLandmarkType.leftMouth,
        PoseLandmarkType.rightMouth);
    _drawLine(canvas, yellow, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder);

    _drawVerticalArc(canvas, purple..strokeWidth = 3.0, PoseLandmarkType.nose,
        PoseLandmarkType.leftMouth,
        isUpper: false, radius: 20);

    final eyeHeight = _getComparisonTextFromAngle(angles['EEA(eye)']);
    final earHeight = _getComparisonTextFromAngle(angles['AAA(ear)']);
    final mouthHeight = _getComparisonTextFromAngle(angles['MMA']);
    final shoulderHeight = _getComparisonTextFromAngle(angles['SSA']);

    final leftLabels = [
      {
        'name': _getLocalizedTitle('EEA(eye)'),
        'angle': angles['EEA(eye)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftEye),
        'extraInfo': eyeHeight
      },
      {
        'name': _getLocalizedTitle('AAA(ear)'),
        'angle': angles['AAA(ear)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftEar),
        'extraInfo': earHeight
      },
      {
        'name': _getLocalizedTitle('MMA'),
        'angle': angles['MMA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftMouth),
        'extraInfo': mouthHeight
      },
      {
        'name': _getLocalizedTitle('SSA'),
        'angle': angles['SSA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftShoulder),
        'extraInfo': shoulderHeight
      },
    ];

    final rightLabels = [
      {
        'name': _getLocalizedTitle('NMA'),
        'angle': angles['NMA'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.nose)
      },
    ];

    _drawLabelWithCollisionAvoidance(canvas, leftLabels, leftLabelX);
    _drawLabelWithCollisionAvoidance(canvas, rightLabels, rightLabelX);
  }

  void _drawHeadneckBack(
      Canvas canvas, Paint blue, double leftLabelX, double rightLabelX) {
    _drawLine(canvas, blue, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder);
    _drawLine(
        canvas, blue, PoseLandmarkType.leftEar, PoseLandmarkType.leftShoulder);
    _drawLine(canvas, blue, PoseLandmarkType.rightEar,
        PoseLandmarkType.rightShoulder);

    final labels = [
      {
        'name': _getLocalizedTitle('ASA_RIGHT'),
        'angle': angles['ASA_RIGHT'],
        'color': blue.color,
        'pos': _getOffset(PoseLandmarkType.rightShoulder)
      },
      {
        'name': _getLocalizedTitle('ASA_LEFT'),
        'angle': angles['ASA_LEFT'],
        'color': blue.color,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
    ];

    final arcPaint = Paint()
      ..color = blue.color
      ..strokeWidth = 2.0;
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftEar,
        PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightEar,
        PoseLandmarkType.rightShoulder, PoseLandmarkType.leftShoulder);
    _drawLabelWithCollisionAvoidance(canvas, labels, rightLabelX);
  }

  void _drawHeadneckSide(Canvas canvas, Paint purple, Paint red,
      double leftLabelX, double rightLabelX) {
    bool isRight = forceRightSide ?? (_getOffset(PoseLandmarkType.leftEar) == null);
    final ear = isRight ? PoseLandmarkType.rightEar : PoseLandmarkType.leftEar;
    final shoulder = isRight
        ? PoseLandmarkType.rightShoulder
        : PoseLandmarkType.leftShoulder;
    final eye = isRight
        ? PoseLandmarkType.rightEyeOuter
        : PoseLandmarkType.leftEyeOuter;

    _drawLine(canvas, purple, ear, shoulder);
    _drawLine(canvas, red..strokeWidth = 3.0, eye, ear);

    final offsetShoulder = _getOffset(shoulder);
    final offsetEar = _getOffset(ear);
    final offsetEye = _getOffset(eye);

    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;
    final referenceLinePaint = Paint()
      ..color = Colors.red.withValues(alpha: 0.7)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke; // <--- 이 부분이 반드시 필요합니다!
    final arcRadius = _arcRadiusSmall();

    if (offsetShoulder != null && offsetEar != null && angles['CVA'] != null) {
      final verticalPoint = Offset(offsetShoulder.dx, offsetShoulder.dy - 100);
      _drawDashedLine(
          canvas, referenceLinePaint, offsetShoulder, verticalPoint);
      _drawAngleArc(canvas, arcPaint, offsetShoulder, verticalPoint, offsetEar,
          radius: arcRadius);
    }

    if (offsetEar != null && offsetEye != null && angles['CMA'] != null) {
      final horizontalPoint = Offset(offsetEar.dx + 100, offsetEar.dy);
      final cmaArcPaint = Paint()
        ..color = red.color
        ..strokeWidth = red.strokeWidth
        ..style = PaintingStyle.stroke;
      _drawDashedLine(canvas, referenceLinePaint, offsetEar, horizontalPoint);
      _drawAngleArc(canvas, cmaArcPaint, offsetEar, horizontalPoint, offsetEye,
          radius: arcRadius);
    }

    final lShoulderOffset = _getOffset(PoseLandmarkType.leftShoulder);
    final rShoulderOffset = _getOffset(PoseLandmarkType.rightShoulder);
    final noseOffset = _getOffset(PoseLandmarkType.nose);
    final earOffset = _getOffset(ear);

    if (lShoulderOffset != null &&
        rShoulderOffset != null &&
        noseOffset != null &&
        earOffset != null &&
        angles['CLA'] != null) {
      final c7Proxy = Offset((lShoulderOffset.dx + rShoulderOffset.dx) / 2,
          (lShoulderOffset.dy + rShoulderOffset.dy) / 2);
      final c2Proxy = Offset((noseOffset.dx + earOffset.dx) / 2,
          (noseOffset.dy + earOffset.dy) / 2);
      final verticalPoint = Offset(c7Proxy.dx, c7Proxy.dy - 100);
      _drawDashedLine(canvas, referenceLinePaint, c7Proxy, verticalPoint);
      canvas.drawLine(c7Proxy, c2Proxy, purple);
      _drawAngleArc(canvas, arcPaint, c7Proxy, verticalPoint, c2Proxy,
          radius: arcRadius);
    }

    final sideLabelsData = [
      {
        'name': _getLocalizedTitle('CMA'),
        'angle': angles['CMA'],
        'color': purple.color,
        'pos': _getOffset(ear)
      },
      {
        'name': _getLocalizedTitle('CVA'),
        'angle': angles['CVA'],
        'color': purple.color,
        'pos': _getOffset(ear)
      },
      {
        'name': _getLocalizedTitle('CLA'),
        'angle': angles['CLA'],
        'color': purple.color,
        'pos': _getOffset(ear)
      },
    ];
    _drawLabelWithCollisionAvoidance(
        canvas, sideLabelsData, isRight ? rightLabelX : leftLabelX);
  }

  void _drawHeadneckBending(Canvas canvas, Paint purple, Paint blue,
      double leftLabelX, double rightLabelX) {
    final nose = _getOffset(PoseLandmarkType.nose);
    final lShoulder = _getOffset(PoseLandmarkType.leftShoulder);
    final rShoulder = _getOffset(PoseLandmarkType.rightShoulder);

    final c7Proxy = (lShoulder != null && rShoulder != null)
        ? Offset((lShoulder.dx + rShoulder.dx) / 2,
            (lShoulder.dy + rShoulder.dy) / 2)
        : null;

    if (nose != null && c7Proxy != null) {
      canvas.drawLine(c7Proxy, nose, purple);

      final verticalPoint = Offset(c7Proxy.dx, 0);
      final referenceLinePaint = Paint()
        ..color = Colors.red.withValues(alpha: 0.7)
        ..strokeWidth = 0.5
        ..style = PaintingStyle.stroke; // <--- 추가
      final arcPaint = Paint()
        ..color = Colors.blue
        ..strokeWidth = 2.0;
      final arcRadius = _arcRadiusSmall();

      _drawDashedLine(canvas, referenceLinePaint, c7Proxy, verticalPoint);
      _drawAngleArc(canvas, arcPaint, c7Proxy, verticalPoint, nose,
          radius: arcRadius);
    }

    _drawLine(canvas, blue, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder);
    _drawLine(
        canvas, blue, PoseLandmarkType.leftEar, PoseLandmarkType.leftShoulder);
    _drawLine(canvas, blue, PoseLandmarkType.rightEar,
        PoseLandmarkType.rightShoulder);

    final List<Map<String, dynamic>> labels = [];
    bool isRightBending = false;
    if (nose != null && c7Proxy != null) {
      isRightBending = nose.dx > c7Proxy.dx;
      labels.add({
        'name': isRightBending
            ? _getLocalizedTitle('HNA_RIGHT')
            : _getLocalizedTitle('HNA_LEFT'),
        'angle': angles['HNA'],
        'color': purple.color,
        'pos': c7Proxy
      });
    }

    labels.add({
      'name': _getLocalizedTitle('ASA_RIGHT'),
      'angle': angles['ASA_RIGHT'],
      'color': blue.color,
      'pos': rShoulder
    });
    labels.add({
      'name': _getLocalizedTitle('ASA_LEFT'),
      'angle': angles['ASA_LEFT'],
      'color': blue.color,
      'pos': lShoulder
    });

    _drawLabelWithCollisionAvoidance(
        canvas, labels, isRightBending ? rightLabelX : leftLabelX);
  }

  void _drawHiplegBack(Canvas canvas, Paint purple, Paint yellow,
      double leftLabelX, double rightLabelX) {
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);

    _drawLine(
        canvas, purple, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);

    _drawLine(
        canvas, purple, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawLine(canvas, purple, PoseLandmarkType.rightKnee,
        PoseLandmarkType.rightAnkle);

    _drawLine(canvas, purple, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex);
    _drawLine(canvas, purple, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex);

    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;

    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightHip,
        PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftHip,
        PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex,
        isUpper: false);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftHip,
        PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightHip,
        PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle);
    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex,
        isUpper: false);

    final leftLabels = [
      {
        'name': _getLocalizedTitle('HHK_LEFT'),
        'angle': angles['HHK_LEFT'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('HKAA_LEFT'),
        'angle': angles['HKAA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftKnee)
      },
      {
        'name': _getLocalizedTitle('AHA_LEFT'),
        'angle': angles['AHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
      {
        'name': _getLocalizedTitle('FA_LEFT'),
        'angle': angles['FA_LEFT'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
    ];

    final rightLabels = [
      {
        'name': _getLocalizedTitle('HHK_RIGHT'),
        'angle': angles['HHK_RIGHT'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.rightHip)
      },
      {
        'name': _getLocalizedTitle('HKAA_RIGHT'),
        'angle': angles['HKAA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightKnee)
      },
      {
        'name': _getLocalizedTitle('AHA_RIGHT'),
        'angle': angles['AHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightAnkle)
      },
      {
        'name': _getLocalizedTitle('FA_RIGHT'),
        'angle': angles['FA_RIGHT'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.rightAnkle)
      },
    ];

    _drawLabelWithCollisionAvoidance(canvas, leftLabels, leftLabelX);
    _drawLabelWithCollisionAvoidance(canvas, rightLabels, rightLabelX);
  }

  //  _drawOneLegBack: FA 측정을 위한 수직 가상선 추가 및 Null Safety 보강
  void _drawOneLegBack(Canvas canvas, Paint purple, Paint yellow,
      double leftLabelX, double rightLabelX,
      {required bool isRightLeg}) {
    final hip =
        isRightLeg ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip;
    final knee =
        isRightLeg ? PoseLandmarkType.rightKnee : PoseLandmarkType.leftKnee;
    final ankle =
        isRightLeg ? PoseLandmarkType.rightAnkle : PoseLandmarkType.leftAnkle;
    final foot = isRightLeg
        ? PoseLandmarkType.rightFootIndex
        : PoseLandmarkType.leftFootIndex;

    _drawLine(canvas, purple, hip, knee);
    _drawLine(canvas, purple, knee, ankle);
    _drawLine(canvas, purple, ankle, foot);

    //  FA(Foot Angle) 측정을 위한 발목 기준 가상 수직선 (아래쪽 방향)
    final anklePos = _getOffset(ankle);
    if (anklePos != null) {
      // Offset.zero 대신 null 체크를 사용하여 안정성 확보
      final Paint virtualLinePaint = Paint()
        ..color = Colors.red.withValues(alpha: 0.5)
        ..strokeWidth = 1.0;
      // 점선 효과가 필요한 경우 DashPathEffect를 적용할 수 있습니다.

      // 발목(Ankle) 위치에서 아래로 30픽셀 뻗는 가이드라인 그리기
      _drawDashedLine(
        canvas,
        virtualLinePaint..style = PaintingStyle.stroke,
        anklePos,
        Offset(anklePos.dx, anklePos.dy + 40),
        dashWidth: _faDashWidth,
        dashSpace: _faDashSpace,
      );
    }
    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;
    _drawJointArc(canvas, arcPaint, hip, knee, ankle);

    //  수직선 기준으로 원호를 그리기 위해 _drawVerticalArc 호출 (isUpper: false)
    _drawVerticalArc(canvas, arcPaint, ankle, foot, isUpper: false);

    final labels = [
      {
        'name': _getLocalizedTitle('FemurRotation'),
        'angle': isRightLeg
            ? angles['FemurRotation_RIGHT']
            : angles['FemurRotation_LEFT'],
        'color': purple.color,
        'pos': _getOffset(hip)
      },
      {
        'name': _getLocalizedTitle('FA'),
        'angle': isRightLeg ? angles['FA_RIGHT'] : angles['FA_LEFT'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': anklePos // 이미 추출된 anklePos 사용
      },
    ];
    _drawLabelWithCollisionAvoidance(
        canvas, labels, isRightLeg ? rightLabelX : leftLabelX);
  }

  //  _drawPKBSide: FA 가상선을 점선으로 변경
  void _drawPKBSide(
      Canvas canvas, Paint yellow, double leftLabelX, double rightLabelX,
      {required bool isRightLeg}) {
    final hip =
        isRightLeg ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip;
    final knee =
        isRightLeg ? PoseLandmarkType.rightKnee : PoseLandmarkType.leftKnee;
    final ankle =
        isRightLeg ? PoseLandmarkType.rightAnkle : PoseLandmarkType.leftAnkle;
    final foot = isRightLeg
        ? PoseLandmarkType.rightFootIndex
        : PoseLandmarkType.leftFootIndex;

    _drawLine(canvas, yellow, hip, knee);
    _drawLine(canvas, yellow, knee, ankle);
    _drawLine(canvas, yellow, ankle, foot);

    // FA 측정을 위한 발목 기준 가상 수직선 (위쪽 방향)
    final anklePos = _getOffset(ankle);
    if (anklePos != null) {
      // 점선(Path)을 그리기 위해 stroke 스타일 필수
      final Paint virtualLinePaint = Paint()
        ..color = Colors.red.withValues(alpha: 0.5)
        ..strokeWidth = 1.0
        ..style = PaintingStyle.stroke;
      // 발목(Ankle)에서 위로(-dy) 70픽셀 뻗는 수직 가이드라인 (점선으로 변경)
      // canvas.drawLine 대신 _drawDashedLine 사용
      _drawDashedLine(
        canvas,
        virtualLinePaint,
        anklePos,
        Offset(anklePos.dx, anklePos.dy - 70),
      );
    }
    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;
    _drawJointArc(canvas, arcPaint, hip, knee, ankle);
    _drawJointArc(canvas, arcPaint, knee, ankle, foot);

    // 가상 수직선 기준으로 원호를 그릴 경우를 대비해 anklePos 활용
    final labels = [
      {
        'name': _getLocalizedTitle('FA'),
        'angle': isRightLeg ? angles['FA_RIGHT'] : angles['FA_LEFT'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': anklePos // 기존 _getOffset 중복 호출 방지
      }
    ];
    _drawLabelWithCollisionAvoidance(
        canvas, labels, isRightLeg ? rightLabelX : leftLabelX);
  }

  //  스쿼트 정면 뷰 그리기 (수직선 길이 수정 포함)
  void _drawSquatFront(
    Canvas canvas,
    Paint yellow,
    Paint purple,
    Paint green,
    double leftLabelX,
    double rightLabelX,
  ) {
    final redPaint = Paint()
      ..color = Colors.red
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    // 1. 수직선 좌표 계산 (머리 끝 ~ 발 끝)
    final nose = _getOffset(PoseLandmarkType.nose);

    if (nose != null) {
      // 머리 끝: 코 위치에서 화면 높이의 15%만큼 위로 올림 (음수 방지)
      final double startY = math.max(0, nose.dy - imageSize.height * 0.15);

      // 발 끝: 감지된 발목/발끝 중 가장 아래쪽(Y값이 큰) 좌표 찾기
      final lAnkle = _getOffset(PoseLandmarkType.leftAnkle);
      final rAnkle = _getOffset(PoseLandmarkType.rightAnkle);
      final lFoot = _getOffset(PoseLandmarkType.leftFootIndex);
      final rFoot = _getOffset(PoseLandmarkType.rightFootIndex);

      double maxLegY = nose.dy; // 기본값
      bool footDetected = false;

      for (final point in [lAnkle, rAnkle, lFoot, rFoot]) {
        if (point != null) {
          maxLegY = math.max(maxLegY, point.dy);
          footDetected = true;
        }
      }

      // 발이 감지되었으면 발 아래 5% 여유, 아니면 화면 끝까지
      final double endY = footDetected
          ? math.min(imageSize.height, maxLegY + imageSize.height * 0.05)
          : imageSize.height;

      // 수직선 그리기 (코의 X좌표 고정)
      canvas.drawLine(Offset(nose.dx, startY), Offset(nose.dx, endY), redPaint);
    }

    _drawLine(
        canvas, purple, PoseLandmarkType.leftWrist, PoseLandmarkType.leftElbow);
    _drawLine(canvas, purple, PoseLandmarkType.leftElbow,
        PoseLandmarkType.leftShoulder);
    _drawLine(canvas, purple, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    _drawLine(canvas, purple, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex);

    _drawLine(canvas, purple, PoseLandmarkType.rightWrist,
        PoseLandmarkType.rightElbow);
    _drawLine(canvas, purple, PoseLandmarkType.rightElbow,
        PoseLandmarkType.rightShoulder);
    _drawLine(canvas, purple, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawLine(canvas, purple, PoseLandmarkType.rightKnee,
        PoseLandmarkType.rightAnkle);
    _drawLine(canvas, purple, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex);

    _drawLine(canvas, yellow, PoseLandmarkType.leftWrist,
        PoseLandmarkType.rightWrist);
    _drawLine(canvas, yellow, PoseLandmarkType.leftElbow,
        PoseLandmarkType.rightElbow);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftEar, PoseLandmarkType.rightEar);
    _drawLine(canvas, yellow, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee);
    _drawLine(canvas, yellow, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.rightAnkle);
    _drawLine(canvas, yellow, PoseLandmarkType.leftFootIndex,
        PoseLandmarkType.rightFootIndex);

    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;

    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftElbow,
        isUpper: false);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftElbow,
        PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftHip,
        PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.leftKnee,
        PoseLandmarkType.leftAnkle, PoseLandmarkType.leftFootIndex);
    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex,
        isUpper: false);

    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightElbow,
        isUpper: false);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightElbow,
        PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightHip,
        PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle);
    _drawJointArc(canvas, arcPaint, PoseLandmarkType.rightKnee,
        PoseLandmarkType.rightAnkle, PoseLandmarkType.rightFootIndex);
    _drawVerticalArc(canvas, arcPaint, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex,
        isUpper: false);

    //FA 관련 가상선(발목 기준 수직선) = 점선 + dash(6/4) 통일
    final referenceLinePaint = Paint()
      ..color = Colors.red.withValues(alpha: 0.7)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    final lAnkle2 = _getOffset(PoseLandmarkType.leftAnkle);
    if (lAnkle2 != null) {
      final verticalPoint = Offset(lAnkle2.dx, lAnkle2.dy + 100);
      _drawDashedLine(
        canvas,
        referenceLinePaint,
        lAnkle2,
        verticalPoint,
        dashWidth: _faDashWidth,
        dashSpace: _faDashSpace,
      );
    }

    final rAnkle2 = _getOffset(PoseLandmarkType.rightAnkle);
    if (rAnkle2 != null) {
      final verticalPoint = Offset(rAnkle2.dx, rAnkle2.dy + 100);
      _drawDashedLine(
        canvas,
        referenceLinePaint,
        rAnkle2,
        verticalPoint,
        dashWidth: _faDashWidth,
        dashSpace: _faDashSpace,
      );
    }

    final wristHeight = _getComparisonTextFromAngle(angles['WWA']);
    final elbowHeight = _getComparisonTextFromAngle(angles['EEA(elbow)']);
    final shoulderHeight = _getComparisonTextFromAngle(angles['SSA']);
    final hipHeight = _getComparisonTextFromAngle(angles['HHA']);
    final kneeHeight = _getComparisonTextFromAngle(angles['KKA']);
    final ankleHeight = _getComparisonTextFromAngle(angles['AAA(ankle)']);
    final footHeight = _getComparisonTextFromAngle(angles['FFA']);

    final leftLabels = [
      {
        'name': _getLocalizedTitle('WWA'),
        'angle': angles['WWA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftWrist),
        'extraInfo': wristHeight
      },
      {
        'name': _getLocalizedTitle('EEA(elbow)'),
        'angle': angles['EEA(elbow)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftElbow),
        'extraInfo': elbowHeight
      },
      {
        'name': _getLocalizedTitle('SSA'),
        'angle': angles['SSA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftShoulder),
        'extraInfo': shoulderHeight
      },
      {
        'name': _getLocalizedTitle('HHA'),
        'angle': angles['HHA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftHip),
        'extraInfo': hipHeight
      },
      {
        'name': _getLocalizedTitle('KKA'),
        'angle': angles['KKA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftKnee),
        'extraInfo': kneeHeight
      },
      {
        'name': _getLocalizedTitle('AAA(ankle)'),
        'angle': angles['AAA(ankle)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftAnkle),
        'extraInfo': ankleHeight
      },
      {
        'name': _getLocalizedTitle('FFA'),
        'angle': angles['FFA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftFootIndex),
        'extraInfo': footHeight
      },
      {
        'name': _getLocalizedTitle('VA(norse)'),
        'angle': angles['VA(norse)'],
        'color': green.color,
        'pos': _getOffset(PoseLandmarkType.nose)
      },
      {
        'name': _getLocalizedTitle('HAA_RIGHT'),
        'angle': angles['HAA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightShoulder)
      },
      {
        'name': _getLocalizedTitle('ESHA_RIGHT'),
        'angle': angles['ESHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightShoulder)
      },
      {
        'name': _getLocalizedTitle('SHKA_RIGHT'),
        'angle': angles['SHKA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHip)
      },
      {
        'name': _getLocalizedTitle('KneePosition'),
        'angle': angles['KneePosition_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightKnee)
      },
      {
        'name': _getLocalizedTitle('FA_RIGHT'),
        'angle': angles['FA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightFootIndex)
      },
      {
        'name': _getLocalizedTitle('AHA_RIGHT'),
        'angle': angles['AHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHeel)
      },
    ];

    final rightLabels = [
      {
        'name': _getLocalizedTitle('HAA_LEFT'),
        'angle': angles['HAA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('ESHA_LEFT'),
        'angle': angles['ESHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('SHKA_LEFT'),
        'angle': angles['SHKA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('KneePosition'),
        'angle': angles['KneePosition_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftKnee)
      },
      {
        'name': _getLocalizedTitle('FA_LEFT'),
        'angle': angles['FA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftFootIndex)
      },
      {
        'name': _getLocalizedTitle('AHA_LEFT'),
        'angle': angles['AHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHeel)
      },
    ];

    _drawLabelWithCollisionAvoidance(canvas, leftLabels, leftLabelX);
    _drawLabelWithCollisionAvoidance(canvas, rightLabels, rightLabelX);
  }

  void _drawSquatBack(Canvas canvas, Paint yellow, Paint purple,
      double leftLabelX, double rightLabelX) {
    _drawLine(canvas, purple, PoseLandmarkType.rightWrist,
        PoseLandmarkType.rightElbow);
    _drawLine(canvas, purple, PoseLandmarkType.rightElbow,
        PoseLandmarkType.rightShoulder);
    _drawLine(canvas, purple, PoseLandmarkType.rightShoulder,
        PoseLandmarkType.rightHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.rightHip, PoseLandmarkType.rightAnkle);
    _drawLine(canvas, purple, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightHeel);
    _drawLine(canvas, purple, PoseLandmarkType.rightAnkle,
        PoseLandmarkType.rightFootIndex);

    _drawLine(
        canvas, purple, PoseLandmarkType.leftWrist, PoseLandmarkType.leftElbow);
    _drawLine(canvas, purple, PoseLandmarkType.leftElbow,
        PoseLandmarkType.leftShoulder);
    _drawLine(canvas, purple, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.leftHip);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftHip, PoseLandmarkType.leftAnkle);
    _drawLine(
        canvas, purple, PoseLandmarkType.leftAnkle, PoseLandmarkType.leftHeel);
    _drawLine(canvas, purple, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.leftFootIndex);

    _drawLine(canvas, yellow, PoseLandmarkType.leftWrist,
        PoseLandmarkType.rightWrist);
    _drawLine(canvas, yellow, PoseLandmarkType.leftElbow,
        PoseLandmarkType.rightElbow);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftEar, PoseLandmarkType.rightEar);
    _drawLine(canvas, yellow, PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder);
    _drawLine(
        canvas, yellow, PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
    _drawLine(canvas, yellow, PoseLandmarkType.leftAnkle,
        PoseLandmarkType.rightAnkle);
    _drawLine(canvas, yellow, PoseLandmarkType.leftFootIndex,
        PoseLandmarkType.rightFootIndex);

    final leftLabels = [
      {
        'name': _getLocalizedTitle('WWA'),
        'angle': angles['WWA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftWrist)
      },
      {
        'name': _getLocalizedTitle('EEA(elbow)'),
        'angle': angles['EEA(elbow)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftElbow)
      },
      {
        'name': _getLocalizedTitle('SSA'),
        'angle': angles['SSA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('HHA'),
        'angle': angles['HHA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('PelvicTilt'),
        'angle': angles['PelvicTilt_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHip)
      },
      {
        'name': _getLocalizedTitle('AAA(ankle)'),
        'angle': angles['AAA(ankle)'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
      {
        'name': _getLocalizedTitle('FFA'),
        'angle': angles['FFA'],
        'color': yellow.color,
        'textColor': Colors.black,
        'pos': _getOffset(PoseLandmarkType.leftFootIndex)
      },
      {
        'name': _getLocalizedTitle('HeelRise'),
        'angle': angles['HeelRise_LEFT'],
        'color': Colors.red,
        'pos': _getOffset(PoseLandmarkType.leftHeel)
      },
      {
        'name': _getLocalizedTitle('HAA_LEFT'),
        'angle': angles['HAA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('ESHA_LEFT'),
        'angle': angles['ESHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftShoulder)
      },
      {
        'name': _getLocalizedTitle('KAFA(AA)'),
        'angle': angles['KAFA(AA)_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftAnkle)
      },
      {
        'name': _getLocalizedTitle('AHA_LEFT'),
        'angle': angles['AHA_LEFT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.leftHeel)
      },
    ];
    final rightLabels = [
      {
        'name': _getLocalizedTitle('HAA_RIGHT'),
        'angle': angles['HAA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightShoulder)
      },
      {
        'name': _getLocalizedTitle('ESHA_RIGHT'),
        'angle': angles['ESHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightShoulder)
      },
      {
        'name': _getLocalizedTitle('PelvicTilt'),
        'angle': angles['PelvicTilt_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHip)
      },
      {
        'name': _getLocalizedTitle('KAFA(AA)'),
        'angle': angles['KAFA(AA)_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightAnkle)
      },
      {
        'name': _getLocalizedTitle('AHA_RIGHT'),
        'angle': angles['AHA_RIGHT'],
        'color': purple.color,
        'pos': _getOffset(PoseLandmarkType.rightHeel)
      },
      {
        'name': _getLocalizedTitle('HeelRise'),
        'angle': angles['HeelRise_RIGHT'],
        'color': Colors.red,
        'pos': _getOffset(PoseLandmarkType.rightHeel)
      },
    ];

    _drawLabelWithCollisionAvoidance(canvas, leftLabels, leftLabelX);
    _drawLabelWithCollisionAvoidance(canvas, rightLabels, rightLabelX);
  }

  void _drawSquatSide(
      Canvas canvas, Paint purple, double leftLabelX, double rightLabelX) {
    bool isRight = forceRightSide ?? (_getOffset(PoseLandmarkType.leftAnkle) == null);
    final wrist =
        isRight ? PoseLandmarkType.rightWrist : PoseLandmarkType.leftWrist;
    final elbow =
        isRight ? PoseLandmarkType.rightElbow : PoseLandmarkType.leftElbow;
    final shoulder = isRight
        ? PoseLandmarkType.rightShoulder
        : PoseLandmarkType.leftShoulder;
    final hip = isRight ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip;
    final knee =
        isRight ? PoseLandmarkType.rightKnee : PoseLandmarkType.leftKnee;
    final ankle =
        isRight ? PoseLandmarkType.rightAnkle : PoseLandmarkType.leftAnkle;
    final foot = isRight
        ? PoseLandmarkType.rightFootIndex
        : PoseLandmarkType.leftFootIndex;

    bool isRightSide = forceRightSide ?? (_getOffset(PoseLandmarkType.leftAnkle) == null);
    final s = isRightSide
        ? PoseLandmarkType.rightShoulder
        : PoseLandmarkType.leftShoulder;
    final e =
        isRightSide ? PoseLandmarkType.rightElbow : PoseLandmarkType.leftElbow;
    final h =
        isRightSide ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip;
    final k =
        isRightSide ? PoseLandmarkType.rightKnee : PoseLandmarkType.leftKnee;
    final a =
        isRightSide ? PoseLandmarkType.rightAnkle : PoseLandmarkType.leftAnkle;
    final f = isRightSide
        ? PoseLandmarkType.rightFootIndex
        : PoseLandmarkType.leftFootIndex;

    final arcPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2.0;

    _drawJointArc(canvas, arcPaint, e, s, h);
    _drawJointArc(canvas, arcPaint, s, h, k);
    _drawJointArc(canvas, arcPaint, h, k, a);
    _drawJointArc(canvas, arcPaint, k, a, f);

    _drawLine(canvas, purple, wrist, elbow);
    _drawLine(canvas, purple, elbow, shoulder);
    _drawLine(canvas, purple, shoulder, hip);
    _drawLine(canvas, purple, hip, knee);
    _drawLine(canvas, purple, knee, ankle);
    _drawLine(canvas, purple, ankle, foot);

    final sideLabels = [
      {
        'name': _getLocalizedTitle('ESHA'),
        'angle': angles['ESHA'],
        'color': purple.color,
        'pos': _getOffset(shoulder)
      },
      {
        'name': _getLocalizedTitle('LLA'),
        'angle': angles['LLA'],
        'color': purple.color,
        'pos': _getOffset(hip)
      },
      {
        'name': _getLocalizedTitle('SHKA'),
        'angle': angles['SHKA'],
        'color': purple.color,
        'pos': _getOffset(hip)
      },
      {
        'name': _getLocalizedTitle('HKAA'),
        'angle': angles['HKAA'],
        'color': purple.color,
        'pos': _getOffset(knee)
      },
      {
        'name': _getLocalizedTitle('KAFA(AA)'),
        'angle': angles['KAFA'],
        'color': purple.color,
        'pos': _getOffset(ankle)
      },
    ];

    _drawLabelWithCollisionAvoidance(
        canvas, sideLabels, isRight ? rightLabelX : leftLabelX);
  }

  void _drawSLRSide(
      Canvas canvas, Paint paint, double leftLabelX, double rightLabelX,
      {required bool isRightLeg}) {
    final hipType =
        isRightLeg ? PoseLandmarkType.rightHip : PoseLandmarkType.leftHip;
    final kneeType =
        isRightLeg ? PoseLandmarkType.rightKnee : PoseLandmarkType.leftKnee;
    final ankleType =
        isRightLeg ? PoseLandmarkType.rightAnkle : PoseLandmarkType.leftAnkle;

    final offsetHip = _getOffset(hipType);
    final offsetKnee = _getOffset(kneeType);
    final offsetAnkle = _getOffset(ankleType);

    if (offsetHip == null || offsetKnee == null || offsetAnkle == null) return;

    final direction = (offsetKnee.dx - offsetHip.dx) >= 0 ? 1.0 : -1.0;
    final horizontalEndPoint = Offset(
      offsetHip.dx + (imageSize.width * 0.6 * direction),
      offsetHip.dy,
    );

    final referencePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    _drawDashedLine(canvas, referencePaint, offsetHip, horizontalEndPoint);

    final legPaint = Paint()
      ..color = paint.color
      ..strokeWidth = 5.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(offsetHip, offsetKnee, legPaint);
    canvas.drawLine(offsetKnee, offsetAnkle, legPaint);

    final arcRadius = _arcRadiusSmall();
    _drawAngleArc(canvas, paint, offsetHip, horizontalEndPoint, offsetKnee,
        radius: arcRadius);

    final labels = [
      {
        'name': _getLocalizedTitle('SLR_Angle'),
        'angle':
            isRightLeg ? angles['SLR_Angle_RIGHT'] : angles['SLR_Angle_LEFT'],
        'color': paint.color,
        'textColor': Colors.white,
        'pos': offsetAnkle
      }
    ];
    _drawLabelWithCollisionAvoidance(
        canvas, labels, isRightLeg ? rightLabelX : leftLabelX);
    _drawnLandmarks.add(hipType);
    _drawnLandmarks.add(kneeType);
    _drawnLandmarks.add(ankleType);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
