import 'package:flutter/material.dart';
import 'package:saude_mobile/components/charts/sparkline.dart';
import 'package:saude_mobile/components/panel.dart';
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/utils/trends.dart';

class TrendsSection extends StatelessWidget {
  const TrendsSection({super.key, required this.trends});

  final List<TrendCard> trends;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tendências',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: p.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        if (trends.isEmpty)
          Text(
            'Ainda não há histórico suficiente para mostrar tendências.',
            style: TextStyle(fontSize: 14, color: p.textSecondary),
          )
        else
          AdaptiveGrid(
            minItemWidth: 220,
            children: [for (final t in trends) _TrendTile(trend: t)],
          ),
      ],
    );
  }
}

class _TrendTile extends StatelessWidget {
  const _TrendTile({required this.trend});

  final TrendCard trend;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Panel(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(trend.icon, size: 18, color: trend.color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  trend.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: p.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trend.value,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: p.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${trend.change} nos últimos 7 dias',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: trend.positive ? Brand.green : Brand.red,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Sparkline(
                data: trend.series,
                color: trend.color,
                width: 80,
                height: 30,
                filled: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
