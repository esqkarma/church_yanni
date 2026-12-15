
import 'package:video_player/video_player.dart';

class MediaPlayerState {
  final bool isPlaying;
  final bool isPaused;
  final bool started;
  final bool ended;
  final bool isSeeking;
  final bool isMuted;
  final bool showControls;
  final bool isFullScreen;
  final double seekValue;

  final VideoPlayerController? controller;
  final Future<void>? initializeFuture;

  const MediaPlayerState({
    this.isPlaying = false,
    this.ended = false,
    this.isPaused = false,
    this.started = false,
    this.isSeeking = false,
    this.isMuted = false,
    this.showControls = false,
    this.seekValue = 0,
    this.isFullScreen = false,
    this.controller,
    this.initializeFuture,
  });

  MediaPlayerState copyWith({
    bool? isPlaying,
    bool? isPaused,
    bool? started,
    bool? ended,
    bool? isSeeking,
    bool? isMuted,
    bool? showControls,
    bool? isFullScreen,
    double?seekValue,
    VideoPlayerController? controller,
    Future<void>? initializeFuture,
  }) {
    return MediaPlayerState(
      isPlaying: isPlaying ?? this.isPlaying,
      isPaused: isPaused ?? this.isPaused,
      started: started ?? this.started,
      ended: ended ?? this.ended,
      isSeeking: isSeeking ?? this.isSeeking,
      isMuted: isMuted??this.isMuted,
      showControls: showControls??this.showControls,
      seekValue: seekValue??this.seekValue,
      isFullScreen: isFullScreen??this.isFullScreen,
      controller: controller ?? this.controller,
      initializeFuture: initializeFuture ?? this.initializeFuture,
    );
  }
}
