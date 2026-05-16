import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  User _user = User();
  bool _isLoading = false;
  String? _errorMessage;

  User get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _user.id.isNotEmpty;

  AuthProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    final storage = StorageService();
    final loggedIn = await storage.isLoggedIn();
    final name = await storage.getUserName();
    if (loggedIn && name != null) {
      _user = User(
        id: name.hashCode.toString(),
        name: name,
        email: '$name@email.com',
        totalCourses: 0,
        completedCourses: 0,
        progressPercent: 0.0,
      );
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));
    if (email.isNotEmpty && password.isNotEmpty && password.length >= 6) {
      final storage = StorageService();
      final name = email.split('@')[0];
      await storage.saveUserName(name);
      await storage.setLoggedIn(true);
      _user = User(
        id: name.hashCode.toString(),
        name: name,
        email: email,
        totalCourses: 6,
        completedCourses: 0,
        progressPercent: 0.0,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }
    _errorMessage = 'Email atau password salah';
    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));
    if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty) {
      final storage = StorageService();
      await storage.saveUserName(name);
      await storage.setLoggedIn(true);
      _user = User(
        id: name.hashCode.toString(),
        name: name,
        email: email,
        totalCourses: 6,
        completedCourses: 0,
        progressPercent: 0.0,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    }
    _errorMessage = 'Data tidak valid';
    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    final storage = StorageService();
    await storage.clearUserData();
    _user = User();
    notifyListeners();
  }

  void updateProgress(int completed, int total) {
    _user = _user.copyWith(
      completedCourses: completed,
      totalCourses: total,
      progressPercent: total > 0 ? (completed / total) * 100 : 0.0,
    );
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
