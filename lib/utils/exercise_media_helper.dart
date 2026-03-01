// lib/utils/exercise_media_helper.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:hpe/utils/exercise_helper.dart';

class ExerciseMediaHelper {
  /// 운동 타입(커스텀/기본)에 따라 적절한 VideoPlayerController를 생성하여 반환합니다.
  static VideoPlayerController createVideoController(Exercise exercise) {
    if (exercise.isCustom && exercise.videoPath != null) {
      // 1. 커스텀 운동 (DIY): 로컬 파일 경로 사용
      return VideoPlayerController.file(File(exercise.videoPath!));
    } else {
      // 2. 기본 제공 운동: Assets 경로 사용
      return VideoPlayerController.asset('assets/videos/${exercise.id}.mp4');
    }
  }

  /// 운동 타입에 따라 적절한 설명 텍스트(TTS용)를 반환합니다.
  static String getDescription(BuildContext context, Exercise exercise) {
    if (exercise.isCustom) {
      // 1. 커스텀 운동: 사용자가 입력한 설명 반환 (없으면 기본 문구)
      return exercise.description?.isNotEmpty == true
          ? exercise.description!
          : "사용자가 설정한 운동 설명이 없습니다.";
    } else {
      // 2. 기본 제공 운동: 다국어(l10n) 지원 설명 반환
      return ExerciseHelper.getDescription(context, exercise.id);
    }
  }
}