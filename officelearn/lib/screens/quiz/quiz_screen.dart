import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:officelearn/constants/app_colors.dart';
import 'package:officelearn/constants/app_routes.dart';
import 'package:officelearn/services/dummy_data_service.dart';
import 'package:officelearn/providers/quiz_provider.dart';
import 'package:officelearn/models/quiz.dart';
import 'package:provider/provider.dart';

class QuizScreen extends StatefulWidget {
  final String courseId;

  const QuizScreen({super.key, required this.courseId});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && context.mounted) {
        final qp = context.read<QuizProvider>();
        qp.updateTimer();
        if (qp.timerSeconds == 0) {
          _timer?.cancel();
          Navigator.pushReplacementNamed(
            context,
            AppRoutes.quizResult,
            arguments: qp.getResult(),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<QuizQuestion> questions = widget.courseId.startsWith('word')
        ? DummyDataService.getWordQuizQuestions()
        : widget.courseId.startsWith('excel')
        ? DummyDataService.getExcelQuizQuestions()
        : DummyDataService.getPowerPointQuizQuestions();

    return ChangeNotifierProvider(
      create: (_) => QuizProvider()..startQuiz(questions),
      child: Consumer<QuizProvider>(
        builder: (context, quizProvider, child) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if ((quizProvider.quizStarted ?? false) && !(quizProvider.quizFinished ?? false)) {
              _startTimer();
            }
          });

          if ((quizProvider.quizStarted ?? false) == false || (quizProvider.quizFinished ?? false)) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }

          final current = quizProvider.questions[quizProvider.currentQuestionIndex];

          return Scaffold(
            body: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.lightBlue],
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () {
                                _timer?.cancel();
                                quizProvider.resetQuiz();
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.close, color: AppColors.white),
                            ),
                            Text(
                              'Kuis',
                              style: GoogleFonts.roboto(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${quizProvider.timerSeconds ~/ 60}:${(quizProvider.timerSeconds % 60).toString().padLeft(2, '0')}',
                                style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LinearPercentIndicator(
                          lineHeight: 6,
                          percent: ((quizProvider.currentQuestionIndex ?? 0) + 1) / quizProvider.totalQuestions,
                          backgroundColor: AppColors.white.withOpacity(0.3),
                          progressColor: AppColors.white,
                          barRadius: const Radius.circular(3),
                          padding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Soal ${(quizProvider.currentQuestionIndex ?? 0) + 1}/${quizProvider.totalQuestions}',
                              style: const TextStyle(color: AppColors.white, fontSize: 12),
                            ),
                            Text(
                              '${(((quizProvider.currentQuestionIndex ?? 0) + 1) / quizProvider.totalQuestions * 100).round()}% selesai',
                              style: const TextStyle(color: AppColors.white, fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          current.question,
                          style: GoogleFonts.roboto(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ...List.generate(current.options.length, (index) {
                          final isSelected = quizProvider.selectedAnswerIndex == index;
                          Color borderColor = isSelected ? AppColors.primaryBlue : AppColors.lightGrey;
                          Color bgColor = isSelected ? AppColors.primaryBlue.withOpacity(0.1) : AppColors.white;

                          if (quizProvider.isAnswered) {
                            if (index == current.correctIndex) {
                              borderColor = AppColors.success;
                              bgColor = AppColors.success.withOpacity(0.1);
                            } else if (isSelected && index != current.correctIndex) {
                              borderColor = AppColors.error;
                              bgColor = AppColors.error.withOpacity(0.1);
                            }
                          }

                          return GestureDetector(
                            onTap: !(quizProvider.isAnswered) ? () => quizProvider.selectAnswer(index) : null,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isSelected
                                          ? AppColors.primaryBlue
                                          : (quizProvider.isAnswered && index == current.correctIndex)
                                          ? AppColors.success
                                          : AppColors.offWhite,
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.primaryBlue
                                            : (quizProvider.isAnswered && index == current.correctIndex)
                                            ? AppColors.success
                                            : AppColors.lightGrey,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + index),
                                        style: GoogleFonts.roboto(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          color: isSelected
                                              ? AppColors.white
                                              : (quizProvider.isAnswered && index == current.correctIndex)
                                              ? AppColors.success
                                              : AppColors.darkGrey,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      current.options[index],
                                      style: GoogleFonts.roboto(
                                        fontSize: 15,
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ),
                                  if (quizProvider.isAnswered && index == current.correctIndex)
                                    const Icon(Icons.check_circle, color: AppColors.success, size: 22),
                                  if (quizProvider.isAnswered && isSelected && index != current.correctIndex)
                                    const Icon(Icons.cancel, color: AppColors.error, size: 22),
                                ],
                              ),
                            ),
                          );
                        }),
                        if (quizProvider.isAnswered)
                          Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.offWhite,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.lightGrey.withOpacity(0.5)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: (quizProvider.selectedAnswerIndex ?? -1) == current.correctIndex
                                        ? AppColors.success.withOpacity(0.2)
                                        : AppColors.error.withOpacity(0.2),
                                  ),
                                  child: Icon(
                                    (quizProvider.selectedAnswerIndex ?? -1) == current.correctIndex
                                        ? Icons.check
                                        : Icons.close,
                                    color: (quizProvider.selectedAnswerIndex ?? -1) == current.correctIndex
                                        ? AppColors.success
                                        : AppColors.error,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        (quizProvider.selectedAnswerIndex ?? -1) == current.correctIndex ? 'Benar!' : 'Salah!',
                                        style: GoogleFonts.roboto(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: (quizProvider.selectedAnswerIndex ?? -1) == current.correctIndex
                                              ? AppColors.success
                                              : AppColors.error,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        current.explanation,
                                        style: GoogleFonts.roboto(
                                          fontSize: 13,
                                          color: AppColors.darkGrey,
                                          height: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Row(
                      children: [
                        if (!(quizProvider.isAnswered))
                          Expanded(
                            child: ElevatedButton(
                              onPressed: (quizProvider.selectedAnswerIndex ?? -1) != -1
                                  ? () async {
                                      quizProvider.submitAnswer();
                                      if (quizProvider.currentQuestionIndex >= quizProvider.totalQuestions - 1) {
                                        final result = quizProvider.getResult();
                                        Navigator.pushReplacementNamed(
                                          context,
                                          AppRoutes.quizResult,
                                          arguments: result,
                                        );
                                      }
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryBlue,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Kirim'),
                            ),
                          ),
                        if (quizProvider.isAnswered) ...[
                          Expanded(
                            child: OutlinedButton(
                              onPressed: quizProvider.currentQuestionIndex > 0 ? () => quizProvider.previousQuestion() : null,
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Sebelumnya'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (quizProvider.currentQuestionIndex < quizProvider.totalQuestions - 1) {
                                  quizProvider.nextQuestion();
                                } else {
                                  final result = quizProvider.getResult();
                                  Navigator.pushReplacementNamed(
                                    context,
                                    AppRoutes.quizResult,
                                    arguments: result,
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryBlue,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Text(
                                quizProvider.currentQuestionIndex < quizProvider.totalQuestions - 1
                                    ? 'Selanjutnya'
                                    : 'Lihat Hasil',
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
