// lib/services/server_connection_service.dart
// 데스크톱 환경에서 FastAPI 포즈 감지 서버의 연결 상태를 관리하는 Provider
// 앱 시작 시 hpe-server.exe를 자동으로 실행하고, 종료 시 정리합니다.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// 서버 연결 상태를 관리하는 ChangeNotifier
class ServerConnectionService with ChangeNotifier {
  bool _isConnected = false;
  bool _modelLoaded = false;
  String _modelPath = '';
  String _serverUrl = 'http://127.0.0.1:8001';
  Timer? _healthCheckTimer;
  bool _disposed = false;
  Process? _serverProcess;
  bool _serverStarted = false;

  /// 서버 연결 상태
  bool get isConnected => _isConnected;

  /// 모델 로드 상태 (서버 연결됨 + 모델 파일 존재)
  bool get modelLoaded => _modelLoaded;

  /// 모델 파일 경로 (디버깅용)
  String get modelPath => _modelPath;

  /// 현재 서버 URL
  String get serverUrl => _serverUrl;

  /// 서버 URL 변경
  void setServerUrl(String url) {
    _serverUrl = url;
    _checkHealth();
    notifyListeners();
  }

  /// 주기적 헬스체크 시작 (10초 간격) + 서버 자동 시작
  Future<void> startHealthCheck() async {
    // 서버 자동 시작 시도
    await _autoStartServer();

    // 즉시 1회 체크
    await _checkHealth();

    // 주기적 체크 시작
    _healthCheckTimer?.cancel();
    _healthCheckTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _checkHealth(),
    );
  }

  /// hpe-server.exe를 자동으로 찾아서 실행
  Future<void> _autoStartServer() async {
    if (_serverStarted) return;

    final serverExe = _findServerExe();
    if (serverExe == null) {
      debugPrint('[ServerConnection] hpe-server.exe not found');
      return;
    }

    debugPrint('[ServerConnection] Starting server: ${serverExe.path}');

    try {
      _serverProcess = await Process.start(
        serverExe.path,
        ['--port', '8001'],
        workingDirectory: serverExe.parent.path,
        mode: ProcessStartMode.detached,
      );
      _serverStarted = true;
      debugPrint('[ServerConnection] Server started (PID: ${_serverProcess!.pid})');

      // 서버가 준비될 때까지 최대 15초 대기
      for (int i = 0; i < 30; i++) {
        await Future.delayed(const Duration(milliseconds: 500));
        try {
          final response = await http
              .get(Uri.parse('$_serverUrl/health'))
              .timeout(const Duration(seconds: 2));
          if (response.statusCode == 200) {
            debugPrint('[ServerConnection] Server ready after ${(i + 1) * 500}ms');
            return;
          }
        } catch (_) {
          // 아직 준비 안 됨
        }
      }
      debugPrint('[ServerConnection] Server start timeout (15s)');
    } catch (e) {
      debugPrint('[ServerConnection] Failed to start server: $e');
    }
  }

  /// hpe-server.exe 경로 탐색
  File? _findServerExe() {
    if (kIsWeb) return null;

    // 현재 실행 파일 기준으로 탐색
    final exeDir = File(Platform.resolvedExecutable).parent;

    // 1. exe와 같은 폴더의 hpe-server/ 하위
    final path1 = File('${exeDir.path}/hpe-server/hpe-server.exe');
    if (path1.existsSync()) return path1;

    // 2. exe와 같은 폴더에 직접
    final path2 = File('${exeDir.path}/hpe-server.exe');
    if (path2.existsSync()) return path2;

    // 3. 상위 폴더의 server/dist/hpe-server/ (개발 환경)
    final path3 = File('${exeDir.parent.parent.parent.parent.path}/server/dist/hpe-server/hpe-server.exe');
    if (path3.existsSync()) return path3;

    return null;
  }

  /// 헬스체크 중지
  void stopHealthCheck() {
    _healthCheckTimer?.cancel();
    _healthCheckTimer = null;
  }

  /// 서버 상태 확인
  Future<void> _checkHealth() async {
    if (_disposed) return;

    try {
      final response = await http
          .get(Uri.parse('$_serverUrl/health'))
          .timeout(const Duration(seconds: 3));
      final wasConnected = _isConnected;
      final wasModelLoaded = _modelLoaded;
      _isConnected = response.statusCode == 200;

      // health 응답에서 model_loaded, model_path 파싱
      if (_isConnected) {
        try {
          final body = jsonDecode(response.body) as Map<String, dynamic>;
          _modelLoaded = body['model_loaded'] == true;
          _modelPath = (body['model_path'] ?? '').toString();
        } catch (_) {
          _modelLoaded = false;
          _modelPath = '';
        }
      } else {
        _modelLoaded = false;
        _modelPath = '';
      }

      if ((wasConnected != _isConnected || wasModelLoaded != _modelLoaded) && !_disposed) {
        notifyListeners();
      }
    } catch (e) {
      final changed = _isConnected || _modelLoaded;
      _isConnected = false;
      _modelLoaded = false;
      _modelPath = '';
      if (changed && !_disposed) {
        notifyListeners();
      }
    }
  }

  /// 수동으로 연결 상태를 즉시 확인
  Future<bool> checkNow() async {
    await _checkHealth();
    return _isConnected;
  }

  /// 서버 프로세스 종료
  void _stopServer() {
    if (_serverProcess != null) {
      debugPrint('[ServerConnection] Stopping server (PID: ${_serverProcess!.pid})');
      try {
        Process.killPid(_serverProcess!.pid, ProcessSignal.sigterm);
      } catch (e) {
        debugPrint('[ServerConnection] Kill failed, trying taskkill: $e');
        try {
          // Windows에서 detached 프로세스 종료
          Process.runSync('taskkill', ['/F', '/PID', '${_serverProcess!.pid}']);
        } catch (_) {}
      }
      _serverProcess = null;
      _serverStarted = false;
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _healthCheckTimer?.cancel();
    _healthCheckTimer = null;
    _stopServer();
    super.dispose();
  }
}
