// lib/screens/analysis_screen.dart
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/models/report_model.dart';
import 'package:hpe/models/static_analysis_result.dart';
import 'package:hpe/providers/analysis_provider.dart';
import 'package:hpe/providers/subscription_provider.dart';
import 'package:hpe/screens/camera_screen.dart';
import 'package:hpe/screens/edit_image_screen.dart';
import 'package:hpe/screens/landmark_edit_screen.dart';
import 'package:hpe/screens/static_result_screen.dart';
import 'package:hpe/services/database_service.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/services/static_painter_render_service.dart';

class AnalysisScreen extends StatefulWidget {
  final String title;
  final List<String> bottomImagePaths;
  final String? analysisTypeKey;

  const AnalysisScreen({
    super.key,
    required this.title,
    required this.bottomImagePaths,
    this.analysisTypeKey,
  });

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  final ImagePicker _picker = ImagePicker();
  final StaticPainterRenderService _painterRenderService =
      StaticPainterRenderService();
  int _selectedBottomImageIndex = 0;
  List<CameraDescription>? _cameras;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    _animation =
        Tween<double>(begin: 1.0, end: 1.1).animate(_animationController);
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
    _animationController.dispose();
    super.dispose();
  }

  Future<String> _saveUiImageToFile(ui.Image image, String viewName) async {
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) throw Exception("이미지 변환 실패");

    final buffer = byteData.buffer.asUint8List();
    final directory = await getApplicationDocumentsDirectory();
    final filePath =
        '${directory.path}/static_${viewName.hashCode}_${DateTime.now().millisecondsSinceEpoch}.png';
    final file = File(filePath);
    await file.writeAsBytes(buffer);
    return filePath;
  }

  String _getViewTitleFromPath(String path) {
    if (path.contains('standing_front')) return 'Front View';
    if (path.contains('standing_back')) return 'Back View';
    if (path.contains('standing_rside')) return 'Right Side View';
    if (path.contains('standing_lside')) return 'Left Side View';
    if (path.contains('standing_headneck_front')) return 'Head/Neck Front View';
    if (path.contains('standing_headneck_back')) return 'Head/Neck Back View';
    if (path.contains('standing_headneck_rside'))
      return 'Head/Neck Right Side View';
    if (path.contains('standing_headneck_lside'))
      return 'Head/Neck Left Side View';
    if (path.contains('rside_bending')) return 'Right Side Bending';
    if (path.contains('lside_bending')) return 'Left Side Bending';
    if (path.contains('lumbopelvis')) return 'Lumbopelvis Back View';
    if (path.contains('lower_squat_front')) return 'Lower Squat Front View';
    if (path.contains('one_leg_back_rt')) return 'One Leg Back (Right)';
    if (path.contains('one_leg_back_lt')) return 'One Leg Back (Left)';
    if (path.contains('pkb_rt')) return 'Prone Knee Bending (Right)';
    if (path.contains('pkb_lt')) return 'Prone Knee Bending (Left)';
    if (path.contains('scoliosis_front')) return 'Scoliosis Front View';
    if (path.contains('scoliosis_back')) return 'Scoliosis Back View';
    if (path.contains('scoliosis_bending')) return 'Scoliosis Bending View';
    if (path.contains('squat_front')) return 'Squat Front View';
    if (path.contains('squat_back')) return 'Squat Back View';
    if (path.contains('squat_rside')) return 'Squat Right Side View';
    if (path.contains('squat_lside')) return 'Squat Left Side View';
    if (path.contains('slr_rside')) return 'SLR Test (Right Leg)';
    if (path.contains('slr_lside')) return 'SLR Test (Left Leg)';
    return 'Analysis View';
  }

  Future<void> _showResults(BuildContext scaffoldContext) async {
    final analysisProvider =
        Provider.of<AnalysisProvider>(context, listen: false);
    final l10n = AppLocalizations.of(scaffoldContext)!;

    if (widget.analysisTypeKey == null) {
      ScaffoldMessenger.of(scaffoldContext).showSnackBar(
        SnackBar(content: Text(l10n.errorOccurred("분석 타입을 찾을 수 없습니다."))),
      );
      return;
    }

    final bool? infoSubmitted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) =>
          _PatientInfoDialog(provider: analysisProvider),
    );

    if (infoSubmitted != true || !mounted) return;

    setState(() => _isProcessing = true);

    try {
      final List<StaticAnalysisViewData> viewDataList = [];
      for (final viewData in analysisProvider.viewData.values) {
        final result = viewData.analysisResult;
        if (result == null) {
          continue;
        }

        ui.Image? analyzedImage = viewData.analyzedUiImage;
        if (analyzedImage == null && viewData.imageFile != null) {
          try {
            analyzedImage = await _painterRenderService.renderAnalyzedImage(
              imageFile: viewData.imageFile!,
              analysisResult: result,
              viewType: _getAnalysisTypeFromPath(viewData.viewName),
              l10n: l10n,
              correctedLandmarks: viewData.correctedLandmarks,
              showLabels: true,
            );
            viewData.analyzedUiImage = analyzedImage;
          } catch (e) {
            debugPrint('결과 이미지 재렌더링 실패 (${viewData.viewName}): $e');
          }
        }

        if (analyzedImage == null) {
          debugPrint('분석 결과 이미지 누락으로 뷰 스킵: ${viewData.viewName}');
          continue;
        }

        final imagePath =
            await _saveUiImageToFile(analyzedImage, viewData.viewName);
        viewDataList.add(
          StaticAnalysisViewData(
            viewName: viewData.viewName,
            viewTitle: _getViewTitleFromPath(viewData.viewName),
            analyzedImagePath: imagePath,
            angles: result.angles,
          ),
        );
      }

      if (viewDataList.isEmpty) {
        ScaffoldMessenger.of(scaffoldContext).showSnackBar(
          SnackBar(
              content: Text(l10n.errorOccurred('저장 가능한 분석 결과 이미지가 없습니다.'))),
        );
        return;
      }

      final StaticAnalysisResult resultData = StaticAnalysisResult(
        analysisTypeKey: widget.analysisTypeKey!,
        analysisTitle: widget.title,
        patientName: analysisProvider.patientName ?? '이름없음',
        patientSex: analysisProvider.patientSex ?? '성별없음',
        viewDataList: viewDataList,
      );

      final String analysisDataJson = jsonEncode(resultData.toJson());
      final String newTitle =
          '${widget.title};${resultData.patientName};${resultData.patientSex}';

      final report = Report(
        title: newTitle,
        date: DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
        analysisType: widget.analysisTypeKey!,
        analysisData: analysisDataJson,
      );

      await DatabaseService.instance.create(report);

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StaticResultScreen(
              result: resultData,
            ),
          ),
        );
      }
    } catch (e, stackTrace) {
      debugPrint("결과 저장 또는 화면 이동 실패: $e");
      debugPrint("Stack Trace: $stackTrace");
      if (mounted) {
        ScaffoldMessenger.of(scaffoldContext).showSnackBar(
          SnackBar(content: Text(l10n.errorOccurred('결과 처리 중 오류: $e'))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  AnalysisViewType _getAnalysisTypeFromPath(String path) {
    if (path.contains('one_leg_back_rt'))
      return AnalysisViewType.hiplegOneLegBackRight;
    if (path.contains('one_leg_back_lt'))
      return AnalysisViewType.hiplegOneLegBackLeft;

    if (path.contains('slr')) {
      if (path.contains('rside')) return AnalysisViewType.slrRight;
      if (path.contains('lside')) return AnalysisViewType.slrLeft;
    }

    if (path.contains('rside') || path.contains('lside')) {
      if (path.contains('squat')) return AnalysisViewType.squatSide;
      if (path.contains('bending')) return AnalysisViewType.headneckBending;
      if (path.contains('headneck')) return AnalysisViewType.headneckSide;
      return AnalysisViewType.postureSide;
    }
    if (path.contains('bending')) return AnalysisViewType.scoliosisBending;
    if (path.contains('back')) {
      if (path.contains('squat')) return AnalysisViewType.squatBack;
      if (path.contains('scoliosis')) return AnalysisViewType.scoliosisBack;
      if (path.contains('headneck')) return AnalysisViewType.headneckBack;
      return AnalysisViewType.postureBack;
    }
    if (path.contains('front')) {
      if (path.contains('lower_squat'))
        return AnalysisViewType.hiplegSquatFront;
      if (path.contains('squat')) return AnalysisViewType.squatFront;
      if (path.contains('headneck')) return AnalysisViewType.headneckFront;
      if (path.contains('scoliosis')) return AnalysisViewType.scoliosisFront;
      return AnalysisViewType.postureFront;
    }
    if (path.contains('pkb_rt'))
      return AnalysisViewType.hiplegProneKneeBendingRight;
    if (path.contains('pkb_lt'))
      return AnalysisViewType.hiplegProneKneeBendingLeft;
    if (path.contains('upload')) return AnalysisViewType.movement;
    if (path.contains('lumbopelvis')) return AnalysisViewType.hiplegBack;
    return AnalysisViewType.postureFront;
  }

  // [New Modified] 이미지 선택 로직 (카메라/갤러리 통합 및 커스텀 ID 지원)
  Future<void> _pickImage(ImageSource source) async {
    String? pickedFilePath;
    Map<int, ui.Offset>? correctedLandmarks;

    try {
      if (source == ImageSource.camera) {
        if (_cameras == null || _cameras!.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('사용 가능한 카메라가 없습니다.')),
          );
          return;
        }

        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CameraScreen(
              cameras: _cameras!,
              captureMode: CaptureMode.photo,
            ),
          ),
        );

        if (result != null) {
          if (result is String) {
            pickedFilePath = result;
          } else if (result is Map) {
            pickedFilePath = result['path'];
            if (result['corrections'] != null) {
              // [New Modified] 랜드마크 맵 타입을 int 키 기반으로 통일
              var corrections = result['corrections'];
              if (corrections is Map<int, ui.Offset>) {
                correctedLandmarks = corrections;
              } else if (corrections is Map<PoseLandmarkType, ui.Offset>) {
                correctedLandmarks =
                    corrections.map((k, v) => MapEntry(k.index, v));
              }
            }
          }
        }

        if (pickedFilePath != null && mounted) {
          // 카메라는 즉시 분석 또는 보정된 결과 전달
          _navigateToEditImage(pickedFilePath, correctedLandmarks);
        }
      } else {
        // 갤러리 선택
        final pickedFile =
            await _picker.pickImage(source: source, imageQuality: 100);
        pickedFilePath = pickedFile?.path;

        if (pickedFilePath != null && mounted) {
          await _showGalleryAnalysisDialog(pickedFilePath);
        }
      }
    } catch (e) {
      debugPrint('이미지 선택 또는 촬영 실패: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('이미지 처리 중 오류 발생: $e')),
        );
      }
    }
  }

  // [New Added] 갤러리 이미지 분석 모드 선택 다이얼로그
  Future<void> _showGalleryAnalysisDialog(String imagePath) async {
    final l10n = AppLocalizations.of(context)!;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(l10n.selectAnalysisMode),
          content: Text(l10n.analysisModeDesc),
          actions: [
            TextButton(
              child: Text(l10n.quickAnalysis),
              onPressed: () {
                Navigator.of(context).pop();
                _navigateToEditImage(imagePath, null);
              },
            ),
            ElevatedButton(
              child: Text(l10n.redDotCorrection),
              onPressed: () {
                Navigator.of(context).pop();
                _processAndNavigateToLandmarkEdit(imagePath);
              },
            ),
          ],
        );
      },
    );
  }

  // [New Added] 포즈 검출 후 정밀 보정을 위해 LandmarkEditScreen으로 이동
  Future<void> _processAndNavigateToLandmarkEdit(String imagePath) async {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final poseDetector = PoseDetector(
          options: PoseDetectorOptions(mode: PoseDetectionMode.single));
      final poses = await poseDetector.processImage(inputImage);
      poseDetector.close();

      if (mounted) Navigator.of(context).pop();

      if (poses.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.noPoseDetected)),
          );
          _navigateToEditImage(imagePath, null);
        }
        return;
      }

      final pose = poses.first;

      if (!mounted) return;

      // [New Modified] LandmarkEditScreen으로부터 Map<int, Offset> 결과 수신
      final dynamic result = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LandmarkEditScreen(
            imageFile: File(imagePath),
            initialPose: pose,
          ),
        ),
      );

      if (result != null && result is Map<int, ui.Offset> && mounted) {
        _navigateToEditImage(imagePath, result);
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  // [New Modified] EditImageScreen으로 커스텀 포인트를 포함한 랜드마크 맵 전달
  void _navigateToEditImage(
      String imagePath, Map<int, ui.Offset>? correctedLandmarks) {
    String selectedImagePath =
        widget.bottomImagePaths[_selectedBottomImageIndex];
    AnalysisViewType type = _getAnalysisTypeFromPath(selectedImagePath);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider.value(
          value: Provider.of<AnalysisProvider>(context, listen: false),
          child: EditImageScreen(
            imagePath: imagePath,
            analysisType: type,
            viewName: selectedImagePath,
            // [New Modified] Map<int, Offset> 타입을 받는 필드로 전달
            correctedLandmarksMap: correctedLandmarks,
          ),
        ),
      ),
    );
  }

  Future<void> _showImageSourceDialog() async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: Text(l10n.selectImage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(l10n.takePhotoWithCamera),
              onTap: () {
                Navigator.pop(dialogContext);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(l10n.selectFromGallery),
              onTap: () {
                Navigator.pop(dialogContext);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer2<AnalysisProvider, SubscriptionProvider>(
      builder: (context, analysisProvider, subscriptionProvider, child) {
        final currentPath = widget.bottomImagePaths[_selectedBottomImageIndex];
        final currentViewData = analysisProvider.viewData[currentPath];
        final analyzedUiImage = currentViewData?.analyzedUiImage;

        final bool isFront = currentPath.contains('front');
        final bool isPdf = currentPath.contains('pdf_logo');
        final bool isPro = subscriptionProvider.isProUser;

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
          body: Builder(builder: (BuildContext scaffoldContext) {
            return SafeArea(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.of(scaffoldContext).size.height -
                            AppBar().preferredSize.height -
                            MediaQuery.of(scaffoldContext).padding.top -
                            MediaQuery.of(scaffoldContext).padding.bottom -
                            80,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          if (isCurrentViewLocked) {
                            subscriptionProvider.showPaywall();
                          } else {
                            _showImageSourceDialog();
                          }
                        },
                        child: Container(
                          color: Colors.white,
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Center(
                            child: isCurrentViewLocked
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.lock_outline,
                                          size: 80, color: Colors.grey[400]),
                                      const SizedBox(height: 16),
                                      Text(
                                        l10n.premiumRequired,
                                        style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        l10n.premiumContentDesc,
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey[600]),
                                      ),
                                      const SizedBox(height: 20),
                                      ElevatedButton.icon(
                                        icon: const Icon(Icons.star),
                                        label: Text(l10n.subscribeNow),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.deepPurple,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 24, vertical: 12),
                                        ),
                                        onPressed: () =>
                                            subscriptionProvider.showPaywall(),
                                      )
                                    ],
                                  )
                                : (analyzedUiImage != null
                                    ? InteractiveViewer(
                                        maxScale: 4.0,
                                        child: RawImage(image: analyzedUiImage),
                                      )
                                    : _buildImagePrompt()),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_isProcessing)
                    Container(
                      color: Colors.black.withOpacity(0.5),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            l10n.analyzingMessage,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          }),
          bottomNavigationBar: Builder(builder: (BuildContext scaffoldContext) {
            return _buildImageBottomBar(
                analysisProvider, subscriptionProvider, scaffoldContext);
          }),
        );
      },
    );
  }

  Widget _buildImagePrompt() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/camera.png',
          width: MediaQuery.of(context).size.shortestSide * 0.4,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),
        ScaleTransition(
          scale: _animation,
          child: Text(
            l10n.touchToStart,
            style: const TextStyle(
                fontSize: 18, color: Colors.black, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildImageBottomBar(AnalysisProvider analysisProvider,
      SubscriptionProvider subscriptionProvider, BuildContext scaffoldContext) {
    final l10n = AppLocalizations.of(context)!;
    final isAllAnalyzed = analysisProvider.isAnalysisComplete;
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
              children: List.generate(widget.bottomImagePaths.length, (index) {
                final path = widget.bottomImagePaths[index];
                final isPdf = path.contains('pdf_logo.png');
                final isSelected = index == _selectedBottomImageIndex;
                final isAnalyzed =
                    analysisProvider.viewData[path]?.analysisResult != null;

                final bool isFront = path.contains('front');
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
                        if (isAllAnalyzed) {
                          _showResults(scaffoldContext);
                        } else {
                          ScaffoldMessenger.of(scaffoldContext).showSnackBar(
                            SnackBar(
                                content: Text(l10n.pleaseCompleteAllAnalyses)),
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
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                path,
                                height: isPdf ? 40 : 50,
                                width: isPdf ? 40 : 50,
                                color: (isPdf && !isAllAnalyzed) || isLocked
                                    ? Colors.grey.withOpacity(0.5)
                                    : null,
                                colorBlendMode:
                                    (isPdf && !isAllAnalyzed) || isLocked
                                        ? BlendMode.modulate
                                        : null,
                              ),
                              if (isLocked)
                                Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.black45,
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(4),
                                  child: const Icon(Icons.lock,
                                      color: Colors.white, size: 16),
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
  final AnalysisProvider provider;
  const _PatientInfoDialog({required this.provider});

  @override
  State<_PatientInfoDialog> createState() => _PatientInfoDialogState();
}

class _PatientInfoDialogState extends State<_PatientInfoDialog> {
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
