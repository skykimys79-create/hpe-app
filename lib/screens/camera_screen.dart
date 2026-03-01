// lib/screens/camera_screen.dart
import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sensors_plus/sensors_plus.dart';
import 'package:video_player/video_player.dart';
import 'package:gal/gal.dart'; // [New add] 갤러리 저장용 패키지

// 프로젝트 내 파일 import
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/widgets/camera_guide_painter.dart';
import 'package:hpe/screens/landmark_edit_screen.dart';

enum CaptureMode { photo, video }

class CameraScreen extends StatefulWidget {
  final List<CameraDescription> cameras;
  final CaptureMode captureMode;

  const CameraScreen({
    super.key,
    required this.cameras,
    required this.captureMode,
  });

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with WidgetsBindingObserver {
  late CameraController _controller;
  Future<void>? _initializeControllerFuture;

  // 상태 변수
  bool _isBusy = false;
  bool _isRecording = false;
  bool _isPopping = false; // 중복 Pop 방지

  // 리뷰 모드 관련 변수
  XFile? _capturedFile; // 촬영된 파일이 있으면 리뷰 모드
  bool _capturedLevelCorrect = false;
  VideoPlayerController? _videoPlayerController;

  // 타이머 관련
  Timer? _autoCaptureTimer;
  int _countdownSeconds = 5;
  bool _isTimerRunning = false;

  // 센서 관련
  StreamSubscription<AccelerometerEvent>? _sensorSubscription;
  double _xTilt = 0.0;
  double _yTilt = 0.0;
  bool _isLevel = false;

  // 화면 비율 관련
  int _aspectRatioIndex = 1;
  final List<double> _ratios = [3 / 4, 9 / 16, 1 / 1];
  final List<String> _ratioLabels = ['3:4', '9:16', '1:1'];

  // 줌 관련
  double _minAvailableZoom = 1.0;
  double _maxAvailableZoom = 1.0;
  double _currentZoomLevel = 1.0;
  double _baseZoomLevel = 1.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
    _startSensorListener();
  }

