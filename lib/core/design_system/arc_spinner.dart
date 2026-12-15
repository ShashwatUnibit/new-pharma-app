import 'dart:math' as math;

import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Small three-quarter ring that spins while the app waits.
class ArcSpinner extends StatefulWidget {
  const ArcSpinner({super.key, this.color, this.strokeWidth = 2});

  /// Defaults to `primary`.
  final Color? color;
  final double strokeWidth;

  @override
  State<ArcSpinner> createState() => _ArcSpinnerState();
}

class _ArcSpinnerState extends State<ArcSpinner> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: CustomPaint(
        size: const Size.square(18),
        painter: _ArcPainter(widget.color ?? context.appColors.primary, widget.strokeWidth),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter(this.color, this.strokeWidth);

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawArc((Offset.zero & size).deflate(strokeWidth / 2), math.pi * 0.75, math.pi * 1.5, false, paint);
  }

  @override
  bool shouldRepaint(_ArcPainter oldDelegate) => oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}
