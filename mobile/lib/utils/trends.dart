import 'package:flutter/material.dart';
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/utils/format.dart';

// Monta os cards da seção "Tendências" a partir do histórico que vem do
// backend (/health/trends). Tudo é calculado aqui, no app.

class TrendCard {
  const TrendCard({
    required this.id,
    required this.label,
    required this.value,
    required this.change,
    required this.positive,
    required this.color,
    required this.icon,
    required this.series,
  });

  final String id;
  final String label;
  final String value;
  final String change;
  final bool positive;
  final Color color;
  final IconData icon;
  final List<double> series;
}

double _average(List<double> list) =>
    list.isEmpty ? 0 : list.reduce((a, b) => a + b) / list.length;

// Variação percentual do último valor contra a média dos anteriores.
double _percentChange(List<double> series) {
  if (series.length < 2) return 0;
  final previous = _average(series.sublist(0, series.length - 1));
  if (previous == 0) return 0;
  return ((series.last - previous) / previous) * 100;
}

String _formatPercent(double value) {
  final rounded = value.round();
  if (rounded == 0) return '=';
  return '${rounded > 0 ? '+' : ''}$rounded%';
}

String _formatMinutesDiff(double minutes) {
  final rounded = minutes.round();
  if (rounded == 0) return '=';
  return '${rounded > 0 ? '+' : ''}${rounded}min';
}

const _moodLabels = {
  1: 'Muito baixo',
  2: 'Baixo',
  3: 'Neutro',
  4: 'Positivo',
  5: 'Muito positivo',
};

List<double> _series(dynamic list, String key) =>
    asList(list).map((d) => asNum(asMap(d)?[key]).toDouble()).toList();

List<TrendCard> buildTrends(Map<String, dynamic>? trends) {
  if (trends == null) return [];
  final cards = <TrendCard>[];

  final heart = _series(trends['heartRate'], 'value');
  if (heart.isNotEmpty) {
    final change = _percentChange(heart);
    cards.add(
      TrendCard(
        id: 'heart',
        label: 'Frequência Cardíaca',
        value: '${fmtNum(heart.last)} BPM',
        change: _formatPercent(change),
        positive: change <= 0, // batimento em repouso menor é melhor
        color: Brand.red,
        icon: Icons.favorite,
        series: heart,
      ),
    );
  }

  final sleepMinutes = asList(trends['sleep']).map((d) {
    final m = asMap(d);
    return asNum(m?['hours']).toDouble() * 60 + asNum(m?['minutes']).toDouble();
  }).toList();
  if (sleepMinutes.isNotEmpty) {
    final last = sleepMinutes.last;
    final diff = sleepMinutes.length > 1
        ? last - _average(sleepMinutes.sublist(0, sleepMinutes.length - 1))
        : 0.0;
    final hours = (last / 60).floor();
    final mins = (last % 60).round().toString().padLeft(2, '0');
    cards.add(
      TrendCard(
        id: 'sleep',
        label: 'Sono',
        value: '${hours}h ${mins}min',
        change: _formatMinutesDiff(diff),
        positive: diff >= 0,
        color: Brand.purple,
        icon: Icons.bedtime,
        series: sleepMinutes.map((m) => m / 60).toList(),
      ),
    );
  }

  final movement = _series(trends['activity'], 'movementCal');
  if (movement.isNotEmpty) {
    final change = _percentChange(movement);
    cards.add(
      TrendCard(
        id: 'activity',
        label: 'Atividade',
        value: '${fmtNum(movement.last)} cal',
        change: _formatPercent(change),
        positive: change >= 0,
        color: Brand.orange,
        icon: Icons.local_fire_department,
        series: movement,
      ),
    );

    final exercise = _series(trends['activity'], 'exerciseMin');
    final exerciseChange = _percentChange(exercise);
    cards.add(
      TrendCard(
        id: 'exercise',
        label: 'Exercícios',
        value: '${fmtNum(exercise.last)} min/dia',
        change: _formatPercent(exerciseChange),
        positive: exerciseChange >= 0,
        color: Brand.green,
        icon: Icons.directions_walk,
        series: exercise,
      ),
    );
  }

  final mood = _series(trends['emotional'], 'moodScore');
  if (mood.isNotEmpty) {
    final change = _percentChange(mood);
    cards.add(
      TrendCard(
        id: 'mood',
        label: 'Bem-estar',
        value: _moodLabels[mood.last.round()] ?? 'Estável',
        change: _formatPercent(change),
        positive: change >= 0,
        color: Brand.teal,
        icon: Icons.auto_awesome,
        series: mood,
      ),
    );
  }

  return cards;
}
