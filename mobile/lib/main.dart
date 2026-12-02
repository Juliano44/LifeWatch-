import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:saude_mobile/context/auth_context.dart';
import 'package:saude_mobile/context/theme_context.dart';
import 'package:saude_mobile/pages/dashboard_page.dart';
import 'package:saude_mobile/pages/login_page.dart';
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/styles/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SaudeApp());
}

class SaudeApp extends StatelessWidget {
  const SaudeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeController()..load()),
        ChangeNotifierProvider(create: (_) => AuthController()..init()),
      ],
      child: Consumer<ThemeController>(
        builder: (context, theme, _) => MaterialApp(
          title: 'Dashboard de Saúde',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: theme.mode,
          locale: const Locale('pt', 'BR'),
          supportedLocales: const [Locale('pt', 'BR')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const AuthGate(),
        ),
      ),
    );
  }
}

/// Sem usuário logado mostra o login; com usuário logado mostra o dashboard.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    if (auth.checking) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Carregando…',
                style: TextStyle(color: context.pal.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    final user = auth.user;
    if (user == null) return const LoginPage();
    return DashboardPage(key: ValueKey(user.id), user: user);
  }
}
