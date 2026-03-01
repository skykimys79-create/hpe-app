// lib/screens/movement_exercise_selection_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:hpe/providers/movement_analysis_provider.dart';
import 'package:hpe/screens/movement_analysis_screen.dart';
import 'package:provider/provider.dart';

class MovementExerciseSelectionScreen extends StatelessWidget {
  const MovementExerciseSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final List<Exercise> representativeExercises = [
      const Exercise(id: 'squat', name: '스쿼트 (Squat)'),
      const Exercise(id: 'pushup', name: '팔굽혀펴기 (Push-up)'),
      const Exercise(id: 'lunge', name: '런지 (Lunge)'),
      const Exercise(id: 'pullup', name: '턱걸이 (Pull-up)'),
      const Exercise(id: 'situp', name: '윗몸 일으키기 (Sit-up)'),
      const Exercise(id: 'bridge', name: '브릿지 (Bridge)'),
      const Exercise(id: 'burpee', name: '버피 (Burpee)'),
      const Exercise(id: 'jumping_jack', name: '팔 벌려 뛰기 (Jumping Jack)'),
      const Exercise(id: 'plank', name: '플랭크 (Plank)'),
      const Exercise(id: 'deadlift', name: '데드리프트 (Deadlift)'),
      const Exercise(id: 'other', name: '기타 운동 (Other exercise)'),
    ];

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(l10n.movementAnalysis,
              style:
              const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.white,
          iconTheme: const IconThemeData(color: Colors.black),
          elevation: 1.0,
        ),
        body: SafeArea( // 네비게이션 바와 겹치지 않도록 SafeArea 추가
          child: GridView.builder(
            padding: const EdgeInsets.all(16.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
            ),
            itemCount: representativeExercises.length,
            itemBuilder: (context, index) {
              final exercise = representativeExercises[index];
              return Card(
                elevation: 2,
                shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChangeNotifierProvider(
                          create: (_) => MovementAnalysisProvider(
                            analysisTitle: exercise.name, // 선택한 운동 이름으로 제목 설정
                            requiredViews: const [
                              // vido_analysis_struct에 따라 4가지 뷰를 기본으로 설정
                              'assets/images/video_front.png',
                              'assets/images/video_back.png',
                              'assets/images/video_rside.png',
                              'assets/images/video_lside.png',
                            ],
                            selectedExercise: exercise, // 선택한 운동 정보 전달
                          ),
                          child: MovementAnalysisScreen(
                            title: exercise.name,
                            bottomImagePaths: const [
                              'assets/images/video_front.png',
                              'assets/images/video_back.png',
                              'assets/images/video_rside.png',
                              'assets/images/video_lside.png',
                              'assets/images/pdf_logo.png',
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.fitness_center,
                          size: 40, color: Colors.deepPurple),
                      const SizedBox(height: 12),
                      Text(
                        exercise.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        )
    );
  }
}