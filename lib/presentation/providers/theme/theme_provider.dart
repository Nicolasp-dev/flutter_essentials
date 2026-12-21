import 'package:flutter_essentials/config/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeNotifier extends Notifier<AppTheme> {
  @override
  AppTheme build() => AppTheme();

  void toggleBrightness() =>
      state = state.copyWith(isDarkMode: !state.isDarkMode);

  void selectColor(int? i) {
    if (i != null) {
      state = state.copyWith(selectedColor: i);
    }
  }
}

final themeNotifierProvider = NotifierProvider<ThemeNotifier, AppTheme>(
  ThemeNotifier.new,
);

final colorsProvider = Provider((ref) => colorThemes);
