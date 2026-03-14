// lib/providers/license_provider.dart
// 데스크톱 라이선스 상태 관리 Provider (ChangeNotifier)

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hpe/models/license_status.dart';
import 'package:hpe/services/license_service.dart';

class LicenseProvider with ChangeNotifier {
  // ── 상태 ──
  bool _isLicensed = false;
  bool _isTrial = false;
  bool _isLoading = true;
  String? _userEmail;
  String? _userName;
  String? _accessToken;
  String? _refreshToken;
  LicenseStatus _licenseStatus = LicenseStatus.none();
  int _trialDaysRemaining = 0;
  bool _isOfflineMode = false;

  // ── SharedPreferences 키 ──
  static const String _keyAccessToken = 'license_access_token';
  static const String _keyRefreshToken = 'license_refresh_token';
  static const String _keyLicenseCache = 'license_status_cache';
  static const String _keyLastVerified = 'license_last_verified';
  static const String _keyUserEmail = 'license_user_email';

  // ── 오프라인 허용 기간 (7일) ──
  static const int _offlineGraceDays = 7;

  // ── Getters ──
  bool get isLicensed => _isLicensed;
  bool get isTrial => _isTrial;
  bool get isLoading => _isLoading;
  bool get isOfflineMode => _isOfflineMode;
  bool get needsLogin => !_isLoading && (_accessToken == null || _accessToken!.isEmpty);
  bool get isExpired => !_isLoading && _accessToken != null && _accessToken!.isNotEmpty && !_isLicensed;
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  int get trialDaysRemaining => _trialDaysRemaining;
  LicenseStatus get licenseStatus => _licenseStatus;
  String get planDisplayName {
    switch (_licenseStatus.plan) {
      case 'trial':
        return 'Free Trial';
      case 'monthly':
        return 'Monthly';
      case 'yearly':
        return 'Yearly';
      case 'lifetime':
        return 'Lifetime';
      default:
        return 'None';
    }
  }

  LicenseProvider() {
    _init();
  }

