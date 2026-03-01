// lib/screens/movement_analysis_screen.dart
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hpe/models/report_model.dart';
import 'package:hpe/providers/movement_analysis_provider.dart';
import 'package:hpe/providers/subscription_provider.dart'; // [추가] 구독 Provider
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
import 'package:hpe/screens/movement_result_screen.dart';
import 'package:hpe/screens/video_trimmer_screen.dart';

class MovementAnalysisScreen extends StatefulWidget {
  final String title;
  final List<String> bottomImagePaths;

  const MovementAnalysisScreen({
    super.key,
    required this.title,
    required this.bottomImagePaths,
  });

  @override
  State<MovementAnalysisScreen> createState() => _MovementAnalysisScreenState();
}

class _MovementAnalysisScreenState extends State<MovementAnalysisScreen> {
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

  @override
  void dispose() {
    super.dispose();
  }

  AnalysisViewType _getAnalysisTypeFromPath(String path) {
    if (path.contains('front')) return AnalysisViewType.movementFront;
    if (path.contains('back')) return AnalysisViewType.movementBack;
    if (path.contains('rside') || path.contains('lside'))
      return AnalysisViewType.movementSide;
    return AnalysisViewType.movementFront; // Default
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
      final exerciseId = provider.selectedExercise?.id;

      final result = await videoAnalysisService.processVideo(
        videoPath,
        viewType,
        l10n,
        exerciseId: exerciseId,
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
      debugPrint("Video analysis failed: $e");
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

  Future<void> _showResults(BuildContext scaffoldContext) async {
    final provider =
        Provider.of<MovementAnalysisProvider>(context, listen: false);
    final l10n = AppLocalizations.of(scaffoldContext)!;

    final analysisResult = provider.viewData.values
        .firstWhere((data) => data.analysisResult != null,
            orElse: () => provider.viewData.values.first)
        .analysisResult;

    if (analysisResult == null || analysisResult.movementCycles == null) {
      ScaffoldMessenger.of(scaffoldContext).showSnackBar(
        SnackBar(content: Text(l10n.pleaseAnalyzeAtLeastOneVideo)),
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
      final String analysisDataJson = jsonEncode(analysisResult.toJson());

      final String patientName = provider.patientName ?? '이름없음';
      final String patientSex = provider.patientSex ?? '성별없음';
      final String analysisType = provider.selectedExercise?.id ?? 'movement';
      final String newTitle = '${widget.title};$patientName;$patientSex';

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
            builder: (context) => MovementResultScreen(
              analysisResult: analysisResult,
              patientName: provider.patientName ?? 'User',
              patientSex: provider.patientSex ?? 'Unknown',
              exerciseName: widget.title,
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

    // [수정 1] Consumer -> Consumer2 (SubscriptionProvider 추가)
    return Consumer2<MovementAnalysisProvider, SubscriptionProvider>(
      builder: (context, provider, subscriptionProvider, child) {
        final currentPath = widget.bottomImagePaths[_selectedBottomImageIndex];
        final currentViewData = provider.viewData[currentPath];
        final thumbnailPath =
            currentViewData?.analysisResult?.paintedThumbnailPath ??
                currentViewData?.analysisResult?.thumbnailPath;

        // [수정 2] 구독 상태 및 잠금 로직
        final isPro = subscriptionProvider.isProUser;
        final bool isFront = currentPath.contains('front');
        final bool isPdf = currentPath.contains('pdf_logo');

        // 정면이 아니고, PDF버튼도 아니면 유료 회원만 접근 가능
        final bool isCurrentViewLocked = !isPro && !isFront && !isPdf;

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
                            // [수정 3] 잠금 시 Paywall 표시, 아니면 비디오 선택
                            onTap: () {
                              if (isCurrentViewLocked) {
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
                              child: isCurrentViewLocked
                                  // [수정 4] 잠금 화면 UI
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
                provider, subscriptionProvider, scaffoldContext); // 인자 추가
          }),
        );
      },
    );
  }

  // [수정] 잠금 화면 빌드 메서드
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
          l10n.touchToSelectVideo,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 18, color: Colors.black54, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // [수정 5] SubscriptionProvider 인자 추가 및 하단 바 잠금 로직 적용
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

                // [수정 6] 잠금 조건: Front 아님 && PDF 아님 && 무료 유저
                final bool isFront = path.contains('front');
                final bool isLocked = !isPro && !isFront && !isPdf;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: InkWell(
                    onTap: () {
                      if (_isProcessing) return;
                      // 2. [수정 8] PDF 버튼 클릭 시 잠금 처리 (무료 회원은 결과 생성 불가)
                      if (isPdf) {
                        if (!isPro) {
                          // 유료 회원이 아니면
                          subscriptionProvider.showPaywall(); // 결제창 표시
                          return;
                        }

                        // 유료 회원이면 결과 생성 로직 진행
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
                              // [수정 7] 자물쇠 아이콘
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

// ... (_PatientInfoDialog와 _PulsingText 클래스는 기존 코드 그대로 유지)
class _PatientInfoDialog extends StatefulWidget {
  final MovementAnalysisProvider provider;
  const _PatientInfoDialog({required this.provider});

  @override
  State<_PatientInfoDialog> createState() => _PatientInfoDialogState();
}

class _PatientInfoDialogState extends State<_PatientInfoDialog> {
  // ... (기존 코드 사용)
  final _nameController = TextEditingController();
  String _selectedSex = '남성';

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.provider.patientName ?? '';
    _selectedSex = widget.provider.patientSex ?? '남성';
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
  Widget build(BuildContext buildContext) {
    final l10n = AppLocalizations.of(buildContext)!;
    return AlertDialog(
      // ... (기존 UI 코드)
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
                  value: '남성',
                  groupValue: _selectedSex,
                  onChanged: (value) => setState(() => _selectedSex = value!),
                ),
                GestureDetector(
                  onTap: () => setState(() => _selectedSex = '남성'),
                  child: Text(l10n.male),
                ),
                const SizedBox(width: 20),
                Radio<String>(
                  value: '여성',
                  groupValue: _selectedSex,
                  onChanged: (value) => setState(() => _selectedSex = value!),
                ),
                GestureDetector(
                  onTap: () => setState(() => _selectedSex = '여성'),
                  child: Text(l10n.female),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(buildContext).pop(false),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: Text(l10n.createPdf),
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
  // ... (기존 코드 사용)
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
