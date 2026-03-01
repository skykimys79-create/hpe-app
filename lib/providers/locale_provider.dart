// lib/providers/locale_provider.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:ui' as ui; // [추가] 시스템 로케일 접근을 위해 필요

class LocaleProvider with ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  // 생성자: Provider가 생성될 때 초기 언어 설정
  LocaleProvider() {
    // [추가] 1. 초기 실행 시 시스템 언어 감지 및 설정 (동기 처리)
    // 저장된 설정이 없을 때(첫 실행) 깜빡임 없이 시스템 언어로 시작하도록 합니다.
    _initSystemLocale();

    // 2. 저장된 언어 설정 비동기 로드 (이전에 저장된 값이 있으면 덮어씌움)
    _loadLocale();
  }

  // [추가] 시스템 로케일을 확인하여 지원 언어라면 초기값으로 설정
  void _initSystemLocale() {
    try {
      // 시스템의 현재 로케일 가져오기 (예: ko_KR, en_US)
      final systemLocale = ui.PlatformDispatcher.instance.locale;

      // 지원 언어 목록(L10n.all) 중에서 시스템 언어 코드와 일치하는 언어 찾기
      // 예: 시스템이 'ko_KR'이면 'ko'를 찾아 설정함
      final matchedLocale = L10n.all.firstWhere(
            (supportedLocale) => supportedLocale.languageCode == systemLocale.languageCode,
        orElse: () => const Locale('en'), // 지원하지 않는 언어면 기본값 영어 사용
      );

      _locale = matchedLocale;
    } catch (e) {
      debugPrint('Failed to detect system locale: $e');
      _locale = const Locale('en');
    }
  }

  // 저장된 언어 불러오기
  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final String? languageCode = prefs.getString('language_code');

    // 저장된 설정이 있다면 그 값을 최우선으로 적용
    if (languageCode != null) {
      final loadedLocale = Locale(languageCode);

      // 저장된 언어가 지원하는 목록에 있는지 확인 (언어 코드 기준 비교)
      final isSupported = L10n.all.any((l) => l.languageCode == loadedLocale.languageCode);

      if (isSupported) {
        _locale = loadedLocale;
        notifyListeners(); // 앱에 변경 사항 알림
      }
    }
    // languageCode가 null(첫 실행)인 경우, 생성자에서 _initSystemLocale()로
    // 이미 시스템 언어를 설정했으므로 별도 처리가 필요 없습니다.
  }

  // 언어 변경 및 저장
  Future<void> setLocale(Locale locale) async {
    // [수정] 지원 여부 확인을 언어 코드 기준으로 유연하게 처리
    final isSupported = L10n.all.any((l) => l.languageCode == locale.languageCode);
    if (!isSupported) return;

    _locale = locale;
    notifyListeners(); // UI 즉시 업데이트

    // 변경된 언어 설정을 기기에 저장
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', locale.languageCode);
  }
}

// 지원하는 언어 목록을 관리하는 클래스
class L10n {
  static final all = [
    const Locale('ko'), // 한국어
    const Locale('en'), // 영어
    const Locale('zh'), // 중국어
    const Locale('ja'), // 일본어
    const Locale('fr'), // 프랑스어
    const Locale('it'), // 이탈리아어
    const Locale('de'), // 독일어
    const Locale('ar'), // 아랍어
    const Locale('hi'), // 힌디어 (인도)
    const Locale('es')  // 스페인어
  ];
}