// lib/screens/golf_analysis_screen.dart
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hpe/models/report_model.dart';
import 'package:hpe/providers/movement_analysis_provider.dart';
import 'package:hpe/providers/subscription_provider.dart'; // [필수] 구독 Provider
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
import 'golf_result_screen.dart';
import 'package:hpe/screens/video_trimmer_screen.dart';

class GolfAnalysisScreen extends StatefulWidget {
  final String title;
  final List<String> bottomImagePaths;

  const GolfAnalysisScreen({
    super.key,
    required this.title,
    required this.bottomImagePaths,
  });

  @override
  State<GolfAnalysisScreen> createState() => _GolfAnalysisScreenState();
}

class _GolfAnalysisScreenState extends State<GolfAnalysisScreen> {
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
    if (path.contains('golf_front')) return AnalysisViewType.golfFront;
    if (path.contains('golf_back')) return AnalysisViewType.golfBack;
    if (path.contains('golf_rside') || path.contains('golf_lside'))
      return AnalysisViewType.golfSide;
    return AnalysisViewType.golfFront; // Default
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
        exerciseId: 'golf',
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
      debugPrint("Golf video analysis failed: $e");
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

    final golfViewData = provider.viewData.values.firstWhere(
        (data) => data.analysisResult?.golfResult != null,
        orElse: () => provider.viewData.values.first);
    final golfResult = golfViewData.analysisResult?.golfResult;

    if (golfResult == null) {
      ScaffoldMessenger.of(scaffoldContext).showSnackBar(
        SnackBar(content: Text(l10n.pleaseAnalyzeAtLeastOneVideo)),
      );
      return;
    }

    final viewName = widget.bottomImagePaths[_selectedBottomImageIndex];
    final viewType = _getAnalysisTypeFromPath(viewName);
    final isSideView = (viewType == AnalysisViewType.golfSide);

    final bool? infoSubmitted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => _PatientInfoDialog(provider: provider),
    );

    if (infoSubmitted != true || !mounted) return;

    setState(() => _isProcessing = true);

    try {
      final String analysisDataJson = jsonEncode(golfResult.toJson());
      final String patientName = provider.patientName ?? l10n.unknown;

      String rawSex = provider.patientSex ?? 'Male';
      String displaySex = rawSex;
      if (rawSex == 'Male' || rawSex == '남성') {
        displaySex = l10n.male;
      } else if (rawSex == 'Female' || rawSex == '여성') {
        displaySex = l10n.female;
      }

      final String analysisType = 'golf';
      final String titlePrefix = l10n.analysisGolf;
      final String newTitle = '$titlePrefix;$patientName;$displaySex';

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
            builder: (context) => GolfResultScreen(
              analysisResult: golfResult,
              patientName: patientName,
              patientSex: displaySex,
              isSideView: isSideView,
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("결과 저장 또는 화면 이동 실패: $e");
      if (mounted) {
        ScaffoldMessenger.of(scaffoldContext).showSnackBar(
          SnackBar(content: Text('${l10n.videoAnalysisError("")}: $e')),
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

        // [수정 1] 구독 상태 및 잠금 로직
        final isPro = subscriptionProvider.isProUser;
        final bool isFront =
            currentPath.contains('golf_front') || currentPath.contains('front');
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
                            onTap: () {
                              // [수정 2] 잠금 처리 (Paywall 표시)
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
                                  // [수정 3] 잠금 화면 UI
                                  ? _buildLockedView(l10n, subscriptionProvider)
                                  : (thumbnailPath != null &&
                                          File(thumbnailPath).existsSync()
                                      ? InteractiveViewer(
                                          child: Image.file(
                                            File(thumbnailPath),
                                            fit: BoxFit.contain,
                                          ),
                                        )
                                      : _buildUploadPrompt(l10n)),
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

  Widget _buildUploadPrompt(AppLocalizations l10n) {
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

  // [수정 4] 하단 바에 PDF 버튼 잠금 로직 추가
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

                // [수정 5] 탭 잠금 조건: Front 아님 && PDF 아님 && 무료 유저
                final bool isFront =
                    path.contains('golf_front') || path.contains('front');
                final bool isLocked = !isPro && !isFront && !isPdf;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: InkWell(
                    onTap: () {
                      if (_isProcessing) return;

                      // 1. 일반 분석 탭 잠금 처리
                      if (isLocked) {
                        subscriptionProvider.showPaywall();
                        return;
                      }

                      // 2. [수정 6] PDF 버튼 클릭 시 잠금 처리 (무료 회원은 결과 생성 불가)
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
                        // 일반 분석 탭 선택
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
                                // 잠겨있거나, PDF인데 비활성 또는 무료회원인 경우 흐리게 처리
                                color: (isPdf && (!isAnyAnalyzed || !isPro)) ||
                                        isLocked
                                    ? Colors.grey[300]
                                    : null,
                                colorBlendMode:
                                    (isPdf && (!isAnyAnalyzed || !isPro)) ||
                                            isLocked
                                        ? BlendMode.modulate
                                        : null,
                              ),
                              // [수정 7] 자물쇠 아이콘 오버레이
                              // 일반 탭 잠금 or (PDF 버튼이고 무료 회원일 때)
                              if (isLocked || (isPdf && !isPro))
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
