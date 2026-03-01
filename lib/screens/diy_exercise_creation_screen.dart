// lib/screens/diy_exercise_creation_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/main_screen.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:provider/provider.dart';
import 'package:hpe/providers/locale_provider.dart';

// [필수] 앞서 작성한 통합 비디오 플레이어 위젯 임포트
import '../widgets/exercise_video_player.dart';

class DiyExerciseCreationScreen extends StatefulWidget {
  final Exercise? exerciseToEdit;

  const DiyExerciseCreationScreen({super.key, this.exerciseToEdit});

  @override
  State<DiyExerciseCreationScreen> createState() => _DiyExerciseCreationScreenState();
}

class _DiyExerciseCreationScreenState extends State<DiyExerciseCreationScreen>
    with SingleTickerProviderStateMixin {

  // 텍스트 컨트롤러
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _youtubeUrlController = TextEditingController();

  // [변경] 비디오 경로 통합 관리 (파일 경로 또는 유튜브 URL)
  String? _currentVideoPath;

  // [중요] 유튜브 제어를 위한 컨트롤러 (부모에서 제어해야 하므로 여기서 선언)
  YoutubePlayerController? _youtubeController;

  // 운동 시작/테스트 상태 관리
  bool _isExerciseStarted = false;

  final ImagePicker _picker = ImagePicker();

  // 애니메이션 관련
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  // 음성 인식 관련
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _textBeforeListening = '';

  @override
  void initState() {
    super.initState();

    // 애니메이션 초기화
    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // 음성 인식 초기화
    _speech = stt.SpeechToText();
    _initSpeech();

    // 기존 데이터 로드 (수정 모드)
    if (widget.exerciseToEdit != null) {
      _titleController.text = widget.exerciseToEdit!.name;
      _descriptionController.text = widget.exerciseToEdit!.description ?? "";

      final path = widget.exerciseToEdit!.videoPath;
      if (path != null && path.isNotEmpty) {
        if (path.startsWith('http') || path.contains('youtube')) {
          _youtubeUrlController.text = path;
          // 화면이 빌드된 후 컨트롤러 초기화
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _initializeYoutubeController(path);
          });
        } else {
          // 로컬 파일인 경우 경로만 설정 (컨트롤러는 위젯 내부에서 처리)
          setState(() {
            _currentVideoPath = path;
          });
        }
      }
    }
  }

  // --- [섹션 1] 음성 인식 기능 ---
  void _initSpeech() async {
    bool available = await _speech.initialize(
      onStatus: (status) => debugPrint('STT Status: $status'),
      onError: (errorNotification) => debugPrint('STT Error: $errorNotification'),
    );
    if (!mounted) return;
    if (!available) {
      debugPrint("Speech recognition not available.");
    }
  }

  void _listen() async {
    final l10n = AppLocalizations.of(context)!;

    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() {
          _isListening = true;
          _textBeforeListening = _descriptionController.text;
        });

        final localeProvider = Provider.of<LocaleProvider>(context, listen: false);
        final String languageCode = localeProvider.locale.languageCode;
        String speechLocaleId = _getSpeechLocaleId(languageCode);

        _speech.listen(
          onResult: (val) => setState(() {
            String newText = val.recognizedWords;
            _descriptionController.text = _textBeforeListening.isNotEmpty
                ? "$_textBeforeListening $newText"
                : newText;
          }),
          localeId: speechLocaleId,
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.sttPermissionError)),
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  String _getSpeechLocaleId(String languageCode) {
    switch (languageCode) {
      case 'ko': return 'ko_KR';
      case 'fr': return 'fr_FR';
      case 'hi': return 'hi_IN';
      case 'zh': return 'zh_CN';
      case 'ja': return 'ja_JP';
      case 'it': return 'it_IT';
      case 'ar': return 'ar_SA';
      case 'de': return 'de_DE';
      case 'es': return 'es_ES';
      case 'en': return 'en_US';
    // 필요한 언어 추가
      default: return 'en_US';
    }
  }

  // --- [섹션 2] 비디오 로드 및 제어 로직 (핵심 요구사항 반영) ---

  // 유튜브 URL 입력 시 호출
  void _initializeYoutubeController(String url) {
    final l10n = AppLocalizations.of(context)!;
    String? videoId = YoutubePlayer.convertUrlToId(url);

    if (videoId != null) {
      // 기존 컨트롤러 해제
      _youtubeController?.dispose();

      // [요구사항 1] 시작 전에는 자유롭게 제어 가능 (mute: false)
      setState(() {
        _youtubeController = YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
            loop: true,
            enableCaption: false,
          ),
        );
        _currentVideoPath = url; // 경로 업데이트
        _isExerciseStarted = false; // 테스트 상태 초기화
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.invalidYoutubeUrl)),
      );
    }
  }

  // 로컬 비디오 선택 시 호출
  Future<void> _pickVideo(ImageSource source) async {
    try {
      final XFile? video = await _picker.pickVideo(source: source);
      if (video == null) return;

      final directory = await getApplicationDocumentsDirectory();
      final String fileName = 'DIY_${DateTime.now().millisecondsSinceEpoch}.mp4';
      final File savedVideo = await File(video.path).copy('${directory.path}/$fileName');

      // 로컬 파일은 유튜브 컨트롤러가 필요 없음
      _youtubeController?.dispose();
      _youtubeController = null;

      setState(() {
        _currentVideoPath = savedVideo.path;
        _isExerciseStarted = false;
      });
    } catch (e) {
      debugPrint('Video pick error: $e');
    }
  }

  // [요구사항 2] 운동 시작 버튼 로직 (음소거 및 재생)
  void _startExerciseTest() {
    if (_youtubeController != null) {
      _youtubeController!.mute(); // 음소거
      _youtubeController!.play(); // 재생
    }
    setState(() {
      _isExerciseStarted = true;
    });
  }

  // [요구사항 2] 재시작 버튼 로직 (음소거 유지 및 처음부터)
  void _restartExerciseTest() {
    if (_youtubeController != null) {
      _youtubeController!.seekTo(Duration.zero);
      _youtubeController!.mute();
      _youtubeController!.play();
    }
    // 로컬 파일인 경우 ExerciseVideoPlayer 내부에서 loop 처리되므로 별도 처리 불필요
  }

  // --- [섹션 3] 저장 및 화면 구성 ---

  void _saveExercise() {
    final l10n = AppLocalizations.of(context)!;

    if (_titleController.text.isEmpty || _currentVideoPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.diyInputError)),
      );
      return;
    }

    final String exerciseId = widget.exerciseToEdit?.id ?? 'custom_${DateTime.now().millisecondsSinceEpoch}';

    final newExercise = Exercise(
      id: exerciseId,
      name: _titleController.text,
      isCustom: true,
      videoPath: _currentVideoPath!, // 통합된 경로 사용
      description: _descriptionController.text.isEmpty
          ? l10n.diyDefaultDescription
          : _descriptionController.text,
    );

    Navigator.pop(context, newExercise);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _youtubeUrlController.dispose();
    _youtubeController?.dispose(); // 외부 컨트롤러 해제
    _animationController.dispose();
    _speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final double screenHeight = MediaQuery.of(context).size.height;
    final String pageTitle = widget.exerciseToEdit != null
        ? l10n.editExerciseTitle
        : l10n.diyExerciseCreationTitle;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(pageTitle, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          TextButton(
            onPressed: _saveExercise,
            child: Text(l10n.save, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 1. 제목 입력
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: l10n.exerciseTitleLabel,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                ),
              ),

              // 2. 유튜브 URL 입력
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _youtubeUrlController,
                        decoration: InputDecoration(
                          labelText: l10n.youtubeLinkLabel,
                          hintText: 'https://youtu.be/...',
                          prefixIcon: const Icon(Icons.link, color: Colors.red),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          filled: true,
                          fillColor: Colors.grey[100],
                        ),
                        onSubmitted: (val) {
                          if (val.isNotEmpty) {
                            _initializeYoutubeController(val);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        if (_youtubeUrlController.text.isNotEmpty) {
                          _initializeYoutubeController(_youtubeUrlController.text);
                          FocusScope.of(context).unfocus();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(l10n.loadButton),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 3. 비디오 플레이어 영역 (ExerciseVideoPlayer 위젯 사용)
              Container(
                height: screenHeight * 0.45,
                width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (_currentVideoPath != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: ExerciseVideoPlayer(
                          source: _currentVideoPath!,
                          // 유튜브 컨트롤러를 전달하여 부모가 제어 가능하게 함
                          youtubeController: _youtubeController,
                          fit: BoxFit.contain,
                        ),
                      )
                    else
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.videocam, color: Colors.white54, size: 50),
                          const SizedBox(height: 15),
                          ScaleTransition(
                            scale: _scaleAnimation,
                            child: Text(
                              l10n.selectVideoPrompt,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),

                    // 파일 선택 버튼 (비디오가 없을 때나 있을 때나 항상 표시)
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: Row(
                        children: [
                          FloatingActionButton(
                            heroTag: 'gallery',
                            mini: true,
                            backgroundColor: Colors.white,
                            child: const Icon(Icons.photo_library, color: Colors.deepPurple),
                            onPressed: () => _pickVideo(ImageSource.gallery),
                          ),
                          const SizedBox(width: 10),
                          FloatingActionButton(
                            heroTag: 'camera',
                            backgroundColor: Colors.deepPurple,
                            child: const Icon(Icons.camera_alt, color: Colors.white),
                            onPressed: () => _pickVideo(ImageSource.camera),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 4. [신규] 운동 시작/재시작 테스트 버튼 (유튜브 영상일 때만 활성화하여 기능 확인)
              if (_currentVideoPath != null && _youtubeController != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (!_isExerciseStarted)
                        ElevatedButton.icon(
                          onPressed: _startExerciseTest,
                          icon: const Icon(Icons.play_arrow),
                          label: const Text("Start Exercise (Test)"), // 다국어 필요 시 l10n 적용
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                          ),
                        )
                      else
                        ElevatedButton.icon(
                          onPressed: _restartExerciseTest,
                          icon: const Icon(Icons.refresh),
                          label: const Text("Restart (Test)"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                          ),
                        ),
                    ],
                  ),
                ),

              // 5. 설명 입력 (음성 인식 포함)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.exerciseDescriptionLabel,
                    hintText: l10n.exerciseDescriptionHint,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    filled: true,
                    fillColor: Colors.grey[100],
                    suffixIcon: IconButton(
                      onPressed: _listen,
                      icon: Icon(
                        _isListening ? Icons.mic : Icons.mic_none,
                        color: _isListening ? Colors.red : Colors.grey,
                      ),
                      tooltip: l10n.voiceInputTooltip,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // 하단 네비게이션
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 1, blurRadius: 10, offset: const Offset(0, -1)),
          ],
        ),
        child: SafeArea(
          child: BottomNavigationBar(
            onTap: (index) => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => MainScreen(initialIndex: index)),
                    (route) => false),
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Colors.grey[600],
            unselectedItemColor: Colors.grey[600],
            selectedFontSize: 12,
            unselectedFontSize: 12,
            elevation: 0,
            items: [
              BottomNavigationBarItem(icon: const Icon(Icons.home), label: l10n.home),
              BottomNavigationBarItem(icon: const Icon(Icons.bar_chart), label: l10n.report),
              BottomNavigationBarItem(icon: const Icon(Icons.person), label: l10n.mypage),
              BottomNavigationBarItem(icon: const Icon(Icons.settings), label: l10n.settings),
              BottomNavigationBarItem(icon: const Icon(Icons.update), label: l10n.update),
            ],
          ),
        ),
      ),
    );
  }
}