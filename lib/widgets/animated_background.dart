import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// Soft ambient glowing orbs background giving the app a sleek modern anime feel.
class AnimatedAmbientBackground extends StatelessWidget {
  final Widget child;
  final List<Color>? accentColors;

  const AnimatedAmbientBackground({
    super.key,
    required this.child,
    this.accentColors,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = accentColors ??
        const [
          AppColors.primaryViolet,
          AppColors.neonCyan,
          AppColors.sakuraPink,
        ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      ),
      child: Stack(
        children: [
          // Top-left orb
          Positioned(
            top: -110,
            left: -90,
            child: _GlowOrb(
              size: 290,
              color: colors[0].withValues(alpha: isDark ? 0.24 : 0.14),
            ),
          ),
          // Middle-right orb
          Positioned(
            top: 220,
            right: -120,
            child: _GlowOrb(
              size: 280,
              color: (colors.length > 1 ? colors[1] : colors[0])
                  .withValues(alpha: isDark ? 0.18 : 0.11),
            ),
          ),
          // Bottom-left orb
          Positioned(
            bottom: -100,
            left: -60,
            child: _GlowOrb(
              size: 250,
              color: (colors.length > 2 ? colors[2] : colors[0])
                  .withValues(alpha: isDark ? 0.16 : 0.10),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color,
              color.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    );
  }
}
