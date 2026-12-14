
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class MediaPlayerWidget extends StatefulWidget {
  const MediaPlayerWidget({super.key});

  @override
  State<MediaPlayerWidget> createState() => _MediaPlayerWidgetState();
}

class _MediaPlayerWidgetState extends State<MediaPlayerWidget> {
  late final VideoPlayerController controller;
  late final Future<void> initializeFuture;

  Timer? _hideTimer;

  bool _isMuted = true;
  bool _isFullscreen = false;
  bool _showControls = true;
  bool _isSeeking = false;
  double _seekValue = 0;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );

    initializeFuture = controller.initialize().then((_) async {
      await controller.setVolume(0);
      if (mounted) setState(() {});
    });
  }



  void _showControlsTemporarily() {
    _hideTimer?.cancel();

    setState(() => _showControls = true);

    if (!controller.value.isPlaying) return;

    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && controller.value.isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  Future<void> _togglePlayback() async {
    if (controller.value.isPlaying) {
      await controller.pause();
      _hideTimer?.cancel();
      if (mounted) setState(() => _showControls = true);
    } else {
      if (controller.value.isCompleted) {
        await controller.seekTo(Duration.zero);
      }

      await controller.play();
      _showControlsTemporarily();
    }
  }

  Future<void> _toggleMute() async {
    final newMuted = !_isMuted;

    setState(() => _isMuted = newMuted);

    await controller.setVolume(newMuted ? 0 : 1);

    _showControlsTemporarily();
  }

  Future<void> _toggleFullscreen() async {
    if (_isFullscreen) {
      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.edgeToEdge,
      );
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      if (mounted) Navigator.of(context).pop();
    } else {
      _hideTimer?.cancel();

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => _FullscreenVideoPage(
            controller: controller,
            isMuted: _isMuted,
            onMute: _toggleMute,
          ),
        ),
      );

      _showControlsTemporarily();
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: initializeFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text('Unable to load video'));
        }

        return _buildPlayer();
      },
    );
  }

  Widget _buildPlayer() {
    return Material(
      color: Colors.transparent,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              VideoPlayer(controller),
        
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _showControlsTemporarily,
                child: const SizedBox.expand(),
              ),
        
              ValueListenableBuilder(
                valueListenable: controller,
                builder: (context, value, child) {
                  return AnimatedOpacity(
                    opacity: _showControls ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: IgnorePointer(
                      ignoring: !_showControls,
                      child: Stack(
                        children: [
                          // Center play / pause.
                          Center(
                            child: IconButton(
                              onPressed: _togglePlayback,
                              icon: Icon(
                                value.isPlaying
                                    ? Icons.pause
                                    : Icons.play_arrow,
                                color: Colors.white,
                                size: 42,
                              ),
                            ),
                          ),
        
                          // Bottom controls.
                          Positioned(
                            left: 8,
                            right: 8,
                            bottom: 4,
                            child: Row(
                              children: [
                                Text(
                                  '${_formatDuration(value.position)} - ${_formatDuration(value.duration)}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9,
                                  ),
                                ),
        
                                const SizedBox(width: 5),
        
                                Expanded(
                                  child: SliderTheme(
                                    data: SliderTheme.of(context).copyWith(
                                      trackHeight: 3,
                                      thumbShape:
                                          const RoundSliderThumbShape(
                                        enabledThumbRadius: 2.5,
                                      ),
                                      overlayShape:
                                          const RoundSliderOverlayShape(
                                        overlayRadius: 7,
                                      ),
                                      activeTrackColor: Colors.red,
                                      inactiveTrackColor: Colors.white70,
                                      thumbColor: Colors.white,
                                    ),
                                    child: Slider(
                                      min: 0,
                                      max: value.duration.inMilliseconds > 0
                                          ? value.duration.inMilliseconds
                                              .toDouble()
                                          : 1,
                                      value: _isSeeking
                                          ? _seekValue
                                          : value.position.inMilliseconds
                                              .toDouble()
                                              .clamp(
                                                0,
                                                value.duration.inMilliseconds
                                                        .toDouble() >
                                                    0
                                                    ? value.duration
                                                        .inMilliseconds
                                                        .toDouble()
                                                    : 1,
                                              ),
                                      onChangeStart: (v) {
                                        _hideTimer?.cancel();
                                        setState(() {
                                          _isSeeking = true;
                                          _seekValue = v;
                                        });
                                      },
                                      onChanged: (v) {
                                        setState(() => _seekValue = v);
                                      },
                                      onChangeEnd: (v) async {
                                        await controller.seekTo(
                                          Duration(
                                            milliseconds: v.toInt(),
                                          ),
                                        );
                                        setState(() => _isSeeking = false);
                                        _showControlsTemporarily();
                                      },
                                    ),
                                  ),
                                ),
        
                                const SizedBox(width: 3),
        
                                // Mute / unmute.
                                GestureDetector(
                                  onTap: _toggleMute,
                                  child: Icon(
                                    _isMuted
                                        ? Icons.volume_off
                                        : Icons.volume_up,
                                    color: Colors.white,
                                    size: 19,
                                  ),
                                ),
        
                                const SizedBox(width: 8),
        
                                // Fullscreen.
                                GestureDetector(
                                  onTap: _toggleFullscreen,
                                  child: const Icon(
                                    Icons.fullscreen,
                                    color: Colors.white,
                                    size: 19,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FullscreenVideoPage extends StatefulWidget {
  final VideoPlayerController controller;
  final bool isMuted;
  final VoidCallback onMute;

  const _FullscreenVideoPage({
    required this.controller,
    required this.isMuted,
    required this.onMute,
  });

  @override
  State<_FullscreenVideoPage> createState() =>
      _FullscreenVideoPageState();
}

class _FullscreenVideoPageState extends State<_FullscreenVideoPage> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AspectRatio(
          aspectRatio: widget.controller.value.aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              VideoPlayer(widget.controller),
              Center(
                child: IconButton(
                  onPressed: () {
                    if (widget.controller.value.isPlaying) {
                      widget.controller.pause();
                    } else {
                      widget.controller.play();
                    }
                    setState(() {});
                  },
                  icon: Icon(
                    widget.controller.value.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
              Positioned(
                right: 15,
                bottom: 15,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: widget.onMute,
                      icon: Icon(
                        widget.isMuted
                            ? Icons.volume_off
                            : Icons.volume_up,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.fullscreen_exit,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
