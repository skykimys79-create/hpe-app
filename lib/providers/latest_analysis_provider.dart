// lib/providers/latest_analysis_provider.dart
import 'package:flutter/foundation.dart';
import 'package:hpe/models/analysis_result.dart';

class LatestAnalysisProvider with ChangeNotifier {
  List<AnalysisResult> _latestResults = [];

  List<AnalysisResult> get latestResults => _latestResults;

  void updateResults(List<AnalysisResult> newResults) {
    _latestResults = newResults;
    notifyListeners();
  }
}