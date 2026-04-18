// lib/services/license_service.dart
// 라이선스 서버 API 통신 서비스

import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:hpe/models/license_status.dart';

class LicenseService {
  static const String _baseUrl =
      'https://hpe-app.up.railway.app/api';

  static const Duration _timeout = Duration(seconds: 10);

  /// 로그인
  static Future<AuthResult> login(String email, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'email': email,
              'password': password,
              'platform': Platform.operatingSystem,
            }),
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        return AuthResult.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else if (response.statusCode == 401) {
        return AuthResult.error('invalid_credentials');
      } else if (response.statusCode == 403) {
        return AuthResult.error('account_disabled');
      } else {
        return AuthResult.error('server_error');
      }
    } on SocketException {
      return AuthResult.error('network_error');
    } on http.ClientException {
      return AuthResult.error('network_error');
    } catch (e) {
      debugPrint('Login error: $e');
      return AuthResult.error('unknown_error');
    }
  }

  /// 회원가입 (7일 무료체험 자동 시작)
  /// [deviceFingerprint] 를 전달하면 서버가 이미 체험이 소진된 기기는 거부 (410).
  static Future<AuthResult> signup(
      String email, String password, String name,
      {String? deviceFingerprint}) async {
    try {
      final body = <String, dynamic>{
        'email': email,
        'password': password,
        'name': name,
        'platform': Platform.operatingSystem,
      };
      if (deviceFingerprint != null && deviceFingerprint.isNotEmpty) {
        body['device_fingerprint'] = deviceFingerprint;
      }
      final response = await http
          .post(
            Uri.parse('$_baseUrl/auth/signup'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(_timeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AuthResult.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else if (response.statusCode == 409) {
        return AuthResult.error('email_already_exists');
      } else if (response.statusCode == 410) {
        return AuthResult.error('trial_already_used');
      } else {
        return AuthResult.error('server_error');
      }
    } on SocketException {
      return AuthResult.error('network_error');
    } on http.ClientException {
      return AuthResult.error('network_error');
    } catch (e) {
      debugPrint('Signup error: $e');
      return AuthResult.error('unknown_error');
    }
  }

  /// 토큰 갱신
  static Future<AuthResult> refreshToken(String refreshToken) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/auth/refresh'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'refresh_token': refreshToken}),
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        return AuthResult.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else {
        return AuthResult.error('token_expired');
      }
    } catch (e) {
      debugPrint('Token refresh error: $e');
      return AuthResult.error('network_error');
    }
  }

  /// 라이선스 검증
  static Future<LicenseStatus> verifyLicense(String accessToken) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/license/verify'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        return LicenseStatus.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else if (response.statusCode == 401) {
        // 토큰 만료
        return LicenseStatus.none();
      } else {
        return LicenseStatus.none();
      }
    } catch (e) {
      debugPrint('License verify error: $e');
      // 네트워크 오류 → null 반환 (오프라인 모드 처리를 위해)
      throw const SocketException('Network unreachable');
    }
  }

  /// 기기 단위 무료 체험 시작/조회 (로그인 불필요)
  ///
  /// 서버 동작:
  ///  - fingerprint 최초 요청 → trial_devices 에 레코드 생성 (trial_end = now + 7d)
  ///  - 기존 레코드 존재 → 저장된 trial_end 그대로 반환 (재설치 시 리셋 X)
  ///  - 이미 만료(consumed=true) → is_valid=false 로 반환 (재체험 차단)
  ///
  /// 오프라인 시 SocketException 을 던져 Provider 가 캐시를 사용하도록 함.
  static Future<LicenseStatus> startOrVerifyDeviceTrial(
      String deviceFingerprint) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/trial/start'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'device_fingerprint': deviceFingerprint,
              'platform': Platform.operatingSystem,
            }),
          )
          .timeout(_timeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LicenseStatus.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else if (response.statusCode == 410) {
        // 이미 체험 만료된 기기
        return const LicenseStatus(
          isValid: false,
          isTrial: false,
          plan: 'none',
        );
      } else {
        return LicenseStatus.none();
      }
    } on SocketException {
      // 오프라인 → Provider 가 캐시 처리
      rethrow;
    } on http.ClientException {
      throw const SocketException('Network unreachable');
    } catch (e) {
      debugPrint('Device trial error: $e');
      throw const SocketException('Network unreachable');
    }
  }

  /// 비밀번호 재설정 요청
  static Future<bool> requestPasswordReset(String email) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/auth/reset-password'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email': email}),
          )
          .timeout(_timeout);

      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Password reset error: $e');
      return false;
    }
  }
}
