 class MediaPlayerEvent {}
class PlayMedia extends MediaPlayerEvent{}
class PauseMedia extends MediaPlayerEvent{}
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


class StartSeeking extends MediaPlayerEvent{
  final double value;
  StartSeeking(this.value);
}

class UpdateSeekValue extends MediaPlayerEvent{
   final double value;

  UpdateSeekValue(this.value);
}
class ToggleVolume extends MediaPlayerEvent{}
class ShowControls extends MediaPlayerEvent{}
class HideControls extends MediaPlayerEvent{}
class EnterFullScreen extends MediaPlayerEvent{}
class ExitFullScreen extends MediaPlayerEvent{}




