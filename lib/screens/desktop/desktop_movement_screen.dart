// lib/screens/desktop/desktop_movement_screen.dart
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/models/report_model.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/screens/movement_result_screen.dart';
import 'package:hpe/screens/video_trimmer_screen.dart';
import 'package:hpe/services/database_service.dart';
import 'package:hpe/services/desktop_video_analysis_service.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/services/server_connection_service.dart';

class DesktopMovementScreen extends StatefulWidget {
  const DesktopMovementScreen({super.key});

  @override
  State<DesktopMovementScreen> createState() => _DesktopMovementScreenState();
}

class _DesktopExerciseItem {
  final String id;
  final String label;

  const _DesktopExerciseItem(this.id, this.label);
}

class _DesktopMovementScreenState extends State<DesktopMovementScreen> {
  final DesktopVideoAnalysisService _analysisService =
      DesktopVideoAnalysisService();

  final List<_DesktopExerciseItem> _exercises = const [
    _DesktopExerciseItem('squat', 'Squat'),
    _DesktopExerciseItem('pushup', 'Push-up'),
    _DesktopExerciseItem('lunge', 'Lunge'),
    _DesktopExerciseItem('pullup', 'Pull-up'),
    _DesktopExerciseItem('situp', 'Sit-up'),
    _DesktopExerciseItem('bridge', 'Bridge'),
    _DesktopExerciseItem('burpee', 'Burpee'),
    _DesktopExerciseItem('jumping_jack', 'Jumping Jack'),
    _DesktopExerciseItem('plank', 'Plank'),
    _DesktopExerciseItem('deadlift', 'Deadlift'),
    _DesktopExerciseItem('other', 'Other'),
  ];

  File? _videoFile;
  int? _trimStartMs;
  int? _trimEndMs;
  bool _isProcessing = false;
  String? _errorMessage;

  String _selectedExerciseId = 'squat';
  String _selectedViewKey = 'front';

