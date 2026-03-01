// lib/main.dart
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

// [New] 데스크톱 전용 패키지
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:window_manager/window_manager.dart';

// [New] media_kit 비디오 재생 (모든 플랫폼 통합)
import 'package:media_kit/media_kit.dart';

// Providers
import 'package:hpe/providers/latest_analysis_provider.dart';
import 'package:hpe/providers/locale_provider.dart';
import 'package:hpe/providers/golf_settings_provider.dart';
import 'package:hpe/providers/subscription_provider.dart';

// [New] 데스크톱 서버 연결 관리 Provider
import 'package:hpe/services/server_connection_service.dart';

// Screens
import 'package:hpe/screens/splash_screen.dart';
import 'package:hpe/screens/web/landing_screen.dart';
import 'package:hpe/screens/instruction_screen.dart';

// [New] 데스크톱 전용 메인 화면
import 'package:hpe/screens/desktop/desktop_main_screen.dart';

// Localization
import 'package:hpe/l10n/app_localizations.dart';

Future<void> main() async {
  // Flutter 엔진과 위젯 바인딩 초기화 (플랫폼 채널 사용 전 필수)
  WidgetsFlutterBinding.ensureInitialized();

  // [New] MediaKit 초기화 (모든 플랫폼에서 media_kit 비디오 재생을 위해 필수)
  MediaKit.ensureInitialized();

  // [New] 데스크톱 플랫폼 판별 (Web이 아닌 경우에만 Platform 접근 가능)
  final bool isDesktop = !kIsWeb &&
      (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

  if (isDesktop) {
    // =========================================================================
    // [New] 데스크톱 전용 초기화
    // =========================================================================

    // 1. SQLite FFI 초기화 (데스크톱에서 sqflite 사용을 위해 필수)
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    // 2. 데스크톱 창 매니저 초기화
    await windowManager.ensureInitialized();
    const WindowOptions windowOptions = WindowOptions(
      size: Size(1280, 800),
      minimumSize: Size(1024, 680),
      center: true,
      title: 'H.P.E. - Human Position Evaluation',
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  } else if (!kIsWeb) {
    // =========================================================================
    // 모바일 전용 초기화 (기존 코드)
    // =========================================================================

    // Android 15 Edge-to-Edge 대응 및 Deprecated API 경고 해결
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      // 상단 상태바 설정
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      // 하단 네비게이션바 설정
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.transparent,
    ));
  }

  // SharedPreferences (모든 플랫폼 공통)
  final prefs = await SharedPreferences.getInstance();
  final bool hasSeenInstruction = prefs.getBool('seen_instruction') ?? false;

  runApp(HpeApp(
    hasSeenInstruction: hasSeenInstruction,
    isDesktop: isDesktop,
  ));
}

class HpeApp extends StatelessWidget {
  final bool hasSeenInstruction;
  final bool isDesktop; // [New] 데스크톱 여부

  const HpeApp({
    super.key,
    required this.hasSeenInstruction,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // 1. 최근 분석 기록 관리
        ChangeNotifierProvider(create: (_) => LatestAnalysisProvider()),
        // 2. 다국어 설정 관리
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        // 3. 골프 분석 기준 설정
        ChangeNotifierProvider(create: (_) => GolfSettingsProvider()),
        // 4. 구독 관리 Provider
        ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
        // [New] 5. 데스크톱 서버 연결 관리 (데스크톱에서만 헬스체크 시작)
        ChangeNotifierProvider(
          create: (_) {
            final service = ServerConnectionService();
            if (isDesktop) service.startHealthCheck();
            return service;
          },
        ),
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, child) {
          return MaterialApp(
            title: 'H.P.E.',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
              fontFamily: 'NanumGothic',
            ),
            locale: localeProvider.locale,
            supportedLocales: L10n.all,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            // 텍스트 방향 LTR 고정
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.ltr,
                child: child!,
              );
            },
            // [New Modified] 플랫폼별 홈 화면 분기
            // Web: LandingScreen (마케팅 페이지)
            // Desktop: DesktopMainScreen (PC 전용 Split Screen UI)
            // Mobile (New User): InstructionScreen → MainScreen
            // Mobile (Returning User): SplashScreen → MainScreen
            home: kIsWeb
                ? const LandingScreen()
                : isDesktop
                    ? const DesktopMainScreen()
                    : (hasSeenInstruction
                        ? const SplashScreen()
                        : const InstructionScreen()),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
