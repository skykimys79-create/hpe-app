// lib/services/pose_detection/pose_types.dart
// ML Kit에 의존하지 않는 통합 포즈 감지 결과 클래스
// 데스크톱(MediaPipe 서버)과 모바일(ML Kit) 모두에서 사용 가능

import 'dart:ui';

/// 단일 랜드마크 데이터 (ML Kit의 PoseLandmark와 호환되는 구조)
class UnifiedPoseLandmark {
  /// 랜드마크 인덱스 (0~32, ML Kit/MediaPipe 공통)
  /// 0: nose, 11: leftShoulder, 12: rightShoulder, 23: leftHip, 24: rightHip 등
  final int id;

  /// 이미지 상의 X 좌표 (픽셀)
  final double x;

  /// 이미지 상의 Y 좌표 (픽셀)
  final double y;

  /// 깊이 (Z축, 카메라 기준 상대적 깊이)
  final double z;

  /// 감지 신뢰도 (0.0 ~ 1.0)
  final double visibility;

  const UnifiedPoseLandmark({
    required this.id,
    required this.x,
    required this.y,
    this.z = 0.0,
    this.visibility = 1.0,
  });

  /// JSON에서 변환
  factory UnifiedPoseLandmark.fromJson(Map<String, dynamic> json) {
    return UnifiedPoseLandmark(
      id: json['id'] as int,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      z: (json['z'] as num?)?.toDouble() ?? 0.0,
      visibility: (json['visibility'] as num?)?.toDouble() ?? 1.0,
    );
  }

  /// JSON으로 변환
  Map<String, dynamic> toJson() => {
        'id': id,
        'x': x,
        'y': y,
        'z': z,
        'visibility': visibility,
      };

  /// Offset(x, y)으로 변환 (AngleCalculator 호환용)
  Offset toOffset() => Offset(x, y);

  @override
  String toString() =>
      'UnifiedPoseLandmark(id: $id, x: ${x.toStringAsFixed(1)}, y: ${y.toStringAsFixed(1)}, v: ${visibility.toStringAsFixed(2)})';
}

/// 단일 이미지의 포즈 감지 결과
class UnifiedPoseResult {
  /// 감지된 랜드마크 (Key: 랜드마크 인덱스 0~32)
  final Map<int, UnifiedPoseLandmark> landmarks;

  /// 원본 이미지 너비 (픽셀)
  final int imageWidth;

  /// 원본 이미지 높이 (픽셀)
  final int imageHeight;

  const UnifiedPoseResult({
    required this.landmarks,
    required this.imageWidth,
    required this.imageHeight,
  });

  /// AngleCalculator.fromCorrection()에 전달할 Map<int, Offset> 생성
  /// 이 메서드가 모바일과 데스크톱의 합류점 역할을 합니다.
  Map<int, Offset> toOffsetMap() {
    return landmarks.map((id, lm) => MapEntry(id, Offset(lm.x, lm.y)));
  }

  /// JSON에서 변환 (서버 응답 파싱)
  factory UnifiedPoseResult.fromJson(Map<String, dynamic> json) {
    final landmarksList = json['landmarks'] as List?;
    final landmarks = <int, UnifiedPoseLandmark>{};

    if (landmarksList != null) {
      for (final lm in landmarksList) {
        final landmark = UnifiedPoseLandmark.fromJson(lm as Map<String, dynamic>);
        landmarks[landmark.id] = landmark;
      }
    }

    return UnifiedPoseResult(
      landmarks: landmarks,
      imageWidth: (json['imageWidth'] as num?)?.toInt() ?? 0,
      imageHeight: (json['imageHeight'] as num?)?.toInt() ?? 0,
    );
  }

  /// 랜드마크 존재 여부 확인
  bool get hasLandmarks => landmarks.isNotEmpty;

  /// 33개 전체 랜드마크가 감지되었는지 확인
  bool get isComplete => landmarks.length >= 33;

  @override
  String toString() =>
      'UnifiedPoseResult(landmarks: ${landmarks.length}, size: ${imageWidth}x$imageHeight)';
}

/// 비디오 프레임별 포즈 감지 결과
class UnifiedVideoFrameResult {
  /// 프레임 인덱스
  final int frameIndex;

  /// 프레임 타임스탬프 (밀리초)
  final int timestampMs;

  /// 해당 프레임의 포즈 결과 (감지 실패 시 null)
  final UnifiedPoseResult? poseResult;

  const UnifiedVideoFrameResult({
    required this.frameIndex,
    required this.timestampMs,
    this.poseResult,
  });

  /// JSON에서 변환
  factory UnifiedVideoFrameResult.fromJson(
    Map<String, dynamic> json, {
    int imageWidth = 0,
    int imageHeight = 0,
  }) {
    final landmarksList = json['landmarks'] as List?;
    UnifiedPoseResult? poseResult;

    if (landmarksList != null) {
      final landmarks = <int, UnifiedPoseLandmark>{};
      for (final lm in landmarksList) {
        final landmark = UnifiedPoseLandmark.fromJson(lm as Map<String, dynamic>);
        landmarks[landmark.id] = landmark;
      }
      poseResult = UnifiedPoseResult(
        landmarks: landmarks,
        imageWidth: imageWidth,
        imageHeight: imageHeight,
      );
    }

    return UnifiedVideoFrameResult(
      frameIndex: json['frameIndex'] as int,
      timestampMs: json['timestampMs'] as int,
      poseResult: poseResult,
    );
  }
}

/// 비디오 전체 분석 결과
class UnifiedVideoResult {
  /// 프레임별 결과 리스트
  final List<UnifiedVideoFrameResult> frames;

  /// 원본 비디오 FPS
  final double videoFps;

  /// 총 프레임 수
  final int totalFrames;

  /// 분석된 프레임 수
  final int analyzedFrames;

  /// 비디오 전체 길이 (밀리초)
  final int durationMs;

  /// 이미지 크기
  final int imageWidth;
  final int imageHeight;

  const UnifiedVideoResult({
    required this.frames,
    required this.videoFps,
    required this.totalFrames,
    required this.analyzedFrames,
    required this.durationMs,
    required this.imageWidth,
    required this.imageHeight,
  });

  /// JSON에서 변환 (서버 응답 파싱)
  factory UnifiedVideoResult.fromJson(Map<String, dynamic> json) {
    final imageWidth = (json['imageWidth'] as num?)?.toInt() ?? 0;
    final imageHeight = (json['imageHeight'] as num?)?.toInt() ?? 0;

    final framesList = json['frames'] as List? ?? [];
    final frames = framesList
        .map((f) => UnifiedVideoFrameResult.fromJson(
              f as Map<String, dynamic>,
              imageWidth: imageWidth,
              imageHeight: imageHeight,
            ))
        .toList();

    return UnifiedVideoResult(
      frames: frames,
      videoFps: (json['videoFps'] as num?)?.toDouble() ?? 0.0,
      totalFrames: (json['totalFrames'] as num?)?.toInt() ?? 0,
      analyzedFrames: (json['analyzedFrames'] as num?)?.toInt() ?? 0,
      durationMs: (json['durationMs'] as num?)?.toInt() ?? 0,
      imageWidth: imageWidth,
      imageHeight: imageHeight,
    );
  }

  /// 포즈가 감지된 프레임만 필터링
  List<UnifiedVideoFrameResult> get framesWithPose =>
      frames.where((f) => f.poseResult != null).toList();
}
