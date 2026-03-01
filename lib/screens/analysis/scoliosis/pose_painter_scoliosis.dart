// lib/screens/analysis/scoliosis/pose_painter_scoliosis.dart
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'dart:math';

// [Modified] 분석 유형을 3가지(정면, 후면, 굽힘)로 정의
enum ScoliosisAnalysisType {
  front,   // 정면 자세 (쇄골, 가슴, 골반 높이 등)
  back,    // 후면 자세 (어깨 날개뼈, 척추 라인 등)
  bending, // 굽힘 동작 (Adams Forward Bend Test)
}

class PosePainterScoliosis extends CustomPainter {
  final List<Pose> poses;
  final Size absoluteImageSize;
  final ScoliosisAnalysisType analysisType;
  final AppLocalizations l10n;

  PosePainterScoliosis(
      this.poses,
      this.absoluteImageSize,
      this.analysisType,
      this.l10n,
      );

  // 다국어 타이틀 변환 헬퍼 함수
  String _getLocalizedTitle(String key) {
    final Map<String, String> names = {
      'SSA': l10n.shoulderLevel,      // 어깨 수평
      'HHA': l10n.hipLevel,           // 골반 수평
      'EEA(elbow)': l10n.elbowLevel,  // 팔꿈치 수평
      'WWA': l10n.wristLevel,         // 손목 수평
      'ESHA': l10n.shoulderAngle,     // 어깨 각도
      'AAA(ear)': l10n.earLevel,      // 귀 수평
      'KKA': l10n.kneeLevel,          // 무릎 수평
      'AAA(ankle)': l10n.ankleLevel,  // 발목 수평
      // [New Added] 정면 분석용 키 추가
      'EEA(eye)': l10n.eyeLevel,      // 눈 수평
      'MMA': l10n.mouthLevel,         // 입 수평
    };

    // _R, _L 접미사 처리
    final baseKey = key.replaceAll(RegExp(r'_([RL])$'), '');
    final displayName = names[baseKey] ?? key;

    if (key.endsWith('_L')) return '$displayName ${l10n.leftSide}';
    if (key.endsWith('_R')) return '$displayName ${l10n.rightSide}';

    return displayName;
  }

  // 3D 좌표를 2D Offset으로 변환하는 함수
  Offset _getOffset(PoseLandmark landmark, Size size, {double scaleX = 1.0, double scaleY = 1.0}) {
    return Offset(
      landmark.x * scaleX,
      landmark.y * scaleY,
    );
  }

  // 세 점 사이의 각도를 계산하는 함수
  double _calculateAngle(Offset p1, Offset p2, Offset p3) {
    final angle = (atan2(p3.dy - p2.dy, p3.dx - p2.dx) - atan2(p1.dy - p2.dy, p1.dx - p2.dx)) * 180 / pi;
    return angle.abs() > 180 ? 360 - angle.abs() : angle.abs();
  }

  // 두 점으로 형성된 선과 수평선 사이의 각도를 계산하는 함수
  double _calculateHorizontalAngle(Offset p1, Offset p2) {
    final angle = atan2(p2.dy - p1.dy, p2.dx - p1.dx) * 180 / pi;
    return angle.abs() > 90 ? 180 - angle.abs() : angle.abs();
  }

