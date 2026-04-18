// lib/widgets/gait_pose_painter.dart
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/services/ml_kit_service.dart';

/// [New Modified] 보행 분석 원칙에 따라 관절점과 선을 그리는 페인터
class GaitPosePainter extends CustomPainter {
  final Pose? pose;
  final Size imageSize;
  final AppLocalizations l10n;
  final AnalysisViewType viewType;
  final Map<int, Offset>? correctedLandmarks;

  GaitPosePainter({
    this.pose,
    required this.imageSize,
    required this.l10n,
    required this.viewType,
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

  /// [New Added] 좌우 높이 비교 (Y좌표 비교)
  int _compareHeight(Offset? left, Offset? right) {
    if (left == null || right == null) return 0;
    const double threshold = 1.0; // 오차 범위
    final diff = left.dy - right.dy;
    if (diff.abs() < threshold) return 0;
    return diff > 0 ? 1 : -1; // Flutter 좌표계: Y가 클수록 아래쪽
  }

  /// [New Added] 높이 비교 결과 텍스트 생성
  String _getHeightComparisonText(int comparisonResult) {
    if (comparisonResult == 0) return '';
    final String label = l10n.heightLabel;
    if (comparisonResult == 1) return '$label : R > L'; // 오른쪽이 위(Y값이 작음)
    if (comparisonResult == -1) return '$label : L > R';
    return '';
  }

  /// [New Added] 캔버스에 정보 텍스트 배경과 함께 출력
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
      Paint()..color = Colors.black.withValues(alpha: 0.5),
    );
    textPainter.paint(canvas, Offset(bgRect.left + 4, bgRect.top + 2));
  }

  @override
  void paint(Canvas canvas, Size size) {
    // 랜드마크는 이미 display 좌표 → size.width 기반 비례
    final dotRadius = (size.width * 0.0045).clamp(1.8, 3.5);
    final dotStrokeWidth = (size.width * 0.006).clamp(2.0, 4.0);
    final lineStrokeWidth = (size.width * 0.0025).clamp(0.8, 2.0);
    final textFontSize = (size.width * 0.013).clamp(6.5, 10.0);
    final textMaxWidth = (size.width * 0.3).clamp(70.0, 180.0);
    final textOffsetY = dotRadius * 4.5;

    // [New Modified] 보행분석 색상 원칙: 점(빨강), 3점각도(파랑), 수평각(노랑)
    final dotPaint = Paint()
      ..color = Colors.red
      ..strokeCap = StrokeCap.round
      ..strokeWidth = dotStrokeWidth;
    final blueLinePaint = Paint()
      ..color = Colors.blue
      ..strokeCap = StrokeCap.round
      ..strokeWidth = lineStrokeWidth;
    final yellowLinePaint = Paint()
      ..color = Colors.yellow
      ..strokeCap = StrokeCap.round
      ..strokeWidth = lineStrokeWidth;

    // [New Modified] 2점 수평각 연결 리스트 (노란색 선)
    final twoPointConnections = [
      [PoseLandmarkType.leftEyeOuter, PoseLandmarkType.rightEyeOuter],
      [PoseLandmarkType.leftEar, PoseLandmarkType.rightEar],
      [PoseLandmarkType.leftMouth, PoseLandmarkType.rightMouth],
      [PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder],
      [PoseLandmarkType.leftHip, PoseLandmarkType.rightHip],
      [PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee],
      [PoseLandmarkType.leftAnkle, PoseLandmarkType.rightAnkle],
      [PoseLandmarkType.leftFootIndex, PoseLandmarkType.rightFootIndex],
    ];

    // [New Modified] 3점 각도를 구성하는 골격 연결 리스트 (파란색 선)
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

    // 1. 수평선 그리기 (노란색)
    for (final connection in twoPointConnections) {
      final p1 = _getOffset(connection[0]);
      final p2 = _getOffset(connection[1]);
      if (p1 != null && p2 != null) {
        canvas.drawLine(p1, p2, yellowLinePaint);
      }
    }

    // 2. 골격/각도선 그리기 (파란색)
    for (final connection in skeletonConnections) {
      final p1 = _getOffset(connection[0]);
      final p2 = _getOffset(connection[1]);
      if (p1 != null && p2 != null) {
        canvas.drawLine(p1, p2, blueLinePaint);
      }
    }

    // 3. 모든 랜드마크 점 그리기 (빨간색)
    if (correctedLandmarks != null) {
      for (final entry in correctedLandmarks!.entries) {
        canvas.drawCircle(entry.value, dotRadius, dotPaint);
      }
    } else if (pose != null) {
      pose!.landmarks.forEach((type, landmark) {
        if (landmark.likelihood > 0.4) {
          canvas.drawCircle(Offset(landmark.x, landmark.y), dotRadius, dotPaint);
        }
      });
    }

    // [New Modified] 정면 뷰(Front View)에서 주요 관절 높이 비교 텍스트 출력
    if (viewType == AnalysisViewType.gaitFront) {
      final evaluationPairs = [
        {'left': PoseLandmarkType.leftShoulder, 'right': PoseLandmarkType.rightShoulder},
        {'left': PoseLandmarkType.leftHip, 'right': PoseLandmarkType.rightHip},
        {'left': PoseLandmarkType.leftKnee, 'right': PoseLandmarkType.rightKnee},
        {'left': PoseLandmarkType.leftAnkle, 'right': PoseLandmarkType.rightAnkle},
      ];

      for (final pair in evaluationPairs) {
        final p1 = _getOffset(pair['left']!);
        final p2 = _getOffset(pair['right']!);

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
    }
  }

  @override
  bool shouldRepaint(covariant GaitPosePainter oldDelegate) {
    return oldDelegate.pose != pose ||
        oldDelegate.imageSize != imageSize ||
        oldDelegate.viewType != viewType ||
        oldDelegate.correctedLandmarks != correctedLandmarks;
  }
}
