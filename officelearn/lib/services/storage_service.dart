import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyOnboardingSeen = 'onboarding_seen';
  static const String _keyUser = 'user';
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyCourses = 'courses_data';

  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  Future<bool> isOnboardingSeen() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyOnboardingSeen) ?? false;
  }

  Future<void> setOnboardingSeen(bool seen) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyOnboardingSeen, seen);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  Future<void> setLoggedIn(bool loggedIn) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyIsLoggedIn, loggedIn);
  }

  Future<String?> getUserName() async {
    final prefs = await _prefs;
    return prefs.getString(_keyUser);
  }

  Future<void> saveUserName(String name) async {
    final prefs = await _prefs;
    await prefs.setString(_keyUser, name);
  }

  Future<bool> clearUserData() async {
    final prefs = await _prefs;
    return await prefs.remove(_keyUser) && await prefs.remove(_keyIsLoggedIn);
  }

  Future<String?> getThemeMode() async {
    final prefs = await _prefs;
    return prefs.getString(_keyThemeMode);
  }

  Future<void> saveThemeMode(String mode) async {
    final prefs = await _prefs;
    await prefs.setString(_keyThemeMode, mode);
  }
}
