import 'package:flutter/material.dart';
import 'package:flutter_essentials/presentation/providers/counter/counter_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  static const name = 'counter_screen_name';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int counter = ref.watch(counterProvider);
    final String clickLabel = counter == 1 ? 'Click' : 'Clicks';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Challenge'),
        centerTitle: true,
        elevation: 2,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(clickLabel, style: const TextStyle(fontSize: 40)),
          ],
        ),
      ),
      persistentFooterAlignment: AlignmentDirectional.center,
      persistentFooterButtons: [
        CustomButton(
          icon: Icons.refresh_sharp,
          onPressed: () => ref.read(counterProvider.notifier).reset(),
        ),
        CustomButton(
          icon: Icons.plus_one_sharp,
          onPressed: () => ref.read(counterProvider.notifier).increment(),
        ),
        CustomButton(
          icon: Icons.exposure_minus_1_sharp,
          onPressed: () => ref.read(counterProvider.notifier).decrement(),
        ),
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const CustomButton({required this.icon, this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      iconSize: 32,
      icon: Icon(icon),
    );
  }
}
