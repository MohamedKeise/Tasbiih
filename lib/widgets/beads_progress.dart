import 'dart:math';
import 'package:flutter/material.dart';

class BeadsProgress extends StatelessWidget {
  final int count;
  final int target;
  const BeadsProgress({super.key, required this.count, required this.target});

  @override
  Widget build(BuildContext context) {
    final percent = (target <= 0) ? 0.0 : (count / target).clamp(0.0, 1.0);
    return SizedBox(
      width: 260,
      height: 260,
      child: CustomPaint(
        painter: _BeadsPainter(percent, Theme.of(context).colorScheme.primary),
      ),
    );
  }
}

class _BeadsPainter extends CustomPainter {
  final double percent;
  final Color color;
  _BeadsPainter(this.percent, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 10;
    final beadCount = 36;
    final paint = Paint()..color = color.withOpacity(0.2);
    for (int i = 0; i < beadCount; i++) {
      final angle = (i / beadCount) * 2 * 3.14159 - 3.14159 / 2;
      final dx = center.dx + radius * cos(angle);
      final dy = center.dy + radius * sin(angle);
      canvas.drawCircle(Offset(dx, dy), 6, paint);
    }

    // active beads
    final active = (beadCount * percent).round();
    final paintActive = Paint()..color = color;
    for (int i = 0; i < active; i++) {
      final angle = (i / beadCount) * 2 * 3.14159 - 3.14159 / 2;
      final dx = center.dx + radius * cos(angle);
      final dy = center.dy + radius * sin(angle);
      canvas.drawCircle(Offset(dx, dy), 7, paintActive);
    }
  }

  @override
  bool shouldRepaint(covariant _BeadsPainter old) => old.percent != percent || old.color != color;
}
