// lib/services/server_connection_service.dart
// 데스크톱 환경에서 FastAPI 포즈 감지 서버의 연결 상태를 관리하는 Provider
// 주기적 헬스체크를 수행하여 UI에 서버 상태를 표시합니다.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// 서버 연결 상태를 관리하는 ChangeNotifier
///
/// 사용법:
/// ```dart
/// ChangeNotifierProvider(create: (_) => ServerConnectionService()..startHealthCheck()),
/// ```
class ServerConnectionService with ChangeNotifier {
  bool _isConnected = false;
  String _serverUrl = 'http://127.0.0.1:8001';
  Timer? _healthCheckTimer;
  bool _disposed = false;

  /// 서버 연결 상태
  bool get isConnected => _isConnected;

  /// 현재 서버 URL
  String get serverUrl => _serverUrl;

  /// 서버 URL 변경
  void setServerUrl(String url) {
    _serverUrl = url;
    _checkHealth(); // 즉시 재확인
    notifyListeners();
  }

  /// 주기적 헬스체크 시작 (10초 간격)
  Future<void> startHealthCheck() async {
    // 즉시 1회 체크
    await _checkHealth();

    // 주기적 체크 시작
    _healthCheckTimer?.cancel();
    _healthCheckTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _checkHealth(),
    );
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
      _isConnected = response.statusCode == 200;
      if (wasConnected != _isConnected && !_disposed) {
        notifyListeners();
      }
    } catch (e) {
      if (_isConnected && !_disposed) {
        _isConnected = false;
        notifyListeners();
      }
    }
  }

  /// 수동으로 연결 상태를 즉시 확인
  Future<bool> checkNow() async {
    await _checkHealth();
    return _isConnected;
  }

  @override
  void dispose() {
    _disposed = true;
    _healthCheckTimer?.cancel();
    _healthCheckTimer = null;
    super.dispose();
  }
}
