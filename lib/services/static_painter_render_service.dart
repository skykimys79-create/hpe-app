import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/widgets/analysis_painter.dart';
import 'package:hpe/widgets/custom_analysis_painter.dart';

class StaticPainterRenderService {
  Future<ui.Image> renderAnalyzedImage({
    File? imageFile,
    ui.Image? baseUiImage,
    ui.Image? maskUiImage,
    bool applyMask = false,
    required PoseAnalysisResult analysisResult,
    required AnalysisViewType viewType,
    required AppLocalizations l10n,
    Map<int, Offset>? correctedLandmarks,
    ui.Image? logoImage,
    bool showLabels = true,
  }) async {
    if (imageFile == null && baseUiImage == null) {
      throw ArgumentError('Either imageFile or baseUiImage must be provided.');
    }

    final sourceImage = baseUiImage ?? await _decodeImageFromFile(imageFile!);
    final imageSize = Size(
      sourceImage.width.toDouble(),
      sourceImage.height.toDouble(),
    );

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);

    if (applyMask && maskUiImage != null) {
      _drawMaskedBaseImage(
        canvas: canvas,
        imageSize: imageSize,
        sourceImage: sourceImage,
        maskImage: maskUiImage,
      );
    } else {
      _drawBaseImage(
        canvas: canvas,
        imageSize: imageSize,
        image: sourceImage,
      );
    }

    final painter = _buildPainter(
      analysisResult: analysisResult,
      viewType: viewType,
      l10n: l10n,
      imageSize: imageSize,
      correctedLandmarks: correctedLandmarks,
      logoImage: logoImage,
      showLabels: showLabels,
    );
    painter.paint(canvas, imageSize);

    final picture = recorder.endRecording();
    return picture.toImage(
      imageSize.width.toInt(),
      imageSize.height.toInt(),
    );
  }

  CustomPainter _buildPainter({
    required PoseAnalysisResult analysisResult,
    required AnalysisViewType viewType,
    required AppLocalizations l10n,
    required Size imageSize,
    Map<int, Offset>? correctedLandmarks,
    ui.Image? logoImage,
    required bool showLabels,
  }) {
    final shouldUseCustomPainter = correctedLandmarks != null &&
        (viewType == AnalysisViewType.postureSide ||
            viewType == AnalysisViewType.headneckSide);

    if (shouldUseCustomPainter) {
      return CustomAnalysisPainter(
        pose: analysisResult.pose,
        correctedLandmarks: correctedLandmarks,
        angles: analysisResult.angles,
        viewType: viewType,
        imageSize: imageSize,
        l10n: l10n,
        showLabels: showLabels,
        logoImage: logoImage,
      );
    }

    return AnalysisPainter(
      pose: analysisResult.pose,
      angles: analysisResult.angles,
      viewType: viewType,
      imageSize: imageSize,
      l10n: l10n,
      correctedLandmarks: correctedLandmarks,
      showLabels: showLabels,
      logoImage: logoImage,
    );
  }

  void _drawBaseImage({
    required Canvas canvas,
    required Size imageSize,
    required ui.Image image,
  }) {
    final src = Rect.fromLTWH(
      0,
      0,
      image.width.toDouble(),
      image.height.toDouble(),
    );
    final dst = Rect.fromLTWH(0, 0, imageSize.width, imageSize.height);
    canvas.drawImageRect(image, src, dst, Paint());
  }

  void _drawMaskedBaseImage({
    required Canvas canvas,
    required Size imageSize,
    required ui.Image sourceImage,
    required ui.Image maskImage,
  }) {
    final dst = Rect.fromLTWH(0, 0, imageSize.width, imageSize.height);
    final bgPaint = Paint()..color = Colors.white;
    canvas.drawRect(dst, bgPaint);

    final gridPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1.0;
    final gridSpacing = imageSize.width / 20;
    for (double x = 0; x < imageSize.width; x += gridSpacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, imageSize.height), gridPaint);
    }
    for (double y = 0; y < imageSize.height; y += gridSpacing) {
      canvas.drawLine(Offset(0, y), Offset(imageSize.width, y), gridPaint);
    }

    canvas.saveLayer(dst, Paint());

    final imageSrc = Rect.fromLTWH(
      0,
      0,
      sourceImage.width.toDouble(),
      sourceImage.height.toDouble(),
    );
    canvas.drawImageRect(sourceImage, imageSrc, dst, Paint());

    final maskSrc = Rect.fromLTWH(
      0,
      0,
      maskImage.width.toDouble(),
      maskImage.height.toDouble(),
    );
    canvas.drawImageRect(
        maskImage, maskSrc, dst, Paint()..blendMode = BlendMode.dstIn);
    canvas.restore();
  }

  Future<ui.Image> _decodeImageFromFile(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final completer = Completer<ui.Image>();
    ui.decodeImageFromList(bytes, (image) {
      completer.complete(image);
    });
    return completer.future;
  }
}
