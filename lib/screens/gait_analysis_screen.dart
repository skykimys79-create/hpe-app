// lib/screens/gait_analysis_screen.dart
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'package:hpe/models/gait_analysis_result.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/models/report_model.dart';
import 'package:hpe/providers/movement_analysis_provider.dart';
import 'package:hpe/providers/subscription_provider.dart';
import 'package:hpe/services/database_service.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/services/video_analysis_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:camera/camera.dart';
import 'camera_screen.dart';
import 'gait_result_screen.dart';
import 'package:hpe/screens/video_trimmer_screen.dart';

class GaitAnalysisScreen extends StatefulWidget {
  final String title;
  final List<String> bottomImagePaths;

  const GaitAnalysisScreen({
    super.key,
    required this.title,
    required this.bottomImagePaths,
  });

  @override
  State<GaitAnalysisScreen> createState() => _GaitAnalysisScreenState();
}

class _GaitAnalysisScreenState extends State<GaitAnalysisScreen> {
  final ImagePicker _picker = ImagePicker();
  int _selectedBottomImageIndex = 0;
  bool _isProcessing = false;
  List<CameraDescription>? _cameras;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      WidgetsFlutterBinding.ensureInitialized();
      _cameras = await availableCameras();
    } on CameraException catch (e) {
      debugPrint('Error initializing camera: ${e.code}\n${e.description}');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('카메라를 초기화할 수 없습니다: ${e.description}')),
        );
      }
    }
  }

  AnalysisViewType _getAnalysisTypeFromPath(String path) {
    if (path.contains('gait_front')) return AnalysisViewType.gaitFront;
    if (path.contains('gait_back')) return AnalysisViewType.gaitBack;
    if (path.contains('gait_rside') || path.contains('gait_lside'))
      return AnalysisViewType.gaitSide;
    return AnalysisViewType.gaitSide; // Default
  }

  Future<void> _processVideoWithTrimmer(File originalFile) async {
    if (!mounted) return;

    final VideoTrimResult? trimResult = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoTrimmerScreen(file: originalFile),
      ),
    );

    if (trimResult != null) {
      await _analyzeVideoFile(
        trimResult.file.path,
        trimStartMs: trimResult.trimStartMs,
        trimEndMs: trimResult.trimEndMs,
      );
    }
  }

  Future<void> _analyzeVideoFile(
    String videoPath, {
    int? trimStartMs,
    int? trimEndMs,
  }) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() => _isProcessing = true);
    final scaffoldContext = ScaffoldMessenger.of(context);

    try {
      final provider =
          Provider.of<MovementAnalysisProvider>(context, listen: false);
      final viewName = widget.bottomImagePaths[_selectedBottomImageIndex];
      final viewType = _getAnalysisTypeFromPath(viewName);
      final videoAnalysisService = VideoAnalysisService();

      final result = await videoAnalysisService.processVideo(
        videoPath,
        viewType,
        l10n,
        trimStartMs: trimStartMs,
        trimEndMs: trimEndMs,
      );

      if (result != null) {
        provider.updateViewData(viewName, File(videoPath), result);
      } else {
        if (mounted) {
          scaffoldContext.showSnackBar(
            SnackBar(content: Text(l10n.videoAnalysisFailed)),
          );
        }
      }
    } catch (e) {
      debugPrint("Gait video analysis failed: $e");
      if (mounted) {
        scaffoldContext.showSnackBar(
          SnackBar(content: Text(l10n.videoAnalysisError(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _pickVideoFromGallery() async {
    final XFile? videoFile =
        await _picker.pickVideo(source: ImageSource.gallery);
    if (videoFile == null || !mounted) return;

    final localVideoFile = await _materializePickedVideo(videoFile);
    if (!mounted) return;
    if (localVideoFile == null) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.trimError)),
      );
      return;
    }

    await _processVideoWithTrimmer(localVideoFile);
  }

  Future<File?> _materializePickedVideo(XFile pickedVideo) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final extension = p.extension(pickedVideo.path).isNotEmpty
          ? p.extension(pickedVideo.path)
          : '.mp4';
      final localPath = p.join(
        tempDir.path,
        'gallery_${DateTime.now().microsecondsSinceEpoch}$extension',
      );

      await pickedVideo.saveTo(localPath);
      final savedFile = File(localPath);
      if (await savedFile.exists() && await savedFile.length() > 0) {
        return savedFile;
      }

      if (pickedVideo.path.isNotEmpty) {
        final sourceFile = File(pickedVideo.path);
        if (await sourceFile.exists()) {
          final copiedFile = await sourceFile.copy(localPath);
          if (await copiedFile.length() > 0) {
            return copiedFile;
          }
        }
      }
    } catch (e) {
      debugPrint('Failed to materialize picked video: $e');
    }
    return null;
  }

  Future<void> _navigateToCameraScreen() async {
    if (_cameras == null || _cameras!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('사용 가능한 카메라가 없습니다.')),
      );
      return;
    }
    final String? videoPath = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => CameraScreen(
          cameras: _cameras!,
          captureMode: CaptureMode.video,
        ),
      ),
    );
    if (videoPath != null && mounted) {
      await _processVideoWithTrimmer(File(videoPath));
    }
  }

  Future<void> _showVideoSourceDialog() async {
    if (_isProcessing || !mounted) return;
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: Text(l10n.selectVideo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.videocam),
              title: Text(l10n.takeVideoWithCamera),
              onTap: () {
                Navigator.pop(dialogContext);
                _navigateToCameraScreen();
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: Text(l10n.selectVideoFromGallery),
              onTap: () {
                Navigator.pop(dialogContext);
                _pickVideoFromGallery();
              },
            ),
          ],
        ),
      ),
    );
  }

  MovementAnalysisResult _mergeAnalysisResults(
      Map<AnalysisViewType, MovementAnalysisResult> results) {
    // 1. 기준이 될 결과 선택 (Side > Front > Back 순서로 우선순위)
    final baseResult = results[AnalysisViewType.gaitSide] ??
        results[AnalysisViewType.gaitFront] ??
        results[AnalysisViewType.gaitBack]!;

    if (baseResult.gaitCycles == null || baseResult.gaitCycles!.isEmpty) {
      return baseResult;
    }

    // 2. 사이클 병합
    final List<GaitCycleResult> mergedCycles = [];

    for (final baseCycle in baseResult.gaitCycles!) {
      final String foot = baseCycle.foot;
      final Map<GaitPhase, GaitPhaseResult> newPhases = {};

      // [New Added] 그래프 데이터 병합을 위한 맵 초기화 (기준 사이클 데이터로 시작)
      final Map<String, List<double>> mergedGraphData =
          Map.from(baseCycle.graphData);

      // 각 Phase별로 다른 뷰의 데이터 병합
      baseCycle.phases.forEach((phaseKind, basePhaseResult) {
        final Map<String, double?> mergedAngles =
            Map.from(basePhaseResult.instantaneousAngles);

        // Front 뷰 데이터 병합
        if (results.containsKey(AnalysisViewType.gaitFront)) {
          final frontRes = results[AnalysisViewType.gaitFront]!;
          final frontCycle =
              frontRes.gaitCycles?.firstWhereOrNull((c) => c.foot == foot);
          if (frontCycle != null) {
            // 1) Phase(순간 각도) 병합
            if (frontCycle.phases.containsKey(phaseKind)) {
              mergedAngles
                  .addAll(frontCycle.phases[phaseKind]!.instantaneousAngles);
            }
            // 2) [New Added] GraphData(전체 프레임 각도) 병합 (루프 밖에서 한 번만 해도 되지만, 안전하게 체크)
            frontCycle.graphData.forEach((key, value) {
              if (!mergedGraphData.containsKey(key)) {
                mergedGraphData[key] = value;
              }
            });
          }
        }

        // Back 뷰 데이터 병합
        if (results.containsKey(AnalysisViewType.gaitBack)) {
          final backRes = results[AnalysisViewType.gaitBack]!;
          final backCycle =
              backRes.gaitCycles?.firstWhereOrNull((c) => c.foot == foot);
          if (backCycle != null) {
            // 1) Phase(순간 각도) 병합
            if (backCycle.phases.containsKey(phaseKind)) {
              mergedAngles
                  .addAll(backCycle.phases[phaseKind]!.instantaneousAngles);
            }
            // 2) [New Added] GraphData(전체 프레임 각도) 병합
            backCycle.graphData.forEach((key, value) {
              if (!mergedGraphData.containsKey(key)) {
                mergedGraphData[key] = value;
              }
            });
          }
        }

        // 병합된 PhaseResult 생성
        newPhases[phaseKind] = GaitPhaseResult(
          frameIndex: basePhaseResult.frameIndex,
          timestampMs: basePhaseResult.timestampMs,
          imagePath: basePhaseResult.imagePath,
          instantaneousAngles: mergedAngles,
        );
      });

      mergedCycles.add(GaitCycleResult(
        foot: foot,
        cycleDuration: baseCycle.cycleDuration,
        phases: newPhases,
        kneeAngles: baseCycle.kneeAngles,
        ankleAngles: baseCycle.ankleAngles,
        hipAngles: baseCycle.hipAngles,
        footAngles: baseCycle.footAngles,
        graphData: mergedGraphData, // [New Added] 여기가 핵심입니다! 병합된 graphData 전달
      ));
    }

    // 3. 최종 병합 결과 반환
    return MovementAnalysisResult(
      videoDuration: baseResult.videoDuration,
      analyzedFrameCount: baseResult.analyzedFrameCount,
      minAngles: baseResult.minAngles,
      maxAngles: baseResult.maxAngles,
      thumbnailPath: baseResult.thumbnailPath,
      paintedThumbnailPath: baseResult.paintedThumbnailPath,
      minAngleFramePaths: baseResult.minAngleFramePaths,
      maxAngleFramePaths: baseResult.maxAngleFramePaths,
      minAnglePoses: baseResult.minAnglePoses,
      maxAnglePoses: baseResult.maxAnglePoses,
      gaitSummary: baseResult.gaitSummary,
      gaitCycles: mergedCycles,
      movementCycles: baseResult.movementCycles,
      golfResult: baseResult.golfResult,
    );
  }

  Future<void> _showResults(BuildContext scaffoldContext) async {
    final provider =
        Provider.of<MovementAnalysisProvider>(context, listen: false);
    final l10n = AppLocalizations.of(scaffoldContext)!;

    // 모든 분석 결과 수집
    final Map<AnalysisViewType, MovementAnalysisResult> resultsByView = {};
    provider.viewData.forEach((path, data) {
      if (data.analysisResult != null) {
        final viewType = _getAnalysisTypeFromPath(path);
        resultsByView[viewType] = data.analysisResult!;
      }
    });

    if (resultsByView.isEmpty) {
      ScaffoldMessenger.of(scaffoldContext).showSnackBar(
        SnackBar(content: Text(l10n.pleaseAnalyzeAtLeastOneVideo)),
      );
      return;
    }

    // 결과 병합
    final MovementAnalysisResult finalResult =
        _mergeAnalysisResults(resultsByView);

    if (finalResult.gaitSummary == null) {
      ScaffoldMessenger.of(scaffoldContext).showSnackBar(
        SnackBar(content: Text(l10n.videoAnalysisFailed)),
      );
      return;
    }

    final bool? infoSubmitted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => _PatientInfoDialog(provider: provider),
    );

    if (infoSubmitted != true || !mounted) return;

    setState(() => _isProcessing = true);

    try {
      final String analysisDataJson = jsonEncode(finalResult.toJson());
      final String patientName = provider.patientName ?? l10n.unknown;
      String rawSex = provider.patientSex ?? 'Male';
      String displaySex = rawSex;
      if (rawSex == 'Male' || rawSex == '남성')
        displaySex = l10n.male;
      else if (rawSex == 'Female' || rawSex == '여성') displaySex = l10n.female;

      final String analysisType = 'gait';
      final String newTitle = '${l10n.gaitAnalysis};$patientName;$displaySex';

      final report = Report(
        title: newTitle,
        date: DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
        analysisType: analysisType,
        analysisData: analysisDataJson,
      );

      await DatabaseService.instance.create(report);

      if (mounted) {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GaitResultScreen(
              analysisResult: finalResult,
              patientName: patientName,
              patientSex: displaySex,
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("결과 저장 또는 화면 이동 실패: $e");
      if (mounted) {
        ScaffoldMessenger.of(scaffoldContext).showSnackBar(
          SnackBar(content: Text('결과 처리 중 오류 발생: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer2<MovementAnalysisProvider, SubscriptionProvider>(
      builder: (context, provider, subscriptionProvider, child) {
        final currentPath = widget.bottomImagePaths[_selectedBottomImageIndex];
        final currentViewData = provider.viewData[currentPath];
        final thumbnailPath =
            currentViewData?.analysisResult?.paintedThumbnailPath ??
                currentViewData?.analysisResult?.thumbnailPath;

        final isPro = subscriptionProvider.isProUser;
        final bool isFront =
            currentPath.contains('gait_front') || currentPath.contains('front');
        final bool isPdf = currentPath.contains('pdf_logo');
        final bool isLocked = !isPro && !isFront && !isPdf;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text(widget.title,
                style: const TextStyle(
                    color: Colors.black, fontWeight: FontWeight.bold)),
            backgroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.black),
            elevation: 1.0,
            centerTitle: true,
            leading: IconButton(
              icon: Padding(
                padding: const EdgeInsets.all(5.0),
                child:
                    Image.asset('assets/images/logo.png', fit: BoxFit.contain),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          body: Builder(
            builder: (BuildContext scaffoldContext) {
              return SafeArea(
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(scaffoldContext).size.height -
                          AppBar().preferredSize.height -
                          MediaQuery.of(scaffoldContext).padding.top -
                          MediaQuery.of(scaffoldContext).padding.bottom -
                          80,
                    ),
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (isLocked) {
                                subscriptionProvider.showPaywall();
                              } else {
                                _showVideoSourceDialog();
                              }
                            },
                            child: Container(
                              color: Colors.white,
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 20, horizontal: 16),
                              child: isLocked
                                  ? _buildLockedView(l10n, subscriptionProvider)
                                  : (thumbnailPath != null &&
                                          File(thumbnailPath).existsSync()
                                      ? InteractiveViewer(
                                          child: Image.file(
                                            File(thumbnailPath),
                                            fit: BoxFit.contain,
                                          ),
                                        )
                                      : _buildUploadPrompt()),
                            ),
                          ),
                          if (_isProcessing)
                            Positioned.fill(
                              child: Container(
                                color: Colors.black.withOpacity(0.5),
                                child: Center(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.7),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: _PulsingText(
                                      text: l10n.analyzingMessage,
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 16),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          bottomNavigationBar: Builder(builder: (BuildContext scaffoldContext) {
            return _buildBottomBar(
                provider, subscriptionProvider, scaffoldContext);
          }),
        );
      },
    );
  }

  Widget _buildLockedView(
      AppLocalizations l10n, SubscriptionProvider subscriptionProvider) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.lock_outline, size: 80, color: Colors.grey[400]),
        const SizedBox(height: 16),
        Text(
          l10n.premiumRequired,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.premiumContentDesc,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
          onPressed: () => subscriptionProvider.showPaywall(),
          child: Text(l10n.subscribeNow),
        )
      ],
    );
  }

  Widget _buildUploadPrompt() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/camera.png',
          width: MediaQuery.of(context).size.shortestSide * 0.4,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),
        Text(
          l10n.touchToSelectGaitVideo,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 18, color: Colors.black54, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildBottomBar(MovementAnalysisProvider provider,
      SubscriptionProvider subscriptionProvider, BuildContext scaffoldContext) {
    final l10n = AppLocalizations.of(scaffoldContext)!;
    final isAnyAnalyzed = provider.isAnalysisComplete;
    final isPro = subscriptionProvider.isProUser;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              spreadRadius: 1,
              blurRadius: 5)
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 80,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(widget.bottomImagePaths.length, (index) {
                final path = widget.bottomImagePaths[index];
                final isPdf = path.contains('pdf_logo.png');
                final isSelected = index == _selectedBottomImageIndex;
                final isAnalyzed =
                    provider.viewData[path]?.analysisResult != null;

                final bool isFront =
                    path.contains('gait_front') || path.contains('front');
                final bool isLocked = !isPro && !isFront && !isPdf;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: InkWell(
                    onTap: () {
                      if (_isProcessing) return;

                      if (isLocked) {
                        subscriptionProvider.showPaywall();
                        return;
                      }
                      if (isPdf) {
                        if (!isPro) {
                          subscriptionProvider.showPaywall();
                          return;
                        }

                        if (isAnyAnalyzed) {
                          _showResults(scaffoldContext);
                        } else {
                          ScaffoldMessenger.of(scaffoldContext).showSnackBar(
                            SnackBar(
                                content:
                                    Text(l10n.pleaseAnalyzeAtLeastOneVideo)),
                          );
                        }
                      } else {
                        setState(() => _selectedBottomImageIndex = index);
                      }
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isSelected && !isPdf
                                  ? Colors.deepPurple
                                  : Colors.transparent,
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Stack(
                            children: [
                              Image.asset(
                                path,
                                height: 50,
                                width: 50,
                                color: (isPdf && !isAnyAnalyzed) || isLocked
                                    ? Colors.grey[300]
                                    : null,
                                colorBlendMode:
                                    isLocked ? BlendMode.modulate : null,
                              ),
                              if (isLocked)
                                Positioned.fill(
                                  child: Center(
                                    child: Icon(Icons.lock,
                                        color: Colors.black54, size: 20),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (isAnalyzed)
                          Positioned(
                            top: -2,
                            right: -2,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                  color: Colors.green, shape: BoxShape.circle),
                              child: const Icon(Icons.check,
                                  color: Colors.white, size: 14),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _PatientInfoDialog extends StatefulWidget {
  final MovementAnalysisProvider provider;
  const _PatientInfoDialog({required this.provider});

  @override
  State<_PatientInfoDialog> createState() => _PatientInfoDialogState();
}

class _PatientInfoDialogState extends State<_PatientInfoDialog> {
  final _nameController = TextEditingController();
  String _selectedSex = 'Male';

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.provider.patientName ?? '';
    String providerSex = widget.provider.patientSex ?? 'Male';
    if (providerSex == '남성') providerSex = 'Male';
    if (providerSex == '여성') providerSex = 'Female';
    _selectedSex = providerSex;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context)!;
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pleaseEnterName)),
      );
      return;
    }
    widget.provider.setPatientInfo(_nameController.text, _selectedSex);
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.reportInfoInputTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.nameLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Text(l10n.sexLabel,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Radio<String>(
                  value: 'Male',
                  groupValue: _selectedSex,
                  onChanged: (value) => setState(() => _selectedSex = value!),
                ),
                GestureDetector(
                  onTap: () => setState(() => _selectedSex = 'Male'),
                  child: Text(l10n.male),
                ),
                const SizedBox(width: 20),
                Radio<String>(
                  value: 'Female',
                  groupValue: _selectedSex,
                  onChanged: (value) => setState(() => _selectedSex = value!),
                ),
                GestureDetector(
                  onTap: () => setState(() => _selectedSex = 'Female'),
                  child: Text(l10n.female),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: Text(l10n.confirm),
        ),
      ],
    );
  }
}

class _PulsingText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final TextAlign textAlign;

  const _PulsingText({
    required this.text,
    required this.style,
    this.textAlign = TextAlign.center,
  });

  @override
  State<_PulsingText> createState() => _PulsingTextState();
}

class _PulsingTextState extends State<_PulsingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Text(
        widget.text,
        style: widget.style,
        textAlign: widget.textAlign,
      ),
    );
  }
}
