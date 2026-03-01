import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ExerciseVideoPlayer extends StatefulWidget {
  /// 파일 경로(assets/...) 또는 유튜브 URL(http...)
  final String source;

  /// 영상 맞춤 설정 (로컬 영상용)
  final BoxFit fit;

  /// 유튜브 자동 재생 여부
  final bool isAutoPlay;

  /// 외부에서 유튜브를 제어하기 위한 컨트롤러 (선택 사항)
  /// DIY 운동 생성 화면 등에서 부모가 제어할 때 사용
  final YoutubePlayerController? youtubeController;

  const ExerciseVideoPlayer({
    Key? key,
    required this.source,
    this.fit = BoxFit.contain,
    this.isAutoPlay = false,
    this.youtubeController,
  }) : super(key: key);

  @override
  State<ExerciseVideoPlayer> createState() => _ExerciseVideoPlayerState();
}

class _ExerciseVideoPlayerState extends State<ExerciseVideoPlayer> {
  // 모드 판별 플래그
  bool _isYoutube = false;

  // 컨트롤러들 (둘 중 하나만 활성화됨)
  VideoPlayerController? _localController;
  YoutubePlayerController? _youtubeController;

  // 초기화 상태
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  @override
  void didUpdateWidget(ExerciseVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 소스가 변경되거나 유튜브 컨트롤러가 변경되면 재초기화
    if (oldWidget.source != widget.source ||
        oldWidget.youtubeController != widget.youtubeController) {
      _disposeControllers();
      _isInitialized = false;
      _initPlayer();
    }
  }

  Future<void> _initPlayer() async {
    // 1. 소스 타입 판별 (http 또는 https로 시작하면 유튜브로 간주)
    _isYoutube = widget.source.startsWith('http') || widget.source.startsWith('https');

    try {
      if (_isYoutube) {
        // === 유튜브 초기화 ===
        if (widget.youtubeController != null) {
          // 외부에서 주입된 컨트롤러 사용
          _youtubeController = widget.youtubeController;
        } else {
          // 내부에서 생성
          final videoId = YoutubePlayer.convertUrlToId(widget.source);
          if (videoId != null) {
            _youtubeController = YoutubePlayerController(
              initialVideoId: videoId,
              flags: YoutubePlayerFlags(
                autoPlay: widget.isAutoPlay,
                mute: false,
                loop: true,
                enableCaption: false,
                forceHD: false,
              ),
            );
          }
        }
        // 유튜브는 빌더 내부에서 준비 상태를 알리므로 여기서는 true 처리
        if (mounted) setState(() => _isInitialized = true);

      } else {
        // === 로컬 파일(Assets) 초기화 ===
        _localController = VideoPlayerController.asset(widget.source);

        await _localController!.initialize();
        await _localController!.setLooping(true); // GIF 처럼 반복
        await _localController!.setVolume(0.0);   // 기본 음소거
        await _localController!.play();           // 자동 재생

        if (mounted) setState(() => _isInitialized = true);
      }
    } catch (e) {
      debugPrint('영상 초기화 오류 [${widget.source}]: $e');
    }
  }

  void _disposeControllers() {
    // 로컬 컨트롤러 해제
    _localController?.dispose();
    _localController = null;

    // 유튜브 컨트롤러 해제 (외부 주입이 아닐 때만 해제)
    if (widget.youtubeController == null) {
      _youtubeController?.dispose();
    }
    _youtubeController = null;
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. 초기화 실패 혹은 진행 중
    if (!_isInitialized) {
      return Container(
        color: Colors.black12,
        child: const Center(
          child: SizedBox(
            width: 30, height: 30,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    // 2. 유튜브 플레이어 렌더링
    if (_isYoutube && _youtubeController != null) {
      return YoutubePlayer(
        controller: _youtubeController!,
        showVideoProgressIndicator: true,
        progressIndicatorColor: Colors.blueAccent,
        progressColors: const ProgressBarColors(
          playedColor: Colors.blue,
          handleColor: Colors.blueAccent,
        ),
        // 전체 화면 등 레이아웃 문제 방지
        width: MediaQuery.of(context).size.width,
      );
    }

    // 3. 로컬 비디오 플레이어 렌더링
    if (!_isYoutube && _localController != null && _localController!.value.isInitialized) {
      return SizedBox.expand(
        child: FittedBox(
          fit: widget.fit,
          child: SizedBox(
            width: _localController!.value.size.width,
            height: _localController!.value.size.height,
            child: VideoPlayer(_localController!),
          ),
        ),
      );
    }

    // 4. 예외 상황 (로딩 실패 등)
    return const Center(child: Icon(Icons.error_outline));
  }
}