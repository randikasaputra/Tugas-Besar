import 'package:flutter/material.dart';
import '../models/quiz.dart';

class QuizProvider extends ChangeNotifier {
  List<QuizQuestion> _questions = [];
  int _currentQuestionIndex = 0;
  int _selectedAnswerIndex = -1;
  int _correctAnswers = 0;
  bool _isAnswered = false;
  int _timerSeconds = 600;
  bool _quizStarted = false;
  bool _quizFinished = false;

  List<QuizQuestion> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  int get selectedAnswerIndex => _selectedAnswerIndex;
  int get correctAnswers => _correctAnswers;
  bool get isAnswered => _isAnswered;
  int get timerSeconds => _timerSeconds;
  bool get quizStarted => _quizStarted;
  bool get quizFinished => _quizFinished;
  int get totalQuestions => _questions.length;

  int get currentScorePercent {
    if (_questions.isEmpty) return 0;
    return ((_correctAnswers / _questions.length) * 100).round();
  }

  void startQuiz(List<QuizQuestion> questions) {
    _questions = questions;
    _currentQuestionIndex = 0;
    _selectedAnswerIndex = -1;
    _correctAnswers = 0;
    _isAnswered = false;
    _timerSeconds = 600;
    _quizStarted = true;
    _quizFinished = false;
    notifyListeners();
  }

  void selectAnswer(int index) {
    if (!_isAnswered) {
      _selectedAnswerIndex = index;
      notifyListeners();
    }
  }

  void submitAnswer() {
    if (_selectedAnswerIndex == -1) return;
    _isAnswered = true;
    if (_selectedAnswerIndex == _questions[_currentQuestionIndex].correctIndex) {
      _correctAnswers++;
    }
    notifyListeners();
  }

  void nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
      _selectedAnswerIndex = -1;
      _isAnswered = false;
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      _selectedAnswerIndex = -1;
      _isAnswered = false;
      notifyListeners();
    }
  }

  QuizResult getResult() {
    final total = _questions.length;
    final wrong = total - _correctAnswers;
    final score = ((_correctAnswers / total) * 100).round();
    return QuizResult(
      totalQuestions: total,
      correctAnswers: _correctAnswers,
      wrongAnswers: wrong,
      score: score,
      timeTakenSeconds: 600 - _timerSeconds,
      isPassed: score >= 70,
      completedAt: DateTime.now(),
    );
  }

  void finishQuiz() {
    _quizFinished = true;
    _quizStarted = false;
    notifyListeners();
  }

  void updateTimer() {
    if (_timerSeconds > 0) {
      _timerSeconds--;
      notifyListeners();
    } else {
      finishQuiz();
    }
  }

  void resetQuiz() {
    _questions = [];
    _currentQuestionIndex = 0;
    _selectedAnswerIndex = -1;
    _correctAnswers = 0;
    _isAnswered = false;
    _timerSeconds = 600;
    _quizStarted = false;
    _quizFinished = false;
    notifyListeners();
  }
}
