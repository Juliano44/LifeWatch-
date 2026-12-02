/// Endereço da API do backend (o mesmo usado pelo front web).
///
/// - Emulador Android: 10.0.2.2 aponta para o seu computador (padrão abaixo).
/// - Simulador iOS:    flutter run --dart-define=API_URL=http://localhost:3001/api
/// - Celular físico:   use o IP do PC na mesma rede Wi-Fi, por exemplo:
///   flutter run --dart-define=API_URL=http://192.168.0.10:3001/api
const String kApiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://10.0.2.2:3001/api',
);

/// Modo de demonstração: o app responde com dados fictícios, sem precisar do
/// backend. Serve só para testar o visual quando o servidor não está
/// disponível. Para ligar: flutter run --dart-define=MOCK_API=true
const bool kMockApi = bool.fromEnvironment('MOCK_API');
