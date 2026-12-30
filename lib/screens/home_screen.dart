import 'package:material_ui/material_ui.dart';
import '../data/questions_database.dart';
import '../l10n/app_strings.dart';
import '../models/category_model.dart';
import '../services/ad_service.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/coin_badge.dart';
import '../widgets/difficulty_selector.dart';
import '../widgets/language_toggle.dart';
import 'category_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;

  const HomeScreen({super.key, required this.appState});

  Future<void> _watchAdForCoins(BuildContext context) async {
    final s = AppStrings.of(context);
    final earned = await AdService.showRewardedAd(
      context,
      rewardLabel: s.freeCoinsAd,
      customClaimText: s.claimCoins,
    );
    if (earned && context.mounted) {
      await appState.addCoins(50);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.stars_rounded, color: AppColors.amberGold),
              const SizedBox(width: 8),
              Expanded(child: Text(s.freeCoinsEarned)),
            ],
          ),
        ),
      );
    }
  }

  void _openCategories(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CategoryScreen(appState: appState),
      ),
    );
  }

  Future<void> _startDailyChallenge(BuildContext context) async {
    final s = AppStrings.of(context);
    final difficulty = await showDifficultyPickerSheet(
      context,
      initialDifficulty: appState.preferredDifficulty,
      title: s.dailyChallenge,
    );
    if (difficulty == null || !context.mounted) return;
    await appState.setDifficulty(difficulty);
    if (!context.mounted) return;
    final questions = QuestionsDatabase.getDailyChallengeQuestions(
      difficulty: difficulty,
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(
          appState: appState,
          category: QuizCategory.all,
          difficulty: difficulty,
          questions: questions,
          isDailyChallenge: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dailyDone = appState.isDailyChallengeCompletedToday;

    return Scaffold(
      body: AnimatedAmbientBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top bar: Coins | Theme Toggle | Language Toggle
                    Row(
                      children: [
                        CoinBadge(
                          coins: appState.coins,
                          onTap: () => _watchAdForCoins(context),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: appState.toggleThemeMode,
                          tooltip: isDark ? 'Light Mode' : 'Dark Mode',
                          style: IconButton.styleFrom(
                            backgroundColor: isDark
                                ? AppColors.darkSurfaceElevated
                                    .withValues(alpha: 0.9)
                                : AppColors.lightSurfaceElevated,
                            side: BorderSide(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder,
                            ),
                          ),
                          icon: Icon(
                            isDark
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                            size: 19,
                            color: isDark
                                ? AppColors.amberGold
                                : AppColors.primaryViolet,
                          ),
                        ),
                        const SizedBox(width: 8),
                        LanguageToggle(
                          isArabic: appState.isArabic,
                          onChanged: appState.setLanguage,
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Hero Logo & Title
                    Center(
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryViolet
                                  .withValues(alpha: 0.45),
                              blurRadius: 28,
                              offset: const Offset(0, 10),
                            ),
                            BoxShadow(
                              color: AppColors.neonCyan.withValues(alpha: 0.25),
                              blurRadius: 36,
                              offset: const Offset(0, -4),
                            ),
                          ],
                        ),
                        child: const Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.auto_awesome_rounded,
                              size: 48,
                              color: Colors.white,
                            ),
                            Positioned(
                              top: 14,
                              right: 14,
                              child: Icon(
                                Icons.bolt_rounded,
                                size: 22,
                                color: AppColors.amberGold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.neonCyan.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.neonCyan.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          s.appBadge,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: s.isArabic ? 0 : 1.8,
                            color: isDark
                                ? AppColors.neonCyan
                                : const Color(0xFF0077C2),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      s.appName,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 36,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      s.appTagline,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 26),

                    // Quick Stats Row
                    Row(
                      children: [
                        Expanded(
                          child: _StatMiniCard(
                            icon: Icons.quiz_rounded,
                            iconColor: AppColors.neonCyan,
                            value: '${QuestionsDatabase.allQuestions.length}',
                            label: s.totalQuestionsLabel,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatMiniCard(
                            icon: Icons.emoji_events_rounded,
                            iconColor: AppColors.amberGold,
                            value: '${appState.bestScore}',
                            label: s.bestScore,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatMiniCard(
                            icon: Icons.local_fire_department_rounded,
                            iconColor: AppColors.sakuraPink,
                            value: '${appState.dailyStreak}',
                            label: s.streak,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // Primary CTA: Start Playing
                    _GradientActionCard(
                      gradient: AppColors.primaryGradient,
                      shadowColor: AppColors.primaryViolet,
                      icon: Icons.play_arrow_rounded,
                      title: s.startPlaying,
                      subtitle: s.startPlayingSub,
                      onTap: () => _openCategories(context),
                    ),
                    const SizedBox(height: 14),

                    // Secondary CTA: Daily Challenge
                    _GradientActionCard(
                      gradient: AppColors.dailyGradient,
                      shadowColor: AppColors.sakuraPink,
                      icon: dailyDone
                          ? Icons.verified_rounded
                          : Icons.calendar_today_rounded,
                      title: s.dailyChallenge,
                      subtitle: s.dailyChallengeSub,
                      badgeText:
                          dailyDone ? s.dailyCompleted : s.dailyBonusBadge,
                      onTap: () => _startDailyChallenge(context),
                    ),
                    const SizedBox(height: 18),

                    // Watch Ad for Free Coins Pill
                    Center(
                      child: OutlinedButton.icon(
                        onPressed: () => _watchAdForCoins(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          side: BorderSide(
                            color: AppColors.amberGold.withValues(alpha: 0.5),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          backgroundColor:
                              AppColors.amberGold.withValues(alpha: 0.08),
                        ),
                        icon: const Icon(
                          Icons.play_circle_filled_rounded,
                          color: AppColors.amberGold,
                          size: 20,
                        ),
                        label: Text(
                          s.freeCoinsAd,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.amberGold
                                : const Color(0xFFA66300),
                          ),
                        ),
                      ),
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

class _StatMiniCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatMiniCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurface.withValues(alpha: 0.9)
            : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 11.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _GradientActionCard extends StatelessWidget {
  final LinearGradient gradient;
  final Color shadowColor;
  final IconData icon;
  final String title;
  final String subtitle;
  final String? badgeText;
  final VoidCallback onTap;

  const _GradientActionCard({
    required this.gradient,
    required this.shadowColor,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.badgeText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: shadowColor.withValues(alpha: 0.38),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        if (badgeText != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.26),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              badgeText!,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.arrow_back_ios_rounded
                    : Icons.arrow_forward_ios_rounded,
                color: Colors.white.withValues(alpha: 0.9),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
