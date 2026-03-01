// lib/screens/splash_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:new_version_plus/new_version_plus.dart'; // [New Added] 패키지 임포트
import 'package:hpe/screens/main_screen.dart';
import 'package:hpe/screens/update_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // 1. 애니메이션 설정 (0.8초 주기 깜빡임)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // 2. 버전 체크 실행
    _checkVersion();
  }

  // [New Modified] NewVersionPlus를 이용한 버전 체크 로직
  Future<void> _checkVersion() async {
    // 로고 노출을 위한 최소 대기 시간 (2초)
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // 1. NewVersionPlus 인스턴스 생성
    final newVersion = NewVersionPlus(
      // [중요] 본인의 앱 패키지명과 일치해야 합니다.
      androidId: 'com.axiscompany.hpe',
      iOSId: 'com.axiscompany.hpe',
    );

    try {
      // 2. 스토어 정보 가져오기
      final status = await newVersion.getVersionStatus();

      // status가 null이면 스토어 정보를 못 가져온 것 (앱 미출시, 인터넷 오류 등)
      if (status != null) {
        debugPrint("Local: ${status.localVersion}, Store: ${status.storeVersion}");
        debugPrint("Update Available: ${status.canUpdate}");

        // 3. 업데이트 필요 여부 확인
        if (status.canUpdate) {
          // 업데이트가 필요하면 UpdateScreen으로 이동
          if (!mounted) return;
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const UpdateScreen()),
          );
          return; // 함수 종료
        }
      }
    } catch (e) {
      // 인터넷 연결이 없거나 스토어 조회 실패 시
      debugPrint("Version Check Failed: $e");
      // 에러가 나도 앱은 실행되어야 하므로 아래에서 MainScreen으로 이동시킵니다.
    }

    // 4. 업데이트가 필요 없거나 에러 발생 시 MainScreen으로 이동
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const MainScreen(initialIndex: 0),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 로고 이미지
            Image.asset(
              'assets/images/logo.png',
              width: MediaQuery.of(context).size.width * 0.4,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 24),

            // 상태 텍스트
            FadeTransition(
              opacity: _animation,
              child: const Text(
                'Checking Info....',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}