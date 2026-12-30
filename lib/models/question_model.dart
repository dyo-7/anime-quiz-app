import 'package:material_ui/material_ui.dart';
import '../l10n/app_strings.dart';
import 'category_model.dart';

enum QuestionDifficulty { easy, medium, hard }

extension QuestionDifficultyExt on QuestionDifficulty {
  String label(AppStrings s) {
    switch (this) {
      case QuestionDifficulty.easy:
        return s.easy;
      case QuestionDifficulty.medium:
        return s.medium;
      case QuestionDifficulty.hard:
        return s.hard;
    }
  }

  Color get color {
    switch (this) {
      case QuestionDifficulty.easy:
        return const Color(0xFF00E676);
      case QuestionDifficulty.medium:
        return const Color(0xFFFFD166);
      case QuestionDifficulty.hard:
        return const Color(0xFFFF4D8D);
    }
  }

  int get baseCoins {
    switch (this) {
      case QuestionDifficulty.easy:
        return 10;
      case QuestionDifficulty.medium:
        return 15;
      case QuestionDifficulty.hard:
        return 25;
    }
  }
}

/// Bilingual question model supporting Arabic and English out of the box.
class AnimeQuestion {
  final String id;
  final QuizCategory category;
  final QuestionDifficulty difficulty;
  final String animeTitleAr;
  final String animeTitleEn;
  final String questionAr;
  final String questionEn;
  final List<String> optionsAr;
  final List<String> optionsEn;
  final int correctIndex;
  final String explanationAr;
  final String explanationEn;
  final IconData icon;
  final Color accentColor;

  const AnimeQuestion({
    required this.id,
    required this.category,
    required this.difficulty,
    required this.animeTitleAr,
    required this.animeTitleEn,
    required this.questionAr,
    required this.questionEn,
    required this.optionsAr,
    required this.optionsEn,
    required this.correctIndex,
    required this.explanationAr,
    required this.explanationEn,
    required this.icon,
    required this.accentColor,
  }) : assert(correctIndex >= 0 && correctIndex < 4);

  String animeTitle(bool isArabic) => isArabic ? animeTitleAr : animeTitleEn;
  String questionText(bool isArabic) => isArabic ? questionAr : questionEn;
  List<String> options(bool isArabic) => isArabic ? optionsAr : optionsEn;
  String explanation(bool isArabic) => isArabic ? explanationAr : explanationEn;
}
