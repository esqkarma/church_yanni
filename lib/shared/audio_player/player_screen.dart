import 'package:church_user/shared/widgets/app_bar/app_bar.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/theme/app_sizes.dart';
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
          appBar: AppAppBar(
            title: AppLocalizations.of(context)!.nowPlaying,
            titleStyle: const TextStyle(
              color: ocean,
              fontWeight: FontWeight.w600,
            ),
            foregroundColor: ocean,
            centerTitle: true,
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_vert, color: ocean),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.paddingLG),
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: AppSizes.paddingLG),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: AppSizes.artworkMaxSize,
                      ),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF5F8),
                            borderRadius: BorderRadius.circular(
                              AppSizes.radiusXL,
                            ),
                          ),
                          child: Icon(
                            Icons.graphic_eq_rounded,
                            size: AppSizes.iconXL * 2,
                            color: ocean,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSizes.marginXL),

                  // Audio Information
                  Text(
                    AppLocalizations.of(context)!.sundayReflection,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: AppSizes.fontXXL,
                      fontWeight: FontWeight.bold,
                      color: ocean,
                    ),
                  ),

                  SizedBox(height: AppSizes.paddingSM),

                  Text(
                    AppLocalizations.of(context)!.frThomasSpiritualMessage,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: AppSizes.fontMD,
                      color: Colors.grey,
                    ),
                  ),

                  SizedBox(height: AppSizes.marginLG),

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

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingXS,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('12:45', style: TextStyle(color: Colors.grey)),
                        Text('35:20', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSizes.marginLG),

                  // Playback Controls
                  Wrap(
                    alignment: WrapAlignment.spaceEvenly,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    runSpacing: AppSizes.marginSM,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.shuffle),
                        color: Colors.grey,
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.skip_previous_rounded,
                          size: AppSizes.iconLG,
                        ),
                        color: ocean,
                      ),
                      Container(
                        width: AppSizes.buttonHeight + AppSizes.paddingMD,
                        height: AppSizes.buttonHeight + AppSizes.paddingMD,
                        decoration: const BoxDecoration(
                          color: coral,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {
                            state.isPlaying
                                ? context.read<AudioPlayerBloc>().add(
                                    PauseAudio(),
                                  )
                                : context.read<AudioPlayerBloc>().add(
                                    PlayAudio(),
                                  );
                          },
                          icon: Icon(
                            state.isPlaying ? Icons.pause : Icons.add,
                            size: AppSizes.iconLG,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.skip_next_rounded,
                          size: AppSizes.iconLG,
                        ),
                        color: ocean,
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.repeat),
                        color: Colors.grey,
                      ),
                    ],
                  ),

                  SizedBox(height: AppSizes.marginLG),

                  // Additional Controls
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    runSpacing: AppSizes.marginSM,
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
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
