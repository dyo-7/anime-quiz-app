import 'category_model.dart';
import 'question_model.dart';

class QuizResult {
  final QuizCategory category;
  final QuestionDifficulty difficulty;
  final bool isDailyChallenge;
  final int totalQuestions;
  final int correctAnswers;
  final int skippedQuestions;
  final int earnedCoins;
  final int dailyBonusCoins;
  final int maxStreak;
  final int totalScore;

  const QuizResult({
    required this.category,
    required this.difficulty,
    required this.isDailyChallenge,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.skippedQuestions,
    required this.earnedCoins,
    required this.dailyBonusCoins,
    required this.maxStreak,
    required this.totalScore,
  });

  double get accuracy =>
      totalQuestions == 0 ? 0 : (correctAnswers / totalQuestions) * 100;
}
