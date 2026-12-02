// Dados fictícios usados apenas na demonstração do TCC.
// Nenhum valor aqui representa informação médica real.

import 'package:flutter/material.dart';

class HealthCategory {
  const HealthCategory({
    required this.id,
    required this.label,
    required this.icon,
    required this.color,
  });
  final String id;
  final String label;
  final IconData icon;
  final Color color;
}

class HealthDatum {
  const HealthDatum({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });
  final String label;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;
}

class Pair {
  const Pair(this.label, this.value);
  final String label;
  final String value;
}

class ChartSpec {
  const ChartSpec({
    required this.bars,
    required this.data,
    required this.color,
  });
  final bool bars;
  final List<double> data;
  final Color color;
}

class CategoryDetail {
  const CategoryDetail({
    required this.summaryLabel,
    required this.summaryValue,
    required this.summaryUnit,
    required this.highlights,
    required this.chart,
    required this.chartLabel,
    required this.records,
  });
  final String summaryLabel;
  final String summaryValue;
  final String summaryUnit;
  final List<Pair> highlights;
  final ChartSpec chart;
  final String chartLabel;
  final List<Pair> records;
}

const List<HealthCategory> healthCategories = [
  HealthCategory(
    id: 'ciclo',
    label: 'Acompanhamento de Ciclo',
    icon: Icons.spa,
    color: Color(0xFFFF5F9E),
  ),
  HealthCategory(
    id: 'atividade',
    label: 'Atividade',
    icon: Icons.local_fire_department,
    color: Color(0xFFFF7A00),
  ),
  HealthCategory(
    id: 'audicao',
    label: 'Audição',
    icon: Icons.hearing,
    color: Color(0xFF20D6C0),
  ),
  HealthCategory(
    id: 'mental',
    label: 'Bem-estar Mental',
    icon: Icons.psychology,
    color: Color(0xFF269DDB),
  ),
  HealthCategory(
    id: 'coracao',
    label: 'Coração',
    icon: Icons.favorite,
    color: Color(0xFFFF3B5C),
  ),
  HealthCategory(
    id: 'medicamentos',
    label: 'Medicamentos',
    icon: Icons.medication,
    color: Color(0xFFFF9F0A),
  ),
  HealthCategory(
    id: 'medidas',
    label: 'Medidas Corporais',
    icon: Icons.straighten,
    color: Color(0xFF8861E8),
  ),
  HealthCategory(
    id: 'mobilidade',
    label: 'Mobilidade',
    icon: Icons.directions_walk,
    color: Color(0xFF32C673),
  ),
  HealthCategory(
    id: 'nutricao',
    label: 'Nutrição',
    icon: Icons.restaurant,
    color: Color(0xFF6FCB4D),
  ),
  HealthCategory(
    id: 'respiracao',
    label: 'Respiração',
    icon: Icons.air,
    color: Color(0xFF20D6C0),
  ),
  HealthCategory(
    id: 'sintomas',
    label: 'Sintomas',
    icon: Icons.thermostat,
    color: Color(0xFFFF6A5F),
  ),
  HealthCategory(
    id: 'sono',
    label: 'Sono',
    icon: Icons.bedtime,
    color: Color(0xFF8861E8),
  ),
];

