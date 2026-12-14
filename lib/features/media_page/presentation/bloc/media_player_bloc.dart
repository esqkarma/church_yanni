import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_event.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';


class MediaPlayerBloc extends Bloc<MediaPlayerEvent, MediaPlayerState> {
  MediaPlayerBloc() : super(MediaPlayerState()) {
    on<PlayMedia>(playmedia);
    on<ToggleController>(toggleController);
    on<SkipTime>(skipTime);
    on<SeekToPosition>(seekToPosition);
  }
  late final VideoPlayerController controller;
  late final Future<void> initializeFuture;

Future<void> playmedia(PlayMedia event,Emitter<MediaPlayerState> emit) async{

try{

controller = VideoPlayerController.networkUrl(Uri.parse("https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"));
initializeFuture = controller.initialize().then((_){
  controller.play();
});

emit(MediaPlayerState(
  isPlaying: true,
  controller: controller,
  initializeFuture: initializeFuture
));


}catch(e){}

  }
Future<void> toggleController(ToggleController event,Emitter<MediaPlayerState> emit ) async{
if(controller.value.isPlaying)
{
  controller.pause();
  emit(MediaPlayerState(
    isPaused: true,
    controller: controller,
    initializeFuture: initializeFuture
  ));
}else{
  controller.play();
  
   emit(MediaPlayerState(
    isPaused: false,
      controller: controller,
    initializeFuture: initializeFuture
  ));
}}


Future<void>skipTime(SkipTime event,Emitter<MediaPlayerState> emit ) async{

if(event.skipLeft)
{
  controller.seekTo(Duration(seconds: -5));
  emit(MediaPlayerState(
    controller: controller,
    initializeFuture: initializeFuture
  ));

}
if(event.skipRight)
{
  controller.seekTo(Duration(seconds: 5));
  emit(MediaPlayerState(
    controller: controller,
    initializeFuture: initializeFuture
  ));

}

  
}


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




///END OF BLOC
}