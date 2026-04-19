// lib/screens/desktop/desktop_sls_screen.dart
// Windows 데스크톱 SLS(Single Leg Stance) 분석 입력 화면.
//
// 흐름:
//  1) 좌측: 검사 메타 입력 폼 (연령/측정측/눈조건/촬영각도/주호소)
//  2) 중앙 상단: 비디오 파일 선택
//  3) 중앙 하단: "분석 시작" → 진행률 표시 → 완료 시 결과 화면으로 네비게이트
//
// 의존성:
//  - ServerConnectionService (로컬 MediaPipe 서버 상태 확인)
//  - SLSAnalysisService (오케스트레이터)
//  - ClaudeApiConfig (API 키/프록시 설정 안내)

import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:hpe/models/report_model.dart';
import 'package:hpe/models/sls_analysis_result.dart';
import 'package:hpe/screens/desktop/desktop_sls_result_screen.dart';
import 'package:hpe/services/database_service.dart';
import 'package:hpe/services/server_connection_service.dart';
import 'package:hpe/services/sls/claude_api_service.dart';
import 'package:hpe/services/sls/sls_analysis_service.dart';
import 'package:hpe/services/sls/sls_prompt_builder.dart';

class DesktopSlsScreen extends StatefulWidget {
  const DesktopSlsScreen({super.key});

  @override
  State<DesktopSlsScreen> createState() => _DesktopSlsScreenState();
}

class _DesktopSlsScreenState extends State<DesktopSlsScreen> {
  final SLSAnalysisService _service = SLSAnalysisService();

  // ── 입력 폼 state ──
  final _formKey = GlobalKey<FormState>();
  final _ageCtrl = TextEditingController(text: '40');
  final _patientIdCtrl = TextEditingController();
  final _complaintCtrl = TextEditingController();
  final _diagnosisCtrl = TextEditingController();
  String _gender = '미입력';
  SLSStanceSide _stanceSide = SLSStanceSide.left;
  SLSEyeCondition _eyeCondition = SLSEyeCondition.open;
  SLSCameraAngle _cameraAngle = SLSCameraAngle.posterior;

  File? _videoFile;

  // ── 분석 진행 state ──
  bool _isAnalyzing = false;
  double _progress = 0.0;
  String _progressMessage = '';
  SLSAnalysisStage? _stage;
  String? _errorMessage;

  @override
  void dispose() {
    _ageCtrl.dispose();
    _patientIdCtrl.dispose();
    _complaintCtrl.dispose();
    _diagnosisCtrl.dispose();
    _service.dispose();
    super.dispose();
  }

