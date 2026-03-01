// lib/utils/desktop_pose_overlay.dart
import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class DesktopPoseOverlay {
  static const List<List<int>> _connections = [
    [11, 12], [11, 13], [13, 15], [12, 14], [14, 16],
    [11, 23], [12, 24], [23, 24],
    [23, 25], [25, 27], [24, 26], [26, 28],
    [27, 29], [29, 31], [28, 30], [30, 32],
  ];

  /// Windows headless Canvas에서 GPU 텍스처 접근 문제를 피하기 위한 신뢰성 있는 이미지 디코딩.
  /// raw RGBA 픽셀로 변환 후 재생성하여 CPU-accessible 이미지를 반환함.
  static Future<ui.Image> _decodeImageReliably(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final decoded = frame.image;
    final width = decoded.width;
    final height = decoded.height;

    final rawData = await decoded.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (rawData == null) return decoded;

    final rawBytes = Uint8List.fromList(
      rawData.buffer.asUint8List(rawData.offsetInBytes, rawData.lengthInBytes),
    );

    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      rawBytes,
      width,
      height,
      ui.PixelFormat.rgba8888,
      completer.complete,
    );
    return completer.future;
  }

  static Future<Uint8List?> drawPoseOnImageBytes({
    required Uint8List imageBytes,
    required Map<int, Offset> landmarks,
    required int sourceWidth,
    required int sourceHeight,
  }) async {
    try {
      // GPU-independent 이미지 디코딩 사용
      final ui.Image image = await _decodeImageReliably(imageBytes);
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      final size = Size(image.width.toDouble(), image.height.toDouble());

      // canvas.drawImageRect 사용 (CPU-accessible 이미지로 안전하게 렌더링)
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint(),
      );

      final double scaleX = sourceWidth > 0 ? size.width / sourceWidth : 1.0;
      final double scaleY = sourceHeight > 0 ? size.height / sourceHeight : 1.0;

      final scaled = landmarks.map(
        (key, value) => MapEntry(key, Offset(value.dx * scaleX, value.dy * scaleY)),
      );

      final skeletonPaint = Paint()
        ..color = const Color(0xFF00E5FF).withValues(alpha: 0.8)
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke;

      for (final conn in _connections) {
        final p1 = scaled[conn[0]];
        final p2 = scaled[conn[1]];
        if (p1 != null && p2 != null) {
          canvas.drawLine(p1, p2, skeletonPaint);
        }
      }

      final dotPaint = Paint()..style = PaintingStyle.fill;
      const double radius = 3.0;
      scaled.forEach((index, point) {
        dotPaint.color = index.isEven ? Colors.redAccent : Colors.blueAccent;
        canvas.drawCircle(point, radius, dotPaint);
      });

      final picture = recorder.endRecording();
      final ui.Image rendered = await picture.toImage(
        size.width.toInt(),
        size.height.toInt(),
      );
      final byteData = await rendered.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      return null;
    }
  }
}
