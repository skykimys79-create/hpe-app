import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hpe/services/golf_diagnosis_service.dart';

class GolfSettingsProvider with ChangeNotifier {
  static const String _keyIsProMode = 'golf_is_pro_mode';

  // 기본값은 false (아마추어 모드)
  bool _isProMode = false;

  bool get isProMode => _isProMode;

  // 현재 모드에 맞는 분석 기준 반환
  GolfCriteria get criteria => _isProMode ? GolfCriteria.pro() : const GolfCriteria();

  GolfSettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isProMode = prefs.getBool(_keyIsProMode) ?? false;
    notifyListeners();
  }

  Future<void> setProMode(bool value) async {
    _isProMode = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsProMode, value);
    notifyListeners();
  }
}