  MovementAnalysisResult? _analysisResult;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 360,
            color: Colors.grey.shade50,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildServerStatusCard(),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _pickVideo,
                    icon: const Icon(Icons.video_library),
                    label: Text(l10n.selectVideo),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  if (_videoFile != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _videoFile!.path.split(Platform.pathSeparator).last,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedExerciseId,
                    decoration: const InputDecoration(
                      labelText: 'Exercise',
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _exercises
                        .map((e) => DropdownMenuItem<String>(
                              value: e.id,
                              child: Text(e.label),
                            ))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedExerciseId = value);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedViewKey,
                    decoration: InputDecoration(
                      labelText: l10n.desktopViewType,
                      border: const OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'front', child: Text('Front')),
                      DropdownMenuItem(value: 'back', child: Text('Back')),
                      DropdownMenuItem(value: 'side', child: Text('Side')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedViewKey = value);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: (_videoFile != null && !_isProcessing)
                        ? _analyzeVideo
                        : null,
                    icon: _isProcessing
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.analytics),
                    label: Text(_isProcessing
                        ? l10n.desktopAnalyzing
                        : l10n.startAnalysis),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline,
                              color: Colors.red, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _buildResultPanel(l10n),
          ),
        ],
      ),
    );
  }

  Widget _buildServerStatusCard() {
    final l10n = AppLocalizations.of(context)!;
    final serverService = context.watch<ServerConnectionService>();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: serverService.isConnected
            ? Colors.green.shade50
            : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: serverService.isConnected ? Colors.green : Colors.orange),
      ),
      child: Row(
        children: [
          Icon(
            serverService.isConnected ? Icons.cloud_done : Icons.cloud_off,
            color: serverService.isConnected ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  serverService.isConnected
                      ? l10n.desktopServerConnected
                      : l10n.desktopServerDisconnected,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: serverService.isConnected
                        ? Colors.green[800]
                        : Colors.orange[800],
                  ),
                ),
                if (!serverService.isConnected)
                  Text(
                    l10n.desktopServerGuide,
                    style: TextStyle(fontSize: 11, color: Colors.orange[700]),
                  ),
              ],
            ),
          ),
          if (!serverService.isConnected)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => serverService.checkNow(),
              tooltip: 'Retry connection',
            ),
        ],
      ),
    );
  }

  Widget _buildResultPanel(AppLocalizations l10n) {
    if (_analysisResult == null) {
      return Center(
        child: Card(
          color: Colors.deepPurple.shade50,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.info_outline,
                    size: 40, color: Colors.deepPurple),
                const SizedBox(height: 12),
                Text(l10n.desktopHowToUse,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  '1. ${l10n.selectVideo}\n2. ${l10n.startAnalysis}\n3. ${l10n.checkResult}',
                  style: TextStyle(color: Colors.grey[700], height: 1.6),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }

    final sortedKeys = _sortAngleKeys(_analysisResult!.minAngles.keys.toList());

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.desktopAngleMeasurements,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildAngleTable(sortedKeys, l10n),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _openResultReport,
            icon: const Icon(Icons.description),
            label: Text(l10n.checkResult),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAngleTable(List<String> keys, AppLocalizations l10n) {
    final rows = keys.map((key) {
      final minValue = _analysisResult!.minAngles[key];
      final maxValue = _analysisResult!.maxAngles[key];
      return DataRow(cells: [
        DataCell(Text(_getAngleDisplayName(key, l10n),
            style: const TextStyle(fontSize: 12))),
        DataCell(Text(_formatAngleValue(l10n, key, minValue),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
        DataCell(Text(_formatAngleValue(l10n, key, maxValue),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
      ]);
    }).toList();

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DataTable(
        columnSpacing: 16,
        headingRowColor:
            WidgetStateColor.resolveWith((_) => Colors.deepPurple.shade50),
        columns: const [
          DataColumn(label: Text('Angle')),
          DataColumn(label: Text('Min'), numeric: true),
          DataColumn(label: Text('Max'), numeric: true),
        ],
        rows: rows,
      ),
    );
  }

  Future<void> _pickVideo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: false,
    );
    if (result == null || result.files.single.path == null) return;

    final pickedFile = File(result.files.single.path!);
    final trimResult = await _openVideoTrimmer(pickedFile);
    if (trimResult == null) return;

    setState(() {
      _videoFile = trimResult.file;
      _trimStartMs = trimResult.trimStartMs;
      _trimEndMs = trimResult.trimEndMs;
      _analysisResult = null;
      _errorMessage = null;
    });
  }

  Future<VideoTrimResult?> _openVideoTrimmer(File originalFile) async {
    try {
      return await Navigator.push<VideoTrimResult?>(
        context,
        MaterialPageRoute(
          builder: (context) => VideoTrimmerScreen(file: originalFile),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _errorMessage = 'Video trim failed: $e');
      }
      return null;
    }
  }

  AnalysisViewType _getSelectedViewType() {
    switch (_selectedViewKey) {
      case 'back':
        return AnalysisViewType.movementBack;
      case 'side':
        return AnalysisViewType.movementSide;
      case 'front':
      default:
        return AnalysisViewType.movementFront;
    }
  }

  Future<void> _analyzeVideo() async {
    if (_videoFile == null) return;
    final serverService = context.read<ServerConnectionService>();
    if (!serverService.isConnected) {
      setState(() => _errorMessage = 'Server is not connected.');
      return;
    }

    setState(() {
      _isProcessing = true;
      _errorMessage = null;
    });

    try {
      final result = await _analysisService.analyzeVideo(
        videoPath: _videoFile!.path,
        viewType: _getSelectedViewType(),
        exerciseId: _selectedExerciseId,
        serverUrl: serverService.serverUrl,
        l10n: AppLocalizations.of(context)!,
        fps: 5,
        trimStartMs: _trimStartMs,
        trimEndMs: _trimEndMs,
      );

      if (!mounted) return;

      if (result == null) {
        setState(() =>
            _errorMessage = AppLocalizations.of(context)!.videoAnalysisFailed);
      } else {
        setState(() => _analysisResult = result);
      }
    } catch (e) {
      if (mounted) {
        final message = e is StateError ? e.message : 'Analysis failed: $e';
        setState(() => _errorMessage = message);
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _openResultReport() async {
    if (_analysisResult == null) return;
    final l10n = AppLocalizations.of(context)!;

    final patientInfo = await _showPatientInfoDialog(l10n);
    if (patientInfo == null) return;

    final exerciseLabel =
        _exercises.firstWhere((e) => e.id == _selectedExerciseId).label;
    final report = Report(
      title: '$exerciseLabel;${patientInfo.name};${patientInfo.sex}',
      date: DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
      analysisType: _selectedExerciseId,
      analysisData: jsonEncode(_analysisResult!.toJson()),
    );

    await DatabaseService.instance.create(report);

    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MovementResultScreen(
          analysisResult: _analysisResult!,
          patientName: patientInfo.name,
          patientSex: patientInfo.sex,
          exerciseName: exerciseLabel,
        ),
      ),
    );
  }

  Future<_PatientInfo?> _showPatientInfoDialog(AppLocalizations l10n) async {
    final nameController = TextEditingController();
    String selectedSex = l10n.male;

    return showDialog<_PatientInfo>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(l10n.reportInfoInputTitle),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: l10n.nameLabel,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(l10n.sexLabel,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Radio<String>(
                          value: l10n.male,
                          groupValue: selectedSex,
                          onChanged: (value) =>
                              setState(() => selectedSex = value ?? l10n.male),
                        ),
                        Text(l10n.male),
                        const SizedBox(width: 16),
                        Radio<String>(
                          value: l10n.female,
                          groupValue: selectedSex,
                          onChanged: (value) => setState(
                              () => selectedSex = value ?? l10n.female),
                        ),
                        Text(l10n.female),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(null),
                  child: Text(l10n.cancel),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty) return;
                    Navigator.of(context).pop(
                      _PatientInfo(nameController.text.trim(), selectedSex),
                    );
                  },
                  child: Text(l10n.createPdf),
                ),
              ],
            );
          },
        );
      },
    );
  }

  String _getAngleDisplayName(String key, AppLocalizations l10n) {
    final Map<String, String> names = {
      // 수평(Level) 각도
      'HeadLevel': l10n.headLevel,
      'EEA(eye)': l10n.eyeLevel,
      'AAA(ear)': l10n.earLevel,
      'MMA': l10n.mouthLevel,
      'SSA': l10n.shoulderLevel,
      'EEA(elbow)': l10n.elbowLevel,
      'WWA': l10n.wristLevel,
      'HHA': l10n.hipLevel,
      'KKA': l10n.kneeLevel,
      'AAA(ankle)': l10n.ankleLevel,
      'FFA': l10n.footLevel,
      // 관절(3점) 각도
      'WESA': l10n.elbowAngle,
      'ESHA': l10n.shoulderAngle,
      'SHKA': l10n.hipAngle,
      'HHK': l10n.hipAddAbd,
      'HKAA': l10n.kneeAngle,
      'KVA': l10n.kneeAlignment,
      'Q_ANGLE': l10n.qAngle,
      'KAFA': l10n.ankleAngle,
      'KAFA(AA)': l10n.ankleAngleAA,
      'KAHA': l10n.ankleHeelAngle,
      'AHA': l10n.heelAlignment,
      'FA': l10n.footDirection,
      // 척추/자세 각도
      'CVA': l10n.cvaName,
      'CMA': l10n.cmaName,
      'CLA': l10n.claName,
      'TKA': l10n.tkaName,
      'LLA': l10n.lumbarLordosis,
      'PTA': l10n.pelvicTilt,
      'NMA': l10n.nmaName,
      'ASA': l10n.asaName,
      'HNA': l10n.hnaName,
      'HAA': l10n.haaName,
      'VA(norse)': l10n.noseEarAngle,
      'PelvicTilt': l10n.pelvicTiltPosterior,
      'SwayRatio': l10n.swayRatio,
      'FemurRotation': l10n.femurRotation,
      'KneePosition': l10n.kneePosition,
      'HeelRise': l10n.heelRise,
      'SLR_Angle': l10n.slrTest,
      // 골프/움직임 각도
      'Spine Forward Tilt': l10n.spineForwardTilt,
      'Knee Flex': l10n.kneeFlex,
      'Shoulder Turn': l10n.shoulderTurn,
      'Hip Turn': l10n.hipTurn,
      'X-Factor': 'X-Factor',
      'Hip Rotation': l10n.hipRotationAxis,
      'Shoulder Rotation': l10n.shoulderRotationAxis,
      'Shoulder Tilt': l10n.shoulderTilt,
      'Hip Tilt': l10n.hipTilt,
      'Hip Lateral Shift': l10n.hipLateralShift,
    };
    final baseKey = key.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');
    final displayName = names[baseKey] ?? key;
    if (key.endsWith('_LEFT')) return '$displayName (${l10n.left})';
    if (key.endsWith('_RIGHT')) return '$displayName (${l10n.right})';
    return displayName;
  }

  String _formatAngleValue(AppLocalizations l10n, String key, double? value) {
    if (value == null) return 'N/A';

    if (key.contains('Level') ||
        key.contains('EEA(eye)') ||
        key.contains('AAA(ear)') ||
        key.contains('MMA') ||
        key.contains('SSA') ||
        key.contains('EEA(elbow)') ||
        key.contains('WWA') ||
        key.contains('HHA') ||
        key.contains('KKA') ||
        (key.contains('AAA(ankle)') && !key.contains('Heel')) ||
        key.contains('FFA')) {
      String comparisonText = '';
      if (value > 1.0)
        comparisonText = ' (R > L)';
      else if (value < -1.0) comparisonText = ' (L > R)';
      return '${value.abs().toStringAsFixed(1)} deg$comparisonText';
    }

    if (key.contains('AHA')) {
      if (value == 1.0) return l10n.outside;
      if (value == -1.0) return l10n.inside;
      return l10n.neutral;
    }

    return '${value.toStringAsFixed(1)} deg';
  }

  List<String> _sortAngleKeys(List<String> keys) {
    const order = ['WESA', 'ESHA', 'SHKA', 'HKAA', 'KAFA'];
    final sorted = <String>[];
    for (final k in order) {
      if (keys.contains(k)) sorted.add(k);
    }
    final remaining = keys.where((k) => !sorted.contains(k)).toList()..sort();
    sorted.addAll(remaining);
    return sorted;
  }
}

class _PatientInfo {
  final String name;
  final String sex;

  _PatientInfo(this.name, this.sex);
}
