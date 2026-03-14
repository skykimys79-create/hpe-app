// lib/screens/desktop/desktop_login_screen.dart
// 데스크톱 로그인/회원가입 화면

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/providers/license_provider.dart';
import 'package:hpe/providers/locale_provider.dart';

class DesktopLoginScreen extends StatefulWidget {
  const DesktopLoginScreen({super.key});

  @override
  State<DesktopLoginScreen> createState() => _DesktopLoginScreenState();
}

class _DesktopLoginScreenState extends State<DesktopLoginScreen> {
  bool _isLoginMode = true; // true=로그인, false=회원가입
  bool _isLoading = false;
  String? _errorMessage;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  /// 에러 코드 → 다국어 메시지 변환
  String _getErrorMessage(String errorCode, AppLocalizations l10n) {
    switch (errorCode) {
      case 'invalid_credentials':
        return l10n.licenseInvalidCredentials;
      case 'email_already_exists':
        return l10n.licenseEmailExists;
      case 'network_error':
        return l10n.licenseNetworkError;
      case 'account_disabled':
        return l10n.licenseAccountDisabled;
      case 'server_error':
        return l10n.licenseServerError;
      default:
        return l10n.licenseUnknownError;
    }
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final licenseProvider =
        Provider.of<LicenseProvider>(context, listen: false);
    final error = await licenseProvider.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      if (error != null) {
        final l10n = AppLocalizations.of(context)!;
        _errorMessage = _getErrorMessage(error, l10n);
      }
    });
  }

  Future<void> _handleSignup() async {
    if (!_formKey.currentState!.validate()) return;

    if (_passwordController.text != _confirmPasswordController.text) {
      setState(() {
        final l10n = AppLocalizations.of(context)!;
        _errorMessage = l10n.licensePasswordMismatch;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final licenseProvider =
        Provider.of<LicenseProvider>(context, listen: false);
    final error = await licenseProvider.signup(
      _emailController.text.trim(),
      _passwordController.text,
      _nameController.text.trim(),
    );

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      if (error != null) {
        final l10n = AppLocalizations.of(context)!;
        _errorMessage = _getErrorMessage(error, l10n);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ── 다국어 선택 (우상단) ──
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 32, top: 16),
                  child: _buildLanguageDropdown(context),
                ),
              ),

              // ── 로그인 카드 ──
              Container(
                width: 440,
                margin: const EdgeInsets.symmetric(vertical: 32),
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 로고
                      Image.asset(
                        'assets/images/logo.png',
                        width: 72,
                        height: 72,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'H.P.E.',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Human Position Evaluation',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // ── 로그인/회원가입 탭 ──
                      _buildModeToggle(l10n),
                      const SizedBox(height: 24),

                      // ── 이름 (회원가입만) ──
                      if (!_isLoginMode) ...[
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: l10n.licenseName,
                            prefixIcon: const Icon(Icons.person_outline),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (value) {
                            if (!_isLoginMode &&
                                (value == null || value.trim().isEmpty)) {
                              return l10n.licenseNameRequired;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                      ],

                      // ── 이메일 ──
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: l10n.licenseEmail,
                          prefixIcon: const Icon(Icons.email_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return l10n.licenseEmailRequired;
                          }
                          if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
                              .hasMatch(value.trim())) {
                            return l10n.licenseEmailInvalid;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // ── 비밀번호 ──
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: l10n.licensePassword,
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(_obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.licensePasswordRequired;
                          }
                          if (value.length < 6) {
                            return l10n.licensePasswordTooShort;
                          }
                          return null;
                        },
                      ),

                      // ── 비밀번호 확인 (회원가입만) ──
                      if (!_isLoginMode) ...[
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: _obscureConfirmPassword,
                          decoration: InputDecoration(
                            labelText: l10n.licenseConfirmPassword,
                            prefixIcon:
                                const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(_obscureConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                              onPressed: () => setState(() =>
                                  _obscureConfirmPassword =
                                      !_obscureConfirmPassword),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (value) {
                            if (!_isLoginMode &&
                                (value == null || value.isEmpty)) {
                              return l10n.licensePasswordRequired;
                            }
                            return null;
                          },
                        ),
                      ],

                      const SizedBox(height: 24),

                      // ── 에러 메시지 ──
                      if (_errorMessage != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.red[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red[200]!),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.error_outline,
                                  size: 18, color: Colors.red[700]),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.red[700],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                      // ── 로그인/회원가입 버튼 ──
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _isLoading
                              ? null
                              : (_isLoginMode
                                  ? _handleLogin
                                  : _handleSignup),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  _isLoginMode
                                      ? l10n.licenseLoginButton
                                      : l10n.licenseSignupButton,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ── 모드 전환 링크 ──
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isLoginMode
                                ? l10n.licenseNoAccount
                                : l10n.licenseHasAccount,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                          TextButton(
                            onPressed: _isLoading
                                ? null
                                : () {
                                    setState(() {
                                      _isLoginMode = !_isLoginMode;
                                      _errorMessage = null;
                                    });
                                  },
                            child: Text(
                              _isLoginMode
                                  ? l10n.licenseSignupButton
                                  : l10n.licenseLoginButton,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // ── 비밀번호 재설정 (로그인 모드만) ──
                      if (_isLoginMode)
                        TextButton(
                          onPressed: _isLoading ? null : _showResetDialog,
                          child: Text(
                            l10n.licenseForgotPassword,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // ── 하단 안내 텍스트 ──
              Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: Text(
                  'v1.0.0',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 로그인/회원가입 탭 토글
  Widget _buildModeToggle(AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () =>
                  setState(() {
                    _isLoginMode = true;
                    _errorMessage = null;
                  }),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: _isLoginMode ? Colors.deepPurple : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    l10n.licenseLoginButton,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _isLoginMode ? Colors.white : Colors.grey[600],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () =>
                  setState(() {
                    _isLoginMode = false;
                    _errorMessage = null;
                  }),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color:
                      !_isLoginMode ? Colors.deepPurple : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    l10n.licenseSignupButton,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: !_isLoginMode ? Colors.white : Colors.grey[600],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 비밀번호 재설정 다이얼로그
  void _showResetDialog() {
    final l10n = AppLocalizations.of(context)!;
    final resetEmailController =
        TextEditingController(text: _emailController.text);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.licenseForgotPassword),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.licenseResetDescription),
            const SizedBox(height: 16),
            TextField(
              controller: resetEmailController,
              decoration: InputDecoration(
                labelText: l10n.licenseEmail,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              // TODO: LicenseService.requestPasswordReset 호출
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.licenseResetSent)),
              );
            },
            child: Text(l10n.licenseResetButton),
          ),
        ],
      ),
    );
  }

  /// 다국어 선택 드롭다운
  Widget _buildLanguageDropdown(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();
    final currentLocale = localeProvider.locale;

    String getFlagEmoji(Locale locale) {
      switch (locale.languageCode) {
        case 'ko': return '\ud83c\uddf0\ud83c\uddf7';
        case 'zh': return '\ud83c\udde8\ud83c\uddf3';
        case 'ja': return '\ud83c\uddef\ud83c\uddf5';
        case 'fr': return '\ud83c\uddeb\ud83c\uddf7';
        case 'it': return '\ud83c\uddee\ud83c\uddf9';
        case 'ar': return '\ud83c\uddf8\ud83c\udde6';
        case 'hi': return '\ud83c\uddee\ud83c\uddf3';
        case 'de': return '\ud83c\udde9\ud83c\uddea';
        case 'es': return '\ud83c\uddea\ud83c\uddf8';
        default: return '\ud83c\uddfa\ud83c\uddf8';
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Locale>(
          value: L10n.all.firstWhere(
            (l) => l.languageCode == currentLocale.languageCode,
            orElse: () => const Locale('en'),
          ),
          isDense: true,
          icon: const Icon(Icons.arrow_drop_down, size: 20),
          style: const TextStyle(fontSize: 12, color: Colors.black87),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(8),
          items: L10n.all.map((locale) {
            return DropdownMenuItem<Locale>(
              value: locale,
              child: Text(
                getFlagEmoji(locale),
                style: const TextStyle(fontSize: 18),
              ),
            );
          }).toList(),
          onChanged: (Locale? newLocale) {
            if (newLocale != null) {
              localeProvider.setLocale(newLocale);
            }
          },
        ),
      ),
    );
  }
}