  /// 앱 시작 시 초기화: 로컬 토큰 확인 → 서버 검증
  Future<void> _init() async {
    // 데스크톱이 아니면 무시 (모바일은 SubscriptionProvider 사용)
    if (!(Platform.isWindows || Platform.isMacOS || Platform.isLinux)) {
      _isLicensed = true;
      _isLoading = false;
      notifyListeners();
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    _accessToken = prefs.getString(_keyAccessToken);
    _refreshToken = prefs.getString(_keyRefreshToken);
    _userEmail = prefs.getString(_keyUserEmail);

    // 토큰이 없으면 → 로그인 필요
    if (_accessToken == null || _accessToken!.isEmpty) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    // 서버 검증 시도
    await _verifyWithServer(prefs);

    _isLoading = false;
    notifyListeners();
  }

  /// 서버에서 라이선스 검증 (오프라인 fallback 포함)
  Future<void> _verifyWithServer(SharedPreferences prefs) async {
    try {
      final status = await LicenseService.verifyLicense(_accessToken!);
      _applyLicenseStatus(status);
      _isOfflineMode = false;

      // 캐시 저장
      await prefs.setString(_keyLicenseCache, status.toJsonString());
      await prefs.setString(
          _keyLastVerified, DateTime.now().toIso8601String());
    } on SocketException {
      // 네트워크 오류 → 오프라인 모드 시도
      debugPrint('License: Network error, trying offline mode');
      await _tryOfflineMode(prefs);
    } catch (e) {
      debugPrint('License verify error: $e');
      // 토큰 만료 → refresh 시도
      if (_refreshToken != null && _refreshToken!.isNotEmpty) {
        final refreshResult =
            await LicenseService.refreshToken(_refreshToken!);
        if (refreshResult.success && refreshResult.accessToken != null) {
          _accessToken = refreshResult.accessToken;
          _refreshToken = refreshResult.refreshToken ?? _refreshToken;
          await prefs.setString(_keyAccessToken, _accessToken!);
          if (_refreshToken != null) {
            await prefs.setString(_keyRefreshToken, _refreshToken!);
          }
          // 갱신된 토큰으로 재검증
          try {
            final status =
                await LicenseService.verifyLicense(_accessToken!);
            _applyLicenseStatus(status);
            _isOfflineMode = false;
            await prefs.setString(
                _keyLicenseCache, status.toJsonString());
            await prefs.setString(
                _keyLastVerified, DateTime.now().toIso8601String());
          } catch (_) {
            await _tryOfflineMode(prefs);
          }
        } else {
          // Refresh 실패 → 오프라인 시도
          await _tryOfflineMode(prefs);
        }
      } else {
        await _tryOfflineMode(prefs);
      }
    }
  }

  /// 오프라인 모드: 캐시된 라이선스 정보로 허용 여부 판단
  Future<void> _tryOfflineMode(SharedPreferences prefs) async {
    final cachedJson = prefs.getString(_keyLicenseCache);
    final lastVerifiedStr = prefs.getString(_keyLastVerified);

    if (cachedJson != null && lastVerifiedStr != null) {
      final lastVerified = DateTime.tryParse(lastVerifiedStr);
      if (lastVerified != null) {
        final daysSinceVerified =
            DateTime.now().difference(lastVerified).inDays;
        if (daysSinceVerified <= _offlineGraceDays) {
          // 오프라인 허용 기간 내 → 캐시된 상태 사용
          final cachedStatus = LicenseStatus.fromJsonString(cachedJson);
          if (cachedStatus != null && cachedStatus.isValid) {
            _applyLicenseStatus(cachedStatus);
            _isOfflineMode = true;
            return;
          }
        }
      }
    }

    // 오프라인 + 캐시 없음/만료 → 로그인 필요
    _isLicensed = false;
    _isTrial = false;
    _isOfflineMode = false;
  }

  /// LicenseStatus를 내부 상태에 적용
  void _applyLicenseStatus(LicenseStatus status) {
    _licenseStatus = status;
    _isLicensed = status.isValid && !status.isExpired;
    _isTrial = status.isTrial;
    _trialDaysRemaining = status.trialDaysRemaining;
    _userName = status.userName;
    if (status.userEmail != null) {
      _userEmail = status.userEmail;
    }
  }

  /// 로그인
  Future<String?> login(String email, String password) async {
    final result = await LicenseService.login(email, password);
    if (result.success && result.accessToken != null) {
      _accessToken = result.accessToken;
      _refreshToken = result.refreshToken;
      _userEmail = email;
      _isOfflineMode = false;

      if (result.licenseStatus != null) {
        _applyLicenseStatus(result.licenseStatus!);
      }

      // 토큰 저장
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyAccessToken, _accessToken!);
      if (_refreshToken != null) {
        await prefs.setString(_keyRefreshToken, _refreshToken!);
      }
      await prefs.setString(_keyUserEmail, email);
      if (result.licenseStatus != null) {
        await prefs.setString(
            _keyLicenseCache, result.licenseStatus!.toJsonString());
        await prefs.setString(
            _keyLastVerified, DateTime.now().toIso8601String());
      }

      notifyListeners();
      return null; // 성공 (에러 없음)
    }

    return result.errorMessage ?? 'unknown_error';
  }

  /// 회원가입 (7일 무료체험 자동 시작)
  Future<String?> signup(
      String email, String password, String name) async {
    final result = await LicenseService.signup(email, password, name);
    if (result.success && result.accessToken != null) {
      _accessToken = result.accessToken;
      _refreshToken = result.refreshToken;
      _userEmail = email;
      _userName = name;
      _isOfflineMode = false;

      if (result.licenseStatus != null) {
        _applyLicenseStatus(result.licenseStatus!);
      }

      // 토큰 저장
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyAccessToken, _accessToken!);
      if (_refreshToken != null) {
        await prefs.setString(_keyRefreshToken, _refreshToken!);
      }
      await prefs.setString(_keyUserEmail, email);
      if (result.licenseStatus != null) {
        await prefs.setString(
            _keyLicenseCache, result.licenseStatus!.toJsonString());
        await prefs.setString(
            _keyLastVerified, DateTime.now().toIso8601String());
      }

      notifyListeners();
      return null; // 성공
    }

    return result.errorMessage ?? 'unknown_error';
  }

  /// 로그아웃
  Future<void> logout() async {
    _accessToken = null;
    _refreshToken = null;
    _userEmail = null;
    _userName = null;
    _isLicensed = false;
    _isTrial = false;
    _trialDaysRemaining = 0;
    _licenseStatus = LicenseStatus.none();
    _isOfflineMode = false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyAccessToken);
    await prefs.remove(_keyRefreshToken);
    await prefs.remove(_keyLicenseCache);
    await prefs.remove(_keyLastVerified);
    await prefs.remove(_keyUserEmail);

    notifyListeners();
  }

  /// 수동 라이선스 재검증
  Future<void> verifyLicense() async {
    if (_accessToken == null || _accessToken!.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await _verifyWithServer(prefs);
    notifyListeners();
  }
}
