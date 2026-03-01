// lib/screens/exercise_detail_screen.dart
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/main_screen.dart';
import 'package:hpe/utils/exercise_l10n_helper.dart';
import 'package:hpe/utils/exercise_media_helper.dart';
import 'package:hpe/widgets/diy_option_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:hpe/providers/locale_provider.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart'; // [필수] 유튜브 패키지

// 설정 키 상수
const String autoNavigateKey = 'autoNavigateNextExercise';
const String autoStartKey = 'autoStartExercise';
const String autoFullScreenKey = 'autoFullScreenKey';
const String restDurationKey = 'restDuration';
const String repIntervalKey = 'repInterval';
const String autoStartWorkoutKey = 'autoStartWorkout';
const String customWorkoutSettingsKey = 'customWorkoutSettings';

enum TimerState { stopped, exercising, resting, paused }
enum WorkoutType { reps, time }

class ExerciseDetailScreen extends StatefulWidget {
  final List<Exercise> exerciseList;
  final int currentIndex;

  const ExerciseDetailScreen({
    super.key,
    required this.exerciseList,
    required this.currentIndex,
  });

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  late FlutterTts flutterTts;
  Timer? _timer;
  late Exercise _currentExercise;

  // ▼▼▼ 비디오 컨트롤러 변수 ▼▼▼
  VideoPlayerController? _mainVideoController;
  VideoPlayerController? _previewVideoController;
  Future<void>? _initializeMainVideoFuture;

  // [신규] 유튜브 컨트롤러 변수
  YoutubePlayerController? _youtubeController;
  bool _isYoutubeVideo = false;
  // ▲▲▲▲▲▲

  TimerState _timerState = TimerState.stopped;
  // [수정] 초기값도 Time으로 변경하여 로딩 전 화면 깜빡임 방지
  WorkoutType _workoutType = WorkoutType.time;

  // 운동 설정 변수
  int _totalSets = 3;
  int _currentSet = 0;
  int _repsPerSet = 10;
  int _currentRep = 0;
  int _totalCount = 20; // [수정] 기본값 20초로 변경
  int _currentCountUp = 0;
  int _restDuration = 10;
  int _restCountdown = 0;
  bool _isWorkoutComplete = false;
  int _timerIntervalSeconds = 2;

  // 자동 설정 옵션
  // [수정됨] 초기값을 false로 변경하여 설정 로딩 전에도 비활성화 상태 유지
  bool _autoNavigate = false;
  bool _autoStart = false;
  bool _autoFullScreen = false;

  // UI 상태 변수
  bool _showNextStageButton = false;
  bool _isLoadingSettings = true;
  bool _isFullScreen = false;
  bool _showNextExercisePreview = false;
  bool _isSpeakingDescription = false;

  // 진행률 계산
  double get _progress {
    if (_timerState == TimerState.stopped || (_totalSets == 0 && _totalCount == 0)) return 0.0;
    if (_isWorkoutComplete) return 1.0;

    if (_workoutType == WorkoutType.time) {
      return _totalCount > 0 ? _currentCountUp / _totalCount : 0.0;
    } else {
      final setsCompleted = _currentSet - 1;
      final progressPerSet = _totalSets > 0 ? 1.0 / _totalSets : 0.0;
      double currentSetProgress = 0;

      if (_timerState == TimerState.exercising && _repsPerSet > 0) {
        currentSetProgress = (_currentRep / _repsPerSet) * progressPerSet;
      } else if (_timerState == TimerState.resting) {
        currentSetProgress = 0;
      }
      return (_totalSets > 0
          ? setsCompleted * progressPerSet + currentSetProgress
          : 0.0)
          .clamp(0.0, 1.0);
    }
  }

  @override
  void initState() {
    super.initState();
    _currentExercise = widget.exerciseList[widget.currentIndex];

    // ▼▼▼ 비디오 컨트롤러 초기화 호출 ▼▼▼
    _initializeVideoControllers();

    flutterTts = FlutterTts();
    _initTts();
    _loadSettingsAndAutoStart();
  }

  // ▼▼▼ 비디오 초기화 로직 (유튜브/로컬 분기 처리) ▼▼▼
  void _initializeVideoControllers() {
    final path = _currentExercise.videoPath;

    // 1. 유튜브 영상인지 확인
    if (_currentExercise.isCustom && path != null &&
        (path.contains('youtube.com') || path.contains('youtu.be') || path.startsWith('http'))) {

      String? videoId = YoutubePlayer.convertUrlToId(path);
      if (videoId != null) {
        _isYoutubeVideo = true;
        _youtubeController = YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(
            autoPlay: true,
            // [기능 1] 운동 시작 전 자유로운 제어를 위해 음소거 해제 및 컨트롤 표시
            mute: false,
            loop: true,
            hideControls: false,
            forceHD: false,
          ),
        );
      }
    }

