//theme_service.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';

  ThemeMode _currentMode = ThemeMode.light;

  ThemeService() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    _currentMode = await getThemeMode();
    notifyListeners();
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    _currentMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.toString());
    notifyListeners();
  }

  Future<ThemeMode> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final themeString = prefs.getString(_themeKey);

    if (themeString == null) return ThemeMode.light;

    switch (themeString) {
      case 'ThemeMode.light':
        return ThemeMode.light;
      case 'ThemeMode.dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.light;
    }
  }

  ThemeMode get currentMode => _currentMode;

  void toggleTheme() {
    final newMode = _currentMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    saveThemeMode(newMode);
  }
}