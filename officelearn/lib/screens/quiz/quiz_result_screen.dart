import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:officelearn/models/quiz.dart';
import 'package:officelearn/providers/quiz_provider.dart';

class QuizResultScreen extends StatelessWidget {
  final QuizResult result;

  const QuizResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final isPassed = result.isPassed;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isPassed ? AppColors.success.withOpacity(0.1) : AppColors.error.withOpacity(0.1),
              ),
              child: Icon(
                isPassed ? Icons.emoji_events : Icons.sentiment_dissatisfied,
                size: 60,
                color: isPassed ? AppColors.success : AppColors.error,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              isPassed ? 'Selamat!' : 'Coba Lagi',
              style: GoogleFonts.roboto(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isPassed
                  ? 'Kamu berhasil menyelesaikan kuis dengan nilai yang memuaskan!'
                  : 'Nilai kamu belum mencapai ambang batas. Keep learning!',
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                fontSize: 15,
                color: AppColors.softGrey,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withOpacity(0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Skor Kamu',
                    style: GoogleFonts.roboto(fontSize: 16, color: AppColors.softGrey),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${result.score} Poin',
                    style: GoogleFonts.roboto(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: isPassed ? AppColors.success : AppColors.error,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildScoreStat(Icons.check_circle, 'Benar', result.correctAnswers, AppColors.success),
                      _buildScoreStat(Icons.cancel, 'Salah', result.wrongAnswers, AppColors.error),
                      _buildScoreStat(Icons.timer, 'Waktu', result.timeTakenSeconds ~/ 60, AppColors.primaryBlue),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            LinearPercentIndicator(
              lineHeight: 14,
              percent: result.score / 100,
              backgroundColor: AppColors.lightGrey.withOpacity(0.3),
              progressColor: isPassed ? AppColors.success : AppColors.warning,
              barRadius: const Radius.circular(7),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              animation: true,
              center: Text(
                '${result.score}%',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.white),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isPassed ? AppColors.success : AppColors.primaryBlue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      isPassed ? 'Ambil Sertifikat' : 'Coba Lagi',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                context.read<QuizProvider>().resetQuiz();
                Navigator.pushReplacementNamed(context, AppRoutes.home);
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreStat(IconData icon, String label, int value, Color color) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          '$value',
          style: GoogleFonts.roboto(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.black),
        ),
        Text(
          label,
          style: GoogleFonts.roboto(fontSize: 12, color: AppColors.softGrey),
        ),
      ],
    );
  }
}
