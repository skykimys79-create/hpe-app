// lib/models/exercise_category_model.dart
class ExerciseCategory {
  final String id;
  final String name;
  final String imagePath; // .png 이미지 경로

  const ExerciseCategory({
    required this.id,
    required this.name,
    required this.imagePath,
  });
}