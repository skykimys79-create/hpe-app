// lib/widgets/camera_guide_painter.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';

class CameraGuidePainter extends CustomPainter {
  final bool isLevel;   // 수평이 맞는지 여부 (CameraScreen에서 전달)
  final double tiltX;   // 좌우 기울기 값 (CameraScreen에서 전달)

  CameraGuidePainter({
    required this.isLevel,
    this.tiltX = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 1. 수평 상태에 따른 색상 변경
    // 수평이 맞으면 초록색(#00FF00), 아니면 흰색(또는 반투명 흰색)
    final Color guideColor = isLevel ? const Color(0xFF00FF00) : Colors.white;

    final paint = Paint()
      ..color = guideColor
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final thickPaint = Paint()
      ..color = guideColor
      ..strokeWidth = 5.0
      ..style = PaintingStyle.stroke;

    final double width = size.width;
    final double height = size.height;
    final double centerX = width / 2;
    final double centerY = height / 2;

    // --- [기존 로직] 가이드 박스 그리기 ---
    final double guideWidth = width * 0.8;
    final double guideHeight = height * 0.8;
    final double left = (width - guideWidth) / 2;
    final double top = (height - guideHeight) / 2;
    final Rect guideRect = Rect.fromLTWH(left, top, guideWidth, guideHeight);

    canvas.drawRect(guideRect, paint);

    // 모서리 강조선
    const double cornerLength = 20.0;
    // Top-left
    canvas.drawLine(Offset(left, top), Offset(left + cornerLength, top), thickPaint);
    canvas.drawLine(Offset(left, top), Offset(left, top + cornerLength), thickPaint);
    // Top-right
    canvas.drawLine(Offset(guideRect.right, top), Offset(guideRect.right - cornerLength, top), thickPaint);
    canvas.drawLine(Offset(guideRect.right, top), Offset(guideRect.right, top + cornerLength), thickPaint);
    // Bottom-left
    canvas.drawLine(Offset(left, guideRect.bottom), Offset(left + cornerLength, guideRect.bottom), thickPaint);
    canvas.drawLine(Offset(left, guideRect.bottom), Offset(left, guideRect.bottom - cornerLength), thickPaint);
    // Bottom-right
    canvas.drawLine(Offset(guideRect.right, guideRect.bottom), Offset(guideRect.right - cornerLength, guideRect.bottom), thickPaint);
    canvas.drawLine(Offset(guideRect.right, guideRect.bottom), Offset(guideRect.right, guideRect.bottom - cornerLength), thickPaint);

    // 중앙 십자선
    const double crossLength = 15.0;
    canvas.drawLine(Offset(centerX - crossLength, centerY), Offset(centerX + crossLength, centerY), paint);
    canvas.drawLine(Offset(centerX, centerY - crossLength), Offset(centerX, centerY + crossLength), paint);

    // --- [신규 추가] 기울기(Tilt) 시각화 라인 ---
    // 화면 중앙에 현재 기울기를 보여주는 선을 그립니다.
    // tiltX 값을 이용하여 선을 회전시킵니다.

    final tiltPaint = Paint()
      ..color = isLevel ? Colors.green.withValues(alpha: 0.8) : Colors.red.withValues(alpha: 0.6)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    canvas.save(); // 현재 캔버스 상태 저장
    canvas.translate(centerX, centerY); // 중심점을 화면 중앙으로 이동

    // tiltX는 라디안 단위가 아닐 수 있으므로 센서 값에 맞춰 스케일링 필요할 수 있음
    // (여기서는 tiltX가 -10 ~ 10 범위라고 가정하고 시각적 효과를 위해 사용)
    // sensors_plus의 event.x는 라디안이 아니라 중력가속도 비중이므로 적절히 변환
    // 간단히 시각화를 위해 event.x * 0.1 정도를 회전각으로 사용하거나 그대로 사용
    // (세로모드 기준: x값이 회전각에 영향)
    canvas.rotate(-tiltX * (math.pi / 180) * 10); // 민감도 조절

    // 중앙 수평선 그리기 (회전된 상태)
    final double levelLineWidth = width * 0.6;
    canvas.drawLine(
        Offset(-levelLineWidth / 2, 0),
        Offset(levelLineWidth / 2, 0),
        tiltPaint
    );

    canvas.restore(); // 캔버스 상태 복구
  }

  @override
  bool shouldRepaint(covariant CameraGuidePainter oldDelegate) {
    // 수평 여부나 기울기 값이 바뀌면 다시 그려야 함
    return oldDelegate.isLevel != isLevel || oldDelegate.tiltX != tiltX;
  }
}