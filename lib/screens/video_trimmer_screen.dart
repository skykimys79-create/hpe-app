import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

/// 트리밍 결과를 담는 데이터 클래스.
/// 기존 5개 소비자 화면과 동일한 인터페이스를 유지합니다.
class VideoTrimResult {
  final File file;
  final int? trimStartMs;
  final int? trimEndMs;

  const VideoTrimResult({
    required this.file,
    this.trimStartMs,
    this.trimEndMs,
  });
}

/// media_kit 기반 동영상 편집(트리밍) 화면.
/// 모든 플랫폼(Android/iOS/Windows)에서 동일한 코드로 작동합니다.
class VideoTrimmerScreen extends StatefulWidget {
  final File file;

  const VideoTrimmerScreen({super.key, required this.file});

  @override
  State<VideoTrimmerScreen> createState() => _VideoTrimmerScreenState();
}

class _VideoTrimmerScreenState extends State<VideoTrimmerScreen> {
  // ── media_kit 핵심 객체 ──
  late final Player _player;
  late final VideoController _videoController;

  // ── 로딩 / 에러 상태 ──
  bool _isLoading = true;
  bool _loadError = false;
  String _errorMessage = '';

  // ── 영상 길이 (ms) ──
  double _durationMs = 0;

  // ── 트림 범위 (ms) ──
  double _trimStartMs = 0;
  double _trimEndMs = 0;

  // ── 현재 재생 위치 (ms) ──
  double _currentPositionMs = 0;

  // ── 재생 상태 ──
  bool _isPlaying = false;

  // ── 스트림 구독 (dispose 시 해제) ──
  final List<StreamSubscription> _subscriptions = [];

  // ── seek 피드백 루프 방지 플래그 ──
  bool _isSeeking = false;

  @override
  void initState() {
    super.initState();
    _player = Player();
    _videoController = VideoController(_player);
    _initializeVideo();
  }

