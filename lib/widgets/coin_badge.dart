import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// Glowing pill showing the player's current coin/points balance.
class CoinBadge extends StatelessWidget {
  final int coins;
  final VoidCallback? onTap;
  final bool compact;

  const CoinBadge({
    super.key,
    required this.coins,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<int>(
        key: ValueKey(coins),
        tween: IntTween(begin: coins > 20 ? coins - 10 : coins, end: coins),
        duration: const Duration(milliseconds: 350),
        builder: (context, value, child) {
          return Container(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 10 : 12,
              vertical: compact ? 6 : 7,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkSurfaceElevated.withValues(alpha: 0.92)
                  : AppColors.lightSurface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.amberGold.withValues(alpha: 0.55),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.amberGold.withValues(alpha: 0.16),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: compact ? 20 : 22,
                  height: compact ? 20 : 22,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.goldGradient,
                  ),
                  child: Icon(
                    Icons.stars_rounded,
                    size: compact ? 14 : 15,
                    color: const Color(0xFF2B1C00),
                  ),
                ),
                const SizedBox(width: 7),
                Text(
                  '$value',
                  style: TextStyle(
                    fontSize: compact ? 13 : 14,
                    fontWeight: FontWeight.w800,
                    color: isDark
                        ? AppColors.amberGold
                        : const Color(0xFFB36B00),
                  ),
                ),
                if (onTap != null) ...[
                  const SizedBox(width: 4),
                  Icon(
                    Icons.add_circle_rounded,
                    size: 16,
                    color: AppColors.amberGold.withValues(alpha: 0.9),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
