import 'package:bloc/bloc.dart';
import 'package:church_user/shared/audio_player/bloc/audio_player_event.dart';
import 'package:church_user/shared/audio_player/bloc/audio_player_state.dart';
import 'package:just_audio/just_audio.dart';


class AudioPlayerBloc extends Bloc<AudioPlayerEvent, AudioPlayerState> {
   AudioPlayer audioPlayer;
  AudioPlayerBloc(this.audioPlayer) : super(AudioPlayerState()) {
    on<PlayAudio>(playAudio);
    on<PauseAudio>(pauseAudio);
  }


late final  Future<void>? initializeFunction;

Future<void> playAudio(PlayAudio event,Emitter<AudioPlayerState> emit) async{
  final Duration? duration = await audioPlayer.setUrl('https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3');
  audioPlayer.play();
  emit(state.copyWith(
    isPlaying: true
  ));
}
Future<void> pauseAudio(PauseAudio event,Emitter<AudioPlayerState> emit) async{
  await audioPlayer.pause();
  emit(state.copyWith(
    isPlaying: false,
    isPaused: true
  ));
}

}
