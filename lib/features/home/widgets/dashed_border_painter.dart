import 'dart:math' as math;

import 'package:flutter/material.dart';

const double _dash = 3.5;
const double _gap = 2.5;

void _drawDashed(Canvas canvas, Path path, Paint paint) {
  for (final metric in path.computeMetrics()) {
    for (var start = 0.0; start < metric.length; start += _dash + _gap) {
      canvas.drawPath(metric.extractPath(start, math.min(start + _dash, metric.length)), paint);
    }
  }
}

/// Filled rounded box with a dashed outline.
class DashedBorderPainter extends CustomPainter {
  const DashedBorderPainter({required this.color, required this.background, required this.radius});

  final Color color;
  final Color background;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final box = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    canvas.drawRRect(box, Paint()..color = background);
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    _drawDashed(canvas, Path()..addRRect(box.deflate(0.5)), stroke);
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.background != background || oldDelegate.radius != radius;
}

/// Vertical dashed line.
class DashedLinePainter extends CustomPainter {
  const DashedLinePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final path = Path()
      ..moveTo(x, 0)
      ..lineTo(x, size.height);
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    _drawDashed(canvas, path, stroke);
  }

  @override
  bool shouldRepaint(DashedLinePainter oldDelegate) => oldDelegate.color != color;
}
