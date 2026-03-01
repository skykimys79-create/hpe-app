// lib/screens/update_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // [New Added] 앱 종료(SystemNavigator) 사용을 위해 추가
import 'package:hpe/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart'; // [New Added] 스토어 링크 이동을 위해 추가

class UpdateScreen extends StatelessWidget {
  const UpdateScreen({super.key});

  // [New Added] 구글 플레이 스토어 이동 로직
  Future<void> _launchStore() async {
    // Android 패키지명 (build.gradle의 applicationId와 일치해야 함)
    const packageName = 'com.axiscompany.hpe';

    // 마켓 스키마 (앱이 설치되어 있으면 스토어 앱으로 열림)
    final url = Uri.parse('market://details?id=$packageName');
    // 웹 URL (스토어 앱이 없을 경우 브라우저로 열림)
    final webUrl = Uri.parse('https://play.google.com/store/apps/details?id=$packageName');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      } else {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint("Could not launch store: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // [New Modified] 뒤로가기 방지 (PopScope 사용)
    // 사용자가 뒤로가기 버튼을 누르면 앱을 종료하거나 무시합니다.
    return PopScope(
      canPop: false, // 뒤로가기 제스처/버튼 비활성화
      onPopInvoked: (didPop) async {
        if (didPop) return;
        // 뒤로가기 시도 시 앱 종료 (선택 사항)
        SystemNavigator.pop();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0, // 깔끔한 느낌을 위해 그림자 제거
          leading: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Image.asset('assets/images/logo.png'),
          ),
          title: Text(
            l10n.updateScreenTitle, // "Update" or "업데이트 알림"
            style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          automaticallyImplyLeading: false, // 뒤로가기 화살표 숨김
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // [New Modified] 업데이트 필요성을 강조하는 아이콘으로 변경
                const Icon(Icons.rocket_launch, color: Colors.deepPurple, size: 100),
                const SizedBox(height: 30),

                // 메인 타이틀
                Text(
                  l10n.newVersionAvailable, // [New Key] "새로운 버전이 출시되었습니다"
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),

                // 안내 문구 (강제 업데이트 안내 문구)
                Text(
                  l10n.updateRequiredMessage, // [New Key] "더 나은 서비스 이용을 위해..."
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
                ),

                const SizedBox(height: 50),

                // [New Added] 스토어 이동 버튼
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _launchStore, // 버튼 클릭 시 스토어 이동
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      l10n.goToStore, // [New Key] "구글 플레이 스토어로 이동"
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                // 기존 릴리즈 노트 표시 (필요 시 유지) 삭제 Card(..)
              ],
            ),
          ),
        ),
      ),
    );
  }
}