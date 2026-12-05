import 'package:flutter/material.dart';
import 'package:flutter_essentials/presentation/screens/discover/widgets/gradient_overlay.dart';
import 'package:video_player/video_player.dart';

class FullScreenPlayer extends StatefulWidget {
  final String videoUrl;
  final String caption;
  
  const FullScreenPlayer({
    super.key,
    required this.videoUrl,
    required this.caption,
  });

  @override
  State<FullScreenPlayer> createState() => _FullScreenPlayerState();
}

class _FullScreenPlayerState extends State<FullScreenPlayer> {
  late VideoPlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(widget.videoUrl)
      ..setVolume(0)
      ..setLooping(true)
      ..play();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final titleStyle = Theme.of(context).textTheme.titleLarge;

    return FutureBuilder(
      future: controller.initialize(),
      builder: (context, snapshot) {
        if ( snapshot.connectionState != ConnectionState.done) {
          return const Center( child: CircularProgressIndicator(strokeWidth: 2));
        }

        return GestureDetector(
          onTap: () {
            if (controller.value.isPlaying) {
              controller.pause();
              return;
            }
            controller.play();
          },
          child: AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: Stack(
              children: [
                VideoPlayer(controller),
                GradientOverlay(),
                Positioned(
                  bottom: 50,
                  left: 20,
                  child: SizedBox(
                    width: size.width * 0.6,
                    child: Text(
                      widget.caption,
                      maxLines: 2,
                      style: titleStyle,
                    ),
                  )
                )
              ],
            )
          ),
        );
      }
    );
  }
}