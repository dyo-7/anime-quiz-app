import 'package:material_ui/material_ui.dart';
import '../data/questions_database.dart';
import '../l10n/app_strings.dart';
import '../models/quiz_result.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_background.dart';
import 'category_screen.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatelessWidget {
  final AppState appState;
  final QuizResult result;

  const ResultScreen({
    super.key,
    required this.appState,
    required this.result,
  });

  String _titleForAccuracy(AppStrings s, double accuracy) {
    if (accuracy >= 90) return s.resultPerfect;
    if (accuracy >= 70) return s.resultGreat;
    if (accuracy >= 45) return s.resultGood;
    return s.resultKeepTrying;
  }

  Color _colorForAccuracy(double accuracy) {
    if (accuracy >= 80) return AppColors.emeraldCorrect;
    if (accuracy >= 50) return AppColors.amberGold;
    return AppColors.sakuraPink;
  }

  void _playAgain(BuildContext context) {
    final questions = result.isDailyChallenge
        ? QuestionsDatabase.getDailyChallengeQuestions(
            difficulty: result.difficulty,
          )
        : QuestionsDatabase.getByCategory(
            result.category,
            difficulty: result.difficulty,
          );
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(
          appState: appState,
          category: result.category,
          difficulty: result.difficulty,
          questions: questions,
          isDailyChallenge: result.isDailyChallenge,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accuracy = result.accuracy;
    final ringColor = _colorForAccuracy(accuracy);
    final totalEarned = result.earnedCoins + result.dailyBonusCoins;

    return Scaffold(
      body: AnimatedAmbientBackground(
        accentColors: [
          ringColor,
          AppColors.primaryViolet,
          AppColors.amberGold,
        ],
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 24, 22, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      s.resultSummary,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Circular animated accuracy score ring
                    Center(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: accuracy / 100),
                        duration: const Duration(milliseconds: 900),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, _) {
                          return Container(
                            width: 158,
                            height: 158,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isDark
                                  ? AppColors.darkSurface
                                  : AppColors.lightSurface,
                              boxShadow: [
                                BoxShadow(
                                  color: ringColor.withValues(alpha: 0.3),
                                  blurRadius: 28,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: 142,
                                  height: 142,
                                  child: CircularProgressIndicator(
                                    value: value,
                                    strokeWidth: 11,
                                    strokeCap: StrokeCap.round,
                                    backgroundColor: isDark
                                        ? Colors.white.withValues(alpha: 0.09)
                                        : Colors.black.withValues(alpha: 0.08),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        ringColor),
                                  ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.emoji_events_rounded,
                                      size: 30,
                                      color: ringColor,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${(value * 100).round()}%',
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.w900,
                                        color: ringColor,
                                        height: 1.0,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${result.correctAnswers} / ${result.totalQuestions}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 22),

                    Text(
                      _titleForAccuracy(s, accuracy),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 30,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${result.totalScore} ${s.points}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: isDark
                            ? AppColors.neonCyan
                            : AppColors.primaryViolet,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Stats grid
                    Row(
                      children: [
                        Expanded(
                          child: _ResultStatCard(
                            icon: Icons.stars_rounded,
                            color: AppColors.amberGold,
                            label: s.earnedCoins,
                            value: '+$totalEarned',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ResultStatCard(
                            icon: Icons.local_fire_department_rounded,
                            color: AppColors.sakuraPink,
                            label: s.maxStreakLabel,
                            value: '${result.maxStreak}',
                          ),
                        ),
                      ],
                    ),
                    if (result.dailyBonusCoins > 0) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.dailyGradient,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.card_giftcard_rounded,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${s.dailyBonusEarned}: +${result.dailyBonusCoins} ${s.coins}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 28),

                    // Play Again
                    SizedBox(
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: () => _playAgain(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryViolet,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 4,
                        ),
                        icon: const Icon(Icons.replay_rounded),
                        label: Text(
                          s.playAgain,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      CategoryScreen(appState: appState),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(48),
                              side: BorderSide(
                                color: isDark
                                    ? AppColors.darkBorder
                                    : AppColors.lightBorder,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            icon: const Icon(Icons.grid_view_rounded, size: 19),
                            label: Text(
                              s.chooseAnother,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.of(context)
                                  .popUntil((route) => route.isFirst);
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(48),
                              side: BorderSide(
                                color: isDark
                                    ? AppColors.darkBorder
                                    : AppColors.lightBorder,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            icon: const Icon(Icons.home_rounded, size: 20),
                            label: Text(
                              s.backHome,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultStatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _ResultStatCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurface.withValues(alpha: 0.94)
            : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: color.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
