import 'package:flutter/foundation.dart';
import 'package:saude_mobile/services/api.dart';

// Busca resumo + tendências do backend para o usuário logado.
// [onUnauthorized] é chamado se o token expirou (resposta 401).
class HealthController extends ChangeNotifier {
  HealthController({required this.onUnauthorized});

  final VoidCallback onUnauthorized;

  Map<String, dynamic>? summary;
  Map<String, dynamic>? trends;
  bool loading = true;
  String error = '';
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  Future<void> load() async {
    loading = true;
    error = '';
    notifyListeners();
    try {
      final results = await Future.wait([
        Api.fetchSummary(),
        Api.fetchTrends(7),
      ]);
      summary = results[0];
      trends = results[1];
    } on ApiError catch (e) {
      if (e.status == 401) {
        onUnauthorized();
        return;
      }
      error = e.message;
    } catch (_) {
      error = 'Erro inesperado ao carregar seus dados.';
    }
    loading = false;
    notifyListeners();
  }
}
