
import 'package:video_player/video_player.dart';

class MediaPlayerState {
  final bool isPlaying;
  final bool isPaused;
  final bool started;
  final bool ended;
  final bool isSeeking;

  final VideoPlayerController? controller;
  final Future<void>? initializeFuture;

  const MediaPlayerState({
    this.isPlaying = false,
    this.ended = false,
    this.isPaused = false,
    this.started = false,
    this.isSeeking = false,
    this.controller,
    this.initializeFuture,
  });

  MediaPlayerState copyWith({
    bool? isPlaying,
    bool? isPaused,
    bool? started,
    bool? ended,
    bool? isSeeking,
    VideoPlayerController? controller,
    Future<void>? initializeFuture,
  }) {
    return MediaPlayerState(
      isPlaying: isPlaying ?? this.isPlaying,
      isPaused: isPaused ?? this.isPaused,
      started: started ?? this.started,
      ended: ended ?? this.ended,
      isSeeking: isSeeking ?? this.isSeeking,
      controller: controller ?? this.controller,
      initializeFuture: initializeFuture ?? this.initializeFuture,
    );
  }
}
