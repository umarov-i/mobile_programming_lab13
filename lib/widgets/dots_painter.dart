import 'dart:math' as math;
import 'package:flutter/material.dart';

/// T17: three dots that grow and shrink one after another.
class DotsPainter extends CustomPainter {
  DotsPainter(this.progress, this.color) : super(repaint: progress);

  final Animation<double> progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (var i = 0; i < 3; i++) {
      final s = math.sin((progress.value + i / 3) * 2 * math.pi);
      final radius = 8 + 5 * s; // 3..13
      final x = size.width * (i + 1) / 4;
      canvas.drawCircle(Offset(x, size.height / 2), radius, paint);
    }
  }

  @override
  bool shouldRepaint(DotsPainter oldDelegate) => oldDelegate.color != color;
}
