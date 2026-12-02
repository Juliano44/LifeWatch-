import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:saude_mobile/styles/app_palette.dart';

/// Anéis concêntricos de movimento, exercício e tempo em pé.
class ActivityRings extends StatelessWidget {
  const ActivityRings({
    super.key,
    required this.move,
    required this.exercise,
    required this.stand,
    this.size = 64,
  });

  final double move;
  final double exercise;
  final double stand;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Anéis de atividade: movimento, exercício e em pé',
      child: CustomPaint(
        size: Size(size, size),
        painter: _RingsPainter(move, exercise, stand),
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  _RingsPainter(this.move, this.exercise, this.stand);

  final double move;
  final double exercise;
  final double stand;

  void _ring(
    Canvas canvas,
    Offset center,
    double radius,
    double progress,
    Color color,
    double stroke,
  ) {
    final track = Paint()
      ..color = color.withAlpha(38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawCircle(center, radius, track);

    final value = progress.isNaN ? 0.0 : progress.clamp(0.0, 1.0);
    if (value <= 0) return;
    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * value,
      false,
      arc,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 80;
    final center = Offset(size.width / 2, size.height / 2);
    final stroke = 7 * scale;
    _ring(canvas, center, 34 * scale, move, const Color(0xFFFF3B30), stroke);
    _ring(
      canvas,
      center,
      25 * scale,
      exercise,
      const Color(0xFF7AE23B),
      stroke,
    );
    _ring(canvas, center, 16 * scale, stand, Brand.teal, stroke);
  }

  @override
  bool shouldRepaint(covariant _RingsPainter old) =>
      old.move != move || old.exercise != exercise || old.stand != stand;
}
