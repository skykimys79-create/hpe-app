// lib/screens/desktop/desktop_main_screen.dart
// 데스크톱(Windows/macOS) 전용 메인 화면
// NavigationRail 기반 좌측 메뉴 + 우측 콘텐츠 Split Screen 구조

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/providers/license_provider.dart';
import 'package:hpe/providers/locale_provider.dart';
import 'package:hpe/services/server_connection_service.dart';
import 'package:hpe/screens/report_screen.dart';
import 'package:hpe/screens/setting_screen.dart';
import 'package:hpe/screens/desktop/desktop_analysis_screen.dart';
import 'package:hpe/screens/desktop/desktop_movement_screen.dart';
import 'package:hpe/screens/desktop/desktop_sls_screen.dart';

class DesktopMainScreen extends StatefulWidget {
  const DesktopMainScreen({super.key});

  @override
  State<DesktopMainScreen> createState() => _DesktopMainScreenState();
}

class _DesktopMainScreenState extends State<DesktopMainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final serverStatus = context.watch<ServerConnectionService>();
    final licenseProvider = context.watch<LicenseProvider>();

    return Scaffold(
      body: Row(
        children: [
          // =============================================
          // 좌측 NavigationRail (데스크톱 메뉴)
          // =============================================
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            extended: MediaQuery.of(context).size.width > 1100,
            minWidth: 72,
            minExtendedWidth: 200,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 로고
                  Image.asset(
                    'assets/images/logo.png',
                    width: 44,
                    height: 44,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'H.P.E.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // 서버 연결 상태 표시
                  _buildServerStatus(serverStatus, l10n),
                  const SizedBox(height: 4),
                  // 라이선스 상태 표시
                  _buildLicenseStatus(licenseProvider, l10n),
                  const SizedBox(height: 4),
                  // 다국어 선택 드롭다운
                  _buildLanguageDropdown(context, l10n),
                ],
              ),
            ),
            destinations: [
              NavigationRailDestination(
                icon: const Icon(Icons.accessibility_new),
                selectedIcon: const Icon(Icons.accessibility_new, color: Colors.deepPurple),
                label: Text(l10n.postureAnalysis),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.face),
                selectedIcon: const Icon(Icons.face, color: Colors.deepPurple),
                label: Text(l10n.headAndNeck),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.airline_seat_legroom_normal),
                selectedIcon: const Icon(Icons.airline_seat_legroom_normal, color: Colors.deepPurple),
                label: Text(l10n.pelvisAndLegs),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.straighten),
                selectedIcon: const Icon(Icons.straighten, color: Colors.deepPurple),
                label: Text(l10n.scoliosisAnalysis),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.fitness_center),
                selectedIcon: const Icon(Icons.fitness_center, color: Colors.deepPurple),
                label: Text(l10n.overheadSquat),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.swap_vert),
                selectedIcon: const Icon(Icons.swap_vert, color: Colors.deepPurple),
                label: Text(l10n.slrTest),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.directions_run),
                selectedIcon: const Icon(Icons.directions_run, color: Colors.deepPurple),
                label: Text(l10n.movementAnalysis),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.directions_walk),
                selectedIcon: const Icon(Icons.directions_walk, color: Colors.deepPurple),
                label: Text(l10n.gaitAnalysis),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.sports_golf),
                selectedIcon: const Icon(Icons.sports_golf, color: Colors.deepPurple),
                label: Text(l10n.golfAnalysis),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.accessibility),
                selectedIcon: const Icon(Icons.accessibility, color: Colors.deepPurple),
                label: Text(l10n.slsAnalysis),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.description),
                selectedIcon: const Icon(Icons.description, color: Colors.deepPurple),
                label: Text(l10n.report),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.settings),
                selectedIcon: const Icon(Icons.settings, color: Colors.deepPurple),
                label: Text(l10n.settings),
              ),
            ],
          ),

          // 구분선
          const VerticalDivider(thickness: 1, width: 1),

          // =============================================
          // 우측 콘텐츠 영역
          // =============================================
          Expanded(
            child: _buildContent(l10n),
          ),
        ],
      ),
    );
  }

  /// 서버 연결 상태 인디케이터
  Widget _buildServerStatus(ServerConnectionService serverStatus, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: serverStatus.isConnected
            ? Colors.green.withOpacity(0.1)
            : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: serverStatus.isConnected ? Colors.green : Colors.red,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            serverStatus.isConnected ? Icons.cloud_done : Icons.cloud_off,
            size: 14,
            color: serverStatus.isConnected ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 4),
          Text(
            serverStatus.isConnected ? l10n.desktopServerOn : l10n.desktopServerOff,
            style: TextStyle(
              fontSize: 11,
              color: serverStatus.isConnected ? Colors.green : Colors.red,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  /// 라이선스 상태 인디케이터 + 체험 배너 + 구매하기 버튼
  Widget _buildLicenseStatus(LicenseProvider license, AppLocalizations l10n) {
    // 유료 사용자
    if (!license.isTrial) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepPurple, width: 1),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified, size: 14, color: Colors.deepPurple),
                SizedBox(width: 4),
                Text(
                  'Pro',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (license.userEmail != null) ...[
            const SizedBox(height: 4),
            Text(
              license.userEmail!,
              style: TextStyle(fontSize: 9, color: Colors.grey[500]),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      );
    }

    // ── 체험 중 배너 ──
    final daysLeft = license.trialDaysRemaining;
    final isUrgent = daysLeft <= 2; // 2일 이하: 빨간색 긴급 표시
    final bannerColor = isUrgent ? Colors.red : Colors.orange;

    return Column(
      children: [
        // 체험 상태 칩
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: bannerColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: bannerColor, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isUrgent ? Icons.warning_amber_rounded : Icons.timer_outlined,
                size: 14,
                color: bannerColor,
              ),
              const SizedBox(width: 4),
              Text(
                daysLeft > 0
                    ? '체험 ${daysLeft}${l10n.licenseDaysLeft}'
                    : '체험 마지막 날',
                style: TextStyle(
                  fontSize: 11,
                  color: bannerColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 6),

        // 구매하기 버튼
        SizedBox(
          width: 120,
          height: 30,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.shopping_cart_outlined, size: 13),
            label: const Text(
              '구매하기',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => _openPricingPage(),
          ),
        ),

        // 긴급: 진행 바 (2일 이하면 강조)
        if (isUrgent) ...[
          const SizedBox(height: 4),
          SizedBox(
            width: 120,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: daysLeft / 7,
                backgroundColor: Colors.red[100],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.red[400]!),
                minHeight: 4,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _openPricingPage() async {
    final url = Uri.parse('https://hpe-app.up.railway.app/pricing');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch pricing page');
    }
  }

  /// 다국어 선택 드롭다운 버튼
  Widget _buildLanguageDropdown(BuildContext context, AppLocalizations l10n) {
    final localeProvider = context.watch<LocaleProvider>();
    final currentLocale = localeProvider.locale;

    String _getLanguageName(Locale locale) {
      switch (locale.languageCode) {
        case 'ko': return l10n.korean;
        case 'zh': return l10n.chinese;
        case 'ja': return l10n.japanese;
        case 'fr': return l10n.french;
        case 'it': return l10n.italian;
        case 'ar': return l10n.arabic;
        case 'hi': return l10n.hindi;
        case 'de': return l10n.german;
        case 'es': return l10n.spanish;
        default: return l10n.english;
      }
    }

    String _getFlagEmoji(Locale locale) {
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
        color: Colors.grey.shade100,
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
          icon: const Icon(Icons.arrow_drop_down, size: 20, color: Colors.black54),
          style: const TextStyle(fontSize: 12, color: Colors.black87),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(8),
          items: L10n.all.map((locale) {
            return DropdownMenuItem<Locale>(
              value: locale,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_getFlagEmoji(locale), style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(
                    _getLanguageName(locale),
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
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

  /// 선택된 메뉴에 따른 콘텐츠 빌드
  Widget _buildContent(AppLocalizations l10n) {
    switch (_selectedIndex) {
      case 0:
        // 정적 자세 분석 (파일 기반 + 랜드마크 보정)
        return const DesktopAnalysisScreen(
          analysisMode: DesktopAnalysisMode.static,
          analysisType: 'posture',
        );
      case 1:
        // 보행 분석
        return const DesktopAnalysisScreen(
          analysisMode: DesktopAnalysisMode.static,
          analysisType: 'headneck',
        );
      case 2:
        // 골프 스윙 분석
        return const DesktopAnalysisScreen(
          analysisMode: DesktopAnalysisMode.static,
          analysisType: 'hipleg',
        );
      case 3:
        // 리포트 목록 (기존 화면 재사용)
        return const DesktopAnalysisScreen(
          analysisMode: DesktopAnalysisMode.static,
          analysisType: 'scoliosis',
        );
      case 4:
        // 설정 (기존 화면 재사용)
        return const DesktopAnalysisScreen(
          analysisMode: DesktopAnalysisMode.static,
          analysisType: 'overheadSquat',
        );
      case 5:
        return const DesktopAnalysisScreen(
          analysisMode: DesktopAnalysisMode.static,
          analysisType: 'slr',
        );
      case 6:
        return const DesktopMovementScreen();
      case 7:
        return const DesktopAnalysisScreen(analysisMode: DesktopAnalysisMode.gait);
      case 8:
        return const DesktopAnalysisScreen(analysisMode: DesktopAnalysisMode.golf);
      case 9:
        return const DesktopSlsScreen();
      case 10:
        return const ReportScreen();
      case 11:
        return const SettingScreen();
      default:
        return const Center(child: Text('Unknown'));
    }
  }
}
