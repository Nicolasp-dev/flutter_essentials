import 'package:flutter/material.dart';
import 'package:flutter_essentials/domain/entities/video_post.dart';
import 'package:flutter_essentials/presentation/screens/discover/widgets/full_screen_player.dart';
import 'package:flutter_essentials/presentation/screens/discover/widgets/video_buttons.dart';

class VideoScrollableView extends StatelessWidget {
  final List<VideoPost> videos;
  const VideoScrollableView({required this.videos, super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      itemCount: videos.length,
      itemBuilder: (context, i) {
        final videoPost = videos[i];

        return Stack(
          children: [
            SizedBox.expand(
              child: FullScreenPlayer(
                videoUrl: videoPost.videoUrl,
                caption: videoPost.caption,
              ),
            ),
            // FullScreenPlayer(video: videoPost),

            Positioned(
              bottom: 40,
              right: 20,
              child: VideoButtons(video: videoPost),
            ),
          ],
        );
      },
    );
  }
}
