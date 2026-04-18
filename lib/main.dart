// lib/main.dart
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

// [New] 데스크톱 전용 패키지
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:window_manager/window_manager.dart';

// [New] FFmpeg 자동 설치
import 'package:hpe/services/desktop_video_analysis_service.dart';

// [New] media_kit 비디오 재생 (모든 플랫폼 통합)
import 'package:media_kit/media_kit.dart';

// Providers
import 'package:hpe/providers/latest_analysis_provider.dart';
import 'package:hpe/providers/locale_provider.dart';
import 'package:hpe/providers/golf_settings_provider.dart';
import 'package:hpe/providers/subscription_provider.dart';
import 'package:hpe/providers/license_provider.dart';

// [New] 데스크톱 서버 연결 관리 Provider
import 'package:hpe/services/server_connection_service.dart';

// Screens
import 'package:hpe/screens/splash_screen.dart';
import 'package:hpe/screens/web/landing_screen.dart';
import 'package:hpe/screens/instruction_screen.dart';

// [New] 데스크톱 전용 메인 화면
import 'package:hpe/screens/desktop/desktop_main_screen.dart';
// [New] 데스크톱 로그인 화면
import 'package:hpe/screens/desktop/desktop_login_screen.dart';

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

    // 3. FFmpeg 자동 설치 (Windows) — 백그라운드 fire-and-forget
    //   최초 실행 시 %LOCALAPPDATA%\HPE\ffmpeg.exe 로 자동 다운로드
    //   이미 설치되어 있으면 즉시 반환 (약 0ms)
    if (Platform.isWindows) {
      // ignore: unawaited_futures
      DesktopVideoAnalysisService.ensureFfmpeg(
        onProgress: (msg, pct) {
          debugPrint('[FFmpeg] $msg  (${(pct * 100).toStringAsFixed(0)}%)');
        },
      ).then((path) {
        debugPrint('[FFmpeg] 준비 완료: ${path ?? "실패"}');
      });
    }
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
        // [New] 6. 데스크톱 라이선스 관리 Provider
        ChangeNotifierProvider(create: (_) => LicenseProvider()),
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
                    ? _DesktopAppWrapper(
                        child: Consumer<LicenseProvider>(
                          builder: (context, license, _) {
                            if (license.isLoading) {
                              return const _DesktopSplashScreen();
                            }
                            if (license.isClockSkewDetected) {
                              return const _DesktopClockSkewScreen();
                            }
                            if (license.needsLogin) {
                              return const DesktopLoginScreen();
                            }
                            if (license.isExpired) {
                              return const _DesktopExpiredScreen();
                            }
                            return const DesktopMainScreen();
                          },
                        ),
                      )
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

/// 데스크톱 앱 래퍼 - 윈도우 닫기 시 서버 프로세스 정리
class _DesktopAppWrapper extends StatefulWidget {
  final Widget child;
  const _DesktopAppWrapper({required this.child});

  @override
  State<_DesktopAppWrapper> createState() => _DesktopAppWrapperState();
}

class _DesktopAppWrapperState extends State<_DesktopAppWrapper>
    with WindowListener {
  @override
  void initState() {
    super.initState();
    windowManager.addListener(this);
    windowManager.setPreventClose(true);
  }

  @override
  void dispose() {
    windowManager.removeListener(this);
    super.dispose();
  }

  @override
  void onWindowClose() async {
    // 서버 프로세스 정리
    final serverService =
        Provider.of<ServerConnectionService>(context, listen: false);
    serverService.dispose();

    await windowManager.destroy();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// 데스크톱 라이선스 검증 중 스플래시 화면
class _DesktopSplashScreen extends StatelessWidget {
  const _DesktopSplashScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 80,
              height: 80,
            ),
            const SizedBox(height: 16),
            const Text(
              'H.P.E.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 24),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ],
        ),
      ),
    );
  }
}

