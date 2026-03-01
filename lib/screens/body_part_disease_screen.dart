// lib/screens/body_part_disease_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/screens/exercise_list_screen.dart';
import 'package:hpe/screens/main_screen.dart';
import 'package:hpe/services/exercise_data_service.dart';
import 'package:hpe/l10n/app_localizations.dart';

class BodyPartDiseaseScreen extends StatelessWidget {
  final String title; // 화면 제목 (예: "목", "어깨")
  final List<Map<String, String>> diseaseItems; // 해당 부위의 질환 리스트

  const BodyPartDiseaseScreen({
    super.key,
    required this.title,
    required this.diseaseItems,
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
    final exerciseService = ExerciseDataService();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1.0,
        // ▼▼▼ [수정] 화살표 아이콘 -> 로고 이미지로 변경 ▼▼▼
        leading: IconButton(
          icon: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        // ▲▲▲ [수정] ▲▲▲
        title: Text(
          title,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: diseaseItems.isEmpty
          ? const Center(child: Text("준비 중인 컨텐츠입니다."))
          : GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3열 배치 (요청하신 struct 이미지 참조)
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8, // 이미지+텍스트 비율 조정
        ),
        itemCount: diseaseItems.length,
        itemBuilder: (context, index) {
          final item = diseaseItems[index];
          return InkWell(
            onTap: () {
              // 질환 클릭 시 해당 운동 목록 화면으로 이동
              // item['key'] (예: 'ces') + '_ex' => 'ces_ex'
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
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.0),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset(
                      item['image']!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item['label']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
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