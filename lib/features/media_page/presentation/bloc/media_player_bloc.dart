import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_event.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_state.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';


class MediaPlayerBloc extends Bloc<MediaPlayerEvent, MediaPlayerState> {
  MediaPlayerBloc() : super(MediaPlayerState()) {
    on<PlayMedia>(playmedia);
    on<PauseMedia>(pauseMedia);
    on<ToggleController>(toggleController);
    on<SkipTime>(skipTime);
    on<SeekToPosition>(seekToPosition);
    on<ToggleVolume>(toggleVolume);
    on<ShowControls>(showControls);
    on<HideControls>(hideControls);
    on<StartSeeking>(startSeeking);
    on<UpdateSeekValue>(updateSeeking);
    on<EnterFullScreen>(enterFullScreen);
       on<ExitFullScreen>(exitFullScreen);  
  }
  late final VideoPlayerController controller;
  late final Future<void> initializeFuture;
  Timer? timer;


///INITIALIZATION MEDIA
Future<void> playmedia(PlayMedia event,Emitter<MediaPlayerState> emit) async{

try{

controller = VideoPlayerController.networkUrl(Uri.parse("https://docs.evostream.com/sample_content/assets/bunny.mp4"));
initializeFuture = controller.initialize().then((_){
  controller.setVolume(0);
  controller.play();
 
});

resetControls();
emit(state.copyWith(
    isPlaying: true,
  controller: controller,
  initializeFuture: initializeFuture,
  isMuted: true,
  showControls: true
));


}catch(e){}

  }

///PLAY OR PAUSE
Future<void> toggleController(ToggleController event,Emitter<MediaPlayerState> emit ) async{
if(controller.value.isPlaying)
{
  await controller.pause();
  emit(state.copyWith(
    isPaused: true,
    controller: controller,
    initializeFuture: initializeFuture
  ));
}else{
  await controller.play();
  
   emit(state.copyWith(
     isPaused: false,
      controller: controller,
    initializeFuture: initializeFuture
   ));
}}

///PAUSE MEDIA
Future<void> pauseMedia(
  PauseMedia event,
  Emitter<MediaPlayerState> emit,
) async {
  print("enter func");
  if (controller.value.isPlaying) {
    print("enter cond");
    await controller.pause();

    emit(state.copyWith(
      isPlaying: false,
      isPaused: true,
    ));
  }
}

///SKIP FORWARD AND BACKWARD
Future<void>skipTime(SkipTime event,Emitter<MediaPlayerState> emit ) async{
  final  currentPosition = controller.value.position;
  final  duration = controller.value.duration;
if(event.skipLeft )
{
  final newPosition =  currentPosition-const Duration(seconds: 5);

  await controller.seekTo(newPosition);
    emit(state.copyWith(controller: controller));
     resetControls();


}
if(event.skipRight && currentPosition <= duration-const Duration(seconds: 5))
{
  final newPosition =  currentPosition+const Duration(seconds: 5);

  await controller.seekTo(newPosition);
  emit(state.copyWith(controller: controller,showControls: true));
  resetControls();

}

  
}

///SLIDING THE VIDEO  USING SLIDER
Future<void> seekToPosition(
  SeekToPosition event,
  Emitter<MediaPlayerState> emit,
) async {
  final wasPlaying = controller.value.isPlaying;

  await controller.seekTo(event.position);

  if (wasPlaying) {
    await controller.play();
  }

  emit(state.copyWith(
    isPlaying: wasPlaying,
    isPaused: !wasPlaying,
    isSeeking: false,
  ));
}

///START SEEK
Future<void>startSeeking(StartSeeking event,Emitter<MediaPlayerState> emit) async{
  emit(state.copyWith(
    seekValue: event.value,
    isSeeking: true
  ));
}

///END SEEK
Future<void>updateSeeking(UpdateSeekValue event,Emitter<MediaPlayerState> emit) async{
  emit(state.copyWith(
    seekValue: event.value,
  ));
}


///MUTE OR UMUTE THE VIDEO
Future<void> toggleVolume(ToggleVolume event,Emitter<MediaPlayerState> emit)async{
  if(controller.value.volume == 0){
   await controller.setVolume(1);
    emit(state.copyWith(controller: controller,isMuted: false));
  }
  else if(controller.value.volume == 1){
   await controller.setVolume(0);
    emit(state.copyWith(controller: controller,isMuted: true));

  }
}

///SHOW CONTROLS
Future<void> showControls(ShowControls event,Emitter<MediaPlayerState> emit) async{
  emit(state.copyWith(showControls: true));
}

///HIDE CONTROLLS
Future<void> hideControls(HideControls event,Emitter<MediaPlayerState> emit) async{
  emit(state.copyWith(showControls: false));
}


void resetControls(){
  timer?.cancel();

  add(ShowControls());
  if(!state.isPaused)
  {
    timer = Timer(const Duration(seconds: 3),()=>add(HideControls()));

  }
}
void cancelControlsTimer() {
  timer?.cancel();
}


///FULL SCREEN
Future<void> enterFullScreen(EnterFullScreen event, Emitter<MediaPlayerState> emit) async {
  emit(state.copyWith(isFullScreen:true));
}
Future<void> exitFullScreen(ExitFullScreen event, Emitter<MediaPlayerState> emit) async {
  emit(state.copyWith(isFullScreen:false));
}


@override
Future<void> close() {
  timer?.cancel();
  return super.close();
}



///END OF BLOC
}