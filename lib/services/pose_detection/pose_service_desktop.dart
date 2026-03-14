// lib/services/pose_detection/pose_service_desktop.dart
// 데스크톱(Windows/macOS) 전용 포즈 감지 서비스
// FastAPI + MediaPipe 로컬 서버와 HTTP 통신

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'pose_types.dart';

/// 데스크톱 환경에서 FastAPI 서버를 통해 포즈 감지를 수행하는 서비스
class PoseServiceDesktop {
  final String _serverUrl;
  final http.Client _client;

  PoseServiceDesktop({
    String serverUrl = 'http://127.0.0.1:8001',
    http.Client? client,
  })  : _serverUrl = serverUrl,
        _client = client ?? http.Client();

  /// 서버 URL 변경
  String get serverUrl => _serverUrl;

  /// 단일 이미지에서 포즈 감지
  ///
  /// [imagePath] 로컬 이미지 파일 경로
  /// 반환: [UnifiedPoseResult] 또는 감지 실패 시 null
  /// 예외: 서버 연결 실패/에러 시 StateError 발생
  Future<UnifiedPoseResult?> detectPose(String imagePath) async {
    try {
      final uri = Uri.parse('$_serverUrl/detect-pose');
      final request = http.MultipartRequest('POST', uri)
        ..files.add(await http.MultipartFile.fromPath('file', imagePath));

      final streamedResponse = await request.send().timeout(
            const Duration(seconds: 30),
          );

      if (streamedResponse.statusCode == 500) {
        final body = await streamedResponse.stream.bytesToString();
        print('[PoseServiceDesktop] Server error 500: $body');
        String detail = 'AI 서버 내부 오류';
        try {
          final errJson = jsonDecode(body) as Map<String, dynamic>;
          if (errJson['error'] != null) {
            detail = errJson['error'].toString();
          }
        } catch (_) {
          detail = body.isNotEmpty ? body : detail;
        }
        throw StateError('AI 서버 오류: $detail');
      }

      if (streamedResponse.statusCode != 200) {
        print('[PoseServiceDesktop] Server returned ${streamedResponse.statusCode}');
        throw StateError('AI 서버 응답 오류 (${streamedResponse.statusCode})');
      }

      final responseBody = await streamedResponse.stream.bytesToString();
      final json = jsonDecode(responseBody) as Map<String, dynamic>;

      if (json['landmarks'] == null) {
        print('[PoseServiceDesktop] No pose detected: ${json['message'] ?? ''}');
        return null;
      }

      return UnifiedPoseResult.fromJson(json);
    } on StateError {
      rethrow;
    } on SocketException catch (e) {
      print('[PoseServiceDesktop] Server connection failed: $e');
      throw StateError('AI 서버에 연결할 수 없습니다. 서버가 실행 중인지 확인해주세요.');
    } catch (e) {
      if (e is StateError) rethrow;
      print('[PoseServiceDesktop] detectPose error: $e');
      throw StateError('분석 중 오류: $e');
    }
  }

  /// 영상에서 프레임별 포즈 감지
  ///
  /// [videoPath] 로컬 비디오 파일 경로
  /// [fps] 초당 분석할 프레임 수 (기본값: 5)
  /// 반환: [UnifiedVideoResult] 비디오 전체 분석 결과
  /// 예외: 서버 연결 실패/에러 시 StateError 발생
  Future<UnifiedVideoResult?> detectPoseVideo(
    String videoPath, {
    int fps = 5,
  }) async {
    try {
      final uri = Uri.parse('$_serverUrl/detect-pose-video?fps=$fps');
      final request = http.MultipartRequest('POST', uri)
        ..files.add(await http.MultipartFile.fromPath('file', videoPath));

      final streamedResponse = await request.send().timeout(
            const Duration(minutes: 5), // 영상 분석은 시간이 오래 걸릴 수 있음
          );

      if (streamedResponse.statusCode == 500) {
        final body = await streamedResponse.stream.bytesToString();
        print('[PoseServiceDesktop] Server error 500: $body');
        String detail = 'AI 서버 내부 오류';
        try {
          final errJson = jsonDecode(body) as Map<String, dynamic>;
          if (errJson['error'] != null) {
            detail = errJson['error'].toString();
          }
        } catch (_) {
          detail = body.isNotEmpty ? body : detail;
        }
        throw StateError('AI 서버 오류: $detail');
      }

      if (streamedResponse.statusCode != 200) {
        print('[PoseServiceDesktop] Video analysis returned ${streamedResponse.statusCode}');
        throw StateError('AI 서버 응답 오류 (${streamedResponse.statusCode})');
      }

      final responseBody = await streamedResponse.stream.bytesToString();
      final json = jsonDecode(responseBody) as Map<String, dynamic>;

      return UnifiedVideoResult.fromJson(json);
    } on StateError {
      rethrow;
    } on SocketException catch (e) {
      print('[PoseServiceDesktop] Server connection failed: $e');
      throw StateError('AI 서버에 연결할 수 없습니다. 서버가 실행 중인지 확인해주세요.');
    } catch (e) {
      if (e is StateError) rethrow;
      print('[PoseServiceDesktop] detectPoseVideo error: $e');
      throw StateError('영상 분석 중 오류: $e');
    }
  }

  /// 서버 상태 확인
  ///
  /// 반환: 서버가 정상 동작 중이면 true
  Future<bool> healthCheck() async {
    try {
      final response = await _client
          .get(Uri.parse('$_serverUrl/health'))
          .timeout(const Duration(seconds: 3));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// 서버 진단 정보 조회 (model_loaded, model_path 포함)
  Future<Map<String, dynamic>?> getDiagnostics() async {
    try {
      final response = await _client
          .get(Uri.parse('$_serverUrl/health'))
          .timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// 리소스 해제
  void dispose() {
    _client.close();
  }
}
