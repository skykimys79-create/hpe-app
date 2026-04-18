// lib/widgets/movement_pose_painter.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/l10n/app_localizations.dart';

class MovementPosePainter extends CustomPainter {
  final Pose? pose;
  final Size imageSize;
  final String angleName;
  final AppLocalizations l10n;
  final Map<int, Offset>? correctedLandmarks;

  MovementPosePainter({
    this.pose,
    required this.imageSize,
    required this.angleName,
    required this.l10n,
    this.correctedLandmarks,
  }) : assert(pose != null || correctedLandmarks != null);

  static final Map<String, List<PoseLandmarkType>> angleLandmarks = {
    'AAA(ear)': [PoseLandmarkType.leftEar, PoseLandmarkType.rightEar],
    'SSA': [PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder],
    'EEA(elbow)': [PoseLandmarkType.leftElbow, PoseLandmarkType.rightElbow],
    'WWA': [PoseLandmarkType.leftWrist, PoseLandmarkType.rightWrist],
    'HHA': [PoseLandmarkType.leftHip, PoseLandmarkType.rightHip],
    'KKA': [PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee],
    'AAA(ankle)': [PoseLandmarkType.leftAnkle, PoseLandmarkType.rightAnkle],
    'FFA': [PoseLandmarkType.leftFootIndex, PoseLandmarkType.rightFootIndex],
    'HeadLevel': [PoseLandmarkType.leftEar, PoseLandmarkType.leftShoulder],
    // 3점 각도 (좌)
    'WESA_LEFT': [PoseLandmarkType.leftWrist, PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder],
    'ESHA_LEFT': [PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip],
    'SHKA_LEFT': [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee],
    'HKAA_LEFT': [PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle],
    'HHK_LEFT': [PoseLandmarkType.rightHip, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee],
    'KAFA_LEFT': [PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle, PoseLandmarkType.leftFootIndex],
    // 3점 각도 (우)
    'WESA_RIGHT': [PoseLandmarkType.rightWrist, PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder],
    'ESHA_RIGHT': [PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip],
    'SHKA_RIGHT': [PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee],
    'HKAA_RIGHT': [PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle],
    'HHK_RIGHT': [PoseLandmarkType.leftHip, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee],
    'KAFA_RIGHT': [PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle, PoseLandmarkType.rightFootIndex],
    // 측면 각도
    'WESA': [PoseLandmarkType.leftWrist, PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder, PoseLandmarkType.rightWrist, PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder],
    'ESHA': [PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip],
    'SHKA': [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee, PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee],
    'HKAA': [PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle, PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle],
    'KAFA': [PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle, PoseLandmarkType.leftFootIndex, PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle, PoseLandmarkType.rightFootIndex],
    'AHA_LEFT': [PoseLandmarkType.leftAnkle, PoseLandmarkType.leftHeel],
    'AHA_RIGHT': [PoseLandmarkType.rightAnkle, PoseLandmarkType.rightHeel],
  };

  /// 좌표 가져오기 (correctedLandmarks 우선, Pose fallback)
  Offset? _getOffset(PoseLandmarkType type) {
    if (correctedLandmarks != null) {
      final offset = correctedLandmarks![type.index];
      if (offset != null) return offset;
    }
    if (pose != null) {
      final landmark = pose!.landmarks[type];
      if (landmark != null && landmark.likelihood > 0.4) {
        return Offset(landmark.x, landmark.y);
      }
    }
    return null;
  }

  int _compareHeight(Offset? left, Offset? right) {
    if (left == null || right == null) return 0;
    const double threshold = 1.0;
    final diff = left.dy - right.dy;
    if (diff.abs() < threshold) return 0;
    return diff > 0 ? 1 : -1;
  }

  String _getHeightComparisonText(int comparisonResult) {
    if (comparisonResult == 0) return '';
    final String label = l10n.heightLabel;
    if (comparisonResult == 1) return '$label : R > L';
    if (comparisonResult == -1) return '$label : L > R';
    return '';
  }

