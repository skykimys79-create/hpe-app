// lib/providers/analysis_provider.dart
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/utils/angle_calculator.dart';

class AnalysisViewData {
  final String viewName;
  File? imageFile;
  PoseAnalysisResult? analysisResult;
  ui.Image? analyzedUiImage;

  // PoseLandmarkType 대신 int를 키로 사용하여 커스텀 ID(33~38) 지원
  // 사용자가 수동으로 조절한 좌표들을 저장합니다. (보정 데이터가 없으면 null)
  Map<int, ui.Offset>? correctedLandmarks;

  AnalysisViewData({required this.viewName});
}

class AnalysisProvider with ChangeNotifier {
  final String analysisTitle;
  final List<String> requiredViews;
  late Map<String, AnalysisViewData> _viewData;

  String? patientName;
  String? patientSex;

  Map<String, AnalysisViewData> get viewData => _viewData;

  bool get isAnalysisComplete {
    return _viewData.values.every((data) => data.analysisResult != null);
  }

  AnalysisProvider({
    required this.analysisTitle,
    required this.requiredViews,
  }) {
    _viewData = { for (var v in requiredViews) v : AnalysisViewData(viewName: v) };
  }

  void setPatientInfo(String name, String sex) {
    patientName = name;
    patientSex = sex;
  }

  /// 기존 분석 결과 업데이트 (최초 분석 또는 재촬영 시 자동 호출)
  void updateViewData(String viewName, File image, PoseAnalysisResult result, ui.Image analyzedImage) {
    if (_viewData.containsKey(viewName)) {
      _viewData[viewName]!.imageFile = image;
      _viewData[viewName]!.analysisResult = result;
      _viewData[viewName]!.analyzedUiImage = analyzedImage;

      // 새로운 이미지가 분석되면 기존 보정 내역은 초기화 (새로운 기준이 생겼으므로)
      _viewData[viewName]!.correctedLandmarks = null;

      notifyListeners();
    }
  }

  // ===========================================================================
  // 수정된 랜드마크를 받아 각도를 재계산하고 결과를 저장하는 핵심 함수
  // 자세 분석 측면(Posture Side)뿐만 아니라 머리/목 분석 측면(Head/Neck Side) 등
  // 모든 뷰에서 커스텀 랜드마크(C7, 귀, 코 등)를 이용한 정밀 각도 재계산을 수행합니다.
  // ===========================================================================
  void recalculateAndSaveCorrection(String viewName, Map<int, ui.Offset> correctedLandmarks) {
    // 1. 유효성 검사: 해당 뷰 데이터가 존재하고, 원본 분석 결과가 있어야 함
    if (!_viewData.containsKey(viewName) || _viewData[viewName]!.analysisResult == null) {
      if (kDebugMode) {
        print('[AnalysisProvider] Error: No existing result for $viewName to recalculate.');
      }
      return;
    }

    try {
      // 2. [핵심] AngleCalculator를 통해 모든 각도(커스텀 포함) 재계산
      // calculateAllAngles는 뷰 타입에 관계없이 전달된 랜드마크(C7, T12, L3, S1 등 포함)를 기반으로
      // Custom_CVA, Custom_CLA, Custom_TKA, Custom_LLA, PelvicTilt 등을 계산하여 반환합니다.
      final newAngles = AngleCalculator.calculateAllAngles(correctedLandmarks);

      // 3. 기존 분석 결과 객체 가져오기
      final oldResult = _viewData[viewName]!.analysisResult!;

      // 4. 각도 데이터만 교체한 새로운 결과 객체 생성
      // Pose 데이터(좌표)는 기존 ML Kit 결과를 유지하거나, 필요 시 보정된 좌표로 덮어쓰는 방식을 고려할 수 있으나,
      // 여기서는 각도('angles') 맵을 교체하여 분석 결과를 갱신합니다.
      final newResult = PoseAnalysisResult(
        pose: oldResult.pose,   // 원본 ML Kit Pose 데이터 유지
        angles: newAngles,      // *** 재계산된 커스텀 각도 맵 적용 ***
      );

      // 5. 상태 업데이트 메서드 호출 (보정 좌표와 새 결과 저장)
      updateAnalysisWithCorrection(viewName, correctedLandmarks, newResult);

      if (kDebugMode) {
        print('[AnalysisProvider] Recalculation complete for $viewName. Angles updated.');
      }

    } catch (e) {
      if (kDebugMode) {
        print('[AnalysisProvider] Recalculation failed: $e');
      }
    }
  }

  // 파라미터 타입을 Map<int, ui.Offset>으로 변경하여 LandmarkEditScreen의 반환값과 일치시킴
  /// 수정된 좌표와 재계산된 결과를 상태에 반영하고 UI 갱신 알림
  void updateAnalysisWithCorrection(
      String viewName,
      Map<int, ui.Offset> correctedLandmarks,
      PoseAnalysisResult newResult
      ) {
    if (_viewData.containsKey(viewName)) {
      // 1. 보정된 좌표 저장 (나중에 다시 수정 화면 들어갈 때 복원 및 Painter에서 그리기 용도)
      _viewData[viewName]!.correctedLandmarks = correctedLandmarks;

      // 2. 재계산된 분석 결과(각도 포함) 저장 -> 결과 화면(StaticResultScreen)의 수치가 즉시 변경됨
      _viewData[viewName]!.analysisResult = newResult;

      // 참고: analyzedUiImage(배경 이미지)는 원본을 유지합니다.
      // 화면에는 CustomAnalysisPainter가 correctedLandmarks를 참조하여 점과 선을 새로 그립니다.

      notifyListeners();
    }
  }

  /// 모든 뷰의 각도 데이터를 통합하여 반환 (리포트 생성 및 종합 진단용)
  Map<String, double?> get allAngles {
    final Map<String, double?> combinedAngles = {};
    for (var data in _viewData.values) {
      if (data.analysisResult != null) {
        combinedAngles.addAll(data.analysisResult!.angles);
      }
    }
    return combinedAngles;
  }
}