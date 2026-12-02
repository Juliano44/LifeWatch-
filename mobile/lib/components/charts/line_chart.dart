import 'package:flutter/material.dart';
import 'package:saude_mobile/components/charts/bar_chart.dart' show dayLabels;
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/utils/format.dart';

/// Gráfico de linha com pontos e rótulos dos dias (telas de categoria).
class LineChart extends StatelessWidget {
  const LineChart({
    super.key,
    required this.data,
    required this.color,
    this.height = 160,
  });

  final List<double> data;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();
    final p = context.pal;

    return Column(
      children: [
        SizedBox(
          height: height,
          width: double.infinity,
          child: CustomPaint(painter: _LinePainter(data, color, p.bgCard)),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < data.length; i++)
              Expanded(
                child: Column(
                  children: [
                    Text(
                      data[i] == data[i].roundToDouble()
                          ? fmtNum(data[i])
                          : fmtDecimal(data[i], digits: 2),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: p.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      i < dayLabels.length ? dayLabels[i] : '${i + 1}',
                      style: TextStyle(fontSize: 11, color: p.textTertiary),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _LinePainter extends CustomPainter {
  _LinePainter(this.data, this.color, this.dotFill);

  final List<double> data;
  final Color color;
  final Color dotFill;

  @override
  void paint(Canvas canvas, Size size) {
    const padY = 24.0;
    final maxV = data.reduce((a, b) => a > b ? a : b);
    final minV = data.reduce((a, b) => a < b ? a : b);
    final range = (maxV - minV) == 0 ? 1.0 : (maxV - minV);
    final colW = size.width / data.length;

    // Cada ponto fica no centro da sua coluna (alinhado com os rótulos).
    final points = <Offset>[];
    for (var i = 0; i < data.length; i++) {
      final x = (i + 0.5) * colW;
      final y =
          padY + (1 - (data[i] - minV) / range) * (size.height - padY * 2);
      points.add(Offset(x, y));
    }

    final line = Path()..moveTo(points.first.dx, points.first.dy);
    for (final pt in points.skip(1)) {
      line.lineTo(pt.dx, pt.dy);
    }

    final area = Path.from(line)
      ..lineTo(points.last.dx, size.height)
      ..lineTo(points.first.dx, size.height)
      ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withAlpha(56), color.withAlpha(0)],
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    for (final pt in points) {
      canvas.drawCircle(pt, 4, Paint()..color = dotFill);
      canvas.drawCircle(
        pt,
        4,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LinePainter old) =>
      old.data != data || old.color != color || old.dotFill != dotFill;
}