  // 이미지 스타일의 라벨 상자를 그리는 헬퍼 함수
  void _drawLabelInBox(Canvas canvas, {
    required String text,
    required Offset centerPosition,
    required Color boxColor,
    required TextStyle textStyle,
  }) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textDirection: TextDirection.ltr,
    )..layout();

    final padding = 12.0; // 상자 내부 여백
    final boxWidth = textPainter.width + padding * 2;
    final boxHeight = textPainter.height + padding;

    // 전달받은 centerPosition을 기준으로 상자의 topLeft 좌표 계산
    final topLeftPosition = Offset(centerPosition.dx - boxWidth / 2, centerPosition.dy - boxHeight / 2);

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(topLeftPosition.dx, topLeftPosition.dy, boxWidth, boxHeight),
      const Radius.circular(8.0), // 둥근 모서리
    );

    final boxPaint = Paint()..color = boxColor;
    canvas.drawRRect(rrect, boxPaint);

    final textPosition = topLeftPosition + Offset(padding, padding / 2);
    textPainter.paint(canvas, textPosition);
  }

  // [New Added] AnalysisPainter와 동일한 높이 비교 텍스트 생성 로직
  String _getComparisonText(double angle) {
    String label = "Height"; // 기본값
    try {
      label = l10n.heightLabel; // l10n에 정의되어 있다면 사용
    } catch (e) {
      // l10n에 없을 경우 예외 처리
    }

    // AnalysisPainter 로직:
    // angle > 1.0 (양수): 오른쪽이 높음 (R > L)
    // angle < -1.0 (음수): 왼쪽이 높음 (L > R)
    if (angle > 1.0) return '$label : R > L';
    if (angle < -1.0) return '$label : L > R';

    return '';
  }

  // [Modified] 텍스트 생성 부분 수정 (방향 표시 기능 추가)
  void _drawHorizontalLineAndLabelBox(Canvas canvas, {
    required PoseLandmark? lm1,
    required PoseLandmark? lm2,
    required Size size,
    required String labelKey,
    required Color color,
    required TextStyle textStyle,
    required double strokeWidth,
    required Offset labelCenterPosition,
    required Set<PoseLandmarkType> connectedLandmarks,
    bool showDirection = false, // [New Added] 방향 표시 여부 플래그
  }) {
    if (lm1 != null && lm2 != null) {
      final p1 = _getOffset(lm1, size);
      final p2 = _getOffset(lm2, size);
      final paint = Paint()..color = color..strokeWidth = strokeWidth;

      // 선 그리기
      canvas.drawLine(p1, p2, paint);

      // 연결된 랜드마크 집합에 추가
      connectedLandmarks.add(lm1.type);
      connectedLandmarks.add(lm2.type);

      final angle = _calculateHorizontalAngle(p1, p2);

      // 좌표 기반 부호 결정 (AnalysisPainter와 동일한 결과 보장)
      // Flutter 좌표계: Y가 작을수록 높음. Right(p2).dy < Left(p1).dy 이면 Right가 높음.
      double signedAngle = angle;
      if (p2.dy < p1.dy) {
        // Right High -> 양수
        signedAngle = angle.abs();
      } else {
        // Left High -> 음수
        signedAngle = -angle.abs();
      }

      final localizedLabel = _getLocalizedTitle(labelKey);
      String text = '$localizedLabel: ${signedAngle.abs().toStringAsFixed(1)}°';

      // [New Added] 높이 비교 텍스트 추가
      if (showDirection) {
        final comparisonText = _getComparisonText(signedAngle);
        if (comparisonText.isNotEmpty) {
          text += '\n$comparisonText'; // 줄바꿈 후 추가
        }
      }

      _drawLabelInBox(
          canvas,
          text: text,
          centerPosition: labelCenterPosition,
          boxColor: color.withOpacity(0.85),
          textStyle: textStyle
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final baseSize = min(size.width, size.height);
    final dynamicStrokeWidth = (baseSize / 120).clamp(2.5, 8.0);
    final dynamicPointSize = (baseSize / 100).clamp(3.0, 10.0);
    final dynamicFontSize = (baseSize / 28).clamp(12.0, 32.0);

    // 라벨 상자 안의 텍스트 스타일 (흰색)
    final whiteTextStyle = TextStyle(
      color: Colors.white,
      fontSize: dynamicFontSize,
      fontWeight: FontWeight.bold,
    );

    // 노란색 배경용 텍스트 스타일 (검은색)
    final blackTextStyle = TextStyle(
      color: Colors.black,
      fontSize: dynamicFontSize,
      fontWeight: FontWeight.bold,
    );

    for (final pose in poses) {
      final Map<PoseLandmarkType, PoseLandmark> landmarkMap = {
        for (var lm in pose.landmarks.values) lm.type: lm
      };

      // 선으로 연결된 랜드마크만 저장할 Set 생성
      final Set<PoseLandmarkType> connectedLandmarks = {};

      // 1. 피사체 경계(Bounding Box) 및 라벨 열 위치 계산
      double minX = size.width, maxX = 0;
      pose.landmarks.forEach((_, landmark) {
        if (landmark.likelihood > 0.5) {
          final x = _getOffset(landmark, size).dx;
          minX = min(minX, x);
          maxX = max(maxX, x);
        }
      });

      // 라벨이 위치할 좌우 여백 공간의 '중앙' X좌표
      final leftColumnX = minX / 2;
      final rightColumnX = maxX + (size.width - maxX) / 2;

      // 공통 랜드마크 정의
      final leftShoulder = landmarkMap[PoseLandmarkType.leftShoulder];
      final rightShoulder = landmarkMap[PoseLandmarkType.rightShoulder];
      final leftHip = landmarkMap[PoseLandmarkType.leftHip];
      final rightHip = landmarkMap[PoseLandmarkType.rightHip];

      // 필수 랜드마크가 없으면 리턴
      if (leftShoulder == null || rightShoulder == null || leftHip == null || rightHip == null) return;

      final pLeftShoulder = _getOffset(leftShoulder, size);
      final pRightShoulder = _getOffset(rightShoulder, size);

      // 분석 유형에 따라 시각화 로직 분기 (3가지 모드)
      switch (analysisType) {
      // =====================================================================
      // Case 1: 정면 분석 (Front)
      // =====================================================================
        case ScoliosisAnalysisType.front:
          final leftEye = landmarkMap[PoseLandmarkType.leftEye];
          final rightEye = landmarkMap[PoseLandmarkType.rightEye];
          final leftMouth = landmarkMap[PoseLandmarkType.leftMouth];
          final rightMouth = landmarkMap[PoseLandmarkType.rightMouth];
          final leftKnee = landmarkMap[PoseLandmarkType.leftKnee];
          final rightKnee = landmarkMap[PoseLandmarkType.rightKnee];
          final leftAnkle = landmarkMap[PoseLandmarkType.leftAnkle];
          final rightAnkle = landmarkMap[PoseLandmarkType.rightAnkle];

          // 1. 눈 수평 (EEA)
          if (leftEye != null && rightEye != null) {
            _drawHorizontalLineAndLabelBox(
                canvas, lm1: leftEye, lm2: rightEye, size: size,
                labelKey: 'EEA(eye)', color: Colors.green, textStyle: whiteTextStyle,
                strokeWidth: dynamicStrokeWidth,
                labelCenterPosition: Offset(leftColumnX, (leftEye.y + rightEye.y) / 2 * (size.height / absoluteImageSize.height)),
                connectedLandmarks: connectedLandmarks
            );
          }

          // 2. 입 수평 (MMA)
          if (leftMouth != null && rightMouth != null) {
            _drawHorizontalLineAndLabelBox(
                canvas, lm1: leftMouth, lm2: rightMouth, size: size,
                labelKey: 'MMA', color: Colors.orange, textStyle: whiteTextStyle,
                strokeWidth: dynamicStrokeWidth,
                labelCenterPosition: Offset(leftColumnX, (_getOffset(leftMouth, size).dy + _getOffset(rightMouth, size).dy) / 2),
                connectedLandmarks: connectedLandmarks
            );
          }

          // 3. 어깨 수평 (SSA)
          _drawHorizontalLineAndLabelBox(
              canvas, lm1: leftShoulder, lm2: rightShoulder, size: size,
              labelKey: 'SSA', color: Colors.lightBlue, textStyle: whiteTextStyle,
              strokeWidth: dynamicStrokeWidth,
              labelCenterPosition: Offset(leftColumnX, (pLeftShoulder.dy + pRightShoulder.dy) / 2),
              connectedLandmarks: connectedLandmarks
          );

          // 4. 골반 수평 (HHA)
          _drawHorizontalLineAndLabelBox(
              canvas, lm1: leftHip, lm2: rightHip, size: size,
              labelKey: 'HHA', color: Colors.purpleAccent, textStyle: whiteTextStyle,
              strokeWidth: dynamicStrokeWidth,
              labelCenterPosition: Offset(leftColumnX, (_getOffset(leftHip, size).dy + _getOffset(rightHip, size).dy) / 2),
              connectedLandmarks: connectedLandmarks
          );

          // 5. 무릎 수평 (KKA)
          if (leftKnee != null && rightKnee != null) {
            _drawHorizontalLineAndLabelBox(
                canvas, lm1: leftKnee, lm2: rightKnee, size: size,
                labelKey: 'KKA', color: Colors.pinkAccent, textStyle: whiteTextStyle,
                strokeWidth: dynamicStrokeWidth,
                labelCenterPosition: Offset(leftColumnX, (_getOffset(leftKnee, size).dy + _getOffset(rightKnee, size).dy) / 2),
                connectedLandmarks: connectedLandmarks
            );
          }

          // 6. 발목 수평 (AAA)
          if (leftAnkle != null && rightAnkle != null) {
            _drawHorizontalLineAndLabelBox(
                canvas, lm1: leftAnkle, lm2: rightAnkle, size: size,
                labelKey: 'AAA(ankle)', color: Colors.teal, textStyle: whiteTextStyle,
                strokeWidth: dynamicStrokeWidth,
                labelCenterPosition: Offset(leftColumnX, (_getOffset(leftAnkle, size).dy + _getOffset(rightAnkle, size).dy) / 2),
                connectedLandmarks: connectedLandmarks
            );
          }
          break;

      // =====================================================================
      // Case 2: 후면 분석 (Back)
      // =====================================================================
        case ScoliosisAnalysisType.back:
          final leftElbow = landmarkMap[PoseLandmarkType.leftElbow];
          final rightElbow = landmarkMap[PoseLandmarkType.rightElbow];
          final pLeftHip = _getOffset(leftHip, size);
          final pRightHip = _getOffset(rightHip, size);

          final linePaint = Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = dynamicStrokeWidth;

          // ESHA (어깨 각도) 라벨 우측 정렬 및 라인 그리기
          if (leftElbow != null && rightElbow != null) {
            final pLeftElbow = _getOffset(leftElbow, size);
            final pRightElbow = _getOffset(rightElbow, size);

            final colorR = Colors.cyan;
            final colorL = Colors.orange;

            // 우측 ESHA 라인
            linePaint.color = colorR;
            canvas.drawLine(pRightElbow, pRightShoulder, linePaint);
            canvas.drawLine(pRightShoulder, pRightHip, linePaint);
            connectedLandmarks.addAll([PoseLandmarkType.rightElbow, PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip]);

            // 좌측 ESHA 라인
            linePaint.color = colorL;
            canvas.drawLine(pLeftElbow, pLeftShoulder, linePaint);
            canvas.drawLine(pLeftShoulder, pLeftHip, linePaint);
            connectedLandmarks.addAll([PoseLandmarkType.leftElbow, PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip]);

            final eshaR = _calculateAngle(pRightElbow, pRightShoulder, pRightHip);
            final eshaL = _calculateAngle(pLeftElbow, pLeftShoulder, pLeftHip);

            final labelBoxHeight = dynamicFontSize + 12.0;
            final verticalPadding = 10.0;
            final topShoulderY = min(pRightShoulder.dy, pLeftShoulder.dy);

            final eshaR_Y = topShoulderY;
            final eshaL_Y = eshaR_Y + labelBoxHeight + verticalPadding;

            _drawLabelInBox(canvas, text: '${_getLocalizedTitle("ESHA_R")}: ${eshaR.toStringAsFixed(1)}°', centerPosition: Offset(rightColumnX, eshaR_Y), boxColor: colorR.withOpacity(0.85), textStyle: whiteTextStyle);
            _drawLabelInBox(canvas, text: '${_getLocalizedTitle("ESHA_L")}: ${eshaL.toStringAsFixed(1)}°', centerPosition: Offset(rightColumnX, eshaL_Y), boxColor: colorL.withOpacity(0.85), textStyle: whiteTextStyle);
          }

          // 수평각 라벨 좌측 정렬 (후면은 귀, 어깨, 골반, 무릎, 발목)
          final leftEar = landmarkMap[PoseLandmarkType.leftEar];
          final rightEar = landmarkMap[PoseLandmarkType.rightEar];
          final leftKnee = landmarkMap[PoseLandmarkType.leftKnee];
          final rightKnee = landmarkMap[PoseLandmarkType.rightKnee];
          final leftAnkle = landmarkMap[PoseLandmarkType.leftAnkle];
          final rightAnkle = landmarkMap[PoseLandmarkType.rightAnkle];

          if(leftEar!=null && rightEar!=null) _drawHorizontalLineAndLabelBox(canvas, lm1: leftEar, lm2: rightEar, size: size, labelKey: 'AAA(ear)', color: Colors.lightGreen, textStyle: whiteTextStyle, strokeWidth: dynamicStrokeWidth, labelCenterPosition: Offset(leftColumnX, (_getOffset(leftEar, size).dy + _getOffset(rightEar, size).dy)/2), connectedLandmarks: connectedLandmarks);
          _drawHorizontalLineAndLabelBox(canvas, lm1: leftShoulder, lm2: rightShoulder, size: size, labelKey: 'SSA', color: Colors.lightBlue, textStyle: whiteTextStyle, strokeWidth: dynamicStrokeWidth, labelCenterPosition: Offset(leftColumnX, (pLeftShoulder.dy + pRightShoulder.dy)/2), connectedLandmarks: connectedLandmarks);
          _drawHorizontalLineAndLabelBox(canvas, lm1: leftHip, lm2: rightHip, size: size, labelKey: 'HHA', color: Colors.purpleAccent, textStyle: whiteTextStyle, strokeWidth: dynamicStrokeWidth, labelCenterPosition: Offset(leftColumnX, (pLeftHip.dy + pRightHip.dy)/2), connectedLandmarks: connectedLandmarks);
          if(leftKnee!=null && rightKnee!=null) _drawHorizontalLineAndLabelBox(canvas, lm1: leftKnee, lm2: rightKnee, size: size, labelKey: 'KKA', color: Colors.pinkAccent, textStyle: whiteTextStyle, strokeWidth: dynamicStrokeWidth, labelCenterPosition: Offset(leftColumnX, (_getOffset(leftKnee, size).dy + _getOffset(rightKnee, size).dy)/2), connectedLandmarks: connectedLandmarks);
          if(leftAnkle!=null && rightAnkle!=null) _drawHorizontalLineAndLabelBox(canvas, lm1: leftAnkle, lm2: rightAnkle, size: size, labelKey: 'AAA(ankle)', color: Colors.teal, textStyle: whiteTextStyle, strokeWidth: dynamicStrokeWidth, labelCenterPosition: Offset(leftColumnX, (_getOffset(leftAnkle, size).dy + _getOffset(rightAnkle, size).dy)/2), connectedLandmarks: connectedLandmarks);
          break;

      // =====================================================================
      // Case 3: 굽힘 분석 (Bending)
      // =====================================================================
        case ScoliosisAnalysisType.bending:
        // 추가 랜드마크 가져오기
          final leftElbow = landmarkMap[PoseLandmarkType.leftElbow];
          final rightElbow = landmarkMap[PoseLandmarkType.rightElbow];
          final leftWrist = landmarkMap[PoseLandmarkType.leftWrist];
          final rightWrist = landmarkMap[PoseLandmarkType.rightWrist];

          // 1. SSA (어깨 수평) - 노란색, 검은 글씨, 방향 표시(showDirection: true)
          _drawHorizontalLineAndLabelBox(
            canvas,
            lm1: leftShoulder,
            lm2: rightShoulder,
            size: size,
            labelKey: 'SSA',
            color: Colors.yellow,
            textStyle: blackTextStyle,
            strokeWidth: dynamicStrokeWidth,
            labelCenterPosition: Offset(
                leftColumnX,
                (pLeftShoulder.dy + pRightShoulder.dy) / 2
            ),
            connectedLandmarks: connectedLandmarks,
            showDirection: true, // [New Added]
          );

          // 2. HHA (골반 수평) - 노란색, 검은 글씨, 방향 표시(showDirection: true)
          _drawHorizontalLineAndLabelBox(
            canvas,
            lm1: leftHip,
            lm2: rightHip,
            size: size,
            labelKey: 'HHA',
            color: Colors.yellow,
            textStyle: blackTextStyle,
            strokeWidth: dynamicStrokeWidth,
            labelCenterPosition: Offset(
                leftColumnX,
                (_getOffset(leftHip, size).dy + _getOffset(rightHip, size).dy) / 2
            ),
            connectedLandmarks: connectedLandmarks,
            showDirection: true, // [New Added]
          );

          // 3. EEA (팔꿈치 수평) - 청록색, 흰 글씨
          if (leftElbow != null && rightElbow != null) {
            _drawHorizontalLineAndLabelBox(
                canvas,
                lm1: leftElbow,
                lm2: rightElbow,
                size: size,
                labelKey: 'EEA(elbow)',
                color: Colors.cyan,
                textStyle: whiteTextStyle,
                strokeWidth: dynamicStrokeWidth,
                labelCenterPosition: Offset(
                    leftColumnX,
                    (_getOffset(leftElbow, size).dy + _getOffset(rightElbow, size).dy) / 2
                ),
                connectedLandmarks: connectedLandmarks,
                showDirection: true // [New Added]
            );
          }

          // 4. WWA (손목 수평) - 주황색, 흰 글씨
          if (leftWrist != null && rightWrist != null) {
            _drawHorizontalLineAndLabelBox(
                canvas,
                lm1: leftWrist,
                lm2: rightWrist,
                size: size,
                labelKey: 'WWA',
                color: Colors.orange,
                textStyle: whiteTextStyle,
                strokeWidth: dynamicStrokeWidth,
                labelCenterPosition: Offset(
                    leftColumnX,
                    (_getOffset(leftWrist, size).dy + _getOffset(rightWrist, size).dy) / 2
                ),
                connectedLandmarks: connectedLandmarks,
                showDirection: true // [New Added]
            );
          }
          break;
      }

      // 4. 연결된 랜드마크 점만 그리기 (혼자 있는 점 제외)
      final pointPaint = Paint()..color = Colors.red.withOpacity(0.95);
      for (final type in connectedLandmarks) {
        final landmark = landmarkMap[type];
        if (landmark != null && landmark.likelihood > 0.5) {
          canvas.drawCircle(_getOffset(landmark, size), dynamicPointSize, pointPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(PosePainterScoliosis oldDelegate) {
    return oldDelegate.poses != poses || oldDelegate.absoluteImageSize != absoluteImageSize || oldDelegate.analysisType != analysisType || oldDelegate.l10n != l10n;
  }
}