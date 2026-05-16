import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final storage = StorageService();
    final themeMode = await storage.getThemeMode();
    if (themeMode == 'dark') {
      _isDarkMode = true;
    } else if (themeMode == 'light') {
      _isDarkMode = false;
    } else {
      _isDarkMode = false;
    }
    notifyListeners();
  }

  Future<void> toggleTheme(bool isDark) async {
    _isDarkMode = isDark;
    final storage = StorageService();
    await storage.saveThemeMode(isDark ? 'dark' : 'light');
    notifyListeners();
  }
}