  Future<void> _initCamera() async {
    if (widget.cameras.isEmpty) return;

    _controller = CameraController(
      widget.cameras[0],
      ResolutionPreset.high,
      enableAudio: true,
      imageFormatGroup: Platform.isAndroid
          ? ImageFormatGroup.jpeg
          : ImageFormatGroup.bgra8888,
    );

    _initializeControllerFuture = _controller.initialize().catchError((Object e) {
      if (e is CameraException) {
        debugPrint('Camera Error: ${e.code}');
      }
    });

    try {
      await _initializeControllerFuture;
      _maxAvailableZoom = await _controller.getMaxZoomLevel();
      _minAvailableZoom = await _controller.getMinZoomLevel();
    } catch (e) {
      debugPrint('Zoom init error: $e');
    }

    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    _videoPlayerController?.dispose();
    _sensorSubscription?.cancel();
    _autoCaptureTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = _controller;
    if (cameraController == null || !cameraController.value.isInitialized) return;

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
      _videoPlayerController?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initCamera();
    }
  }

  void _startSensorListener() {
    _sensorSubscription = accelerometerEventStream().listen((AccelerometerEvent event) {
      if (!mounted) return;
      setState(() {
        _xTilt = event.x;
        _yTilt = event.y;

        bool levelCheck = false;
        var orientation = MediaQuery.of(context).orientation;
        const double threshold = 0.2; // 민감도 조절

        if (orientation == Orientation.portrait) {
          levelCheck = _xTilt.abs() < threshold;
        } else {
          levelCheck = _yTilt.abs() < threshold;
        }
        _isLevel = levelCheck;
      });
    });
  }

  void _toggleAspectRatio() {
    if (_isBusy || _isRecording || _isTimerRunning) return;
    setState(() => _aspectRatioIndex = (_aspectRatioIndex + 1) % _ratios.length);
  }

  void _onScaleStart(ScaleStartDetails details) {
    _baseZoomLevel = _currentZoomLevel;
  }

  Future<void> _onScaleUpdate(ScaleUpdateDetails details) async {
    double newZoom = _baseZoomLevel * details.scale;
    if (newZoom < _minAvailableZoom) newZoom = _minAvailableZoom;
    if (newZoom > _maxAvailableZoom) newZoom = _maxAvailableZoom;

    if (newZoom != _currentZoomLevel) {
      setState(() => _currentZoomLevel = newZoom);
      await _controller.setZoomLevel(newZoom);
    }
  }

  void _onTimerCapturePressed() {
    if (_isBusy || _isRecording || _isTimerRunning) return;
    setState(() {
      _isTimerRunning = true;
      _countdownSeconds = 5;
    });
    _autoCaptureTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) { timer.cancel(); return; }
      setState(() {
        if (_countdownSeconds > 1) {
          _countdownSeconds--;
        } else {
          _countdownSeconds = 0;
          _isTimerRunning = false;
          timer.cancel();
          _triggerCapture();
        }
      });
    });
  }

  void _onInstantCapturePressed() {
    if (_isTimerRunning) {
      _autoCaptureTimer?.cancel();
      setState(() => _isTimerRunning = false);
    }
    _triggerCapture();
  }

  Future<void> _triggerCapture() async {
    final bool currentLevelStatus = _isLevel;
    if (widget.captureMode == CaptureMode.photo) {
      await _takePicture(currentLevelStatus);
    } else {
      if (_isRecording) {
        await _stopVideoRecording(currentLevelStatus);
      } else {
        await _startVideoRecording();
      }
    }
  }

  Future<void> _takePicture(bool levelStatus) async {
    if (_isBusy) return;
    final l10n = AppLocalizations.of(context)!;

    try {
      setState(() => _isBusy = true);
      await _initializeControllerFuture;
      final XFile imageFile = await _controller.takePicture();

      final directory = await getTemporaryDirectory();
      final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final String filePath = p.join(directory.path, '$timestamp.jpg');
      await imageFile.saveTo(filePath);
// [New Modified] 수평이 맞을 때만 갤러리에 저장하고, 그렇지 않으면 안내 메시지 표시
      if (levelStatus) {
        try {
          await Gal.putImage(filePath);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.savedToGallery)),
            );
          }
        } catch (e) {
          debugPrint('갤러리 저장 실패: $e');
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.levelNotAlignedGallerySkip), // 예: "수평이 맞지 않아 갤러리에 저장되지 않았습니다."
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
// [New Modified]
      if (mounted) {
        setState(() {
          _capturedFile = XFile(filePath);
          _capturedLevelCorrect = levelStatus;
          _isBusy = false;
        });
      }
    } catch (e) {
      debugPrint('Photo Error: $e');
      if (mounted) _showError('Error: $e');
      setState(() => _isBusy = false);
    }
  }

  Future<void> _startVideoRecording() async {
    if (_isBusy || _controller.value.isRecordingVideo) return;
    try {
      setState(() => _isBusy = true);
      await _initializeControllerFuture;
      await _controller.startVideoRecording();
      if (mounted) setState(() { _isRecording = true; _isBusy = false; });
    } catch (e) {
      if (mounted) _showError('Video Start Error: $e');
      setState(() { _isRecording = false; _isBusy = false; });
    }
  }

  Future<void> _stopVideoRecording(bool levelStatus) async {
    if (_isBusy || !_controller.value.isRecordingVideo) return;
    try {
      setState(() => _isBusy = true);
      final XFile videoFile = await _controller.stopVideoRecording();

      _videoPlayerController = VideoPlayerController.file(File(videoFile.path));
      await _videoPlayerController!.initialize();
      _videoPlayerController!.setLooping(true);
      _videoPlayerController!.play();

      if (mounted) {
        setState(() {
          _isRecording = false;
          _capturedFile = videoFile;
          _capturedLevelCorrect = levelStatus;
          _isBusy = false;
        });
      }
    } catch (e) {
      debugPrint('Video Stop Error: $e');
      if (mounted) _showError('Video Stop Error: $e');
      setState(() { _isRecording = false; _isBusy = false; });
    }
  }

  Future<void> _handleClose() async {
    if (_isRecording) {
      try {
        await _controller.stopVideoRecording();
      } catch (e) {
        debugPrint('Error stopping video on close: $e');
      }
    }
    if (mounted) Navigator.pop(context);
  }

  void _handleRetake() {
    _isPopping = false;

    if (_videoPlayerController != null) {
      _videoPlayerController!.dispose();
      _videoPlayerController = null;
    }

    if (mounted) {
      setState(() {
        _capturedFile = null;
        _capturedLevelCorrect = false;
      });
    }
  }

  void _handleComplete() {
    if (_capturedFile == null || _isPopping) return;

    // 동영상 모드
    if (widget.captureMode == CaptureMode.video) {
      setState(() => _isPopping = true);
      final String resultPath = _capturedFile!.path;
      if (mounted) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            Navigator.of(context).pop(resultPath);
          }
        });
      }
      return;
    }

    // 사진 모드: 정밀 보정 vs 빠른 분석 선택
    _showAnalysisOptionsDialog(_capturedFile!.path);
  }

  // [Modified] 다국어 지원이 적용된 다이얼로그
  Future<void> _showAnalysisOptionsDialog(String imagePath) async {
    final l10n = AppLocalizations.of(context)!;
    if (!mounted) return;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          // [Modified] 다국어 키 사용 (arb 파일에 해당 키가 없다면 임시 문자열 사용)
          title: Text(l10n.selectAnalysisMode), // 예: "분석 모드 선택"
          content: Text(l10n.analysisModeDesc), // 예: "정밀 보정 또는 빠른 분석을 선택하세요."
          actions: [
            // Option 2: 빠른 분석
            TextButton(
              child: Text(l10n.quickAnalysis), // 예: "빠른 분석"
              onPressed: () {
                Navigator.of(context).pop();
                _finishCapture(imagePath, null); // 보정 없음
              },
            ),
            // Option 1: 정밀 보정
            ElevatedButton(
              child: Text(l10n.redDotCorrection), // 예: "정밀 보정"
              onPressed: () {
                Navigator.of(context).pop();
                _processAndNavigateToEdit(imagePath);
              },
            ),
          ],
        );
      },
    );
  }

  // [Modified] 다국어 지원이 적용된 에러 메시지 및 랜드마크 처리 로직 수정
  Future<void> _processAndNavigateToEdit(String imagePath) async {
    final l10n = AppLocalizations.of(context)!;

    // 로딩 표시
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final poseDetector = PoseDetector(options: PoseDetectorOptions(mode: PoseDetectionMode.single));
      final poses = await poseDetector.processImage(inputImage);
      poseDetector.close();

      if (mounted) Navigator.of(context).pop(); // 로딩 닫기

      if (poses.isEmpty) {
        _showError(l10n.noPoseDetected);
        _finishCapture(imagePath, null);
        return;
      }

      final pose = poses.first;

      if (!mounted) return;
      final correctedLandmarks = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LandmarkEditScreen(
            imageFile: File(imagePath),
            initialPose: pose,
          ),
        ),
      );

      if (correctedLandmarks != null) {
        // [Modified] 반환값을 Map<PoseLandmarkType, Offset>이 아닌 Map<int, Offset>으로 캐스팅
        _finishCapture(imagePath, correctedLandmarks as Map<int, Offset>);
      } else {
        // 취소 시 동작
      }

    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop(); // 로딩 닫기
        _showError("${l10n.videoCameraAnalysisError}: $e");
      }
    }
  }
  // [Modified] 파라미터 타입을 Map<int, Offset>? 으로 변경하여 커스텀 포인트(ID 33, 34) 지원
  void _finishCapture(String path, Map<int, Offset>? corrections) {
    if (_isPopping) return;
    setState(() => _isPopping = true);

    final result = {
      'path': path,
      'corrections': corrections,
    };

    if (mounted) {
      Navigator.of(context).pop(result);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    if (_capturedFile != null) {
      return _buildReviewUI();
    }
    return _buildCameraPreviewUI();
  }

  Widget _buildCameraPreviewUI() {
    final l10n = AppLocalizations.of(context)!;

    return OrientationBuilder(
      builder: (context, orientation) {
        final bool isPortrait = orientation == Orientation.portrait;
        final double currentRatio = _ratios[_aspectRatioIndex];
        final double targetRatio = (isPortrait || currentRatio == 1.0)
            ? currentRatio
            : (1 / currentRatio);

        return Scaffold(
          backgroundColor: Colors.black,
          extendBodyBehindAppBar: true,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: targetRatio,
                    child: FutureBuilder<void>(
                      future: _initializeControllerFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          return GestureDetector(
                            onScaleStart: _onScaleStart,
                            onScaleUpdate: _onScaleUpdate,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CameraPreview(_controller),
                                CustomPaint(
                                  painter: CameraGuidePainter(
                                    isLevel: _isLevel,
                                    tiltX: isPortrait ? _xTilt : _yTilt,
                                  ),
                                ),
                              ],
                            ),
                          );
                        } else {
                          return const Center(child: CircularProgressIndicator(color: Colors.white));
                        }
                      },
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Stack(
                  children: [
                    if (!_isRecording && _isLevel)
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 80.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              l10n.levelCorrect,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    if (_isRecording)
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 80.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
                            child: Text(
                              l10n.recording,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    if (_isTimerRunning)
                      Center(
                        child: Text(
                          '$_countdownSeconds',
                          style: TextStyle(
                            fontSize: 80, fontWeight: FontWeight.bold, color: Colors.white.withOpacity(0.9),
                            shadows: const [Shadow(blurRadius: 10, color: Colors.black, offset: Offset(2, 2))],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SafeArea(
                top: true, bottom: true,
                child: isPortrait ? _buildPortraitControlsOverlay() : _buildLandscapeControlsOverlay(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReviewUI() {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(l10n.checkResult, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
      ),
      bottomNavigationBar: Container(
        color: Colors.black,
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _handleRetake,
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.retake),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white54),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _handleComplete,
                  icon: const Icon(Icons.check),
                  // [다국어] 'Analyze' 의미 (또는 기존 '완료' 의미)
                  label: Text(l10n.photocomplete),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (widget.captureMode == CaptureMode.photo)
              Image.file(File(_capturedFile!.path), fit: BoxFit.contain)
            else if (_videoPlayerController != null && _videoPlayerController!.value.isInitialized)
              AspectRatio(
                aspectRatio: _videoPlayerController!.value.aspectRatio,
                child: VideoPlayer(_videoPlayerController!),
              )
            else
              const CircularProgressIndicator(),

            Positioned(
              top: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _capturedLevelCorrect ? Colors.green : Colors.redAccent,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _capturedLevelCorrect ? Icons.check_circle : Icons.warning_amber_rounded,
                      color: _capturedLevelCorrect ? Colors.greenAccent : Colors.redAccent,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _capturedLevelCorrect ? l10n.levelAligned : l10n.levelNotAligned,
                      style: TextStyle(
                        color: _capturedLevelCorrect ? Colors.greenAccent : Colors.redAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- 컨트롤 UI 위젯 ---
  Widget _buildPortraitControlsOverlay() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: _handleClose,
              ),
              TextButton(
                onPressed: _toggleAspectRatio,
                style: TextButton.styleFrom(backgroundColor: Colors.black54),
                child: Text(_ratioLabels[_aspectRatioIndex], style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
        Container(
          height: 120,
          color: Colors.black45,
          child: _buildCommonControlButtons(isPortrait: true),
        ),
      ],
    );
  }

  Widget _buildLandscapeControlsOverlay() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 120,
          color: Colors.black45,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              RotatedBox(
                quarterTurns: 1,
                child: TextButton(
                  onPressed: _toggleAspectRatio,
                  style: TextButton.styleFrom(backgroundColor: Colors.black54),
                  child: Text(_ratioLabels[_aspectRatioIndex], style: const TextStyle(color: Colors.white)),
                ),
              ),
              _buildCommonControlButtons(isPortrait: false),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: _handleClose,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCommonControlButtons({required bool isPortrait}) {
    final int quarterTurns = isPortrait ? 0 : 1;
    return Flex(
      direction: isPortrait ? Axis.horizontal : Axis.vertical,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        RotatedBox(
          quarterTurns: quarterTurns,
          child: IconButton(
            icon: Icon(Icons.timer, color: _isTimerRunning ? Colors.yellow : Colors.white, size: 30),
            onPressed: (_isBusy || _isRecording) ? null : _onTimerCapturePressed,
          ),
        ),
        FloatingActionButton(
          heroTag: "shutter",
          backgroundColor: Colors.white,
          onPressed: _isBusy ? null : _onInstantCapturePressed,
          child: _isBusy
              ? const CircularProgressIndicator(color: Colors.black)
              : Icon(
            widget.captureMode == CaptureMode.photo ? Icons.camera_alt : (_isRecording ? Icons.stop : Icons.videocam),
            color: _isRecording ? Colors.red : Colors.black,
            size: 32,
          ),
        ),
        const SizedBox(width: 48, height: 48),
      ],
    );
  }
}