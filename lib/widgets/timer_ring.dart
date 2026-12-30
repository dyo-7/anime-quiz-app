import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// Circular 15-second countdown timer with dynamic color shift & urgency pulse.
class TimerRing extends StatelessWidget {
  final double remainingSeconds;
  final double totalSeconds;
  final bool isPaused;

  const TimerRing({
    super.key,
    required this.remainingSeconds,
    this.totalSeconds = 15.0,
    this.isPaused = false,
  });

  Color _ringColor() {
    final ratio = remainingSeconds / totalSeconds;
    if (ratio > 0.5) return AppColors.neonCyan;
    if (ratio > 0.28) return AppColors.amberGold;
    return AppColors.crimsonWrong;
  }

  @override
  Widget build(BuildContext context) {
    final ratio = (remainingSeconds / totalSeconds).clamp(0.0, 1.0);
    final displaySeconds = remainingSeconds.ceil().clamp(0, totalSeconds.ceil());
    final color = _ringColor();
    final isUrgent = remainingSeconds <= 5 && remainingSeconds > 0 && !isPaused;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedScale(
      scale: isUrgent && (remainingSeconds * 2).floor().isEven ? 1.08 : 1.0,
      duration: const Duration(milliseconds: 180),
      child: Container(
        width: 66,
        height: 66,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: isUrgent ? 0.45 : 0.2),
              blurRadius: isUrgent ? 18 : 12,
              spreadRadius: isUrgent ? 1 : 0,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 58,
              height: 58,
              child: CircularProgressIndicator(
                value: ratio,
                strokeWidth: 5.5,
                strokeCap: StrokeCap.round,
                backgroundColor: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.08),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$displaySeconds',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: color,
                    height: 1.0,
                  ),
                ),
                if (isPaused)
                  Icon(
                    Icons.pause_rounded,
                    size: 11,
                    color: color.withValues(alpha: 0.8),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
