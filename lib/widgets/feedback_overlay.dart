import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// Custom-painted celebratory particle burst triggered on correct answers.
class ConfettiBurstOverlay extends StatelessWidget {
  final Animation<double> progress;

  const ConfettiBurstOverlay({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: progress,
        builder: (context, _) {
          if (progress.value <= 0 || progress.value >= 1) {
            return const SizedBox.shrink();
          }
          return CustomPaint(
            size: Size.infinite,
            painter: _ConfettiPainter(progress: progress.value),
          );
        },
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  final double progress;
  static const int _count = 28;
  static final List<Color> _palette = [
    AppColors.emeraldCorrect,
    AppColors.neonCyan,
    AppColors.amberGold,
    AppColors.sakuraPink,
    AppColors.primaryViolet,
  ];

  _ConfettiPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.36);
    final rng = Random(42);
    final fade = (1 - progress).clamp(0.0, 1.0);

    for (var i = 0; i < _count; i++) {
      final angle = (i / _count) * 2 * pi + (rng.nextDouble() - 0.5) * 0.35;
      final speed = 110 + rng.nextDouble() * 190;
      final eased = Curves.easeOutCubic.transform(progress);
      final gravity = 210 * progress * progress;

      final x = center.dx + cos(angle) * speed * eased;
      final y = center.dy + sin(angle) * speed * eased + gravity;
      final radius = (4.5 + rng.nextDouble() * 4.5) * (0.4 + 0.6 * fade);

      final paint = Paint()
        ..color = _palette[i % _palette.length].withValues(alpha: fade * 0.92);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(progress * 6 + i);
      if (i.isEven) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: radius * 1.8, height: radius),
            const Radius.circular(2),
          ),
          paint,
        );
      } else {
        canvas.drawCircle(Offset.zero, radius * 0.75, paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
