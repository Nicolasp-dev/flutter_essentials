import 'package:flutter/material.dart';
import 'package:flutter_essentials/domain/entities/message.dart';

class BubbleMessage extends StatelessWidget {
  final Message message;

  const BubbleMessage({required this.message, super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isExternal = message.origin == Origin.external;
    final crossAxisAlignment = isExternal
        ? CrossAxisAlignment.start
        : CrossAxisAlignment.end;
    final color = isExternal ? colors.secondary : colors.primary;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              message.text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 10),
        if (message.imageUrl != null)
          Column(
            children: [
              _ImageBubble(message.imageUrl as String),
              const SizedBox(height: 10),
            ],
          ),
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {
  final String image;

  const _ImageBubble(this.image);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        image,
        width: size.width * 0.6,
        height: 150,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          return Container(
            width: size.width * 0.7,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: const Text('loading message'),
          );
        },
      ),
    );
  }
}
