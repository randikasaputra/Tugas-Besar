import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:officelearn/providers/auth_provider.dart';
import 'package:officelearn/providers/theme_provider.dart';
import 'package:officelearn/providers/course_provider.dart';
import 'package:officelearn/providers/quiz_provider.dart';
import 'package:officelearn/screens/splash/splash_screen.dart';
import 'package:officelearn/screens/onboarding/onboarding_screen.dart';
import 'package:officelearn/screens/auth/login_screen.dart';
import 'package:officelearn/screens/auth/register_screen.dart';
import 'package:officelearn/screens/home/home_wrapper.dart';
import 'package:officelearn/screens/courses/courses_list_screen.dart';
import 'package:officelearn/screens/certificate/certificate_list_screen.dart';
import 'package:officelearn/screens/profile/profile_screen.dart';

void main() {
  runApp(const OfficeLearnApp());
}

class OfficeLearnApp extends StatelessWidget {
  const OfficeLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CourseProvider()),
        ChangeNotifierProvider(create: (_) => CertificateProvider()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
      ],
      child: const CheckThemeMode(),
    );
  }
}

class CheckThemeMode extends StatelessWidget {
  const CheckThemeMode({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return MaterialApp(
      title: 'OfficeLearn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryBlue),
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        fontFamily: 'Roboto',
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBlue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.onboarding: (context) => const OnboardingScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
        AppRoutes.home: (context) => const HomeWrapper(),
        AppRoutes.courses: (context) => const CoursesListScreen(),
        AppRoutes.certificate: (context) => const CertificateListScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),
        AppRoutes.editProfile: (context) => const ProfileScreen(),
      },
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (ctx) => Scaffold(
          body: Center(
            child: Text(
              'Halaman tidak ditemukan: ${settings.name}',
              style: GoogleFonts.roboto(fontSize: 16, color: AppColors.error),
            ),
          ),
        ),
      ),
    );
  }
}
