// import 'package:church_user/features/media_page/presentation/bloc/media_player_bloc.dart';
// import 'package:church_user/features/media_page/presentation/bloc/media_player_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:video_player/video_player.dart';

// class ExampleMediaPalyer extends StatelessWidget {
//   const new({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<MediaPlayerBloc, MediaPlayerState>(
//       builder: (context, state) {
//        if(state.initializeFuture == null  || state.controller == null)

//        {
//   return Scaffold(
//           body:CircularProgressIndicator(),
//         );

//        }
//         return Scaffold(body: _buildPlayer());
//       },
//     );
//   }

// Widget _buildPlayer(){
//   return BlocBuilder<MediaPlayerBloc, MediaPlayerState>(
//     builder: (context, state) {
//       final controller = state.controller!;
//       return Material(color: Colors.transparent,
//     child: AspectRatio(aspectRatio: controller.value.aspectRatio,
//     child: Column(
//       children: [
//         VideoPlayer(controller),
//         Row(children: [
//           IconButton(onPressed: (){}, icon: Icon(Icons.skip_previous)),
//           IconButton(onPressed: (){}, icon: Icon(Icons.play_arrow)),
//           IconButton(onPressed: (){}, icon: Icon(Icons.skip_next)),
//           ],)
//       ],
//     ),),
//     );
//     },
//   );
// }

// }

import 'package:church_user/features/media_page/presentation/bloc/media_player_bloc.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_event.dart';
import 'package:church_user/features/media_page/presentation/bloc/media_player_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class ExampleMediaPalyer extends StatefulWidget {
  const new({super.key});

  @override
  State<ExampleMediaPalyer> createState() => _ExampleMediaPalyerState();
}

class _ExampleMediaPalyerState extends State<ExampleMediaPalyer> {

  @override
  void initState() {
    context.read<MediaPlayerBloc>().add(PlayMedia());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MediaPlayerBloc, MediaPlayerState>(
      builder: (context, state) {
        if(state.controller == null || state.initializeFuture == null)
        {
          return Scaffold(
            body:  Center(
              child: Text("Something went wrong"),
            ),
          );
        }

        return FutureBuilder(
          future: state.initializeFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Scaffold(body: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Scaffold(
                body: Center(child: Text("something went wrong")),
              );
            }
            return _buildPlayer(state.controller!);
          },
        );
      },
    );
  }

  Widget _buildPlayer(VideoPlayerController controller) {
    return Scaffold(
      body: Material(
        color: Colors.transparent,
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: controller.value.aspectRatio,

              child: VideoPlayer(controller),
            ),
            Expanded(
  child: ValueListenableBuilder<VideoPlayerValue>(
    valueListenable: controller,
    builder: (context, value, child) {
      final duration = value.duration.inMilliseconds.toDouble();

      final position = value.position.inMilliseconds
          .toDouble()
          .clamp(0.0, duration > 0 ? duration : 1.0);

      return Slider(
        min: 0,
        max: duration > 0 ? duration : 1.0,
        value: duration > 0 ? position : 0,
        onChanged: (newValue) {
      context.read<MediaPlayerBloc>().add(SeekToPosition(
            Duration(milliseconds: newValue.toInt()),
          ));
        },
      );
    },
  ),
),
            Expanded(
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                    context.read<MediaPlayerBloc>().add(SkipTime(skipLeft: true));

                    },
                    icon: Icon(Icons.skip_previous_outlined),
                  ),
                  IconButton(
                    onPressed: () {
                     context.read<MediaPlayerBloc>().add(ToggleController());
                    },
                    icon: Icon( controller.value.isPlaying?Icons.pause:Icons.play_arrow),
                  ),
                  IconButton(onPressed: () {
                    context.read<MediaPlayerBloc>().add(SkipTime(skipRight: true));
                  }, icon: Icon(Icons.skip_next)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
