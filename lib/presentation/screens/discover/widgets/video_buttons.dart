import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/helpers/human_formats.dart';
import 'package:flutter_essentials/domain/entities/video_post.dart';

class VideoButtons extends StatelessWidget {
  final VideoPost video;

  const VideoButtons({required this.video, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _CustomItemButton(
          value: video.likes,
          iconColor: Colors.red,
          iconData: Icons.favorite,
        ),
        const SizedBox(height: 10),
         _CustomItemButton(
          value: video.likes,
          iconData: Icons.remove_red_eye_outlined,
        ),
        const SizedBox(height: 10),
        const SpinPerfect(
          infinite: true,
          duration: Duration(seconds: 5),
          child: _CustomItemButton(
            value: 0,
            iconData: Icons.play_circle_outlined,
          ),
        )
      ]
    );
  }
}

class _CustomItemButton extends StatelessWidget {
  final int value;
  final IconData iconData;
  final Color? color;

  const _CustomItemButton({
    required this.value,
    required this.iconData,
    iconColor,
  }): color = iconColor ?? Colors.white;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(iconData, color: color, size: 30),
        ),
        if (value> 0)
        Text(HumanFormats.readableNumber(value.toDouble())),
      ],
    );
  }
}
