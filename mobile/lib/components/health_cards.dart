import 'package:flutter/material.dart';
import 'package:saude_mobile/components/charts/activity_rings.dart';
import 'package:saude_mobile/components/charts/sleep_bar.dart';
import 'package:saude_mobile/components/charts/sparkline.dart';
import 'package:saude_mobile/components/charts/wave_bars.dart';
import 'package:saude_mobile/components/dashboard_card.dart';
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/utils/format.dart';

double _ratio(num value, num goal) =>
    goal == 0 ? 0.0 : (value / goal).toDouble();

// ---------- Atividade ----------
class ActivityCard extends StatelessWidget {
  const ActivityCard({super.key, required this.data});

  final Map<String, dynamic> data;

  Widget _stat(
    BuildContext context,
    String label,
    Color color,
    String value,
    String unit,
  ) {
    final p = context.pal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '$value ',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: p.textPrimary,
                ),
              ),
              TextSpan(
                text: unit,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: p.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final move = asNum(data['movementCal']);
    final exercise = asNum(data['exerciseMin']);
    final stand = asNum(data['standHours']);

    return DashboardCard(
      icon: Icons.local_fire_department,
      iconColor: Brand.orange,
      title: 'Atividade',
      time: asStr(data['time']),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _stat(
                  context,
                  'Movimento',
                  const Color(0xFFFF3B30),
                  fmtNum(move),
                  'cal',
                ),
                _stat(
                  context,
                  'Exercício',
                  const Color(0xFF4BA81E),
                  fmtNum(exercise),
                  'min',
                ),
                _stat(context, 'Em pé', p.tealText, fmtNum(stand), 'h'),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ActivityRings(
            move: _ratio(move, asNum(data['movementGoal'])),
            exercise: _ratio(exercise, asNum(data['exerciseGoal'])),
            stand: _ratio(stand, asNum(data['standGoal'])),
            size: 64,
          ),
        ],
      ),
    );
  }
}

// ---------- Ciclo ----------
class CycleCard extends StatelessWidget {
  const CycleCard({super.key, required this.data, this.onOpen});

  final Map<String, dynamic> data;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return DashboardCard(
      icon: Icons.spa,
      iconColor: Brand.pink,
      title: 'Acompanhamento de Ciclo',
      time: asStr(data['updated']),
      onTap: onOpen,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  asStr(data['status']),
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: p.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Dia ${asStr(data['day'])} · ${asStr(data['phase'])}',
                  style: TextStyle(fontSize: 12.5, color: p.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.only(left: i == 0 ? 0 : 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < 3 ? Brand.pink : Brand.pink.withAlpha(46),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------- Áudio ----------
class AudioCard extends StatelessWidget {
  const AudioCard({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final levels = asList(data['levels'])
        .map((e) => asNum(e).toDouble())
        .toList();
    return DashboardCard(
      icon: Icons.hearing,
      iconColor: Brand.teal,
      title: 'Níveis dos Fones de Ouvido',
      time: asStr(data['time']),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  asStr(data['exposureLabel']),
                  style: TextStyle(fontSize: 12.5, color: p.textSecondary),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: 16,
                      color: Brand.green,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      asStr(data['status']),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Brand.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          WaveBars(data: levels, color: Brand.teal),
        ],
      ),
    );
  }
}

// ---------- Batimentos ----------
class HeartRateCard extends StatelessWidget {
  const HeartRateCard({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final series = asList(data['series'])
        .map((e) => asNum(e).toDouble())
        .toList();
    return DashboardCard(
      icon: Icons.favorite,
      iconColor: Brand.red,
      title: 'Média de Batimentos em Repouso',
      time: asStr(data['time']),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: asStr(data['value']),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: p.textPrimary,
                  ),
                ),
                TextSpan(
                  text: ' ${asStr(data['unit'])}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: p.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Sparkline(data: series, color: Brand.red, filled: true),
        ],
      ),
    );
  }
}

// ---------- Sono ----------
class SleepCard extends StatelessWidget {
  const SleepCard({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final stages = asList(data['stages']).map((e) {
      final m = asMap(e);
      return SleepStage(
        asStr(m?['label']),
        asNum(m?['value']).toDouble(),
        hexColor(m?['color'], fallback: Brand.purple),
      );
    }).toList();

    final valueStyle = TextStyle(
      fontSize: 21,
      fontWeight: FontWeight.w800,
      color: p.textPrimary,
    );
    final unitStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: p.textSecondary,
    );

    return DashboardCard(
      icon: Icons.bedtime,
      iconColor: Brand.purple,
      title: 'Sono',
      time: asStr(data['time']),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tempo Dormindo',
                  style: TextStyle(fontSize: 12.5, color: p.textSecondary),
                ),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: asStr(data['hours']), style: valueStyle),
                      TextSpan(text: ' h ', style: unitStyle),
                      TextSpan(text: asStr(data['minutes']), style: valueStyle),
                      TextSpan(text: ' min', style: unitStyle),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SleepBar(stages: stages),
        ],
      ),
    );
  }
}

// ---------- Estado emocional ----------
class EmotionalStateCard extends StatelessWidget {
  const EmotionalStateCard({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final tags = asList(data['tags']).map((e) => asStr(e)).join(' • ');
    return DashboardCard(
      icon: Icons.auto_awesome,
      iconColor: Brand.teal,
      title: 'Estado Emocional',
      time: asStr(data['time']),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  asStr(data['headline']),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: p.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tags,
                  style: TextStyle(fontSize: 12.5, color: p.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: Brand.gradientAction,
            ),
            child: const Icon(
              Icons.sentiment_satisfied_alt,
              size: 24,
              color: Brand.navy,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Sem dados ----------
class EmptyCard extends StatelessWidget {
  const EmptyCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
  });

  final IconData icon;
  final Color iconColor;
  final String title;

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      icon: icon,
      iconColor: iconColor,
      title: title,
      child: Text(
        'Sem dados registrados ainda.',
        style: TextStyle(fontSize: 13.5, color: context.pal.textSecondary),
      ),
    );
  }
}