/// 데스크톱 라이선스 만료 화면 — 가격 페이지 자동 오픈 + 기능 차단
class _DesktopExpiredScreen extends StatefulWidget {
  const _DesktopExpiredScreen();

  @override
  State<_DesktopExpiredScreen> createState() => _DesktopExpiredScreenState();
}

class _DesktopExpiredScreenState extends State<_DesktopExpiredScreen> {
  bool _isVerifying = false;
  bool _pricingOpened = false;

  @override
  void initState() {
    super.initState();
    // 가격 페이지 자동 오픈 (최초 1회)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_pricingOpened) {
        _pricingOpened = true;
        _openPricingPage();
      }
    });
  }

  Future<void> _openPricingPage() async {
    final url = Uri.parse('https://hpe-app.up.railway.app/pricing');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _verifyLicense() async {
    setState(() => _isVerifying = true);
    final licenseProvider =
        Provider.of<LicenseProvider>(context, listen: false);
    await licenseProvider.verifyLicense();
    if (mounted) {
      setState(() => _isVerifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final licenseProvider = Provider.of<LicenseProvider>(context);
    final isDeviceTrial = licenseProvider.isDeviceTrial ||
        (licenseProvider.licenseStatus.isTrial && !licenseProvider.isLicensed);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Center(
        child: Container(
          width: 480,
          padding: const EdgeInsets.all(48),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 로고
              Image.asset('assets/images/logo.png', width: 72, height: 72),
              const SizedBox(height: 12),
              const Text(
                'H.P.E.',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 32),

              // 만료 아이콘
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.timer_off, size: 48,
                    color: Colors.orange),
              ),
              const SizedBox(height: 24),

              // 만료 메시지
              Text(
                isDeviceTrial ? '7일 무료체험이 만료되었습니다' : '구독이 만료되었습니다',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                isDeviceTrial
                    ? '무료체험 기간이 종료되었습니다.\n계속 사용하려면 구독을 구매해주세요.'
                    : '모든 기능을 계속 사용하려면 구독을 구매해주세요.\n결제 완료 후 아래 "라이선스 확인" 버튼을 눌러주세요.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 8),
              if (licenseProvider.userEmail != null)
                Text(
                  licenseProvider.userEmail!,
                  style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                ),
              const SizedBox(height: 32),

              // 구매하기 버튼
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: _openPricingPage,
                  icon: const Icon(Icons.shopping_cart),
                  label: const Text(
                    '구매하기',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // 라이선스 확인 버튼 (결제 완료 후)
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: _isVerifying ? null : _verifyLicense,
                  icon: _isVerifying
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh),
                  label: Text(
                    _isVerifying ? '확인 중...' : '결제 완료 후 확인',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.deepPurple,
                    side: const BorderSide(color: Colors.deepPurple),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // 로그인 계정이 있는 경우만 로그아웃 표시
              if (licenseProvider.userEmail != null) ...[
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () async {
                    await licenseProvider.logout();
                  },
                  child: Text(
                    '로그아웃',
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// 시계 조작 감지 경고 화면
/// 서버의 last_seen_at 보다 현재 시각이 과거이면 표시.
class _DesktopClockSkewScreen extends StatelessWidget {
  const _DesktopClockSkewScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: Center(
        child: Container(
          width: 480,
          padding: const EdgeInsets.all(48),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.access_time_filled,
                  size: 64, color: Colors.orange),
              const SizedBox(height: 16),
              const Text(
                '시스템 시계를 확인해주세요',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                '시스템 날짜/시간이 실제보다 과거로 설정되어 있습니다.\n'
                'Windows 설정 → 시간 및 언어 → 날짜 및 시간에서\n'
                '"자동으로 시간 설정"을 켜주세요.',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text('다시 시도',
                      style: TextStyle(fontSize: 15,
                          fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Provider.of<LicenseProvider>(context, listen: false)
                        .verifyLicense();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