  /// 영상 파일을 검증하고 media_kit Player로 로드합니다.
  Future<void> _initializeVideo() async {
    // 1) 파일 존재 여부 확인
    if (!widget.file.existsSync()) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = true;
        _errorMessage = '파일을 찾을 수 없습니다:\n${widget.file.path}';
      });
      return;
    }

    // 2) 빈 파일 확인
    final fileSize = widget.file.lengthSync();
    if (fileSize == 0) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = true;
        _errorMessage = '동영상 파일이 비어있습니다.';
      });
      return;
    }

    try {
      // 3) 미디어 파일 열기 (자동 재생 하지 않음)
      await _player.open(Media(widget.file.path), play: false);

      // 4) duration이 유효한 값이 될 때까지 대기 (15초 타임아웃)
      final duration = await _player.stream.duration
          .firstWhere((d) => d > Duration.zero)
          .timeout(const Duration(seconds: 15));

      if (!mounted) return;

      final durationMs = duration.inMilliseconds.toDouble();

      // 5) 위치(position) 스트림 구독
      _subscriptions.add(
        _player.stream.position.listen((position) {
          if (!mounted || _isSeeking) return;
          final posMs = position.inMilliseconds.toDouble();
          setState(() {
            _currentPositionMs = posMs.clamp(0, _durationMs);
          });

          // 트림 끝 지점에 도달하면 자동 일시정지
          if (_isPlaying && posMs >= _trimEndMs) {
            _player.pause();
            _player.seek(Duration(milliseconds: _trimEndMs.round()));
          }
        }),
      );

      // 6) 재생 상태(playing) 스트림 구독
      _subscriptions.add(
        _player.stream.playing.listen((playing) {
          if (!mounted) return;
          setState(() {
            _isPlaying = playing;
          });
        }),
      );

      // 7) 초기 상태 설정
      setState(() {
        _durationMs = durationMs;
        _trimStartMs = 0;
        _trimEndMs = durationMs;
        _currentPositionMs = 0;
        _isLoading = false;
      });
    } on TimeoutException {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = true;
        _errorMessage = '동영상 로딩 시간이 초과되었습니다.\n다시 시도해 주세요.';
      });
    } catch (e) {
      debugPrint('Video load error: $e');
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = true;
        _errorMessage = '동영상을 불러올 수 없습니다:\n$e';
      });
    }
  }

  /// 재생 / 일시정지 토글.
  Future<void> _togglePlayPause() async {
    if (_isPlaying) {
      await _player.pause();
    } else {
      // 트림 끝 지점 근처라면 시작 지점으로 이동 후 재생
      if (_currentPositionMs >= _trimEndMs - 100) {
        await _player.seek(Duration(milliseconds: _trimStartMs.round()));
      }
      // 트림 시작 지점보다 이전이면 시작 지점으로 이동
      if (_currentPositionMs < _trimStartMs) {
        await _player.seek(Duration(milliseconds: _trimStartMs.round()));
      }
      await _player.play();
    }
  }

  /// 특정 시간(ms)으로 이동.
  Future<void> _seekTo(double ms) async {
    _isSeeking = true;
    final clamped = ms.clamp(_trimStartMs, _trimEndMs);
    await _player.seek(Duration(milliseconds: clamped.round()));
    if (mounted) {
      setState(() {
        _currentPositionMs = clamped;
      });
    }
    // 약간의 지연 후 seek 플래그 해제 (position 스트림 피드백 방지)
    Future.delayed(const Duration(milliseconds: 100), () {
      _isSeeking = false;
    });
  }

  /// 트림 범위 변경 콜백.
  void _onTrimRangeChanged(RangeValues values) {
    _player.pause();
    final safeMax = max(_durationMs, 1.0);
    final start = values.start.clamp(0.0, safeMax - 1);
    final end = values.end.clamp(start + 1, safeMax);
    setState(() {
      _trimStartMs = start;
      _trimEndMs = end;
      // 현재 위치를 새 범위 내로 클램핑
      if (_currentPositionMs < start) {
        _currentPositionMs = start;
      } else if (_currentPositionMs > end) {
        _currentPositionMs = end;
      }
    });
    _seekTo(_currentPositionMs);
  }

  /// 편집 확인 → VideoTrimResult 반환.
  void _confirmTrim() {
    _player.pause();
    Navigator.of(context).pop(
      VideoTrimResult(
        file: widget.file,
        trimStartMs: _trimStartMs.round(),
        trimEndMs: _trimEndMs.round(),
      ),
    );
  }

  @override
  void dispose() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _player.dispose();
    super.dispose();
  }

  // ═══════════════════════════════════════════════════════════
  // UI 빌드
  // ═══════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.trimVideoTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: (_isLoading || _loadError) ? null : _confirmTrim,
            tooltip: l10n.trimSave,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loadError) return _buildErrorView();
    if (_isLoading) return _buildLoadingView();
    return _buildEditorView();
  }

  /// 로딩 화면
  Widget _buildLoadingView() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text(
              '동영상 로딩 중...',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  /// 에러 화면
  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.warning_amber_rounded,
                size: 64, color: Colors.orange),
            const SizedBox(height: 16),
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                    _loadError = false;
                    _errorMessage = '';
                  });
                  _initializeVideo();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('다시 시도'),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child:
                  const Text('돌아가기', style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }

  /// 메인 편집 화면 (모든 플랫폼 통합)
  Widget _buildEditorView() {
    final double safeMax = max(_durationMs, 1.0);
    final double clampedStart = _trimStartMs.clamp(0.0, safeMax - 1);
    final double clampedEnd = _trimEndMs.clamp(clampedStart + 1, safeMax);

    return Container(
      color: Colors.black,
      child: Column(
        children: [
          // ── 1. 비디오 표시 영역 ──
          Expanded(
            child: Center(
              child: Video(
                controller: _videoController,
                controls: NoVideoControls,
              ),
            ),
          ),

          // ── 2. 현재 위치 탐색 슬라이더 ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.white,
                inactiveTrackColor: Colors.white24,
                thumbColor: Colors.white,
                overlayColor: Colors.white24,
                trackHeight: 3,
              ),
              child: Slider(
                min: clampedStart,
                max: clampedEnd,
                value: _currentPositionMs.clamp(clampedStart, clampedEnd),
                onChangeStart: (_) {
                  _player.pause();
                },
                onChanged: (value) {
                  setState(() {
                    _currentPositionMs = value;
                  });
                },
                onChangeEnd: (value) {
                  _seekTo(value);
                },
              ),
            ),
          ),

          // ── 3. 현재 위치 / 구간 길이 라벨 ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '현재: ${_formatMs(_currentPositionMs.round())}',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
                Text(
                  '구간 길이: ${_formatMs((clampedEnd - clampedStart).round())}',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),

          // ── 4. 재생/일시정지 버튼 ──
          Center(
            child: IconButton(
              iconSize: 52,
              icon: Icon(
                _isPlaying
                    ? Icons.pause_circle_filled
                    : Icons.play_circle_filled,
                color: Colors.white,
              ),
              onPressed: _togglePlayPause,
            ),
          ),

          const SizedBox(height: 4),

          // ── 5. 트림 범위 슬라이더 ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const Text(
                  '분석할 구간을 선택하세요',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 4),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Colors.deepPurple,
                    inactiveTrackColor: Colors.deepPurple.withValues(alpha: 0.3),
                    rangeThumbShape: const RoundRangeSliderThumbShape(
                      enabledThumbRadius: 10,
                    ),
                    overlayColor: Colors.deepPurple.withValues(alpha: 0.2),
                    trackHeight: 5,
                  ),
                  child: RangeSlider(
                    values: RangeValues(clampedStart, clampedEnd),
                    min: 0,
                    max: safeMax,
                    labels: RangeLabels(
                      _formatMs(clampedStart.round()),
                      _formatMs(clampedEnd.round()),
                    ),
                    onChanged: _onTrimRangeChanged,
                  ),
                ),
              ],
            ),
          ),

          // ── 6. 시작/끝 라벨 ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '시작: ${_formatMs(clampedStart.round())}',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
                Text(
                  '끝: ${_formatMs(clampedEnd.round())}',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  /// 밀리초를 MM:SS 또는 H:MM:SS 형식으로 변환.
  String _formatMs(int ms) {
    final duration = Duration(milliseconds: max(ms, 0));
    final hours = duration.inHours;
    final minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (hours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }
}
