// lib/screens/exercise_list_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:hpe/screens/exercise_detail_screen.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/main_screen.dart';
import 'package:hpe/utils/exercise_l10n_helper.dart';
import 'package:hpe/widgets/premium_guard.dart'; // [확인] 위젯 import 필수

class ExerciseListScreen extends StatelessWidget {
  final String title;
  final List<Exercise> exercises;

  const ExerciseListScreen({
    super.key,
    required this.title,
    required this.exercises,
  });

  void _navigateToMainScreenTab(BuildContext context, int index) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => MainScreen(initialIndex: index),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appBarHeight = AppBar().preferredSize.height;
    final logoHeight = appBarHeight * 0.7;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1.0,
        iconTheme: const IconThemeData(color: Colors.black),
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: logoHeight,
              width: logoHeight,
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        title: Text(
          ExerciseL10nHelper.translate(context, title),
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final exercise = exercises[index];

          // [핵심 수정] ListTile을 PremiumGuard로 감싸서 잠금 처리
          return PremiumGuard(
            isFreeFeature: false, // false = 유료 회원만 접근 가능 (무료 회원은 자물쇠 표시)
            child: ListTile(
              leading: const Icon(Icons.fitness_center, color: Colors.deepPurple),
              title: Text(ExerciseL10nHelper.translate(context, exercise.name)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // PremiumGuard가 적용되면, 무료 회원은 이 onTap이 실행되지 않고
                // 대신 PremiumGuard 내부의 결제창(Paywall) 로직이 실행됩니다.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExerciseDetailScreen(
                      exerciseList: exercises,
                      currentIndex: index,
                    ),
                  ),
                );
              },
            ),
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      ),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) => _navigateToMainScreenTab(context, index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey[600],
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 5.0,
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home), label: l10n.home),
          BottomNavigationBarItem(icon: const Icon(Icons.bar_chart), label: l10n.report),
          BottomNavigationBarItem(icon: const Icon(Icons.person), label: l10n.mypage),
          BottomNavigationBarItem(icon: const Icon(Icons.settings), label: l10n.settings),
          BottomNavigationBarItem(icon: const Icon(Icons.update), label: l10n.update),
        ],
      ),
    );
  }
}