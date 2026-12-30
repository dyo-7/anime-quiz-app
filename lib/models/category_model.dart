import 'package:material_ui/material_ui.dart';
import '../l10n/app_strings.dart';

enum QuizCategory {
  all,
  famousAnime,
  guessCharacter,
  completeQuote,
}

extension QuizCategoryMeta on QuizCategory {
  String title(AppStrings s) {
    switch (this) {
      case QuizCategory.all:
        return s.catAllTitle;
      case QuizCategory.famousAnime:
        return s.catFamousTitle;
      case QuizCategory.guessCharacter:
        return s.catCharacterTitle;
      case QuizCategory.completeQuote:
        return s.catQuoteTitle;
    }
  }

  String subtitle(AppStrings s) {
    switch (this) {
      case QuizCategory.all:
        return s.catAllSub;
      case QuizCategory.famousAnime:
        return s.catFamousSub;
      case QuizCategory.guessCharacter:
        return s.catCharacterSub;
      case QuizCategory.completeQuote:
        return s.catQuoteSub;
    }
  }

  IconData get icon {
    switch (this) {
      case QuizCategory.all:
        return Icons.auto_awesome_rounded;
      case QuizCategory.famousAnime:
        return Icons.live_tv_rounded;
      case QuizCategory.guessCharacter:
        return Icons.psychology_alt_rounded;
      case QuizCategory.completeQuote:
        return Icons.format_quote_rounded;
    }
  }

  List<Color> get gradientColors {
    switch (this) {
      case QuizCategory.all:
        return const [Color(0xFF7C4DFF), Color(0xFF00E5FF)];
      case QuizCategory.famousAnime:
        return const [Color(0xFFFF4D8D), Color(0xFFFF7A3D)];
      case QuizCategory.guessCharacter:
        return const [Color(0xFF00C896), Color(0xFF00B4D8)];
      case QuizCategory.completeQuote:
        return const [Color(0xFFFFB703), Color(0xFFFB5607)];
    }
  }

  Color get accentColor => gradientColors.first;
}
