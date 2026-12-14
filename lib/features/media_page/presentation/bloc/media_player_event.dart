 class MediaPlayerEvent {}
class PlayMedia extends MediaPlayerEvent{}
class ToggleController extends MediaPlayerEvent{}
class SkipTime extends MediaPlayerEvent{
  final bool skipLeft;
  final bool skipRight;
  SkipTime({this.skipLeft=false,this.skipRight=false});
}
class SeekToPosition extends MediaPlayerEvent{
 final Duration position;
 SeekToPosition(this.position); 
}

