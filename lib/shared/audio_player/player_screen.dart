import 'package:church_user/shared/audio_player/bloc/audio_player_bloc.dart';
import 'package:church_user/shared/audio_player/bloc/audio_player_event.dart';
import 'package:church_user/shared/audio_player/bloc/audio_player_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class AudioPlayerPage extends StatelessWidget {
  const AudioPlayerPage({super.key});

  static const Color ocean = Color(0xFF0B4A6F);
  static const Color coral = Color(0xFFFF6B5A);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AudioPlayerBloc, AudioPlayerState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: const Text(
              'Now Playing',
              style: TextStyle(color: ocean, fontWeight: FontWeight.w600),
            ),
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, color: ocean),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_vert, color: ocean),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Spacer(),

                  // Audio Artwork
                  Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF5F8),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.graphic_eq_rounded,
                      size: 110,
                      color: ocean,
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Audio Information
                  const Text(
                    'Sunday Reflection',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: ocean,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Fr. Thomas • Spiritual Message',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),

                  const SizedBox(height: 36),

                  // Progress Slider
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: coral,
                      inactiveTrackColor: const Color(0xFFE6EAF0),
                      thumbColor: coral,
                      trackHeight: 4,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 7,
                      ),
                    ),
                    child: Slider(
                      value: 35,
                      min: 0,
                      max: 100,
                      onChanged: (value) {},
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('12:45', style: TextStyle(color: Colors.grey)),
                        Text('35:20', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Playback Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.shuffle),
                        color: Colors.grey,
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.skip_previous_rounded, size: 38),
                        color: ocean,
                      ),
                      Container(
                        width: 68,
                        height: 68,
                        decoration: const BoxDecoration(
                          color: coral,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {
                           state.isPlaying?context.read<AudioPlayerBloc>().add(PauseAudio()): context.read<AudioPlayerBloc>().add(PlayAudio());
                          },
                          icon:  Icon(
                           state.isPlaying?Icons.pause: Icons.add,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.skip_next_rounded, size: 38),
                        color: ocean,
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.repeat),
                        color: Colors.grey,
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Additional Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          '1.0x',
                          style: TextStyle(
                            color: ocean,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.volume_up_outlined,
                          color: ocean,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.download_outlined, color: ocean),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.playlist_play_rounded,
                          color: ocean,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
