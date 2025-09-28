import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  static const String _themekey = "isDarkMode";

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    _loadThemeFromPrefs();
  }

  _loadThemeFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isDarkMode = prefs.getBool(_themekey) ?? false;
      notifyListeners();
    } catch (e) {
      _isDarkMode = false;
      // Handle error if needed
    }
  }

  _saveThemeToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themekey, _isDarkMode);
    } catch (e) {
      _isDarkMode = false;
      // Handle error if needed
    }
  }

  void toggleTheme() {
    _isDarkMode = true;
    _saveThemeToPrefs();
    notifyListeners();
  }
}