const List<HealthDatum> allHealthData = [
  HealthDatum(
    label: 'Passos',
    value: '8.412',
    unit: 'passos',
    icon: Icons.directions_walk,
    color: Color(0xFF32C673),
  ),
  HealthDatum(
    label: 'Distância',
    value: '6,1',
    unit: 'km',
    icon: Icons.directions_walk,
    color: Color(0xFF32C673),
  ),
  HealthDatum(
    label: 'Calorias Ativas',
    value: '375',
    unit: 'cal',
    icon: Icons.local_fire_department,
    color: Color(0xFFFF7A00),
  ),
  HealthDatum(
    label: 'Frequência Cardíaca',
    value: '62',
    unit: 'BPM',
    icon: Icons.favorite,
    color: Color(0xFFFF3B5C),
  ),
  HealthDatum(
    label: 'Sono',
    value: '7h 20min',
    unit: '',
    icon: Icons.bedtime,
    color: Color(0xFF8861E8),
  ),
  HealthDatum(
    label: 'Exposição Sonora',
    value: '48',
    unit: 'dB',
    icon: Icons.hearing,
    color: Color(0xFF20D6C0),
  ),
  HealthDatum(
    label: 'Respiração',
    value: '16',
    unit: 'rpm',
    icon: Icons.air,
    color: Color(0xFF20D6C0),
  ),
  HealthDatum(
    label: 'Hidratação',
    value: '1,8',
    unit: 'L',
    icon: Icons.water_drop,
    color: Color(0xFF269DDB),
  ),
];

