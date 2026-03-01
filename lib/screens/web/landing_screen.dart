// lib/screens/web/landing_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../widgets/responsive_layout.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  // URL 열기 헬퍼 함수
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    // 다국어 로드
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. 상단 네비게이션 바
            _buildNavBar(context, l10n),

            // 2. 히어로 섹션 (반응형: PC/Mobile 분기)
            ResponsiveLayout(
              mobileBody: _buildHeroMobile(context, l10n),
              desktopBody: _buildHeroDesktop(context, l10n),
            ),

            // 3. 기능 소개 섹션
            _buildFeaturesSection(context, l10n),

            // 4. 푸터
            _buildFooter(context, l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildNavBar(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 로고 영역
          Row(
            children: [
              // 로고 이미지 사용
              Image.asset(
                'assets/images/logo.png', // assets/images/logo.png 파일이 있어야 합니다.
                height: 40,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 10),
              Text(
                "H.P.E.",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // 우측 메뉴 (필요시 추가)
        ],
      ),
    );
  }

  // --- Desktop Hero Section (PC 화면) ---
  Widget _buildHeroDesktop(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 80),
      child: Row(
        children: [
          // 왼쪽: 텍스트 및 다운로드 버튼
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.webTitle,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.webSubtitle,
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 48),
                Row(
                  children: [
                    _buildStoreButton(
                      l10n.downloadOnAndroid,
                      Icons.android,
                          () => _launchUrl('https://play.google.com/store'), // 실제 링크로 수정 필요
                    ),
                    const SizedBox(width: 20),
                    _buildStoreButton(
                      l10n.downloadOnIOS,
                      Icons.apple,
                          () => _launchUrl('https://apps.apple.com'), // 실제 링크로 수정 필요
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 오른쪽: 앱 목업 이미지
          Expanded(
            flex: 1,
            child: Center(
              // [수정 완료] .png 대신 .gif 파일 사용
              child: Image.asset(
                'assets/images/app_mockup.gif', // GIF 파일 경로 (확장자 변경됨)
                height: 500,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Mobile Hero Section (모바일 화면) ---
  Widget _buildHeroMobile(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // [수정 완료] 상단에 앱 목업 이미지 배치 (.gif로 변경)
          Image.asset(
            'assets/images/app_mockup.gif', // GIF 파일 경로 (확장자 변경됨)
            height: 300,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 40),
          Text(
            l10n.webTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.webSubtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 32),
          // 모바일에서는 버튼을 세로로 배치
          _buildStoreButton(
            l10n.downloadOnAndroid,
            Icons.android,
                () => _launchUrl('https://play.google.com/store'),
          ),
          const SizedBox(height: 16),
          _buildStoreButton(
            l10n.downloadOnIOS,
            Icons.apple,
                () => _launchUrl('https://apps.apple.com'),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreButton(String text, IconData icon, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 28),
      label: Text(text, style: const TextStyle(fontSize: 16)),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context, AppLocalizations l10n) {
    return Container(
      color: Colors.grey[50],
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      child: Column(
        children: [
          const Text("Core Features",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          const SizedBox(height: 40),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _buildFeatureCard(Icons.accessibility, l10n.postureAnalysis),
              _buildFeatureCard(Icons.directions_walk, l10n.featureGait),
              _buildFeatureCard(Icons.golf_course, l10n.featureGolf),
              _buildFeatureCard(Icons.medical_services, l10n.advice),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 50, color: Colors.blueAccent),
          const SizedBox(height: 16),
          Text(title,
              style:
              const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.black,
      width: double.infinity,
      child: Column(
        children: [
          Text(
            l10n.footerCopyright,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}