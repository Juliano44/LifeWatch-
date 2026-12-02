import 'package:flutter/material.dart';

/// Linha de tendência pequena (equivalente ao Sparkline do web).
class Sparkline extends StatelessWidget {
  const Sparkline({
    super.key,
    required this.data,
    required this.color,
    this.width = 90,
    this.height = 34,
    this.filled = false,
  });

  final List<double> data;
  final Color color;
  final double width;
  final double height;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return SizedBox(width: width, height: height);
    return Semantics(
      label: 'Gráfico de tendência em linha',
      child: CustomPaint(
        size: Size(width, height),
        painter: _SparklinePainter(data, color, filled),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter(this.data, this.color, this.filled);

  final List<double> data;
  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final minV = data.reduce((a, b) => a < b ? a : b);
    final maxV = data.reduce((a, b) => a > b ? a : b);
    final range = (maxV - minV) == 0 ? 1.0 : (maxV - minV);
    final stepX = size.width / (data.length > 1 ? data.length - 1 : 1);

    final points = <Offset>[];
    for (var i = 0; i < data.length; i++) {
      final x = i * stepX;
      final y =
          size.height - ((data[i] - minV) / range) * (size.height - 6) - 3;
      points.add(Offset(x, y));
    }

    final line = Path()..moveTo(points.first.dx, points.first.dy);
    for (final p in points.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }

    if (filled) {
      final area = Path.from(line)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      final fill = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withAlpha(64), color.withAlpha(0)],
        ).createShader(Offset.zero & size);
      canvas.drawPath(area, fill);
    }

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(line, stroke);
    canvas.drawCircle(points.last, 2.75, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter old) =>
      old.data != data || old.color != color || old.filled != filled;
}
