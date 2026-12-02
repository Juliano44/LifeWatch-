import 'package:flutter/material.dart';
import 'package:saude_mobile/components/charts/bar_chart.dart';
import 'package:saude_mobile/components/charts/line_chart.dart';
import 'package:saude_mobile/components/panel.dart';
import 'package:saude_mobile/data/health_data.dart';
import 'package:saude_mobile/styles/app_palette.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key, required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final matches = healthCategories.where((c) => c.id == categoryId);
    if (matches.isEmpty) return const SizedBox.shrink();
    final category = matches.first;
    final details = categoryDetails[categoryId];

    final header = Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: category.color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(category.icon, size: 26, color: Colors.white),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category.label,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                  color: p.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                details == null
                    ? 'Nenhum dado registrado ainda.'
                    : 'Atualizado hoje, 09:41',
                style: TextStyle(fontSize: 13, color: p.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );

    // Categoria sem dados detalhados: mostra só o cabeçalho, sem quebrar a tela.
    if (details == null) return header;

    final tiles = <Widget>[
      // Destaque principal
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _tileLabel(context, details.summaryLabel),
            const SizedBox(height: 8),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: details.summaryValue,
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      color: category.color,
                    ),
                  ),
                  if (details.summaryUnit.isNotEmpty)
                    TextSpan(
                      text: ' ${details.summaryUnit}',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: p.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Indicadores secundários
      for (final h in details.highlights)
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _tileLabel(context, h.label),
              const SizedBox(height: 8),
              Text(
                h.value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: p.textPrimary,
                ),
              ),
            ],
          ),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header,
        const SizedBox(height: 20),
        AdaptiveGrid(minItemWidth: 150, gap: 12, children: tiles),
        const SizedBox(height: 16),
        // Gráfico da semana
        Panel(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                details.chartLabel,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: p.textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              if (details.chart.bars)
                BarChart(data: details.chart.data, color: details.chart.color)
              else
                LineChart(data: details.chart.data, color: details.chart.color),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Histórico
        Panel(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Registros recentes',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: p.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < details.records.length; i++)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: i == details.records.length - 1
                        ? null
                        : Border(bottom: BorderSide(color: p.borderSubtle)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        details.records[i].label,
                        style: TextStyle(fontSize: 13, color: p.textSecondary),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        details.records[i].value,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: p.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tileLabel(BuildContext context, String text) => Text(
    text.toUpperCase(),
    style: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.4,
      color: context.pal.textSecondary,
    ),
  );
}
