// lib/providers/movement_analysis_provider.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:hpe/models/movement_analysis_result.dart';

class MovementAnalysisViewData {
  final String viewName;
  File? videoFile;
  MovementAnalysisResult? analysisResult;

  MovementAnalysisViewData({required this.viewName});
}

class MovementAnalysisProvider with ChangeNotifier {
  final String analysisTitle;
  final List<String> requiredViews;
  late Map<String, MovementAnalysisViewData> _viewData;

  // ===== [추가] 선택된 운동 정보 =====
  final Exercise? selectedExercise;
  // ===================================

  // ===== 환자 정보 저장을 위한 변수 =====
  String? patientName;
  String? patientSex;
  // ==========================================

  Map<String, MovementAnalysisViewData> get viewData => _viewData;

  bool get isAnalysisComplete {
    return _viewData.values.any((data) => data.analysisResult != null);
  }

  MovementAnalysisProvider({
    required this.analysisTitle,
    required this.requiredViews,
    this.selectedExercise, // 생성자에 추가
  }) {
    _viewData = {
      for (var v in requiredViews) v: MovementAnalysisViewData(viewName: v)
    };
  }

  // ===== 환자 정보를 업데이트하는 함수 =====
  void setPatientInfo(String name, String sex) {
    patientName = name;
    patientSex = sex;
  }
  // ===========================================

  void updateViewData(
      String viewName, File video, MovementAnalysisResult result) {
    if (_viewData.containsKey(viewName)) {
      _viewData[viewName]!.videoFile = video;
      _viewData[viewName]!.analysisResult = result;
      notifyListeners();
    }
  }
}