  void _drawText(Canvas canvas, Offset center, String text, {
    required double fontSize,
    required double maxWidth,
    required double offsetY,
  }) {
    if (text.isEmpty) return;
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        shadows: const [Shadow(blurRadius: 1.0, color: Colors.black, offset: Offset(1.0, 1.0))],
      ),
    );

    final textPainter = TextPainter(
      text: textSpan,
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(minWidth: 0, maxWidth: maxWidth);

    final bgRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy + offsetY),
      width: textPainter.width + 8,
      height: textPainter.height + 4,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(bgRect, const Radius.circular(4.0)),
      Paint()..color = Colors.black.withValues(alpha: 0.6),
    );

    textPainter.paint(canvas, Offset(bgRect.left + 4, bgRect.top + 2));
  }

  // [Modified] 호 그리기 함수
  void _drawAngleArc(
      Canvas canvas,
      Offset center,
      Offset p1,
      Offset p2,
      double radius,
      {
        bool isKneeAngle = false,
        bool isFacingRight = true,
        bool? isLeftKnee,
        double arcBorderStrokeWidth = 2.0,
      }
      ) {
    final Paint arcPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;

    final double angle1 = math.atan2(p1.dy - center.dy, p1.dx - center.dx);
    final double angle2 = math.atan2(p2.dy - center.dy, p2.dx - center.dx);

    double sweepAngle = angle2 - angle1;
    if (sweepAngle > math.pi) {
      sweepAngle -= 2 * math.pi;
    } else if (sweepAngle <= -math.pi) {
      sweepAngle += 2 * math.pi;
    }

    if (isKneeAngle) {
      if (isLeftKnee != null) {
        final double midAngle = angle1 + sweepAngle / 2.0;
        final double midX = math.cos(midAngle);

        bool shouldInvert = false;

        if (isLeftKnee) {
          if (midX > 0) shouldInvert = true;
        } else {
          if (midX < 0) shouldInvert = true;
        }

        if (shouldInvert) {
          sweepAngle = sweepAngle > 0 ? sweepAngle - 2 * math.pi : sweepAngle + 2 * math.pi;
        }
      }
      else {
        final double midAngle = angle1 + sweepAngle / 2.0;
        final double midX = math.cos(midAngle);

        final bool pointsToFront = isFacingRight ? (midX > 0) : (midX < 0);

        if (pointsToFront) {
          sweepAngle = sweepAngle > 0 ? sweepAngle - 2 * math.pi : sweepAngle + 2 * math.pi;
        }
      }
    }

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      angle1,
      sweepAngle,
      true,
      arcPaint,
    );

    final Paint borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = arcBorderStrokeWidth;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      angle1,
      sweepAngle,
      true,
      borderPaint,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    // 랜드마크는 이미 display 좌표로 스케일링됨 → size.width 기반 비례 계산
    final dotSize = (size.width * 0.005).clamp(1.8, 4.0);
    final arcRadius = dotSize * 3.2;
    final lineStrokeWidth = (size.width * 0.0025).clamp(0.8, 2.0);
    final arcBorderStrokeWidth = (size.width * 0.0015).clamp(0.4, 1.2);
    final textFontSize = (size.width * 0.013).clamp(6.5, 10.0);
    final textMaxWidth = (size.width * 0.28).clamp(60.0, 160.0);
    final textOffsetY = dotSize * 4.0;

    final dotPaint = Paint()..color = Colors.red..strokeCap = StrokeCap.round;
    final blueLinePaint = Paint()..color = Colors.blue..strokeCap = StrokeCap.round..strokeWidth = lineStrokeWidth;
    final yellowLinePaint = Paint()..color = Colors.yellow..strokeCap = StrokeCap.round..strokeWidth = lineStrokeWidth;

    final baseAngleName = angleName.replaceAll(RegExp(r'^(min_|max_)'), '');
    final landmarkTypes = angleLandmarks[baseAngleName] ?? [];
    if (landmarkTypes.isEmpty) return;

    // isFacingRight 판별: correctedLandmarks 또는 pose 사용
    final leftShoulderOffset = _getOffset(PoseLandmarkType.leftShoulder);
    final rightShoulderOffset = _getOffset(PoseLandmarkType.rightShoulder);
    bool isFacingRight;
    if (correctedLandmarks != null) {
      // correctedLandmarks 모드: X좌표 비교로 판별
      isFacingRight = (rightShoulderOffset?.dx ?? 0) < (leftShoulderOffset?.dx ?? 0);
    } else {
      final leftShoulder = pose?.landmarks[PoseLandmarkType.leftShoulder];
      final rightShoulder = pose?.landmarks[PoseLandmarkType.rightShoulder];
      isFacingRight = (rightShoulder?.likelihood ?? 0) > (leftShoulder?.likelihood ?? 0);
    }

    final bool isKneeAngle = baseAngleName.contains('HKAA');

    bool? isLeftKnee;
    if (baseAngleName.contains('_LEFT')) {
      isLeftKnee = true;
    } else if (baseAngleName.contains('_RIGHT')) {
      isLeftKnee = false;
    }

    List<Offset> dotsToDraw = [];

    // --- 수평/수직 2점 각도 ---
    if (landmarkTypes.length == 2) {
      final p1 = _getOffset(landmarkTypes[0]);
      final p2 = _getOffset(landmarkTypes[1]);

      if (p1 != null && p2 != null) {
        canvas.drawLine(p1, p2, yellowLinePaint);
        dotsToDraw.add(p1);
        dotsToDraw.add(p2);

        final result = _compareHeight(p1, p2);
        final text = _getHeightComparisonText(result);

        if (text.isNotEmpty) {
          final center = Offset((p1.dx + p2.dx) / 2, (p1.dy + p2.dy) / 2);
          _drawText(canvas, center, text,
            fontSize: textFontSize,
            maxWidth: textMaxWidth,
            offsetY: textOffsetY,
          );
        }
      }
    }
    // --- 3점 각도 ---
    else if (landmarkTypes.length == 3) {
      final p1 = _getOffset(landmarkTypes[0]);
      final p2 = _getOffset(landmarkTypes[1]);
      final p3 = _getOffset(landmarkTypes[2]);

      if (p1 != null && p2 != null && p3 != null) {
        _drawAngleArc(
            canvas,
            p2,
            p1,
            p3,
            arcRadius,
            isKneeAngle: isKneeAngle,
            isFacingRight: isFacingRight,
            isLeftKnee: isLeftKnee,
            arcBorderStrokeWidth: arcBorderStrokeWidth,
        );

        canvas.drawLine(p1, p2, blueLinePaint);
        canvas.drawLine(p2, p3, blueLinePaint);
        dotsToDraw.add(p1);
        dotsToDraw.add(p2);
        dotsToDraw.add(p3);
      }
    }
    // --- 측면 6점 각도 ---
    else if (landmarkTypes.length == 6) {
      final bool isRightSideVisible;
      if (correctedLandmarks != null) {
        isRightSideVisible = (rightShoulderOffset?.dx ?? 0) < (leftShoulderOffset?.dx ?? 0);
      } else {
        final rightShoulder = pose?.landmarks[PoseLandmarkType.rightShoulder];
        final leftShoulder = pose?.landmarks[PoseLandmarkType.leftShoulder];
        isRightSideVisible = (rightShoulder?.likelihood ?? 0) > (leftShoulder?.likelihood ?? 0);
      }
      final startIndex = isRightSideVisible ? 3 : 0;
      final p1 = _getOffset(landmarkTypes[startIndex]);
      final p2 = _getOffset(landmarkTypes[startIndex + 1]);
      final p3 = _getOffset(landmarkTypes[startIndex + 2]);

      if (p1 != null && p2 != null && p3 != null) {
        _drawAngleArc(
            canvas,
            p2,
            p1,
            p3,
            arcRadius,
            isKneeAngle: isKneeAngle,
            isFacingRight: isFacingRight,
            isLeftKnee: null,
            arcBorderStrokeWidth: arcBorderStrokeWidth,
        );

        canvas.drawLine(p1, p2, blueLinePaint);
        canvas.drawLine(p2, p3, blueLinePaint);
        dotsToDraw.add(p1);
        dotsToDraw.add(p2);
        dotsToDraw.add(p3);
      }
    }

    for (final offset in dotsToDraw) {
      canvas.drawCircle(offset, dotSize, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant MovementPosePainter oldDelegate) {
    return oldDelegate.pose != pose ||
        oldDelegate.imageSize != imageSize ||
        oldDelegate.angleName != angleName ||
        oldDelegate.correctedLandmarks != correctedLandmarks;
  }
}
