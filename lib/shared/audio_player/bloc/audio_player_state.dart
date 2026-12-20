class AudioPlayerState {
  final bool isPlaying;
  final bool isPaused;
  AudioPlayerState({this.isPlaying=false,this.isPaused=false});

  AudioPlayerState copyWith({
    bool? isPlaying = false,
   bool? isPaused = false

  }){
    return AudioPlayerState(
      isPlaying: isPlaying??this.isPlaying,
      isPaused: isPaused??this.isPaused
    );
  }
}