    // 2. 유튜브가 아니라면 기존 로직(로컬 파일/Asset) 사용
    if (!_isYoutubeVideo) {
      _mainVideoController = ExerciseMediaHelper.createVideoController(_currentExercise);
      _initializeMainVideoFuture = _mainVideoController!.initialize().then((_) {
        _mainVideoController!.setLooping(true);
        _mainVideoController!.setVolume(0.0);
        _mainVideoController!.play();
        if (mounted) setState(() {});
      }).catchError((error) {
        debugPrint("메인 비디오 로드 실패: $error");
      });
    }

    // 3. 다음 단계 미리보기 설정
    if (widget.currentIndex < widget.exerciseList.length - 1) {
      final nextExercise = widget.exerciseList[widget.currentIndex + 1];

      bool nextIsYoutube = nextExercise.isCustom &&
          nextExercise.videoPath != null &&
          (nextExercise.videoPath!.startsWith('http'));

      if (!nextIsYoutube) {
        _previewVideoController = ExerciseMediaHelper.createVideoController(nextExercise);
        _previewVideoController!.initialize().then((_) {
          _previewVideoController!.setLooping(true);
          _previewVideoController!.setVolume(0.0);
          if (mounted) setState(() {});
        }).catchError((error) {
          debugPrint("미리보기 비디오 로드 실패: $error");
        });
      }
    }
  }

  // ▼▼▼ 통합 비디오 제어 헬퍼 메소드 ▼▼▼
  void _playVideo() {
    if (_isYoutubeVideo) {
      _youtubeController?.play();
    } else {
      _mainVideoController?.play();
    }
  }

  void _pauseVideo() {
    if (_isYoutubeVideo) {
      _youtubeController?.pause();
    } else {
      _mainVideoController?.pause();
    }
  }

  void _resetVideo() {
    if (_isYoutubeVideo) {
      _youtubeController?.seekTo(Duration.zero);
      _youtubeController?.pause();
    } else {
      _mainVideoController?.seekTo(Duration.zero);
      _mainVideoController?.pause();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    flutterTts.stop();

    _mainVideoController?.dispose();
    _previewVideoController?.dispose();
    _youtubeController?.dispose();

    if (_isFullScreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateTtsLanguage();
  }

  Future<void> _updateTtsLanguage() async {
    final localeProvider = Provider.of<LocaleProvider>(context);
    String languageCode = localeProvider.locale.languageCode;
    String ttsLang = 'en-US';
    if (languageCode == 'ko') { ttsLang = 'ko-KR'; }
    else if (languageCode == 'zh') { ttsLang = 'zh-CN'; }
    else if (languageCode == 'ja') { ttsLang = 'ja-JP'; }
    else if (languageCode == 'fr') { ttsLang = 'fr-FR'; }
    else if (languageCode == 'it') { ttsLang = 'it-IT'; }
    else if (languageCode == 'ar') { ttsLang = 'ar-SA'; }
    else if (languageCode == 'hi') { ttsLang = 'hi-IN'; }
    else if (languageCode == 'de') { ttsLang = 'de-DE'; }
    else if (languageCode == 'es') { ttsLang = 'es-ES'; }

    await flutterTts.setLanguage(ttsLang);
  }

  Future<void> _playDescription() async {
    if (_timerState != TimerState.stopped) {
      _stopWorkout();
    }
    if (_isSpeakingDescription) {
      await flutterTts.stop();
      if (mounted) {
        setState(() => _isSpeakingDescription = false);
        await flutterTts.setSpeechRate(0.5);
        await flutterTts.setPitch(1.0);
      }
      return;
    }

    final String description = ExerciseMediaHelper.getDescription(context, _currentExercise);

    if (mounted) {
      setState(() => _isSpeakingDescription = true);
    }
    await flutterTts.setSpeechRate(0.4);
    await flutterTts.setPitch(0.9);

    flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() => _isSpeakingDescription = false);
        flutterTts.setSpeechRate(0.5);
        flutterTts.setPitch(1.0);
      }
    });
    await flutterTts.speak(description);
  }

  void _showPreview() {
    if (!mounted) return;
    bool hasNextStage = widget.currentIndex < widget.exerciseList.length - 1;
    if (hasNextStage) {
      setState(() {
        _showNextExercisePreview = true;
        _previewVideoController?.play();
      });
    }
  }

  void _hidePreview() {
    if (!mounted) return;
    if (_showNextExercisePreview) {
      setState(() {
        _showNextExercisePreview = false;
        _previewVideoController?.pause();
      });
    }
  }

  Future<void> _enterFullScreen() async {
    if (!mounted || _isFullScreen) return;
    setState(() => _isFullScreen = true);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  Future<void> _exitFullScreen() async {
    if (!mounted || !_isFullScreen) return;
    setState(() => _isFullScreen = false);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  Future<void> _loadSettingsAndAutoStart() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;

    setState(() {
      // [수정됨] null일 경우(초기 실행) 기본값을 false(비활성화)로 설정
      _autoNavigate = prefs.getBool(autoNavigateKey) ?? false;
      _autoStart = prefs.getBool(autoStartKey) ?? false;
      _autoFullScreen = prefs.getBool(autoFullScreenKey) ?? false;

      _restDuration = (prefs.getDouble(restDurationKey) ?? 10.0).toInt();
      _timerIntervalSeconds = (prefs.getDouble(repIntervalKey) ?? 2.0).toInt();

      String? savedSettings = prefs.getString(autoStartWorkoutKey);
      if (savedSettings != null) {
        try {
          final Map<String, dynamic> settings = jsonDecode(savedSettings);
          _workoutType = WorkoutType.values[settings['type'] ?? 0];
          _totalSets = settings['sets'] ?? 3;
          _repsPerSet = settings['reps'] ?? 10;
          _totalCount = settings['time'] ?? 30;
        } catch (e) {
          _workoutType = WorkoutType.reps;
          _totalSets = 3;
          _repsPerSet = 10;
        }
      } else {
        // [수정됨] 저장된 설정이 없을 경우(초기 실행) 기본값을 시간(Time) 모드, 20초로 설정
        _workoutType = WorkoutType.time;
        _totalSets = 3;
        _repsPerSet = 10;
        _totalCount = 20;
      }

      if (_workoutType == WorkoutType.reps) {
        _currentSet = 1;
      } else {
        _currentCountUp = 0;
      }

      _isLoadingSettings = false;
    });

    if (_autoStart) {
      setState(() {
        _timerState = TimerState.resting;
        _restCountdown = _restDuration;
      });
      if (_restDuration == 0) {
        _startFirstWorkout();
      } else {
        _startRestTimer(onRestFinished: _startFirstWorkout);
      }
    }
  }

  void _showDIYSettingDialog() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              title: Text(l10n.diySettingTitle,
                  style: const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildTypeButton(
                          l10n.repsType, WorkoutType.reps, setStateDialog),
                      const SizedBox(width: 10),
                      _buildTypeButton(
                          l10n.timeType, WorkoutType.time, setStateDialog),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (_workoutType == WorkoutType.reps)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        DIYOptionPicker(
                          label: l10n.setsLabel,
                          value: _totalSets,
                          min: 1,
                          max: 9,
                          onChanged: (val) =>
                              setStateDialog(() => _totalSets = val),
                        ),
                        DIYOptionPicker(
                          label: l10n.repsLabel,
                          value: _repsPerSet,
                          min: 1,
                          max: 99,
                          onChanged: (val) =>
                              setStateDialog(() => _repsPerSet = val),
                        ),
                      ],
                    )
                  else
                    DIYOptionPicker(
                      label: l10n.timeLabel,
                      value: _totalCount,
                      min: 10,
                      max: 100,
                      onChanged: (val) =>
                          setStateDialog(() => _totalCount = val),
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
                  child: Text(l10n.apply),
                  onPressed: () {
                    Navigator.pop(context);
                    _stopWorkout(reset: true);
                    setState(() {});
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
      String text, WorkoutType type, StateSetter setStateDialog) {
    bool isSelected = _workoutType == type;
    return GestureDetector(
      onTap: () {
        setStateDialog(() => _workoutType = type);
      },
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

  Future<void> _startRestTimer({required VoidCallback onRestFinished}) async {
    if (!mounted) return;
    _timer?.cancel();
    final l10n = AppLocalizations.of(context)!;
    if (widget.currentIndex == 0) {
      await _speak(l10n.autoStartMessage(_restCountdown));
    } else {
      await _speak(l10n.restStart);
    }
    if (!mounted) return;
    _runAutoStartRestCounter(onRestFinished);
  }

  void _runAutoStartRestCounter(VoidCallback onRestFinished) async {
    if (!mounted || _timerState != TimerState.resting) return;
    if (_restCountdown == 0) {
      if (mounted) {
        setState(() => _timerState = TimerState.stopped);
        onRestFinished();
      }
      return;
    }
    await _speak('$_restCountdown');
    _timer = Timer(Duration(seconds: _timerIntervalSeconds), () {
      if (mounted) {
        setState(() => _restCountdown--);
        _runAutoStartRestCounter(onRestFinished);
      }
    });
  }

  void _startFirstWorkout() {
    if (!mounted) return;
    if (_workoutType == WorkoutType.reps) {
      _startRepsWorkout();
    } else {
      _startTimedWorkout();
    }
  }

  // 횟수 기준 운동 시작
  void _startRepsWorkout() {
    _stopWorkout(reset: true);
    if (!mounted) return;

    // [참고] 여기서 mute를 호출하지 않고, 실제 재생이 시작되는 _startSet에서 호출합니다.

    setState(() {
      _workoutType = WorkoutType.reps;
      _currentSet = 1;
      _totalCount = 0;
      _currentCountUp = 0;
      _isWorkoutComplete = false;
      _showNextStageButton = false;
    });
    _startSet();
  }

  // 시간 기준 운동 시작
  void _startTimedWorkout() {
    _stopWorkout(reset: true);
    if (!mounted) return;

    // [참고] 여기서 mute를 호출하지 않고, 실제 재생이 시작되는 _startCountUpTimer에서 호출합니다.

    setState(() {
      _workoutType = WorkoutType.time;
      _currentCountUp = 0;
      _totalSets = 0;
      _currentSet = 0;
      _repsPerSet = 0;
      _currentRep = 0;
      _isWorkoutComplete = false;
      _timerState = TimerState.exercising;
      _showNextStageButton = false;
    });
    _startCountUpTimer();
  }

  Future<void> _startCountUpTimer() async {
    _timer?.cancel();
    if (!mounted) return;

    // [수정] 4단계 해결: 시간 운동 시작 시(또는 재시작 시) 강제로 음소거를 적용합니다.
    if (_isYoutubeVideo) {
      _youtubeController?.mute();
    }
    _playVideo();

    final l10n = AppLocalizations.of(context)!;
    await _speak(l10n.exerciseStart);
    if (!mounted || _timerState == TimerState.stopped) return;
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted || _timerState != TimerState.exercising) return;
    if (_autoFullScreen) await _enterFullScreen();
    if (_totalCount > 0) {
      _runCountUpTimer();
    } else {
      _completeWorkout();
    }
  }

  void _runCountUpTimer() async {
    if (!mounted || _timerState != TimerState.exercising) return;
    int nextCount = _currentCountUp + 1;
    int secondsRemaining = _totalCount - nextCount;
    int triggerPoint = (5 / _timerIntervalSeconds).ceil();
    bool hasNextStage = widget.currentIndex < widget.exerciseList.length - 1;
    if (hasNextStage && _autoNavigate && secondsRemaining == triggerPoint) {
      _showPreview();
    }
    if (nextCount > _totalCount) {
      _completeWorkout();
      return;
    }
    setState(() => _currentCountUp = nextCount);
    await _speak('$nextCount');
    _timer = Timer(Duration(seconds: _timerIntervalSeconds), () {
      if (mounted) _runCountUpTimer();
    });
  }

  Future<void> _startSet() async {
    if (!mounted) return;
    if (_timerState == TimerState.stopped && _currentSet != 1) return;
    _timer?.cancel();
    setState(() {
      _timerState = TimerState.exercising;
      _currentRep = 0;

      // [수정] 4단계 해결: 횟수 운동 세트 시작 시(또는 재시작 시) 강제로 음소거를 적용합니다.
      if (_isYoutubeVideo) {
        _youtubeController?.mute();
      }
      _playVideo();
    });
    final l10n = AppLocalizations.of(context)!;
    await _speak(l10n.exerciseStart);
    if (!mounted || _timerState == TimerState.stopped) return;
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted || _timerState != TimerState.exercising) return;
    if (_autoFullScreen) await _enterFullScreen();
    if (_repsPerSet > 0) {
      _runRepCounter();
    } else {
      _completeWorkout();
    }
  }

  void _runRepCounter() async {
    if (!mounted || _timerState != TimerState.exercising) return;
    int nextRep = _currentRep + 1;
    int repsRemaining = _repsPerSet - nextRep;
    int triggerPoint = (5 / _timerIntervalSeconds).ceil();
    bool hasNextStage = widget.currentIndex < widget.exerciseList.length - 1;

    if (hasNextStage &&
        _autoNavigate &&
        _currentSet == _totalSets &&
        repsRemaining == triggerPoint) _showPreview();

    if (nextRep > _repsPerSet) {
      if (_currentSet < _totalSets) {
        _startRest();
      } else {
        _completeWorkout();
      }
      return;
    }
    setState(() => _currentRep = nextRep);
    await _speak('$nextRep');
    _timer = Timer(Duration(seconds: _timerIntervalSeconds), () {
      if (mounted) _runRepCounter();
    });
  }

  void _startRest() async {
    if (!mounted) return;
    _timer?.cancel();
    _hidePreview();
    await _exitFullScreen();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _timerState = TimerState.resting;
      _restCountdown = 5;
    });
    await _speak(l10n.rest);
    if (!mounted || _timerState == TimerState.stopped) return;
    if (_restCountdown == 0) {
      if (!mounted) return;
      setState(() => _currentSet++);
      _startSet();
      return;
    }
    _runRestCounter();
  }

  void _runRestCounter() async {
    if (!mounted || _timerState != TimerState.resting) return;
    if (_restCountdown == 0) {
      if (mounted) {
        setState(() => _currentSet++);
        _startSet();
      }
      return;
    }
    await _speak('$_restCountdown');
    _timer = Timer(Duration(seconds: _timerIntervalSeconds), () {
      if (mounted) {
        setState(() => _restCountdown--);
        _runRestCounter();
      }
    });
  }

  Future<void> _completeWorkout() async {
    if (!mounted) return;
    _timer?.cancel();
    bool needsNextStageButton =
        !_autoNavigate && widget.currentIndex < widget.exerciseList.length - 1;
    bool hasNextStage = widget.currentIndex < widget.exerciseList.length - 1;
    await _exitFullScreen();
    _hidePreview();
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() {
      _timerState = TimerState.stopped;
      _isWorkoutComplete = true;
      if (_workoutType == WorkoutType.reps) _currentSet = _totalSets;
      _showNextStageButton = needsNextStageButton;
    });
    final l10n = AppLocalizations.of(context)!;
    await _speak(l10n.allExercisesCompleted);
    if (!mounted) return;

    if (_autoNavigate) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      if (hasNextStage) {
        await _speak(l10n.nextStage);
        await Future.delayed(const Duration(milliseconds: 1000));
        if (mounted) _goToNextStage();
      } else {
        await Future.delayed(const Duration(seconds: 1));
        if (mounted) Navigator.of(context).pop();
      }
    } else if (hasNextStage) {
      _showPreview();
    } else if (!hasNextStage) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) Navigator.of(context).pop();
    }
  }

  // 운동 일시정지
  void _pauseWorkout() {
    _timer?.cancel();
    flutterTts.stop();
    _hidePreview();
    _exitFullScreen();
    if (mounted) {
      setState(() => _timerState = TimerState.paused);

      // [기능 3] 일시정지 시에는 영상을 단순 멈춤 상태로 전환 (소리 켜기 등 제어 가능)
      _pauseVideo();
    }
  }

  // 운동 재개
  void _resumeWorkout() async {
    if (!mounted) return;
    if (_autoFullScreen) await _enterFullScreen();

    // [기능 3] 재개 시 다시 음소거 적용
    if (_isYoutubeVideo) {
      _youtubeController?.mute();
    }

    setState(() {
      _playVideo();

      if (_restCountdown > 0) {
        _timerState = TimerState.resting;
        bool isInitialRest = false;
        if (_workoutType == WorkoutType.reps) {
          isInitialRest = (_currentSet == 1 && _currentRep == 0);
        } else {
          isInitialRest = (_currentCountUp == 0);
        }
        if (isInitialRest) {
          _runAutoStartRestCounter(_startFirstWorkout);
        } else {
          _runRestCounter();
        }
      } else {
        _timerState = TimerState.exercising;
        if (_workoutType == WorkoutType.time) {
          _runCountUpTimer();
        } else {
          _runRepCounter();
        }
      }
    });
  }

  void _stopWorkout({bool reset = false}) {
    _timer?.cancel();
    flutterTts.stop();
    if (_isSpeakingDescription) {
      setState(() => _isSpeakingDescription = false);
      flutterTts.setSpeechRate(0.5);
      flutterTts.setPitch(1.0);
    }
    _hidePreview();
    _exitFullScreen();

    _pauseVideo();

    if (reset) {
      _resetVideo();
    }

    if (mounted) {
      setState(() {
        _timerState = TimerState.stopped;
        _isWorkoutComplete = false;
        _showNextStageButton = false;
        if (reset) {
          _currentSet = _workoutType == WorkoutType.reps ? 1 : 0;
          _currentRep = 0;
          _currentCountUp = 0;
          _restCountdown = 0;
        }
      });
    }
  }

  void _goToNextStage() {
    if (!mounted) return;
    _hidePreview();
    setState(() => _showNextStageButton = false);
    if (widget.currentIndex < widget.exerciseList.length - 1) {
      Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, a1, a2) => ExerciseDetailScreen(
                exerciseList: widget.exerciseList,
                currentIndex: widget.currentIndex + 1),
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
          ));
    } else {
      if (mounted) Navigator.of(context).pop();
    }
  }

  void _navigateToMainScreenTab(BuildContext context, int index) {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
            builder: (context) => MainScreen(initialIndex: index)),
            (route) => false);
  }

  void _initTts() async {
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (_isSpeakingDescription) return;

    if (_timerState == TimerState.stopped &&
        !_isWorkoutComplete &&
        !text.contains(l10n.nextStageButton) &&
        !text.contains(l10n.restStart) &&
        !text.contains(l10n.autoStartMessage(_restCountdown)) &&
        _restCountdown == 0) return;

    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  Future<void> _showMyExerciseListsDialog() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final List<String> myLists = prefs.getStringList('myExerciseLists') ?? [];
    final String? selectedListName = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(l10n.mypage),
          content: SizedBox(
            width: double.maxFinite,
            child: myLists.isEmpty
                ? Center(child: Text(l10n.addExercisePrompt))
                : ListView.builder(
              shrinkWrap: true,
              itemCount: myLists.length,
              itemBuilder: (context, index) {
                final listName = myLists[index];
                return ListTile(
                    title: Text(listName),
                    onTap: () => Navigator.of(context).pop(listName));
              },
            ),
          ),
          actions: <Widget>[
            TextButton(
                child: Text(l10n.cancel),
                onPressed: () => Navigator.of(context).pop())
          ],
        );
      },
    );
    if (selectedListName != null && selectedListName.isNotEmpty && mounted) {
      final bool added = await _addExerciseToSelectedMypageList(
          selectedListName, _currentExercise);
      if (mounted) {
        final translatedName = _currentExercise.isCustom
            ? _currentExercise.name
            : ExerciseL10nHelper.translate(context, _currentExercise.name);

        if (added) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(
                  '$translatedName이(가) "$selectedListName" ${l10n.mypage}에 추가되었습니다.')));
        } else {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.exerciseAlreadyAdded)));
        }
      }
    }
  }

  Future<bool> _addExerciseToSelectedMypageList(
      String listName, Exercise exercise) async {
    final prefs = await SharedPreferences.getInstance();
    final String listSpecificKey = 'myExercises_$listName';
    final List<String> savedExercisesJson =
        prefs.getStringList(listSpecificKey) ?? [];
    List<Map<String, dynamic>> exercisesList = [];
    bool alreadyExists = false;
    for (String jsonString in savedExercisesJson) {
      try {
        final Map<String, dynamic> exerciseMap = jsonDecode(jsonString);
        exercisesList.add(exerciseMap);
        if (exerciseMap['id'] == exercise.id) alreadyExists = true;
      } catch (e) {
        print("운동 JSON 디코딩 오류 ($listSpecificKey): $e");
      }
    }
    if (!alreadyExists) {
      exercisesList.add(exercise.toJson());
      final List<String> updatedExercisesJson =
      exercisesList.map((exMap) => jsonEncode(exMap)).toList();
      await prefs.setStringList(listSpecificKey, updatedExercisesJson);
      return true;
    } else {
      return false;
    }
  }

  Future<void> _saveInterval(double interval) async {
    setState(() => _timerIntervalSeconds = interval.toInt());
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(repIntervalKey, interval);
  }

  AppBar _buildAppBar(BuildContext context, AppLocalizations l10n,
      double logoHeight, double appBarHeight) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1.0,
      iconTheme: const IconThemeData(color: Colors.black),
      leadingWidth: appBarHeight + 56,
      leading: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (Navigator.canPop(context)) {
                Navigator.of(context).pop();
                if (Navigator.canPop(context)) Navigator.of(context).pop();
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                  height: logoHeight,
                  width: logoHeight,
                  child: Image.asset('assets/images/logo.png',
                      fit: BoxFit.contain)),
            ),
          ),
          IconButton(
              icon: const Icon(Icons.add_circle_outline,
                  color: Colors.deepPurple),
              tooltip: '${l10n.mypage}에 추가',
              onPressed: _showMyExerciseListsDialog),
        ],
      ),
      title: Text(
          _currentExercise.isCustom
              ? _currentExercise.name
              : ExerciseL10nHelper.translate(context, _currentExercise.name),
          style: const TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold)),
      centerTitle: true,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          onPressed: _playDescription,
          icon: Icon(
            _isSpeakingDescription
                ? Icons.stop_circle_outlined
                : Icons.volume_up_outlined,
            color: _isSpeakingDescription ? Colors.red : Colors.deepPurple,
            size: 28,
          ),
          tooltip: '운동 설명 듣기',
        ),
        if (!_isLoadingSettings)
          IconButton(
            onPressed: _showDIYSettingDialog,
            icon: const Icon(Icons.tune, color: Colors.deepPurple),
            tooltip: '운동 설정 (DIY)',
          ),
      ],
    );
  }

  Widget _buildBottomNavBar(BuildContext context, AppLocalizations l10n) {
    final String progressText =
        "(${widget.currentIndex + 1}/${widget.exerciseList.length})";

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(color: Colors.white, boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                spreadRadius: 1,
                blurRadius: 5)
          ]),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_timerState != TimerState.stopped)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8.0, 0, 8.0, 4.0),
                  child: Column(
                    children: [
                      LinearProgressIndicator(
                          value: _progress,
                          minHeight: 12,
                          backgroundColor: Colors.grey[300],
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.deepPurple)),
                      const SizedBox(height: 4),
                      Text(
                        _isWorkoutComplete
                            ? l10n.allExercisesCompleted
                            : _workoutType == WorkoutType.reps
                            ? "${_timerState == TimerState.resting ? l10n.restcount : l10n.exercisecount}: ${_totalSets - _currentSet + 1} / $_totalSets $progressText"
                            : _timerState == TimerState.resting
                            ? "${l10n.restcount}: $_restCountdown $progressText"
                            : "${l10n.exercisecount}: $_currentCountUp / $_totalCount $progressText",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      )
                    ],
                  ),
                ),
              if (!_isLoadingSettings)
                if (_showNextStageButton)
                  _buildNextStageButton()
                else if (_timerState == TimerState.paused)
                  _buildPausedButtons(l10n)
                else if (_timerState == TimerState.exercising ||
                      _timerState == TimerState.resting)
                    _buildPauseButton(l10n)
                  else
                    _buildSingleStartButton(),
            ],
          ),
        ),
        BottomNavigationBar(
          onTap: (index) => _navigateToMainScreenTab(context, index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey[600],
          currentIndex: 0,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          elevation: 5.0,
          items: [
            BottomNavigationBarItem(
                icon: const Icon(Icons.home), label: l10n.home),
            BottomNavigationBarItem(
                icon: const Icon(Icons.bar_chart), label: l10n.report),
            BottomNavigationBarItem(
                icon: const Icon(Icons.person), label: l10n.mypage),
            BottomNavigationBarItem(
                icon: const Icon(Icons.settings), label: l10n.settings),
            BottomNavigationBarItem(
                icon: const Icon(Icons.update), label: l10n.update),
          ],
        ),
      ],
    );
  }

  Widget _buildSingleStartButton() {
    final l10n = AppLocalizations.of(context)!;
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        child: ElevatedButton.icon(
          onPressed: () {
            if (_workoutType == WorkoutType.reps) {
              _startRepsWorkout();
            } else {
              _startTimedWorkout();
            }
          },
          icon: const Icon(Icons.play_arrow),
          label: Text(l10n.exerciseStart,
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
      ),
    );
  }

  Widget _buildPauseButton(AppLocalizations l10n) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        child: ElevatedButton.icon(
          onPressed: _pauseWorkout,
          icon: const Icon(Icons.pause),
          label: Text(l10n.stopExercise,
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orangeAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
      ),
    );
  }

  Widget _buildPausedButtons(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _stopWorkout(reset: true),
              icon: const Icon(Icons.stop),
              label: Text(l10n.quitExercise ?? "종료",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _resumeWorkout,
              icon: const Icon(Icons.play_arrow),
              label: Text(l10n.resumeExercise ?? "다시 시작",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12)),
            ),
          ),
        ],
      ),
    );
  }

  void _restartWorkout() {
    if (_workoutType == WorkoutType.reps) {
      _startRepsWorkout();
    } else {
      _startTimedWorkout();
    }
  }

  Widget _buildNextStageButton() {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: _goToNextStage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(l10n.nextStageButton,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _restartWorkout,
              icon: const Icon(Icons.refresh, color: Colors.white),
              label: Text(l10n.restartExercise,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 전체 화면 비디오 모드
  Widget _buildFullScreenVideo(AppLocalizations l10n) {
    String displayText = '';
    if (_timerState == TimerState.exercising) {
      displayText = _workoutType == WorkoutType.reps
          ? '$_currentRep'
          : '$_currentCountUp';
    } else if (_timerState == TimerState.resting) {
      displayText = '$_restCountdown';
    } else if (_timerState == TimerState.paused) {}

    Widget playerWidget;
    if (_isYoutubeVideo && _youtubeController != null) {
      playerWidget = YoutubePlayer(
        controller: _youtubeController!,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.red,
      );
    } else if (_mainVideoController != null && _mainVideoController!.value.isInitialized) {
      playerWidget = VideoPlayer(_mainVideoController!);
    } else {
      playerWidget = const CircularProgressIndicator(color: Colors.white);
    }

    return GestureDetector(
      onTap: _exitFullScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: Colors.black),
          Center(
              child: AspectRatio(
                aspectRatio: _isYoutubeVideo
                    ? 16/9
                    : (_mainVideoController?.value.aspectRatio ?? 16/9),
                child: playerWidget,
              )
          ),
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Text(displayText,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: _timerState == TimerState.resting
                        ? Colors.orange
                        : Colors.white,
                    decoration: TextDecoration.none,
                    shadows: const [
                      Shadow(
                          blurRadius: 10.0,
                          color: Colors.black,
                          offset: Offset(2.0, 2.0))
                    ])),
          ),
          _buildNextExercisePreview(),
        ],
      ),
    );
  }

  Widget _buildNextExercisePreview() {
    if (!_showNextExercisePreview) return const SizedBox.shrink();
    final int nextIndex = widget.currentIndex + 1;
    if (nextIndex >= widget.exerciseList.length) return const SizedBox.shrink();
    final nextExercise = widget.exerciseList[nextIndex];

    final l10n = AppLocalizations.of(context)!;

    return Positioned(
      bottom: 16,
      right: 16,
      child: Material(
        elevation: 8.0,
        borderRadius: BorderRadius.circular(8.0),
        clipBehavior: Clip.antiAlias,
        child: Container(
          width: 120,
          height: 150,
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: (_previewVideoController != null && _previewVideoController!.value.isInitialized)
                    ? FittedBox(
                  fit: BoxFit.contain,
                  child: SizedBox(
                    width: _previewVideoController!.value.size.width,
                    height: _previewVideoController!.value.size.height,
                    child: VideoPlayer(_previewVideoController!),
                  ),
                )
                    : const Center(child: Icon(Icons.movie, color: Colors.grey)),
              ),
              Container(
                  color: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Center(
                      child: Text(l10n.nextStage.toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              decoration: TextDecoration.none)))),
              Expanded(
                  flex: 1,
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4.0, vertical: 2.0),
                      child: Center(
                          child: Text(
                              nextExercise.isCustom
                                  ? nextExercise.name
                                  : ExerciseL10nHelper.translate(context, nextExercise.name),
                              style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                  decoration: TextDecoration.none),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis)))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntervalButton(
      BuildContext context, int seconds, bool isSelected) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _saveInterval(seconds.toDouble()),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
              color: isSelected
                  ? Colors.white.withOpacity(0.9)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8)),
          child: Text('${seconds}s',
              style: TextStyle(
                  color: isSelected ? Colors.deepPurple : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appBarHeight = AppBar().preferredSize.height;
    final logoHeight = appBarHeight * 0.7;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _isFullScreen
          ? null
          : _buildAppBar(context, l10n, logoHeight, appBarHeight),
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Stack(
              children: [
                Column(
                  children: [
                    if (_isLoadingSettings)
                      const Expanded(
                          child: Center(child: CircularProgressIndicator()))
                    else
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(16.0),
                          child: Center(
                            child: GestureDetector(
                              onTap: () {
                                if (_timerState != TimerState.stopped &&
                                    !_isFullScreen) _enterFullScreen();
                              },
                              child: AspectRatio(
                                aspectRatio: _isYoutubeVideo
                                    ? 16/9
                                    : (_mainVideoController?.value.aspectRatio ?? 16/9),
                                child: _isYoutubeVideo && _youtubeController != null
                                    ? YoutubePlayer(
                                  controller: _youtubeController!,
                                  showVideoProgressIndicator: true,
                                  progressIndicatorColor: Colors.deepPurple,
                                )
                                    : FutureBuilder(
                                  future: _initializeMainVideoFuture,
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.done) {
                                      return VideoPlayer(_mainVideoController!);
                                    } else {
                                      return const SizedBox(
                                        height: 200,
                                        child: Center(child: CircularProgressIndicator()),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                if (!_isLoadingSettings && !_isFullScreen)
                  Positioned(
                    left: 16,
                    bottom: 16,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(10)),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        _buildIntervalButton(
                            context, 1, _timerIntervalSeconds == 1),
                        _buildIntervalButton(
                            context, 2, _timerIntervalSeconds == 2),
                        _buildIntervalButton(
                            context, 3, _timerIntervalSeconds == 3)
                      ]),
                    ),
                  ),
                if (!_isFullScreen) _buildNextExercisePreview(),
              ],
            ),
          ),
          if (_isFullScreen) _buildFullScreenVideo(l10n),
        ],
      ),
      bottomNavigationBar:
      _isFullScreen ? null : _buildBottomNavBar(context, l10n),
    );
  }
}