// lib/widgets/golf_pose_painter.dart
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/l10n/app_localizations.dart';

class GolfPosePainter extends CustomPainter {
  final Pose? pose;
  final Size imageSize;
  final AppLocalizations l10n;
  final Map<int, Offset>? correctedLandmarks;

  GolfPosePainter({
    this.pose,
    required this.imageSize,
    required this.l10n,
    this.correctedLandmarks,
  }) : assert(pose != null || correctedLandmarks != null);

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

  // [New Added] 높이 비교 로직 (Left Y vs Right Y)
  int _compareHeight(Offset? left, Offset? right) {
    if (left == null || right == null) return 0;

    const double threshold = 1.0;
    final diff = left.dy - right.dy;
    if (diff.abs() < threshold) return 0;
    return diff > 0 ? 1 : -1;
  }

  // [New Added] 높이 비교 텍스트 생성
  String _getHeightComparisonText(int comparisonResult) {
    if (comparisonResult == 0) return '';
    final String label = l10n.heightLabel;

    if (comparisonResult == 1) return '$label : R > L';
    if (comparisonResult == -1) return '$label : L > R';
    return '';
  }

  // [New Added] 텍스트 그리기 헬퍼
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
        shadows: const [
          Shadow(blurRadius: 1.0, color: Colors.black, offset: Offset(1.0, 1.0)),
        ],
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

    textPainter.paint(
        canvas,
        Offset(bgRect.left + 4, bgRect.top + 2)
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    // 랜드마크는 이미 display 좌표 → size.width 기반 비례
    final dotSize = (size.width * 0.005).clamp(1.8, 4.0);
    final lineStrokeWidth = (size.width * 0.0025).clamp(0.8, 2.0);
    final textFontSize = (size.width * 0.013).clamp(6.5, 10.0);
    final textMaxWidth = (size.width * 0.28).clamp(60.0, 160.0);
    final textOffsetY = dotSize * 4.0;

    final dotPaint = Paint()..color = Colors.red..strokeCap = StrokeCap.round;
    final blueLinePaint = Paint()..color = Colors.blue..strokeCap = StrokeCap.round..strokeWidth = lineStrokeWidth;
    final yellowLinePaint = Paint()..color = Colors.yellow..strokeCap = StrokeCap.round..strokeWidth = lineStrokeWidth;
    final greenLinePaint = Paint()..color = Colors.green..strokeCap = StrokeCap.round..strokeWidth = lineStrokeWidth;

    final whiteVerticalLinePaint = Paint()
      ..color = Colors.white
      ..strokeCap = StrokeCap.round
      ..strokeWidth = (size.width * 0.0007).clamp(0.4, 1.0);

    final connectedLandmarks = <PoseLandmarkType>{};

    // 1. 수평각 연결선 (노란색)
    final horizontalConnections = [
      [PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder],
      [PoseLandmarkType.leftHip, PoseLandmarkType.rightHip],
      [PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee],
    ];

    for (final connection in horizontalConnections) {
      final p1 = _getOffset(connection[0]);
      final p2 = _getOffset(connection[1]);
      if (p1 != null && p2 != null) {
        canvas.drawLine(p1, p2, yellowLinePaint);
        connectedLandmarks.add(connection[0]);
        connectedLandmarks.add(connection[1]);
      }
    }

    // 2. 3점각 및 골격 연결선 (파란색)
    final skeletonConnections = [
      [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip],
      [PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip],
      [PoseLandmarkType.leftShoulder, PoseLandmarkType.leftElbow],
      [PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist],
      [PoseLandmarkType.rightShoulder, PoseLandmarkType.rightElbow],
      [PoseLandmarkType.rightElbow, PoseLandmarkType.rightWrist],
      [PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee],
      [PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle],
      [PoseLandmarkType.leftAnkle, PoseLandmarkType.leftFootIndex],
      [PoseLandmarkType.leftAnkle, PoseLandmarkType.leftHeel],
      [PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee],
      [PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle],
      [PoseLandmarkType.rightAnkle, PoseLandmarkType.rightFootIndex],
      [PoseLandmarkType.rightAnkle, PoseLandmarkType.rightHeel],
    ];

    for (final connection in skeletonConnections) {
      final p1 = _getOffset(connection[0]);
      final p2 = _getOffset(connection[1]);
      if (p1 != null && p2 != null) {
        canvas.drawLine(p1, p2, blueLinePaint);
        connectedLandmarks.add(connection[0]);
        connectedLandmarks.add(connection[1]);
      }
    }

    // 3. 선과 선으로 이루어진 각도 (녹색)
    final leftShoulderOffset = _getOffset(PoseLandmarkType.leftShoulder);
    final rightShoulderOffset = _getOffset(PoseLandmarkType.rightShoulder);
    final leftHipOffset = _getOffset(PoseLandmarkType.leftHip);
    final rightHipOffset = _getOffset(PoseLandmarkType.rightHip);

    final shoulderMid = (leftShoulderOffset != null && rightShoulderOffset != null)
        ? Offset((leftShoulderOffset.dx + rightShoulderOffset.dx) / 2, (leftShoulderOffset.dy + rightShoulderOffset.dy) / 2)
        : null;
    final hipMid = (leftHipOffset != null && rightHipOffset != null)
        ? Offset((leftHipOffset.dx + rightHipOffset.dx) / 2, (leftHipOffset.dy + rightHipOffset.dy) / 2)
        : null;

    if (shoulderMid != null && hipMid != null) {
      canvas.drawLine(shoulderMid, hipMid, greenLinePaint);
      connectedLandmarks.add(PoseLandmarkType.leftShoulder);
      connectedLandmarks.add(PoseLandmarkType.rightShoulder);
      connectedLandmarks.add(PoseLandmarkType.leftHip);
      connectedLandmarks.add(PoseLandmarkType.rightHip);
    }

    // 4. 수직선 그리기 (흰색)
    final verticalLineLandmarks = [
      PoseLandmarkType.leftFootIndex,
      PoseLandmarkType.rightFootIndex,
      PoseLandmarkType.leftShoulder,
      PoseLandmarkType.rightShoulder,
    ];

    for (final type in verticalLineLandmarks) {
      final offset = _getOffset(type);
      if (offset != null) {
        canvas.drawLine(
          Offset(offset.dx, 0),
          Offset(offset.dx, size.height),
          whiteVerticalLinePaint,
        );
        connectedLandmarks.add(type);
      }
    }

    // 5. [New Added] 주요 부위 높이 평가 텍스트 표시
    final evaluationPairs = [
      {'left': PoseLandmarkType.leftShoulder, 'right': PoseLandmarkType.rightShoulder},
      {'left': PoseLandmarkType.leftHip, 'right': PoseLandmarkType.rightHip},
      {'left': PoseLandmarkType.leftKnee, 'right': PoseLandmarkType.rightKnee},
    ];

    for (final pair in evaluationPairs) {
      final leftType = pair['left']!;
      final rightType = pair['right']!;
      final p1 = _getOffset(leftType);
      final p2 = _getOffset(rightType);

      if (p1 != null && p2 != null) {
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

    // 6. 연결된 점만 그리기 (빨간색)
    for (final landmarkType in connectedLandmarks) {
      final offset = _getOffset(landmarkType);
      if (offset != null) {
        canvas.drawCircle(offset, dotSize, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant GolfPosePainter oldDelegate) {
    return oldDelegate.pose != pose ||
        oldDelegate.imageSize != imageSize ||
        oldDelegate.correctedLandmarks != correctedLandmarks;
  }
}
