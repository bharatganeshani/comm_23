import 'package:flutter/material.dart';
import '../../core/theme/palette.dart';

class CheckerBackground extends StatelessWidget {
  const CheckerBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return RepaintBoundary(
      child: Opacity(
        opacity: 0.5,
        child: CustomPaint(
          painter: _CheckerPainter(isDark: isDark),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _CheckerPainter extends CustomPainter {
  final bool isDark;
  static const double cellSize = 50.0;
  static const double waveAmplitude = 10.0;

  _CheckerPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paintLight = Paint()
      ..color = isDark ? DarkPalette.background : LightPalette.background
      ..style = PaintingStyle.fill;

    final paintDark = Paint()
      ..color = isDark ? DarkPalette.surface : LightPalette.secondary
      ..style = PaintingStyle.fill;

    final rows = (size.height / cellSize).ceil() + 1;
    final cols = (size.width / cellSize).ceil() + 1;

    for (int row = 0; row <= rows; row++) {
      for (int col = 0; col <= cols; col++) {
        final isEven = (row + col) % 2 == 0;
        final paint = isEven ? paintLight : paintDark;

        final double x = col * cellSize;
        final double y = row * cellSize;

        final double offsetX = waveAmplitude * (row % 2 == 0 ? 1 : -1) *
            (col % 2 == 0 ? 1 : -1);
        final double offsetY = waveAmplitude * (col % 2 == 0 ? 1 : -1) *
            (row % 2 == 0 ? 1 : -1);

        final path = Path()
          ..moveTo(x + offsetX, y + offsetY)
          ..lineTo(x + cellSize + offsetX, y + offsetY)
          ..lineTo(x + cellSize + offsetX, y + cellSize + offsetY)
          ..lineTo(x + offsetX, y + cellSize + offsetY)
          ..close();

        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}