import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/palette.dart';

class CheckerBackground extends StatelessWidget {
  const CheckerBackground({super.key});

  static const _lightBase = Color(0xFFFFF3E8);
  static const _lightCheck = Color(0xFFB8CEE8);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = isDark ? DarkPalette.background : _lightBase;
    final checkColor = isDark ? DarkPalette.surface : _lightCheck;

    return RepaintBoundary(
      child: Opacity(
        opacity: 0.5,
        child: CustomPaint(
          painter: _CheckerPainter(
            baseColor: baseColor,
            checkColor: checkColor,
            cellSize: 92,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _CheckerPainter extends CustomPainter {
  _CheckerPainter({
    required this.baseColor,
    required this.checkColor,
    required this.cellSize,
  });

  final Color baseColor;
  final Color checkColor;
  final double cellSize;
  static const double _waveAmplitude = 20;
  static const double _waveLength = 260;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawColor(baseColor, BlendMode.src);

    final rows = (size.height / cellSize).ceil() + 2;
    final cols = (size.width / cellSize).ceil() + 2;

    for (int row = -1; row < rows; row++) {
      for (int col = -1; col < cols; col++) {
        if ((row + col).isOdd) {
          paint.color = checkColor;
          canvas.drawPath(_tilePath(col * cellSize, row * cellSize), paint);
        }
      }
    }
  }

  Path _tilePath(double left, double top) {
    final right = left + cellSize;
    final bottom = top + cellSize;
    final path = Path();
    const segments = 12;

    Offset warped(double x, double y) => Offset(
      x + _waveAmplitude * math.sin(y / _waveLength),
      y + _waveAmplitude * math.sin(x / _waveLength),
    );

    for (var step = 0; step <= segments; step++) {
      final t = step / segments;
      final point = warped(left + (right - left) * t, top);
      if (step == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    for (var step = 1; step <= segments; step++) {
      final t = step / segments;
      final point = warped(right, top + (bottom - top) * t);
      path.lineTo(point.dx, point.dy);
    }
    for (var step = 1; step <= segments; step++) {
      final t = step / segments;
      final point = warped(right - (right - left) * t, bottom);
      path.lineTo(point.dx, point.dy);
    }
    for (var step = 1; step < segments; step++) {
      final t = step / segments;
      final point = warped(left, bottom - (bottom - top) * t);
      path.lineTo(point.dx, point.dy);
    }
    return path..close();
  }

  @override
  bool shouldRepaint(covariant _CheckerPainter oldDelegate) =>
      oldDelegate.baseColor != baseColor ||
      oldDelegate.checkColor != checkColor ||
      oldDelegate.cellSize != cellSize;
}
