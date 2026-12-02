import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _themeKey = 'saude.theme';

class ThemeController extends ChangeNotifier {
  // Enquanto o usuário não escolher, segue o tema do sistema.
  ThemeMode mode = ThemeMode.system;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_themeKey);
    if (saved == 'dark') mode = ThemeMode.dark;
    if (saved == 'light') mode = ThemeMode.light;
    notifyListeners();
  }

  Future<void> setMode(ThemeMode next) async {
    mode = next;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, next == ThemeMode.dark ? 'dark' : 'light');
  }

  Future<void> toggle(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return setMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}
