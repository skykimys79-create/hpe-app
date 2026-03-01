import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

/// ui.Image 위에 파란색으로 자세 골격을 그리는 CustomPainter 입니다.
class BluePosePainter extends CustomPainter {
  final ui.Image image;
  final Pose? pose;
  final Map<int, Offset>? correctedLandmarks;

  BluePosePainter({
    required this.image,
    this.pose,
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

  @override
  void paint(Canvas canvas, Size size) {
    // 1. 원본 이미지를 캔버스에 그립니다.
    final paint = Paint();
    final srcRect = Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
    final dstRect = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawImageRect(image, srcRect, dstRect, paint);

    // 2. 골격과 관절점을 그릴 Paint를 설정합니다.
    final bluePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..color = Colors.blue;

    final redPaint = Paint()..color = Colors.red;

    // 두 관절점을 파란 선으로 연결하는 헬퍼 함수
    void paintLine(PoseLandmarkType type1, PoseLandmarkType type2) {
      final p1 = _getOffset(type1);
      final p2 = _getOffset(type2);
      if (p1 != null && p2 != null) {
        canvas.drawLine(p1, p2, bluePaint);
      }
    }

    // 3. 신체 부위별로 선을 그립니다.
    // 몸통
    paintLine(PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder);
    paintLine(PoseLandmarkType.leftHip, PoseLandmarkType.rightHip);
    paintLine(PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip);
    paintLine(PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip);
    // 왼팔
    paintLine(PoseLandmarkType.leftShoulder, PoseLandmarkType.leftElbow);
    paintLine(PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist);
    // 오른팔
    paintLine(PoseLandmarkType.rightShoulder, PoseLandmarkType.rightElbow);
    paintLine(PoseLandmarkType.rightElbow, PoseLandmarkType.rightWrist);
    // 왼다리
    paintLine(PoseLandmarkType.leftHip, PoseLandmarkType.leftKnee);
    paintLine(PoseLandmarkType.leftKnee, PoseLandmarkType.leftAnkle);
    paintLine(PoseLandmarkType.leftAnkle, PoseLandmarkType.leftFootIndex);
    paintLine(PoseLandmarkType.leftAnkle, PoseLandmarkType.leftHeel);
    // 오른다리
    paintLine(PoseLandmarkType.rightHip, PoseLandmarkType.rightKnee);
    paintLine(PoseLandmarkType.rightKnee, PoseLandmarkType.rightAnkle);
    paintLine(PoseLandmarkType.rightAnkle, PoseLandmarkType.rightFootIndex);
    paintLine(PoseLandmarkType.rightAnkle, PoseLandmarkType.rightHeel);

    // 4. 감지된 모든 관절 위치에 빨간 점을 그립니다.
    if (correctedLandmarks != null) {
      for (final entry in correctedLandmarks!.entries) {
        canvas.drawCircle(entry.value, 6.0, redPaint);
      }
    } else if (pose != null) {
      for (final landmark in pose!.landmarks.values) {
        if (landmark.likelihood > 0.4) {
          canvas.drawCircle(Offset(landmark.x, landmark.y), 6.0, redPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant BluePosePainter oldDelegate) => true;
}
