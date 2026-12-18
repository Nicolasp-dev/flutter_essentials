import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/helpers/picsum_images.dart';

const List<double> _elevations = [0.0, 1.0, 2.0, 3.0, 4.0, 5.0];
const double _cardHeight = 350;

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  static const name = 'cards_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cards Screen')),
      body: const _CardsView(),
    );
  }
}

class _CardsView extends StatelessWidget {
  const _CardsView();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: Column(
          children: [
            for (final elevation in _elevations)
              _CardType1(elevation: elevation),
            for (final elevation in _elevations)
              _CardType2(elevation: elevation),
            for (final elevation in _elevations)
              _CardType3(elevation: elevation),
            for (final elevation in _elevations)
              _CardType4(elevation: elevation),
          ],
        ),
      ),
    );
  }
}

class _CardType1 extends StatelessWidget {
  final double elevation;

  const _CardType1({required this.elevation});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      child: _CardContent(elevation: elevation),
    );
  }
}

class _CardType2 extends StatelessWidget {
  final double elevation;

  const _CardType2({required this.elevation});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        side: BorderSide(color: color.outline),
      ),
      elevation: elevation,
      child: _CardContent(elevation: elevation),
    );
  }
}

class _CardType3 extends StatelessWidget {
  final double elevation;

  const _CardType3({required this.elevation});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Card(
      color: color.surface,
      elevation: elevation,
      child: _CardContent(elevation: elevation),
    );
  }
}

class _CardType4 extends StatelessWidget {
  final double elevation;

  const _CardType4({required this.elevation});

  @override
  Widget build(BuildContext context) {
    final imageId = elevation.toInt();

    return Card(
      clipBehavior: Clip.hardEdge,
      elevation: elevation,
      child: Stack(
        children: [
          Image.network(
            PicsumImages.byId(imageId, width: 600, height: 350),
            height: _cardHeight,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) {
              return const SizedBox(
                width: double.infinity,
                height: _cardHeight,
                child: Icon(Icons.broken_image_outlined),
              );
            },
          ),
          Align(
            alignment: Alignment.topRight,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: IconButton(
                icon: const Icon(Icons.more_vert_outlined),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent({required this.elevation});

  final double elevation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.topRight,
            child: Icon(Icons.more_vert_outlined),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Text('Elevation ${elevation.toInt()}'),
          ),
        ],
      ),
    );
  }
}
