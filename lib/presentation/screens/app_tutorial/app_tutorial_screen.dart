import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_essentials/presentation/screens/app_tutorial/slide_info.dart';
import 'package:go_router/go_router.dart';

const List<SlideInfo> _slides = [
  SlideInfo(
    title: 'Busca la comida',
    caption: 'Eu excepteur cillum consequat ullamco.',
    assetPath: 'assets/images/1.png',
  ),
  SlideInfo(
    title: 'Entrega rapida',
    caption: 'Eu excepteur cillum consequat ullamco.',
    assetPath: 'assets/images/2.png',
  ),
  SlideInfo(
    title: 'disfruta de la comida',
    caption: 'Eu excepteur cillum consequat ullamco.',
    assetPath: 'assets/images/3.png',
  ),
];

class AppTutorialScreen extends StatefulWidget {
  const AppTutorialScreen({super.key});

  static const name = 'tutorial_screen';

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  bool _isLastSlide = false;

  void _onPageChanged(int page) {
    setState(() => _isLastSlide = page == _slides.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            onPageChanged: _onPageChanged,
            physics: const BouncingScrollPhysics(),
            itemCount: _slides.length,
            itemBuilder: (context, i) {
              final slide = _slides[i];

              return _Slide(slide);
            },
          ),
          if (_isLastSlide) const _EndTutorialButton(),
          const _ExitButton(),
        ],
      ),
    );
  }
}

class _ExitButton extends StatelessWidget {
  const _ExitButton();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 20,
      top: 50,
      child: TextButton(
        child: const Text('Salir'),
        onPressed: () => context.pop(),
      ),
    );
  }
}

class _EndTutorialButton extends StatelessWidget {
  const _EndTutorialButton();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 30,
      right: 30,
      child: FadeInRight(
        from: 15,
        delay: const Duration(milliseconds: 500),
        child: FilledButton(
          child: const Text('Finalizar'),
          onPressed: () => context.pop(),
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final SlideInfo slide;
  
  const _Slide(this.slide);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = textTheme.titleLarge;
    final captionStyle = textTheme.bodySmall;

    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(slide.assetPath),
            const SizedBox(height: 20),
            Text(slide.title, style: titleStyle),
            const SizedBox(height: 10),
            Text(slide.caption, style: captionStyle),
          ],
        ),
      ),
    );
  }
}
