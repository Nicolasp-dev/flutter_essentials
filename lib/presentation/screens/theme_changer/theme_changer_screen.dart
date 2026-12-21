import 'package:flutter/material.dart';
import 'package:flutter_essentials/presentation/providers/theme/theme_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeChangerScreen extends ConsumerWidget {
  const ThemeChangerScreen({super.key});

  static const name = 'theme_changer_screen';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(themeNotifierProvider).isDarkMode;
    final IconData icon = isDarkMode
        ? Icons.light_mode_outlined
        : Icons.dark_mode_outlined;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Changer'),
        actions: [
          IconButton(
            icon: Icon(icon),
            onPressed: () =>
                ref.read(themeNotifierProvider.notifier).toggleBrightness(),
          ),
        ],
      ),
      body: const _ThemeChangerView(),
    );
  }
}

class _ThemeChangerView extends ConsumerWidget {
  const _ThemeChangerView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themes = ref.watch(colorsProvider);
    final selectedColor = ref.watch(
      themeNotifierProvider.select((theme) => theme.selectedColor),
    );

    return RadioGroup(
      groupValue: selectedColor,
      onChanged: (i) => ref.read(themeNotifierProvider.notifier).selectColor(i),
      child: ListView.builder(
        itemCount: themes.length,
        itemBuilder: (context, i) {
          final theme = themes[i];

          return RadioListTile(
            title: Text(
              'Officia adipisicing minim',
              style: TextStyle(color: theme),
            ),
            subtitle: Text('${theme.toARGB32()}'),
            activeColor: theme,
            value: i,
          );
        },
      ),
    );
  }
}
