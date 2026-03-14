// lib/models/license_status.dart
// 라이선스 상태 및 인증 결과 모델

import 'dart:convert';

/// 라이선스 상태 정보
class LicenseStatus {
  final bool isValid;
  final bool isTrial;
  final DateTime? expiresAt;
  final int trialDaysRemaining;
  final String plan; // 'none', 'trial', 'monthly', 'yearly', 'lifetime'
  final String? userName;
  final String? userEmail;

  const LicenseStatus({
    required this.isValid,
    this.isTrial = false,
    this.expiresAt,
    this.trialDaysRemaining = 0,
    this.plan = 'none',
    this.userName,
    this.userEmail,
  });

  /// 만료 여부
  bool get isExpired {
    if (plan == 'lifetime') return false;
    if (expiresAt == null) return true;
    return DateTime.now().isAfter(expiresAt!);
  }

  factory LicenseStatus.none() => const LicenseStatus(
        isValid: false,
        plan: 'none',
      );

  factory LicenseStatus.fromJson(Map<String, dynamic> json) {
    return LicenseStatus(
      isValid: json['is_valid'] as bool? ?? false,
      isTrial: json['is_trial'] as bool? ?? false,
      expiresAt: json['expires_at'] != null
          ? DateTime.tryParse(json['expires_at'] as String)
          : null,
      trialDaysRemaining: json['trial_days_remaining'] as int? ?? 0,
      plan: json['plan'] as String? ?? 'none',
      userName: json['user_name'] as String?,
      userEmail: json['user_email'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'is_valid': isValid,
        'is_trial': isTrial,
        'expires_at': expiresAt?.toIso8601String(),
        'trial_days_remaining': trialDaysRemaining,
        'plan': plan,
        'user_name': userName,
        'user_email': userEmail,
      };

  /// SharedPreferences 저장용
  String toJsonString() => jsonEncode(toJson());

  /// SharedPreferences 복원용
  static LicenseStatus? fromJsonString(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) return null;
    try {
      return LicenseStatus.fromJson(
          jsonDecode(jsonString) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  @override
  String toString() =>
      'LicenseStatus(valid=$isValid, trial=$isTrial, plan=$plan, expires=$expiresAt)';
}

/// 인증(로그인/회원가입) API 응답
class AuthResult {
  final bool success;
  final String? accessToken;
  final String? refreshToken;
  final String? errorMessage;
  final LicenseStatus? licenseStatus;

  const AuthResult({
    required this.success,
    this.accessToken,
    this.refreshToken,
    this.errorMessage,
    this.licenseStatus,
  });

  factory AuthResult.error(String message) => AuthResult(
        success: false,
        errorMessage: message,
      );

  factory AuthResult.fromJson(Map<String, dynamic> json) {
    return AuthResult(
      success: json['success'] as bool? ?? false,
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
      errorMessage: json['error_message'] as String?,
      licenseStatus: json['license_status'] != null
          ? LicenseStatus.fromJson(
              json['license_status'] as Map<String, dynamic>)
          : null,
    );
  }
}
