import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

enum AnswerVisualState {
  idle,
  correct,
  wrong,
  eliminated,
  dimmed,
}

/// Interactive answer option button with rich visual feedback states.
class AnswerButton extends StatelessWidget {
  final String prefix;
  final String text;
  final AnswerVisualState state;
  final VoidCallback? onTap;

  const AnswerButton({
    super.key,
    required this.prefix,
    required this.text,
    required this.state,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEliminated = state == AnswerVisualState.eliminated;
    final isDimmed = state == AnswerVisualState.dimmed;

    Color backgroundColor;
    Color borderColor;
    Color prefixBg;
    Color prefixFg;
    Color textColor;
    IconData? trailingIcon;
    List<BoxShadow> shadows = const [];

    switch (state) {
      case AnswerVisualState.correct:
        backgroundColor = AppColors.emeraldCorrect.withValues(alpha: 0.18);
        borderColor = AppColors.emeraldCorrect;
        prefixBg = AppColors.emeraldCorrect;
        prefixFg = const Color(0xFF042111);
        textColor = isDark ? Colors.white : const Color(0xFF042B16);
        trailingIcon = Icons.check_circle_rounded;
        shadows = [
          BoxShadow(
            color: AppColors.emeraldCorrect.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ];
      case AnswerVisualState.wrong:
        backgroundColor = AppColors.crimsonWrong.withValues(alpha: 0.18);
        borderColor = AppColors.crimsonWrong;
        prefixBg = AppColors.crimsonWrong;
        prefixFg = Colors.white;
        textColor = isDark ? Colors.white : const Color(0xFF4B0815);
        trailingIcon = Icons.cancel_rounded;
        shadows = [
          BoxShadow(
            color: AppColors.crimsonWrong.withValues(alpha: 0.32),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ];
      case AnswerVisualState.eliminated:
      case AnswerVisualState.dimmed:
        backgroundColor = isDark
            ? AppColors.darkSurface.withValues(alpha: 0.45)
            : AppColors.lightSurface.withValues(alpha: 0.6);
        borderColor = isDark
            ? AppColors.darkBorder.withValues(alpha: 0.4)
            : AppColors.lightBorder.withValues(alpha: 0.5);
        prefixBg = isDark
            ? AppColors.darkSurfaceElevated
            : AppColors.lightSurfaceElevated;
        prefixFg = isDark
            ? AppColors.textDarkSecondary.withValues(alpha: 0.5)
            : AppColors.textLightSecondary.withValues(alpha: 0.5);
        textColor = isDark
            ? AppColors.textDarkSecondary.withValues(alpha: 0.5)
            : AppColors.textLightSecondary.withValues(alpha: 0.5);
      case AnswerVisualState.idle:
        backgroundColor = isDark
            ? AppColors.darkSurface.withValues(alpha: 0.92)
            : AppColors.lightSurface;
        borderColor = isDark ? AppColors.darkBorder : AppColors.lightBorder;
        prefixBg = AppColors.primaryViolet.withValues(alpha: isDark ? 0.24 : 0.14);
        prefixFg = isDark ? AppColors.neonCyan : AppColors.primaryViolet;
        textColor =
            isDark ? AppColors.textDarkPrimary : AppColors.textLightPrimary;
    }

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 260),
      opacity: isEliminated ? 0.28 : (isDimmed ? 0.55 : 1.0),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 180),
        scale: state == AnswerVisualState.correct ? 1.02 : 1.0,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: (state == AnswerVisualState.idle) ? onTap : null,
            borderRadius: BorderRadius.circular(18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              constraints: const BoxConstraints(minHeight: 58),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: borderColor,
                  width: (state == AnswerVisualState.correct ||
                          state == AnswerVisualState.wrong)
                      ? 2.0
                      : 1.2,
                ),
                boxShadow: shadows,
              ),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: prefixBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      prefix,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: prefixFg,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                        decoration: isEliminated
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        height: 1.3,
                      ),
                    ),
                  ),
                  if (trailingIcon != null) ...[
                    const SizedBox(width: 8),
                    Icon(
                      trailingIcon,
                      color: borderColor,
                      size: 24,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
