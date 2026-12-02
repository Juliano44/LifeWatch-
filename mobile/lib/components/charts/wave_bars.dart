import 'package:flutter/material.dart';

/// Barras de exposição sonora do card "Níveis dos Fones de Ouvido".
class WaveBars extends StatelessWidget {
  const WaveBars({
    super.key,
    required this.data,
    required this.color,
    this.width = 90,
    this.height = 34,
  });

  final List<double> data;
  final Color color;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return SizedBox(width: width, height: height);
    return Semantics(
      label: 'Gráfico de níveis de exposição sonora',
      child: CustomPaint(
        size: Size(width, height),
        painter: _WavePainter(data, color),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  _WavePainter(this.data, this.color);

  final List<double> data;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final maxV = data.reduce((a, b) => a > b ? a : b);
    final safeMax = maxV == 0 ? 1.0 : maxV;
    final barWidth = size.width / data.length;
    final gap = barWidth * 0.35;

    for (var i = 0; i < data.length; i++) {
      final barHeight = (data[i] / safeMax) * (size.height - 4) + 4;
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          i * barWidth + gap / 2,
          size.height - barHeight,
          barWidth - gap,
          barHeight,
        ),
        Radius.circular((barWidth - gap) / 2),
      );
      final opacity = 0.55 + (i / data.length) * 0.45;
      canvas.drawRRect(
        rect,
        Paint()..color = color.withAlpha((opacity * 255).round()),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) =>
      old.data != data || old.color != color;
}
