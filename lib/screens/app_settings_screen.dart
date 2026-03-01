// lib/screens/app_settings_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/widgets/diy_option_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hpe/providers/golf_settings_provider.dart';

const String autoNavigateKey = 'autoNavigateNextExercise';
const String autoStartKey = 'autoStartExercise';
const String autoFullScreenKey = 'autoFullScreenKey';
const String restDurationKey = 'restDuration';
const String repIntervalKey = 'repInterval';
const String autoStartWorkoutKey = 'autoStartWorkout';

class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});

  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  bool _isLoading = true;

  // 초기 설치 시 비활성화를 위해 변수 초기값을 false로 설정 (이전 요청 사항 유지)
  bool _autoNavigate = false;
  bool _autoStart = false;
  bool _autoFullScreen = false;

  double _restDuration = 10.0;
  double _repInterval = 2.0;

  // [수정됨] DIY 설정 초기값 변경: 시간 모드(type: 1), 시간 20초로 설정
  Map<String, dynamic> _diySettings = {
    'type': 1, // 0: Reps, 1: Time (기본값을 Time으로 변경)
    'sets': 3,
    'reps': 10,
    'time': 20, // 기본 시간을 30초에서 20초로 변경
  };

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;

    setState(() {
      // 값이 null일 경우(첫 실행) 기본값을 false(비활성화)로 설정
      _autoNavigate = prefs.getBool(autoNavigateKey) ?? false;
      _autoStart = prefs.getBool(autoStartKey) ?? false;
      _autoFullScreen = prefs.getBool(autoFullScreenKey) ?? false;

      _restDuration = prefs.getDouble(restDurationKey) ?? 10.0;
      _repInterval = prefs.getDouble(repIntervalKey) ?? 2.0;

      // DIY 설정 로드
      String? saved = prefs.getString(autoStartWorkoutKey);
      if (saved != null) {
        try {
          _diySettings = jsonDecode(saved);
        } catch (e) {
          debugPrint("Setting parsing error: $e");
        }
      }
      _isLoading = false;
    });
  }

  Future<void> _saveBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(key, value);
  }

  Future<void> _saveDouble(String key, double value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setDouble(key, value);
  }

  // DIY 설정 저장
  Future<void> _saveDIYSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(autoStartWorkoutKey, jsonEncode(_diySettings));
    setState(() {});
  }

  void _showDIYSettingDialog() {
    final l10n = AppLocalizations.of(context)!;

    int type = _diySettings['type'] ?? 0;
    int sets = _diySettings['sets'] ?? 3;
    int reps = _diySettings['reps'] ?? 10;
    int time = _diySettings['time'] ?? 30;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              title: Text(l10n.autoStartWorkoutSettingTitle,
                  style: const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildTypeButton(l10n.repsType, 0, type,
                              (val) => setStateDialog(() => type = val)),
                      const SizedBox(width: 10),
                      _buildTypeButton(l10n.timeType, 1, type,
                              (val) => setStateDialog(() => type = val)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (type == 0) // Reps
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        DIYOptionPicker(
                          label: l10n.setsLabel,
                          value: sets,
                          min: 1,
                          max: 9,
                          onChanged: (val) => setStateDialog(() => sets = val),
                        ),
                        DIYOptionPicker(
                          label: l10n.repsLabel,
                          value: reps,
                          min: 1,
                          max: 99,
                          onChanged: (val) => setStateDialog(() => reps = val),
                        ),
                      ],
                    )
                  else // Time
                    DIYOptionPicker(
                      label: l10n.timeLabel,
                      value: time,
                      min: 10,
                      max: 100,
                      onChanged: (val) => setStateDialog(() => time = val),
                    ),
                ],
              ),
              actions: [
                TextButton(
                  child: Text(l10n.cancel,
                      style: const TextStyle(color: Colors.grey)),
                  onPressed: () => Navigator.pop(context),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(l10n.save),
                  onPressed: () {
                    _diySettings = {
                      'type': type,
                      'sets': sets,
                      'reps': reps,
                      'time': time,
                    };
                    _saveDIYSettings();
                    Navigator.pop(context);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildTypeButton(
      String text, int value, int groupValue, ValueChanged<int> onChanged) {
    bool isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepPurple : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: isSelected ? Colors.deepPurple : Colors.grey[400]!),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    String currentSettingText = "";
    if (_diySettings['type'] == 0) {
      currentSettingText =
      "${_diySettings['sets']} ${l10n.unitSets} / ${_diySettings['reps']} ${l10n.unitReps}";
    } else {
      currentSettingText = "${_diySettings['time']} ${l10n.unitSeconds}";
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(l10n.appSettingsTitle,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1.0,
        leading: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Image.asset('assets/images/logo.png')),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
        child: ListView(
          children: [
            // 1. 자동 이동 (초기값 OFF)
            SwitchListTile(
              title: Text(l10n.autoNavigateSettingTitle),
              subtitle: Text(_autoNavigate
                  ? l10n.autoNavigateEnabledSubtitle
                  : l10n.autoNavigateDisabledSubtitle),
              value: _autoNavigate,
              onChanged: (value) {
                setState(() => _autoNavigate = value);
                _saveBool(autoNavigateKey, value);
              },
              secondary: Icon(
                  _autoNavigate
                      ? Icons.skip_next
                      : Icons.pan_tool_alt_outlined,
                  color: _autoNavigate ? Colors.deepPurple : Colors.grey),
            ),
            const Divider(height: 1),

            // 2. 자동 시작 (초기값 OFF)
            SwitchListTile(
              title: Text(l10n.autoStartExerciseTitle),
              subtitle: Text(l10n.autoStartExerciseSubtitle),
              value: _autoStart,
              onChanged: (value) {
                setState(() => _autoStart = value);
                _saveBool(autoStartKey, value);
              },
              secondary: Icon(
                  _autoStart
                      ? Icons.play_circle_fill
                      : Icons.pause_circle_outline,
                  color: _autoStart ? Colors.deepPurple : Colors.grey),
            ),

            // 3. 자동 전체화면 (초기값 OFF)
            SwitchListTile(
              title: Text(l10n.appSettingsAutoFullScreenTitle),
              subtitle: Text(l10n.appSettingsAutoFullScreenSubtitle),
              value: _autoFullScreen,
              onChanged: (value) {
                setState(() => _autoFullScreen = value);
                _saveBool(autoFullScreenKey, value);
              },
              secondary: Icon(
                  _autoFullScreen
                      ? Icons.fullscreen
                      : Icons.fullscreen_exit,
                  color: _autoFullScreen ? Colors.deepPurple : Colors.grey),
            ),

            // 4. 자동 시작 기본 운동 (DIY 설정)
            ListTile(
              leading: const Icon(Icons.timer, color: Colors.deepPurple),
              title: Text(l10n.autoStartWorkoutTitle),
              subtitle: Text(currentSettingText,
                  style: const TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold)),
              trailing: const Icon(Icons.edit),
              onTap: _showDIYSettingDialog,
              enabled: true,
            ),
            const Divider(height: 1),

            // 5. 휴식 시간
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.restDurationTitle,
                      style: const TextStyle(fontSize: 16)),
                  Text(l10n.restDurationSubtitle(_restDuration.toInt()),
                      style: TextStyle(
                          color: Colors.grey[600], fontSize: 13)),
                  Slider(
                    value: _restDuration,
                    min: 0,
                    max: 20,
                    divisions: 20,
                    label: '${_restDuration.toInt()}초',
                    onChanged: (value) =>
                        setState(() => _restDuration = value),
                    onChangeEnd: (value) =>
                        _saveDouble(restDurationKey, value),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // 6. 반복 간격
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.repIntervalTitle,
                      style: const TextStyle(fontSize: 16)),
                  Text(l10n.repIntervalSubtitle(_repInterval.toInt()),
                      style: TextStyle(
                          color: Colors.grey[600], fontSize: 13)),
                  const SizedBox(height: 12),
                  Center(
                    child: SegmentedButton<double>(
                      segments: [
                        ButtonSegment(
                            value: 1.0,
                            label: Text('1${l10n.unitSeconds}')
                        ),
                        ButtonSegment(
                            value: 2.0,
                            label: Text('2${l10n.unitSeconds}')
                        ),
                        ButtonSegment(
                            value: 3.0,
                            label: Text('3${l10n.unitSeconds}')
                        ),
                      ],
                      selected: {_repInterval},
                      onSelectionChanged: (Set<double> newSelection) {
                        setState(() => _repInterval = newSelection.first);
                        _saveDouble(repIntervalKey, newSelection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // 7. 골프 분석 설정
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16.0, vertical: 8.0),
              child: Text(
                l10n.golfAnalysisSettings,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700]),
              ),
            ),
            Consumer<GolfSettingsProvider>(
              builder: (context, provider, child) {
                return SwitchListTile(
                  title: Text(l10n.proModeTitle),
                  subtitle: Text(
                    provider.isProMode
                        ? l10n.proModeDesc
                        : l10n.amateurModeDesc,
                    style:
                    TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  value: provider.isProMode,
                  activeColor: Colors.deepPurple,
                  secondary: Icon(
                    Icons.sports_golf,
                    color: provider.isProMode
                        ? Colors.deepPurple
                        : Colors.grey,
                  ),
                  onChanged: (bool value) {
                    provider.setProMode(value);
                  },
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}