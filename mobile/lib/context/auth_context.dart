import 'package:flutter/foundation.dart';
import 'package:saude_mobile/services/api.dart';

class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.avatarInitials,
  });

  final String id;
  final String name;
  final String email;
  final String? avatarInitials;

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
    id: (json['id'] ?? '').toString(),
    name: (json['name'] ?? '').toString(),
    email: (json['email'] ?? '').toString(),
    avatarInitials: json['avatar_initials']?.toString(),
  );
}

class AuthController extends ChangeNotifier {
  AppUser? user;
  // "checking" = ainda validando um token salvo de uma visita anterior
  bool checking = true;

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

  // Ao abrir o app, se existe um token salvo, confirma com o backend
  // que ele ainda é válido e carrega os dados do usuário.
  Future<void> init() async {
    final token = await Api.getStoredToken();
    if (token == null || token.isEmpty) {
      checking = false;
      notifyListeners();
      return;
    }
    try {
      final data = await Api.fetchMe(token);
      final me = data['user'];
      if (me is Map) user = AppUser.fromJson(Map<String, dynamic>.from(me));
    } on ApiError catch (e) {
      // Só descarta o token se o servidor disse que ele é inválido.
      if (e.status == 401 || e.status == 403) await Api.clearToken();
    } catch (_) {
      // sem conexão: o usuário volta para o login e tenta de novo
    }
    checking = false;
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    final data = await Api.login(email, password);
    await Api.storeToken(data['token'].toString());
    user = AppUser.fromJson(Map<String, dynamic>.from(data['user'] as Map));
    notifyListeners();
  }

  Future<void> signUp(String name, String email, String password) async {
    final data = await Api.register(name, email, password);
    await Api.storeToken(data['token'].toString());
    user = AppUser.fromJson(Map<String, dynamic>.from(data['user'] as Map));
    notifyListeners();
  }

  Future<void> signOut() async {
    await Api.clearToken();
    user = null;
    notifyListeners();
  }
}
