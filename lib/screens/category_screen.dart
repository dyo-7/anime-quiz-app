import 'package:material_ui/material_ui.dart';
import '../data/questions_database.dart';
import '../l10n/app_strings.dart';
import '../models/category_model.dart';
import '../models/question_model.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/coin_badge.dart';
import '../widgets/difficulty_selector.dart';
import 'quiz_screen.dart';

class CategoryScreen extends StatefulWidget {
  final AppState appState;

  const CategoryScreen({super.key, required this.appState});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  late QuestionDifficulty _selectedDifficulty =
      widget.appState.preferredDifficulty;

  Future<void> _onDifficultyChanged(QuestionDifficulty difficulty) async {
    setState(() => _selectedDifficulty = difficulty);
    await widget.appState.setDifficulty(difficulty);
  }

  void _startCategory(BuildContext context, QuizCategory category) {
    final questions = QuestionsDatabase.getByCategory(
      category,
      difficulty: _selectedDifficulty,
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(
          appState: widget.appState,
          category: category,
          difficulty: _selectedDifficulty,
          questions: questions,
          isDailyChallenge: false,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const categories = [
      QuizCategory.famousAnime,
      QuizCategory.guessCharacter,
      QuizCategory.completeQuote,
      QuizCategory.all,
    ];

    return Scaffold(
      body: AnimatedAmbientBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: IconButton.styleFrom(
                            backgroundColor: isDark
                                ? AppColors.darkSurfaceElevated
                                : AppColors.lightSurfaceElevated,
                            side: BorderSide(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder,
                            ),
                          ),
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            s.chooseCategory,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                        CoinBadge(coins: widget.appState.coins, compact: true),
                      ],
                    ),
                  ),

                  // Difficulty Selector before starting
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
                    child: DifficultySelector(
                      selected: _selectedDifficulty,
                      onChanged: _onDifficultyChanged,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      s.chooseCategorySub,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Category cards list
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                      itemCount: categories.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final count = QuestionsDatabase.countForCategory(
                          category,
                          difficulty: _selectedDifficulty,
                        );
                        return _CategoryCard(
                          category: category,
                          difficulty: _selectedDifficulty,
                          questionCount: count,
                          onTap: () => _startCategory(context, category),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final QuizCategory category;
  final QuestionDifficulty difficulty;
  final int questionCount;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.difficulty,
    required this.questionCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = category.gradientColors;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.darkSurface.withValues(alpha: 0.94)
                : AppColors.lightSurface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: colors.first.withValues(alpha: isDark ? 0.45 : 0.35),
              width: 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.first.withValues(alpha: isDark ? 0.16 : 0.1),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: colors.first.withValues(alpha: 0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Icon(category.icon, color: Colors.white, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.title(s),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      category.subtitle(s),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: colors.first.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.help_outline_rounded,
                                size: 14,
                                color: colors.first,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                '$questionCount ${s.questionsCount}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: colors.first,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: difficulty.color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.timer_outlined,
                                size: 13,
                                color: difficulty.color,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${difficulty.timerSeconds.round()}${s.secondsShort}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: difficulty.color,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: colors.first.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_back_ios_rounded
                      : Icons.arrow_forward_ios_rounded,
                  size: 15,
                  color: colors.first,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
