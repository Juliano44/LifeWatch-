import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:saude_mobile/context/auth_context.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Dados extras do perfil. O backend atual só guarda nome, e-mail e senha,
// então estes campos ficam salvos neste aparelho, separados por usuário.
@immutable
class ProfileData {
  const ProfileData({
    this.displayName = '',
    this.photo = '', // imagem em base64
    this.birthDate = '', // AAAA-MM-DD
    this.height = '',
    this.weight = '',
    this.bloodType = '',
    this.goal = '',
    this.emergencyName = '',
    this.emergencyPhone = '',
  });

  final String displayName;
  final String photo;
  final String birthDate;
  final String height;
  final String weight;
  final String bloodType;
  final String goal;
  final String emergencyName;
  final String emergencyPhone;

  static const empty = ProfileData();

  factory ProfileData.fromJson(Map<String, dynamic> j) => ProfileData(
    displayName: (j['displayName'] ?? '').toString(),
    photo: (j['photo'] ?? '').toString(),
    birthDate: (j['birthDate'] ?? '').toString(),
    height: (j['height'] ?? '').toString(),
    weight: (j['weight'] ?? '').toString(),
    bloodType: (j['bloodType'] ?? '').toString(),
    goal: (j['goal'] ?? '').toString(),
    emergencyName: (j['emergencyName'] ?? '').toString(),
    emergencyPhone: (j['emergencyPhone'] ?? '').toString(),
  );

  Map<String, dynamic> toJson() => {
    'displayName': displayName,
    'photo': photo,
    'birthDate': birthDate,
    'height': height,
    'weight': weight,
    'bloodType': bloodType,
    'goal': goal,
    'emergencyName': emergencyName,
    'emergencyPhone': emergencyPhone,
  };

  @override
  bool operator ==(Object other) =>
      other is ProfileData &&
      other.displayName == displayName &&
      other.photo == photo &&
      other.birthDate == birthDate &&
      other.height == height &&
      other.weight == weight &&
      other.bloodType == bloodType &&
      other.goal == goal &&
      other.emergencyName == emergencyName &&
      other.emergencyPhone == emergencyPhone;

  @override
  int get hashCode => Object.hash(
    displayName,
    photo,
    birthDate,
    height,
    weight,
    bloodType,
    goal,
    emergencyName,
    emergencyPhone,
  );
}

class ProfileController extends ChangeNotifier {
  ProfileController(this.user);

  final AppUser user;
  ProfileData profile = ProfileData.empty;
  bool loaded = false;
  bool _disposed = false;

  String get _key =>
      'saude.profile.${user.id.isNotEmpty ? user.id : user.email}';

  /// Nome exibido: o apelido do perfil, se houver, senão o nome da conta.
  String get name {
    final custom = profile.displayName.trim();
    return custom.isNotEmpty ? custom : user.name;
  }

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
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw != null) {
        profile = ProfileData.fromJson(
          Map<String, dynamic>.from(jsonDecode(raw) as Map),
        );
      }
    } catch (_) {
      profile = ProfileData.empty;
    }
    loaded = true;
    notifyListeners();
  }

  /// Lança uma exceção com mensagem amigável se não conseguir salvar.
  Future<void> save(ProfileData next) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ok = await prefs.setString(_key, jsonEncode(next.toJson()));
      if (!ok) throw Exception('falhou');
    } catch (_) {
      throw Exception('Não foi possível salvar. Tente novamente.');
    }
    profile = next;
    notifyListeners();
  }
}

/// Idade em anos a partir de "AAAA-MM-DD" (ou null se a data for inválida).
int? calcAge(String birthDate) {
  final born = DateTime.tryParse(birthDate);
  if (born == null) return null;
  final today = DateTime.now();
  var age = today.year - born.year;
  final hadBirthday =
      today.month > born.month ||
      (today.month == born.month && today.day >= born.day);
  if (!hadBirthday) age -= 1;
  return (age >= 0 && age < 130) ? age : null;
}

/// IMC a partir de altura (cm) e peso (kg); aceita vírgula ou ponto.
double? calcBmi(String heightCm, String weightKg) {
  final h = (double.tryParse(heightCm.replaceAll(',', '.')) ?? 0) / 100;
  final w = double.tryParse(weightKg.replaceAll(',', '.')) ?? 0;
  if (h <= 0 || w <= 0) return null;
  return w / (h * h);
}
