import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:flutter/widgets.dart';

class ThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  static const List<ThemeMode> supportedModes = [
    ThemeMode.light,
    ThemeMode.dark,
    ThemeMode.system,
  ];

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    if (supportedModes.contains(mode) && _themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
    }
  }

  String getThemeName(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
      default:
        return 'Light';
    }
  }
}