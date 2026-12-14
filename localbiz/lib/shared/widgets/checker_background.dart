import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../core/theme/palette.dart';

class CheckerBackground extends StatelessWidget {
  const CheckerBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lightCellColor = isDark ? DarkPalette.background : LightPalette.background;
    final darkCellColor = isDark ? DarkPalette.surface : LightPalette.secondary;

    return RepaintBoundary(
      child: Opacity(
        opacity: 0.5,
        child: CustomPaint(
          painter: _CheckerPainter(
            lightCellColor: lightCellColor,
            darkCellColor: darkCellColor,
            cellSize: 50,
          ),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _CheckerPainter extends CustomPainter {
  _CheckerPainter({
    required this.lightCellColor,
    required this.darkCellColor,
    required this.cellSize,
  });

  final Color lightCellColor;
  final Color darkCellColor;
  final double cellSize;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final rows = (size.height / cellSize).ceil() + 2;
    final cols = (size.width / cellSize).ceil() + 2;

    for (int row = -1; row < rows; row++) {
      for (int col = -1; col < cols; col++) {
        final isLight = (row + col).isEven;
        paint.color = isLight ? lightCellColor : darkCellColor;

        final x = col * cellSize;
        final y = row * cellSize;

        final offsetX = (row % 2 == 0 ? 1 : -1) * 10 * math.sin(row / 10);
        final offsetY = (col % 2 == 0 ? 1 : -1) * 10 * math.sin(col / 10);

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
