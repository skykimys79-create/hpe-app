// lib/screens/advice_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/exercise_list_screen.dart';
import 'package:hpe/services/exercise_data_service.dart';
import 'package:hpe/screens/main_screen.dart';
import 'package:hpe/widgets/premium_guard.dart'; // [필수] PremiumGuard 임포트

class AdviceScreen extends StatelessWidget {
  const AdviceScreen({super.key});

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
    final exerciseService = ExerciseDataService();

    final List<Map<String, String>> adviceItems = [
      {'key': 'ces', 'image': 'assets/images/ces.png', 'label': l10n.cesLabel},
      {'key': 'cfs', 'image': 'assets/images/cfs.png', 'label': l10n.cfsLabel},
      {'key': 'crs', 'image': 'assets/images/crs.png', 'label': l10n.crsLabel},
      {'key': 'tes', 'image': 'assets/images/tes.png', 'label': l10n.tesLabel},
      {'key': 'tfs', 'image': 'assets/images/tfs.png', 'label': l10n.tfsLabel},
      {'key': 'les', 'image': 'assets/images/les.png', 'label': l10n.lesLabel},
      {'key': 'lfs', 'image': 'assets/images/lfs.png', 'label': l10n.lfsLabel},
      {'key': 'pat', 'image': 'assets/images/pat.png', 'label': l10n.patLabel},
      {'key': 'ppt', 'image': 'assets/images/ppt.png', 'label': l10n.pptLabel},
      {'key': 'hadds', 'image': 'assets/images/hadds.png', 'label': l10n.haddsLabel},
      {'key': 'habds', 'image': 'assets/images/habds.png', 'label': l10n.habdsLabel},
      {'key': 'kval', 'image': 'assets/images/kval.png', 'label': l10n.kvalLabel},
      {'key': 'kvar', 'image': 'assets/images/kvar.png', 'label': l10n.kvarLabel},
      {'key': 'ps', 'image': 'assets/images/ps.png', 'label': l10n.psLabel},
      {'key': 'ss', 'image': 'assets/images/ss.png', 'label': l10n.ssLabel},
      {'key': 'ids', 'image': 'assets/images/ids.png', 'label': l10n.idsLabel},
    ];

    final orientation = MediaQuery.of(context).orientation;
    final crossAxisCount = orientation == Orientation.portrait ? 2 : 3;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1.0,
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
            ),
          ),
          onPressed: () {
            _navigateToMainScreenTab(context, 0);
          },
        ),
        title: Text(l10n.exerciseAdvice,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
        ),
        itemCount: adviceItems.length,
        itemBuilder: (context, index) {
          final item = adviceItems[index];

          // [핵심 수정] 각 카드를 PremiumGuard로 감싸 잠금 처리
          return PremiumGuard(
            isFreeFeature: false, // 유료 기능으로 설정 (무료 회원은 자물쇠 표시)
            child: InkWell(
              onTap: () {
                // PremiumGuard가 적용되면 무료 회원은 여기 진입 불가 (Paywall 표시됨)
                final exercises = exerciseService.getExercisesForPattern('${item['key']!}_ex');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExerciseListScreen(
                      title: item['label']!,
                      exercises: exercises,
                    ),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      flex: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(item['image']!),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(4.0, 0, 4.0, 8.0),
                        child: Text(
                          item['label']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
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