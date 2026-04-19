// lib/providers/license_provider.dart
// 데스크톱 라이선스 상태 관리 Provider (ChangeNotifier)

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hpe/models/license_status.dart';
import 'package:hpe/services/device_id_service.dart';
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
  bool _isDeviceTrial = false; // 로그인 없는 "기기 단위" 체험 모드
  String? _deviceFingerprint;

  // ── SharedPreferences 키 ──
  static const String _keyAccessToken = 'license_access_token';
  static const String _keyRefreshToken = 'license_refresh_token';
  static const String _keyLicenseCache = 'license_status_cache';
  static const String _keyLastVerified = 'license_last_verified';
  static const String _keyUserEmail = 'license_user_email';
  // 기기 단위 체험 캐시 (앱 삭제 시 사라지지만 서버가 source of truth)
  static const String _keyDeviceTrialCache = 'license_device_trial_cache';
  static const String _keyDeviceTrialVerified = 'license_device_trial_verified';

  // ── 오프라인 허용 기간 (7일) ──
  static const int _offlineGraceDays = 7;

  // ── Getters ──
  bool get isLicensed => _isLicensed;
  bool get isTrial => _isTrial;
  bool get isLoading => _isLoading;
  bool get isOfflineMode => _isOfflineMode;
  bool get isDeviceTrial => _isDeviceTrial;
  String? get deviceFingerprint => _deviceFingerprint;

  /// 로그인 화면으로 가야 하는 조건:
  ///  - 로딩 완료 & 토큰 없음 & (기기 체험도 유효하지 않음)
  ///  - 기기 체험이 만료된 경우에는 needsLogin=false, isExpired=true 로 결제 화면으로 유도
  bool get needsLogin =>
      !_isLoading &&
      (_accessToken == null || _accessToken!.isEmpty) &&
      !_isDeviceTrial &&
      !isExpired;

  /// 결제 화면(만료)으로 가야 하는 조건:
  ///  - 로그인 토큰이 있는데 라이선스 무효 (기존 로직)
  ///  - 또는 기기 단위 체험이 만료(서버 판정) 된 경우
  bool get isExpired {
    if (_isLoading) return false;
    // 로그인 상태
    if (_accessToken != null && _accessToken!.isNotEmpty && !_isLicensed) {
      return true;
    }
    // 기기 단위 체험 만료 (서버가 invalid 로 돌려준 경우)
    if (_isDeviceTrialExpired) return true;
    return false;
  }

  bool _isDeviceTrialExpired = false;
  bool _isClockSkewDetected = false; // 시계 조작 의심 플래그

  bool get isClockSkewDetected => _isClockSkewDetected;
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  int get trialDaysRemaining => _trialDaysRemaining;
  LicenseStatus get licenseStatus => _licenseStatus;

  /// 유료 구독 사용자 (monthly / yearly / lifetime).
  /// Trial 사용자는 false — AI 임상 해석 등 유료 기능 비활성화.
  bool get isPro => _isLicensed && !_isTrial;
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

    // 토큰이 있으면 → 기존 유료/회원 라이선스 검증 경로
    if (_accessToken != null && _accessToken!.isNotEmpty) {
      await _verifyWithServer(prefs);
      _isLoading = false;
      notifyListeners();
      return;
    }

    // 옵션 B: 토큰 없음 → 자동 체험 시작하지 않음.
    // 로그인/회원가입을 먼저 거쳐야 체험이 시작됨 (needsLogin=true).
    // 디바이스 지문은 미리 준비해 두어 회원가입 시 서버에 전달.
    _deviceFingerprint = await DeviceIdService.getFingerprint();
    _isDeviceTrial = false;
    _isDeviceTrialExpired = false;

    _isLoading = false;
    notifyListeners();
  }

  /// 기기 지문 기반 무료 체험 시작/조회.
  ///
  /// - 최초: 서버가 trial_end = now+7d 생성 후 반환 → isTrial=true
  /// - 재설치/재실행: 서버가 기존 trial_end 그대로 반환 (리셋 X)
  /// - 만료: 서버가 isValid=false 반환 → isExpired=true 로 결제 화면
  /// - 오프라인: 마지막 온라인 응답 캐시를 사용 (trial_end 까지는 허용)
  Future<void> _startOrVerifyDeviceTrial(SharedPreferences prefs) async {
    _deviceFingerprint = await DeviceIdService.getFingerprint();
    if (_deviceFingerprint == null) {
      // Windows 가 아닌 데스크톱(mac/linux) - 일단 로그인 요구
      return;
    }

    try {
      final status =
          await LicenseService.startOrVerifyDeviceTrial(_deviceFingerprint!);
      _applyDeviceTrialStatus(status);
      _isOfflineMode = false;

      // 캐시 저장 (오프라인 fallback 용)
      await prefs.setString(_keyDeviceTrialCache, status.toJsonString());
      await prefs.setString(
          _keyDeviceTrialVerified, DateTime.now().toIso8601String());
    } on SocketException {
      debugPrint('DeviceTrial: offline, trying cache');
      _tryDeviceTrialOffline(prefs);
    } catch (e) {
      debugPrint('DeviceTrial error: $e');
      _tryDeviceTrialOffline(prefs);
    }
  }

  /// 오프라인: 마지막으로 성공한 기기 체험 캐시 사용
  /// - trial_end 가 아직 도래하지 않았으면 허용
  /// - 오프라인 grace 7일 도 함께 검사
  void _tryDeviceTrialOffline(SharedPreferences prefs) {
    final cachedJson = prefs.getString(_keyDeviceTrialCache);
    final verifiedStr = prefs.getString(_keyDeviceTrialVerified);
    if (cachedJson == null || verifiedStr == null) {
      _isDeviceTrial = false;
      _isDeviceTrialExpired = false;
      return;
    }
    final cached = LicenseStatus.fromJsonString(cachedJson);
    final verified = DateTime.tryParse(verifiedStr);
    if (cached == null || verified == null) return;

    final offlineDays = DateTime.now().difference(verified).inDays;
    if (offlineDays > _offlineGraceDays) {
      // 오프라인이 너무 길면 → 보수적으로 차단
      _isDeviceTrial = false;
      _isDeviceTrialExpired = true;
      return;
    }
    _applyDeviceTrialStatus(cached);
    _isOfflineMode = true;
  }

  /// 서버/캐시에서 받은 상태를 기기 체험 모드로 적용
  void _applyDeviceTrialStatus(LicenseStatus status) {
    _licenseStatus = status;

    // 시계 조작 감지: 서버가 userName='CLOCK_SKEW' 로 신호를 보냄
    if (status.userName == 'CLOCK_SKEW') {
      _isClockSkewDetected = true;
      _isLicensed = false;
      _isTrial = false;
      _isDeviceTrial = false;
      _isDeviceTrialExpired = false; // 만료가 아닌 경고 상태
      _trialDaysRemaining = 0;
      return;
    }
    _isClockSkewDetected = false;

    final trialEnded = !status.isValid || status.isExpired;
    if (trialEnded) {
      _isLicensed = false;
      _isTrial = false;
      _isDeviceTrial = false;
      _isDeviceTrialExpired = true;
      _trialDaysRemaining = 0;
    } else {
      _isLicensed = true; // 기능 허용
      _isTrial = true;
      _isDeviceTrial = true;
      _isDeviceTrialExpired = false;
      _trialDaysRemaining = status.trialDaysRemaining;
    }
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
  /// 디바이스 지문을 함께 전송하여 이미 체험이 만료된 기기에서는 재체험 불가
  Future<String?> signup(
      String email, String password, String name) async {
    _deviceFingerprint ??= await DeviceIdService.getFingerprint();
    final result = await LicenseService.signup(
      email,
      password,
      name,
      deviceFingerprint: _deviceFingerprint,
    );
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
    // device trial 캐시는 남겨둠: 서버가 기기 지문 기반으로 상태를 관리.

    // 옵션 B: 로그아웃 후에는 자동 체험을 다시 시작하지 않음.
    // 사용자는 재로그인하거나 새 계정을 만들어야 함.
    _isDeviceTrial = false;
    _isDeviceTrialExpired = false;

    notifyListeners();
  }

  /// 수동 라이선스 재검증
  /// - 로그인 상태: 기존 서버 검증
  /// - 비로그인 상태: 기기 단위 체험 상태 재조회 (결제 완료 확인 등)
  Future<void> verifyLicense() async {
    final prefs = await SharedPreferences.getInstance();
    if (_accessToken != null && _accessToken!.isNotEmpty) {
      await _verifyWithServer(prefs);
    }
    // 옵션 B: 비로그인 상태에서는 아무것도 하지 않음 (로그인 화면으로 가야 함)
    notifyListeners();
  }
}
