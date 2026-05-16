import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:officelearn/services/storage_service.dart';

class OnboardingPageData {
  final String title;
  final String description;
  final String emoji;

  OnboardingPageData({required this.title, required this.description, required this.emoji});
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPageData> _pages = [
    OnboardingPageData(
      title: 'Belajar Microsoft Office',
      description: 'Pelajari Microsoft Word, Excel, dan PowerPoint dari nol dengan pendekatan yang mudah dipahami.',
      emoji: '💻',
    ),
    OnboardingPageData(
      title: 'Kursus Terstruktur',
      description: 'Materi tersusun rapi mulai dari dasar hingga mahir. Setiap modul dilengkapi latihan praktis.',
      emoji: '📚',
    ),
    OnboardingPageData(
      title: 'Dapatkan Sertifikat',
      description: 'Selesaikan seluruh course dan kuis untuk mendapatkan sertifikat resmi yang diakui.',
      emoji: '🎓',
    ),
  ];

  Future<void> _finishOnboarding() async {
    final storage = StorageService();
    await storage.setOnboardingSeen(true);
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: _pages.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 64),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text(
                      _pages[index].emoji,
                      style: const TextStyle(fontSize: 90),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      _pages[index].title,
                      style: GoogleFonts.roboto(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlue,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _pages[index].description,
                      style: GoogleFonts.roboto(
                        fontSize: 15,
                        color: AppColors.softGrey,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 10,
                width: _currentPage == index ? 28 : 10,
                decoration: BoxDecoration(
                  color: _currentPage == index ? AppColors.primaryBlue : AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: _currentPage > 0
                      ? () => _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                      : null,
                  child: Text(
                    'Lewati',
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      color: _currentPage > 0 ? AppColors.primaryBlue : AppColors.lightGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: _currentPage < _pages.length - 1
                      ? () => _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                      : _finishOnboarding,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _currentPage < _pages.length - 1 ? 'Berikutnya' : 'Mulai Sekarang',
                        style: GoogleFonts.roboto(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        _currentPage < _pages.length - 1 ? Icons.arrow_forward_ios : Icons.check,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
