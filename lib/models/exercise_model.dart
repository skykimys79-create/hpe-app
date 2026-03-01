// lib/models/exercise_model.dart
class Exercise {
  final String id;
  final String name;
  final bool isCustom; // 커스텀 운동 여부
  final String? videoPath; // 로컬 비디오 경로
  final String? description; // 사용자 입력 설명

  const Exercise({
    required this.id,
    required this.name,
    this.isCustom = false,
    this.videoPath,
    this.description,
  });

  // JSON 변환을 위한 팩토리 생성자 (저장/로드용)
  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'],
      name: json['name'],
      isCustom: json['isCustom'] ?? false,
      videoPath: json['videoPath'],
      description: json['description'],
    );
  }

  // JSON 변환 메서드
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'isCustom': isCustom,
      'videoPath': videoPath,
      'description': description,
    };
  }
}