  // ══════════════════════════════════════════════════════════════
  //  UI
  // ══════════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // 좌측 입력 폼
          Container(
            width: 380,
            color: Colors.grey.shade50,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildServerStatusCard(),
                    const SizedBox(height: 12),
                    _buildAiStatusCard(),
                    const SizedBox(height: 20),
                    _sectionLabel('환자 정보'),
                    TextFormField(
                      controller: _patientIdCtrl,
                      decoration: const InputDecoration(
                        labelText: '환자 ID (선택, 익명화됨)',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _ageCtrl,
                            decoration: const InputDecoration(
                              labelText: '연령 *',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) {
                              final n = int.tryParse(v ?? '');
                              if (n == null || n <= 0 || n > 120) {
                                return '유효한 연령을 입력';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: _gender,
                            decoration: const InputDecoration(
                              labelText: '성별',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            items: const ['미입력', '남성', '여성']
                                .map((g) =>
                                    DropdownMenuItem(value: g, child: Text(g)))
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _gender = v ?? '미입력'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _complaintCtrl,
                      decoration: const InputDecoration(
                        labelText: '주 호소 (선택)',
                        hintText: '예: 우측 보행 시 통증',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _diagnosisCtrl,
                      decoration: const InputDecoration(
                        labelText: '진단명 (선택)',
                        hintText: '예: 우측 고관절 OA',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _sectionLabel('검사 조건'),
                    _buildSegmented<SLSStanceSide>(
                      label: '지지다리',
                      value: _stanceSide,
                      options: const [
                        (SLSStanceSide.left, '좌측'),
                        (SLSStanceSide.right, '우측'),
                      ],
                      onChanged: (v) => setState(() => _stanceSide = v),
                    ),
                    const SizedBox(height: 10),
                    _buildSegmented<SLSEyeCondition>(
                      label: '눈 조건',
                      value: _eyeCondition,
                      options: const [
                        (SLSEyeCondition.open, '뜨고 (EO)'),
                        (SLSEyeCondition.closed, '감고 (EC)'),
                      ],
                      onChanged: (v) => setState(() => _eyeCondition = v),
                    ),
                    const SizedBox(height: 10),
                    _buildSegmented<SLSCameraAngle>(
                      label: '촬영 각도',
                      value: _cameraAngle,
                      options: const [
                        (SLSCameraAngle.posterior, '후방'),
                        (SLSCameraAngle.anterior, '전방'),
                        (SLSCameraAngle.sagittal, '측면'),
                      ],
                      onChanged: (v) => setState(() => _cameraAngle = v),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const VerticalDivider(width: 1),
          // 우측 영상 선택 + 분석 실행 영역
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'SLS 한다리 서기 검사',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '균형·골반·몸통·무릎 정렬 + 보상 패턴을 Claude AI 가 임상 수준으로 분석합니다.',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 16),
                  _buildVideoPickerCard(),
                  const SizedBox(height: 16),
                  if (_errorMessage != null) _buildErrorCard(),
                  if (_isAnalyzing) _buildProgressCard(),
                  const Spacer(),
                  _buildAnalyzeButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── 위젯 조각들 ────────────────────────────────────────────────

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      );

  Widget _buildServerStatusCard() {
    final server = context.watch<ServerConnectionService>();
    final ok = server.isConnected;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: (ok ? Colors.green : Colors.red).withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ok ? Colors.green : Colors.red),
      ),
      child: Row(
        children: [
          Icon(ok ? Icons.check_circle : Icons.error,
              color: ok ? Colors.green : Colors.red, size: 18),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              ok
                  ? '로컬 AI 서버 연결됨 (포즈 감지 가능)'
                  : '로컬 AI 서버 미연결 — 앱 재시작 필요',
              style: TextStyle(
                  fontSize: 12,
                  color: ok ? Colors.green.shade800 : Colors.red.shade800),
            ),
          ),
        ],
      ),
    );
  }

  /// AI 설정 상태 표시 카드 (읽기 전용).
  /// 편집은 설정 화면(⚙️)에서만 가능 — SLS 화면에 중복 설정 UI 없음.
  Widget _buildAiStatusCard() {
    return FutureBuilder<(LlmProvider, bool)>(
      future: _loadAiStatus(),
      builder: (context, snap) {
        final provider   = snap.data?.$1 ?? LlmProvider.claude;
        final configured = snap.data?.$2 ?? false;

        final providerLabel = switch (provider) {
          LlmProvider.gemini => 'Gemini',
          LlmProvider.openai => 'OpenAI',
          LlmProvider.claude => 'Claude',
        };
        final statusColor = configured ? Colors.deepPurple : Colors.orange;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: statusColor.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              Icon(
                configured ? Icons.auto_awesome : Icons.warning_amber,
                color: statusColor,
                size: 16,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  configured
                      ? 'AI 설정됨 ($providerLabel)'
                      : 'AI 미설정 — 좌측 메뉴 ⚙️ 설정에서 API 키를 입력하세요',
                  style: TextStyle(
                    fontSize: 12,
                    color: statusColor.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<(LlmProvider, bool)> _loadAiStatus() async {
    final provider = await ClaudeApiConfig.getProvider();
    final configured = switch (provider) {
      LlmProvider.gemini => (await ClaudeApiConfig.getGeminiApiKey())?.isNotEmpty == true,
      LlmProvider.openai => (await ClaudeApiConfig.getOpenAiApiKey())?.isNotEmpty == true,
      LlmProvider.claude =>
        (await ClaudeApiConfig.getApiKey())?.isNotEmpty == true ||
        (await ClaudeApiConfig.getProxyUrl())?.isNotEmpty == true,
    };
    return (provider, configured);
  }

  Widget _buildSegmented<T>({
    required String label,
    required T value,
    required List<(T, String)> options,
    required ValueChanged<T> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Wrap(
          spacing: 6,
          children: options
              .map((o) => ChoiceChip(
                    label: Text(o.$2, style: const TextStyle(fontSize: 12)),
                    selected: value == o.$1,
                    onSelected: (_) => onChanged(o.$1),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildVideoPickerCard() {
    final v = _videoFile;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.video_file, size: 32, color: Colors.deepPurple),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  v == null ? '비디오 파일 없음' : v.path.split(Platform.pathSeparator).last,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  v == null
                      ? '.mp4 / .mov / .avi 등 지원'
                      : '${(v.lengthSync() / 1024 / 1024).toStringAsFixed(1)} MB',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: _isAnalyzing ? null : _pickVideo,
            icon: const Icon(Icons.folder_open, size: 18),
            label: Text(v == null ? '비디오 선택' : '변경'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.red),
          const SizedBox(width: 8),
          Expanded(
            child: Text(_errorMessage ?? '',
                style: TextStyle(color: Colors.red.shade900)),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: 10),
              Text(_stageName(_stage),
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: _progress),
          const SizedBox(height: 6),
          Text(_progressMessage,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
        ],
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    final canRun = _videoFile != null && !_isAnalyzing;
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: canRun ? _runAnalysis : null,
        icon: _isAnalyzing
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white))
            : const Icon(Icons.auto_awesome),
        label: Text(
          _isAnalyzing ? '분석 중...' : 'SLS 분석 시작 (Claude AI)',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  동작
  // ══════════════════════════════════════════════════════════════

  Future<void> _pickVideo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: false,
    );
    if (result == null || result.files.isEmpty) return;
    final path = result.files.single.path;
    if (path == null) return;
    setState(() {
      _videoFile = File(path);
      _errorMessage = null;
    });
  }


  Future<void> _runAnalysis() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final video = _videoFile;
    if (video == null) return;

    setState(() {
      _isAnalyzing = true;
      _errorMessage = null;
      _progress = 0.0;
      _progressMessage = '준비 중...';
      _stage = null;
    });

    final meta = SLSRequestMeta(
      appVersion: '1.0.1',
      os: Platform.isWindows
          ? 'Windows'
          : Platform.isMacOS
              ? 'macOS'
              : 'Linux',
      timestampIso8601: DateTime.now().toUtc().toIso8601String(),
      patientId: _patientIdCtrl.text.trim().isEmpty
          ? null
          : _patientIdCtrl.text.trim(),
      age: int.parse(_ageCtrl.text.trim()),
      gender: _gender,
      chiefComplaint: _complaintCtrl.text.trim(),
      diagnosis: _diagnosisCtrl.text.trim(),
      cameraAngle: _cameraAngle,
      stanceSide: _stanceSide,
      eyeCondition: _eyeCondition,
      language: '한국어',
    );

    try {
      final result = await _service.analyze(
        videoPath: video.path,
        meta: meta,
        onProgress: (stage, p, msg) {
          if (!mounted) return;
          setState(() {
            _stage = stage;
            _progress = p;
            _progressMessage = msg;
          });
        },
      );

      // DB 영속화
      await _persistResult(result, video.path, meta);

      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) =>
              DesktopSlsResultScreen(result: result, videoPath: video.path),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = '분석 실패: $e');
    } finally {
      if (mounted) setState(() => _isAnalyzing = false);
    }
  }

  Future<void> _persistResult(
      SLSAnalysisResult result, String videoPath, SLSRequestMeta meta) async {
    try {
      final now = DateTime.now();
      final dateStr = DateFormat('yyyy-MM-dd HH:mm').format(now);
      final fileName = videoPath.split(Platform.pathSeparator).last;
      final title =
          'SLS 검사;${meta.patientId ?? "환자미지정"};${meta.stanceSideText}측 ${meta.eyeConditionText}';

      final dataMap = {
        'sls_result': result.toJson(),
        'meta': {
          'video_path': videoPath,
          'video_name': fileName,
          'age': meta.age,
          'gender': meta.gender,
          'stance_side': meta.stanceSideText,
          'eye_condition': meta.eyeConditionText,
          'camera_angle': meta.cameraAngleText,
          'chief_complaint': meta.chiefComplaint,
          'diagnosis': meta.diagnosis,
        },
      };

      await DatabaseService.instance.database.then((db) async {
        await db.insert('reports', Report(
          title: title,
          date: dateStr,
          analysisType: 'sls',
          analysisData: jsonEncode(dataMap),
        ).toMap());
      });
    } catch (e) {
      // 저장 실패는 사용자 흐름을 막지 않음 (분석 결과 자체는 보여줌).
      debugPrint('[DesktopSlsScreen] DB persist failed: $e');
    }
  }

  String _stageName(SLSAnalysisStage? stage) {
    return switch (stage) {
      SLSAnalysisStage.poseDetection => '1/5 · 포즈 감지',
      SLSAnalysisStage.metricsCalculation => '2/5 · 정량 지표 계산',
      SLSAnalysisStage.promptBuilding => '3/5 · 해석 요청 구성',
      SLSAnalysisStage.llmRequest => '4/5 · AI 해석 요청',
      SLSAnalysisStage.parsing => '5/5 · 결과 파싱',
      SLSAnalysisStage.done => '완료',
      null => '준비 중',
    };
  }
}