const Map<String, CategoryDetail> categoryDetails = {
  'ciclo': CategoryDetail(
    summaryLabel: 'Dia do ciclo',
    summaryValue: '14',
    summaryUnit: 'de 28',
    highlights: [
      Pair('Fase atual', 'Folicular'),
      Pair('Duração média', '28 dias'),
      Pair('Próxima previsão', 'em 14 dias'),
    ],
    chart: ChartSpec(
      bars: true,
      data: [26.0, 28.0, 27.0, 29.0, 28.0, 28.0, 27.0],
      color: Color(0xFFFF5F9E),
    ),
    chartLabel: 'Duração dos últimos 7 ciclos (dias)',
    records: [
      Pair('Hoje', 'Fadiga e Dor de Cabeça'),
      Pair('Ontem', 'Fadiga leve'),
      Pair('2 dias atrás', 'Sem sintomas'),
      Pair('3 dias atrás', 'Cólica leve'),
    ],
  ),
  'atividade': CategoryDetail(
    summaryLabel: 'Movimento hoje',
    summaryValue: '375',
    summaryUnit: 'cal',
    highlights: [
      Pair('Exercício', '19 min'),
      Pair('Em pé', '4 h'),
      Pair('Passos', '8.412'),
    ],
    chart: ChartSpec(
      bars: true,
      data: [300.0, 340.0, 310.0, 360.0, 375.0, 355.0, 390.0],
      color: Color(0xFFFF7A00),
    ),
    chartLabel: 'Calorias ativas nos últimos 7 dias',
    records: [
      Pair('Hoje', '375 cal · 19 min'),
      Pair('Ontem', '355 cal · 21 min'),
      Pair('2 dias atrás', '390 cal · 24 min'),
      Pair('3 dias atrás', '360 cal · 18 min'),
    ],
  ),
  'audicao': CategoryDetail(
    summaryLabel: 'Exposição média',
    summaryValue: '48',
    summaryUnit: 'dB',
    highlights: [
      Pair('Status', 'OK'),
      Pair('Pico da semana', '61 dB'),
      Pair('Limite seguro', '80 dB'),
    ],
    chart: ChartSpec(
      bars: true,
      data: [38.0, 52.0, 45.0, 61.0, 40.0, 55.0, 48.0],
      color: Color(0xFF20D6C0),
    ),
    chartLabel: 'Níveis dos fones nos últimos 7 dias (dB)',
    records: [
      Pair('Hoje', '48 dB · OK'),
      Pair('Ontem', '55 dB · OK'),
      Pair('2 dias atrás', '40 dB · OK'),
      Pair('3 dias atrás', '61 dB · Atenção'),
    ],
  ),
  'mental': CategoryDetail(
    summaryLabel: 'Estado de hoje',
    summaryValue: 'Agradável',
    summaryUnit: '',
    highlights: [
      Pair('Minutos de reflexão', '12 min'),
      Pair('Registros na semana', '6'),
      Pair('Tendência', 'Estável'),
    ],
    chart: ChartSpec(
      bars: false,
      data: [3.0, 4.0, 3.0, 4.0, 5.0, 4.0, 4.0],
      color: Color(0xFF269DDB),
    ),
    chartLabel: 'Humor registrado nos últimos 7 dias (1 a 5)',
    records: [
      Pair('Hoje', 'Um Momento Agradável · Animação'),
      Pair('Ontem', 'Neutro · Trabalho'),
      Pair('2 dias atrás', 'Agradável · Família'),
      Pair('3 dias atrás', 'Muito Agradável · Amizades'),
    ],
  ),
  'coracao': CategoryDetail(
    summaryLabel: 'Batimentos em repouso',
    summaryValue: '62',
    summaryUnit: 'BPM',
    highlights: [
      Pair('Mínimo do dia', '58 BPM'),
      Pair('Máximo do dia', '98 BPM'),
      Pair('Variabilidade', '42 ms'),
    ],
    chart: ChartSpec(
      bars: false,
      data: [58.0, 60.0, 59.0, 63.0, 61.0, 64.0, 62.0],
      color: Color(0xFFFF3B5C),
    ),
    chartLabel: 'Frequência em repouso nos últimos 7 dias (BPM)',
    records: [
      Pair('Hoje', '62 BPM'),
      Pair('Ontem', '64 BPM'),
      Pair('2 dias atrás', '61 BPM'),
      Pair('3 dias atrás', '63 BPM'),
    ],
  ),
  'medicamentos': CategoryDetail(
    summaryLabel: 'Doses hoje',
    summaryValue: '2',
    summaryUnit: 'de 3',
    highlights: [
      Pair('Próxima dose', '20:00'),
      Pair('Adesão na semana', '92%'),
      Pair('Medicamentos ativos', '3'),
    ],
    chart: ChartSpec(
      bars: true,
      data: [3.0, 3.0, 2.0, 3.0, 3.0, 2.0, 2.0],
      color: Color(0xFFFF9F0A),
    ),
    chartLabel: 'Doses tomadas nos últimos 7 dias',
    records: [
      Pair('Hoje, 08:00', 'Vitamina D · tomado'),
      Pair('Hoje, 13:00', 'Suplemento de ferro · tomado'),
      Pair('Hoje, 20:00', 'Vitamina B12 · pendente'),
      Pair('Ontem', '3 de 3 doses'),
    ],
  ),
  'medidas': CategoryDetail(
    summaryLabel: 'Peso atual',
    summaryValue: '64,2',
    summaryUnit: 'kg',
    highlights: [
      Pair('Altura', '1,68 m'),
      Pair('IMC', '22,7'),
      Pair('Variação no mês', '-0,6 kg'),
    ],
    chart: ChartSpec(
      bars: false,
      data: [64.8, 64.7, 64.5, 64.6, 64.4, 64.3, 64.2],
      color: Color(0xFF8861E8),
    ),
    chartLabel: 'Peso nos últimos 7 registros (kg)',
    records: [
      Pair('Hoje', '64,2 kg'),
      Pair('Ontem', '64,3 kg'),
      Pair('2 dias atrás', '64,4 kg'),
      Pair('3 dias atrás', '64,6 kg'),
    ],
  ),
  'mobilidade': CategoryDetail(
    summaryLabel: 'Velocidade de caminhada',
    summaryValue: '1,32',
    summaryUnit: 'm/s',
    highlights: [
      Pair('Comprimento do passo', '68 cm'),
      Pair('Assimetria', '2,1%'),
      Pair('Distância hoje', '6,1 km'),
    ],
    chart: ChartSpec(
      bars: false,
      data: [1.28, 1.3, 1.29, 1.33, 1.31, 1.34, 1.32],
      color: Color(0xFF32C673),
    ),
    chartLabel: 'Velocidade de caminhada nos últimos 7 dias (m/s)',
    records: [
      Pair('Hoje', '1,32 m/s · 6,1 km'),
      Pair('Ontem', '1,34 m/s · 5,8 km'),
      Pair('2 dias atrás', '1,31 m/s · 6,4 km'),
      Pair('3 dias atrás', '1,33 m/s · 5,2 km'),
    ],
  ),
  'nutricao': CategoryDetail(
    summaryLabel: 'Água hoje',
    summaryValue: '1,8',
    summaryUnit: 'L',
    highlights: [
      Pair('Meta diária', '2,5 L'),
      Pair('Calorias', '1.840 kcal'),
      Pair('Refeições', '4'),
    ],
    chart: ChartSpec(
      bars: true,
      data: [2.1, 2.4, 1.9, 2.2, 2.0, 2.3, 1.8],
      color: Color(0xFF6FCB4D),
    ),
    chartLabel: 'Consumo de água nos últimos 7 dias (L)',
    records: [
      Pair('Hoje', '1,8 L · 1.840 kcal'),
      Pair('Ontem', '2,3 L · 1.920 kcal'),
      Pair('2 dias atrás', '2,0 L · 1.780 kcal'),
      Pair('3 dias atrás', '2,2 L · 2.010 kcal'),
    ],
  ),
  'respiracao': CategoryDetail(
    summaryLabel: 'Frequência respiratória',
    summaryValue: '16',
    summaryUnit: 'rpm',
    highlights: [
      Pair('Oxigenação (SpO₂)', '98%'),
      Pair('Durante o sono', '14 rpm'),
      Pair('Sessões de respiração', '3'),
    ],
    chart: ChartSpec(
      bars: false,
      data: [15.0, 16.0, 15.0, 17.0, 16.0, 16.0, 16.0],
      color: Color(0xFF20D6C0),
    ),
    chartLabel: 'Frequência respiratória nos últimos 7 dias (rpm)',
    records: [
      Pair('Hoje', '16 rpm · SpO₂ 98%'),
      Pair('Ontem', '16 rpm · SpO₂ 97%'),
      Pair('2 dias atrás', '16 rpm · SpO₂ 98%'),
      Pair('3 dias atrás', '17 rpm · SpO₂ 97%'),
    ],
  ),
  'sintomas': CategoryDetail(
    summaryLabel: 'Sintomas hoje',
    summaryValue: '2',
    summaryUnit: 'registros',
    highlights: [
      Pair('Mais frequente', 'Fadiga'),
      Pair('Registros na semana', '5'),
      Pair('Intensidade média', 'Leve'),
    ],
    chart: ChartSpec(
      bars: true,
      data: [1.0, 0.0, 2.0, 1.0, 0.0, 1.0, 2.0],
      color: Color(0xFFFF6A5F),
    ),
    chartLabel: 'Sintomas registrados nos últimos 7 dias',
    records: [
      Pair('Hoje', 'Fadiga · leve'),
      Pair('Hoje', 'Dor de cabeça · leve'),
      Pair('Ontem', 'Fadiga · leve'),
      Pair('3 dias atrás', 'Cólica · moderada'),
    ],
  ),
  'sono': CategoryDetail(
    summaryLabel: 'Tempo dormindo',
    summaryValue: '7h 20',
    summaryUnit: 'min',
    highlights: [
      Pair('Sono profundo', '1 h 30 min'),
      Pair('REM', '1 h 36 min'),
      Pair('Média da semana', '7 h 02 min'),
    ],
    chart: ChartSpec(
      bars: true,
      data: [6.2, 6.8, 7.1, 6.9, 7.4, 7.0, 7.3],
      color: Color(0xFF8861E8),
    ),
    chartLabel: 'Horas dormidas nos últimos 7 dias',
    records: [
      Pair('Hoje', '7 h 20 min'),
      Pair('Ontem', '7 h 00 min'),
      Pair('2 dias atrás', '7 h 24 min'),
      Pair('3 dias atrás', '6 h 54 min'),
    ],
  ),
};
