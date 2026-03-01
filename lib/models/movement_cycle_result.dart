// lib/models/movement_cycle_result.dart

class MovementCycleResult {
  final int cycleIndex;
  final Duration cycleDuration;
  final Map<String, List<double>> angleSeries; // 주기 동안의 각도 변화 데이터
  final Map<String, double> minAnglesInCycle;
  final Map<String, double> maxAnglesInCycle;

  MovementCycleResult({
    required this.cycleIndex,
    required this.cycleDuration,
    required this.angleSeries,
    required this.minAnglesInCycle,
    required this.maxAnglesInCycle,
  });

  // ▼▼▼ [추가] JSON 직렬화/역직렬화 메서드 ▼▼▼
  Map<String, dynamic> toJson() {
    return {
      'cycleIndex': cycleIndex,
      'cycleDurationMs': cycleDuration.inMilliseconds,
      'angleSeries': angleSeries,
      'minAnglesInCycle': minAnglesInCycle,
      'maxAnglesInCycle': maxAnglesInCycle,
    };
  }

  factory MovementCycleResult.fromJson(Map<String, dynamic> json) {
    // JSON 맵을 올바른 타입으로 다시 캐스팅합니다.
    final angleSeriesMap = (json['angleSeries'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, (value as List).cast<double>()),
    );
    final minAnglesMap = (json['minAnglesInCycle'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value as double),
    );
    final maxAnglesMap = (json['maxAnglesInCycle'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value as double),
    );

    return MovementCycleResult(
      cycleIndex: json['cycleIndex'] as int,
      cycleDuration: Duration(milliseconds: json['cycleDurationMs'] as int),
      angleSeries: angleSeriesMap,
      minAnglesInCycle: minAnglesMap,
      maxAnglesInCycle: maxAnglesMap,
    );
  }
// ▲▲▲ [추가] ▲▲▲
}