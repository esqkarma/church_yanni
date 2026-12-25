import 'package:church_user/core/theme/app_sizes.dart';
import 'package:church_user/core/language/l10n/generated/app_localizations.dart';
import 'package:church_user/core/app_routers/app_routes_constants.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_bloc.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_event.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_state.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class MediaPlayerWidget extends StatefulWidget {
  final bool isFullScreenMode;
  const MediaPlayerWidget({super.key, this.isFullScreenMode = false});

  @override
  State<MediaPlayerWidget> createState() => _MediaPlayerWidgetState();
}

class _MediaPlayerWidgetState extends State<MediaPlayerWidget> {
  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> _onFullScreenTap(BuildContext context) async {
    final bloc = context.read<MediaPlayerBloc>();

    if (widget.isFullScreenMode) {
      context.pop();
      return;
    }

    if (bloc.state.isFullScreen) return;

    bloc.add(EnterFullScreen());

    await context.push(AppRoutesConstants.fullScreen);

    bloc.add(ExitFullScreen());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MediaPlayerBloc, MediaPlayerState>(
      builder: (context, state) {
        return FutureBuilder<void>(
          future: state.initializeFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(AppLocalizations.of(context)!.unableToLoadVideo),
              );
            }

            return _buildPlayer();
          },
        );
      },
    );
  }

  Widget _buildPlayer() {
    return BlocBuilder<MediaPlayerBloc, MediaPlayerState>(
      builder: (context, state) {
        final controller = state.controller;
        if (controller == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final fs = widget.isFullScreenMode;

        // Sizes that change between inline and fullscreen.
        final playIconSize = fs
            ? AppSizes.iconXL + AppSizes.iconSM
            : AppSizes.iconXL;
        final smallIconSize = fs ? AppSizes.iconLG : AppSizes.iconSM;
        final timeFontSize = fs ? AppSizes.fontMD : AppSizes.fontXS;
        final trackHeight = fs ? 4.0 : 3.0;
        final thumbRadius = fs ? 7.0 : 2.5;
        final overlayRadius = fs ? 16.0 : 7.0;
        final sidePadding = fs ? AppSizes.paddingLG : AppSizes.paddingSM;
        final bottomPadding = fs ? AppSizes.paddingMD : AppSizes.paddingXS;
        final gap = fs ? AppSizes.marginSM : AppSizes.marginXS;

        return Material(
          color: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(fs ? 0 : AppSizes.radiusMD),
            child: AspectRatio(
              aspectRatio: controller.value.aspectRatio,
              child: LayoutBuilder(
                builder: (context, box) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      VideoPlayer(controller),

                      // Tap area: toggle controls / double tap to skip.
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          final bloc = context.read<MediaPlayerBloc>();
                          if (state.showControls) {
                            bloc.add(HideControls());
                            bloc.cancelControlsTimer();
                          } else {
                            bloc.resetControls();
                          }
                        },
                        onDoubleTapDown: (details) {
                          final bloc = context.read<MediaPlayerBloc>();
                          if (details.localPosition.dx < box.maxWidth / 2) {
                            bloc.add(SkipTime(skipLeft: true));
                          } else {
                            bloc.add(SkipTime(skipRight: true));
                          }
                        },
                        child: const SizedBox.expand(),
                      ),

                      ValueListenableBuilder<VideoPlayerValue>(
                        valueListenable: controller,
                        builder: (context, value, child) {
                          final maxMs = value.duration.inMilliseconds > 0
                              ? value.duration.inMilliseconds.toDouble()
                              : 1.0;
                          final posMs = value.position.inMilliseconds
                              .toDouble()
                              .clamp(0.0, maxMs)
                              .toDouble();
                          final sliderValue = state.isSeeking
                              ? state.seekValue.clamp(0.0, maxMs).toDouble()
                              : posMs;

                          return AnimatedOpacity(
                            opacity: state.showControls ? 1 : 0,
                            duration: const Duration(milliseconds: 250),
                            child: IgnorePointer(
                              ignoring: !state.showControls,
                              child: Stack(
                                children: [
                                  // Center play / pause.
                                  Center(
                                    child: IconButton(
                                      iconSize: playIconSize,
                                      onPressed: () => context
                                          .read<MediaPlayerBloc>()
                                          .add(ToggleController()),
                                      icon: Icon(
                                        value.isPlaying
                                            ? Icons.pause
                                            : Icons.play_arrow,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),

                                  // Bottom controls (SafeArea keeps them off the notch).
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    bottom: 0,
                                    child: SafeArea(
                                      top: false,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          left: sidePadding,
                                          right: sidePadding,
                                          bottom: bottomPadding,
                                        ),
                                        child: Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                '${_formatDuration(value.position)} - ${_formatDuration(value.duration)}',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: timeFontSize,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: gap),
                                            Expanded(
                                              child: SliderTheme(
                                                data: SliderTheme.of(context)
                                                    .copyWith(
                                                      trackHeight: trackHeight,
                                                      thumbShape:
                                                          RoundSliderThumbShape(
                                                            enabledThumbRadius:
                                                                thumbRadius,
                                                          ),
                                                      overlayShape:
                                                          RoundSliderOverlayShape(
                                                            overlayRadius:
                                                                overlayRadius,
                                                          ),
                                                      activeTrackColor:
                                                          Colors.red,
                                                      inactiveTrackColor:
                                                          Colors.white70,
                                                      thumbColor: Colors.white,
                                                    ),
                                                child: Slider(
                                                  min: 0,
                                                  max: maxMs,
                                                  value: sliderValue,
                                                  onChangeStart: (v) => context
                                                      .read<MediaPlayerBloc>()
                                                      .add(StartSeeking(v)),
                                                  onChanged: (v) => context
                                                      .read<MediaPlayerBloc>()
                                                      .add(UpdateSeekValue(v)),
                                                  onChangeEnd: (v) {
                                                    final bloc = context
                                                        .read<
                                                          MediaPlayerBloc
                                                        >();
                                                    bloc.add(
                                                      SeekToPosition(
                                                        Duration(
                                                          milliseconds: v
                                                              .toInt(),
                                                        ),
                                                      ),
                                                    );
                                                    bloc.resetControls();
                                                  },
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: gap),

                                            // Mute / unmute.
                                            GestureDetector(
                                              behavior: HitTestBehavior.opaque,
                                              onTap: () => context
                                                  .read<MediaPlayerBloc>()
                                                  .add(ToggleVolume()),
                                              child: Padding(
                                                padding: EdgeInsets.all(
                                                  fs
                                                      ? AppSizes.paddingSM
                                                      : AppSizes.paddingXS,
                                                ),
                                                child: Icon(
                                                  state.isMuted
                                                      ? Icons.volume_off
                                                      : Icons.volume_up,
                                                  color: Colors.white,
                                                  size: smallIconSize,
                                                ),
                                              ),
                                            ),

                                            // Fullscreen / exit fullscreen.
                                            GestureDetector(
                                              behavior: HitTestBehavior.opaque,
                                              onTap: () =>
                                                  _onFullScreenTap(context),
                                              child: Padding(
                                                padding: EdgeInsets.all(
                                                  fs
                                                      ? AppSizes.paddingSM
                                                      : AppSizes.paddingXS,
                                                ),
                                                child: Icon(
                                                  fs
                                                      ? Icons.fullscreen_exit
                                                      : Icons.fullscreen,
                                                  color: Colors.white,
                                                  size: smallIconSize,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
