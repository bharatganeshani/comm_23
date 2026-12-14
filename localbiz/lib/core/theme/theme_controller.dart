import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  static const _themeKey = 'theme_mode';
  static const List<ThemeMode> supportedModes = [
    ThemeMode.light,
    ThemeMode.dark,
    ThemeMode.system,
  ];

  ThemeMode _mode = ThemeMode.system;
  bool _initialized = false;

  ThemeMode get themeMode => _mode;
  ThemeMode get mode => _mode; // Alias for backward compatibility
  bool get initialized => _initialized;

  Future<void> initialize() async {
    if (_initialized) return;
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_themeKey);
    if (themeIndex != null) {
      _mode = ThemeMode.values[themeIndex];
    }
    _initialized = true;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (supportedModes.contains(mode) && _mode != mode) {
      _mode = mode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeKey, mode.index);
      notifyListeners();
    }
  }

  // Alias for backward compatibility
  Future<void> setMode(ThemeMode mode) => setThemeMode(mode);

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