import 'dart:math' show Random;

import 'package:flutter/material.dart';

const int _minSize = 120;
const int _maxSize = 420;
const int _maxRadius = 100;
const Duration _animationDuration = Duration(milliseconds: 400);

class AnimatedScreen extends StatefulWidget {
  const AnimatedScreen({super.key});

  static const name = 'animated_screen';

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {
  final _random = Random();

  double width = 50;
  double height = 50;
  double borderRadius = 10;
  Color color = Colors.indigo;

  void _randomizeShape() {
    setState(() {
      width = _randomSize();
      height = _randomSize();
      borderRadius = _random.nextDouble() * _maxRadius;

      color = Color.fromRGBO(
        _random.nextInt(256),
        _random.nextInt(256),
        _random.nextInt(256),
        1,
      );
    });
  }

  double _randomSize() {
    return (_minSize + _random.nextInt(_maxSize - _minSize + 1)).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animated Container')),
      body: Center(
        child: AnimatedContainer(
          duration: _animationDuration,
          curve: Curves.elasticOut,
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _randomizeShape,
        child: const Icon(Icons.play_arrow_rounded),
      ),
    );
  }
}
