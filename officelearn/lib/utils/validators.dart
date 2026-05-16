import 'package:officelearn/utils/app_strings.dart';

class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppLocalization.email;
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(value)) {
      return 'Email tidak valid';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppLocalization.password;
    }
    if (value.length < 6) {
      return 'Minimal 6 karakter';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppLocalization.confirmPassword;
    }
    if (value != password) {
      return 'Password tidak sama';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppLocalization.fullName;
    }
    if (value.length < 3) {
      return 'Minimal 3 karakter';
    }
    return null;
  }
}
