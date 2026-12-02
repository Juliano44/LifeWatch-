// Dados fictícios usados apenas quando o app roda com --dart-define=MOCK_API=true.

const mockToken = 'mock-token';

Map<String, dynamic> mockUser({
  String name = 'Adriana Souza',
  String? email,
}) => {
  'id': 'demo',
  'name': name,
  'email': email ?? 'adriana@demo.com',
  'avatar_initials': name.trim().isEmpty ? 'D' : name.trim()[0].toUpperCase(),
};

Map<String, dynamic> mockAuthResponse({
  String name = 'Adriana Souza',
  String? email,
}) => {'token': mockToken, 'user': mockUser(name: name, email: email)};

Map<String, dynamic> mockSummary() => {
  'lastSync': 'Hoje, 09:41',
  'activity': {
    'movementCal': 412,
    'movementGoal': 600,
    'exerciseMin': 28,
    'exerciseGoal': 30,
    'standHours': 9,
    'standGoal': 12,
    'time': '09:41',
  },
  'cycle': {
    'status': 'Período previsto em 5 dias',
    'updated': 'Hoje',
    'day': 24,
    'phase': 'Fase lútea',
  },
  'audio': {
    'status': 'Dentro do limite',
    'time': '08:15',
    'exposureLabel': 'Exposição semanal',
    'levels': [40, 55, 48, 70, 62, 58, 66, 50, 44, 60],
  },
  'heartRate': {
    'value': 62,
    'unit': 'BPM',
    'time': '07:50',
    'series': [64, 63, 65, 62, 61, 63, 62],
  },
  'sleep': {
    'hours': 7,
    'minutes': 20,
    'time': '06:55',
    'stages': [
      {'label': 'Profundo', 'value': 0.2, 'color': '#8861E8'},
      {'label': 'REM', 'value': 0.25, 'color': '#269DDB'},
      {'label': 'Leve', 'value': 0.45, 'color': '#20D6C0'},
      {'label': 'Acordado', 'value': 0.1, 'color': '#FF7A00'},
    ],
  },
  'emotional': {
    'time': 'Ontem',
    'headline': 'Um Momento Agradável',
    'tags': ['Calmo', 'Grato'],
  },
};

Map<String, dynamic> mockTrends() => {
  'heartRate': [
    for (final v in [64, 63, 65, 62, 61, 63, 62]) {'value': v},
  ],
  'sleep': [
    {'hours': 7, 'minutes': 10},
    {'hours': 6, 'minutes': 40},
    {'hours': 7, 'minutes': 30},
    {'hours': 7, 'minutes': 0},
    {'hours': 8, 'minutes': 5},
    {'hours': 7, 'minutes': 15},
    {'hours': 7, 'minutes': 20},
  ],
  'activity': [
    {'movementCal': 380, 'exerciseMin': 22},
    {'movementCal': 450, 'exerciseMin': 30},
    {'movementCal': 410, 'exerciseMin': 25},
    {'movementCal': 520, 'exerciseMin': 35},
    {'movementCal': 300, 'exerciseMin': 15},
    {'movementCal': 480, 'exerciseMin': 32},
    {'movementCal': 412, 'exerciseMin': 28},
  ],
  'emotional': [
    for (final v in [3, 4, 3, 4, 5, 4, 4]) {'moodScore': v},
  ],
};
