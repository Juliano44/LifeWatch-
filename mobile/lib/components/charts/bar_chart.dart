import 'package:flutter/material.dart';
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/utils/format.dart';

const dayLabels = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];

/// Gráfico de barras com rótulos dos dias (telas de categoria).
class BarChart extends StatelessWidget {
  const BarChart({
    super.key,
    required this.data,
    required this.color,
    this.height = 170,
  });

  final List<double> data;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();
    final p = context.pal;

    final maxV = data.reduce((a, b) => a > b ? a : b);
    final minV = data.reduce((a, b) => a < b ? a : b);
    // Base do eixo: um pouco abaixo do menor valor, para dar contraste
    // visual entre as barras sem exagerar a diferença.
    final base = (minV - (maxV - minV) * 0.6) < 0
        ? 0.0
        : (minV - (maxV - minV) * 0.6);
    final range = (maxV - base) == 0 ? 1.0 : (maxV - base);
    const labelsHeight = 44.0; // valor + rótulo do dia + espaços
    final barArea = height - labelsHeight;

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < data.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      data[i] == data[i].roundToDouble()
                          ? fmtNum(data[i])
                          : fmtDecimal(data[i]),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: p.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 44),
                      height:
                          barArea *
                          (((data[i] - base) / range).clamp(0.04, 1.0)),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      i < dayLabels.length ? dayLabels[i] : '${i + 1}',
                      style: TextStyle(fontSize: 11, color: p.textTertiary),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
