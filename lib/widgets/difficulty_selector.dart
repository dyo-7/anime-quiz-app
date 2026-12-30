import 'package:material_ui/material_ui.dart';
import '../l10n/app_strings.dart';
import '../models/question_model.dart';
import '../theme/app_theme.dart';

/// Sleek 3-option difficulty picker (Easy 20s / Medium 15s / Hard 10s + 2x pts).
class DifficultySelector extends StatelessWidget {
  final QuestionDifficulty selected;
  final ValueChanged<QuestionDifficulty> onChanged;

  const DifficultySelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              Icon(
                Icons.tune_rounded,
                size: 17,
                color: isDark ? AppColors.neonCyan : AppColors.primaryViolet,
              ),
              const SizedBox(width: 7),
              Text(
                s.chooseDifficulty,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              if (selected == QuestionDifficulty.hard)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    gradient: AppColors.dailyGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    s.doublePointsBadge,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Row(
          children: QuestionDifficulty.values.map((diff) {
            final isSelected = diff == selected;
            final color = diff.color;
            final seconds = diff.timerSeconds.round();

            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: diff == QuestionDifficulty.easy ? 0 : 4,
                  right: diff == QuestionDifficulty.hard ? 0 : 4,
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => onChanged(diff),
                    borderRadius: BorderRadius.circular(18),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? color.withValues(alpha: isDark ? 0.2 : 0.14)
                            : (isDark
                                ? AppColors.darkSurface.withValues(alpha: 0.9)
                                : AppColors.lightSurface),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? color
                              : (isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder),
                          width: isSelected ? 2.0 : 1.1,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: color.withValues(alpha: 0.28),
                                  blurRadius: 14,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : const [],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            diff.icon,
                            size: 20,
                            color: isSelected
                                ? color
                                : (isDark
                                    ? AppColors.textDarkSecondary
                                    : AppColors.textLightSecondary),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            diff.label(s),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: isSelected
                                  ? color
                                  : (isDark
                                      ? AppColors.textDarkPrimary
                                      : AppColors.textLightPrimary),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            diff == QuestionDifficulty.hard
                                ? '$seconds${s.secondsShort} • 2x'
                                : '$seconds${s.secondsShort}',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? (isDark
                                      ? Colors.white.withValues(alpha: 0.92)
                                      : AppColors.textLightPrimary)
                                  : (isDark
                                      ? AppColors.textDarkSecondary
                                      : AppColors.textLightSecondary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

/// Shows a bottom sheet letting the user confirm difficulty before starting a round.
Future<QuestionDifficulty?> showDifficultyPickerSheet(
  BuildContext context, {
  required QuestionDifficulty initialDifficulty,
  required String title,
}) {
  return showModalBottomSheet<QuestionDifficulty>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => _DifficultyBottomSheet(
      initialDifficulty: initialDifficulty,
      title: title,
    ),
  );
}

class _DifficultyBottomSheet extends StatefulWidget {
  final QuestionDifficulty initialDifficulty;
  final String title;

  const _DifficultyBottomSheet({
    required this.initialDifficulty,
    required this.title,
  });

  @override
  State<_DifficultyBottomSheet> createState() => _DifficultyBottomSheetState();
}

class _DifficultyBottomSheetState extends State<_DifficultyBottomSheet> {
  late QuestionDifficulty _selected = widget.initialDifficulty;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            DifficultySelector(
              selected: _selected,
              onChanged: (d) => setState(() => _selected = d),
            ),
            const SizedBox(height: 12),
            Text(
              _selected.timerDesc(s),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: _selected.color,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.of(context).pop(_selected),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selected == QuestionDifficulty.hard
                      ? AppColors.sakuraPink
                      : AppColors.primaryViolet,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: const Icon(Icons.play_arrow_rounded, size: 24),
                label: Text(
                  s.startRound,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
