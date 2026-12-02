import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saude_mobile/components/form_fields.dart';
import 'package:saude_mobile/context/auth_context.dart';
import 'package:saude_mobile/context/theme_context.dart';
import 'package:saude_mobile/services/api.dart';
import 'package:saude_mobile/styles/app_palette.dart';

const _demoEmail = 'adriana@demo.com';
const _demoPassword = 'demo1234';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _isRegister = false;
  bool _showPassword = false;
  bool _submitting = false;
  String _error = '';

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _switchMode(bool register) {
    setState(() {
      _isRegister = register;
      _error = '';
    });
  }

  String _validate() {
    if (_isRegister && _name.text.trim().isEmpty) return 'Informe seu nome.';
    if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(_email.text.trim())) {
      return 'Informe um e-mail válido.';
    }
    if (_password.text.length < 6)
      return 'A senha deve ter ao menos 6 caracteres.';
    return '';
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final validationError = _validate();
    if (validationError.isNotEmpty) {
      setState(() => _error = validationError);
      return;
    }

    setState(() {
      _submitting = true;
      _error = '';
    });

    final auth = context.read<AuthController>();
    try {
      if (_isRegister) {
        await auth.signUp(
          _name.text.trim(),
          _email.text.trim(),
          _password.text,
        );
      } else {
        await auth.signIn(_email.text.trim(), _password.text);
      }
      // Em caso de sucesso o AuthGate troca automaticamente para o dashboard.
    } on ApiError catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _submitting = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Erro inesperado. Tente novamente.';
        _submitting = false;
      });
    }
  }

  void _fillDemo() {
    setState(() {
      _isRegister = false;
      _email.text = _demoEmail;
      _password.text = _demoPassword;
      _error = '';
    });
  }

  Widget _glow(Alignment center, Color color) => Positioned.fill(
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: center,
          radius: 0.9,
          colors: [color, color.withAlpha(0)],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final p = context.pal;

    return Scaffold(
      // A tela de login é sempre azul-marinho, nos dois temas.
      backgroundColor: Brand.navy,
      body: Stack(
        children: [
          _glow(const Alignment(-0.76, -0.64), const Color(0x57269DDB)),
          _glow(const Alignment(0.76, -0.76), const Color(0x4D8861E8)),
          _glow(const Alignment(0.2, 0.9), const Color(0x3320D6C0)),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                    decoration: BoxDecoration(
                      color: p.bgCard,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x66000000),
                          blurRadius: 60,
                          offset: Offset(0, 24),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x4D269DDB),
                                  blurRadius: 28,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: Image.asset(
                                'assets/images/logo.png',
                                width: 132,
                                semanticLabel: 'Logotipo do painel de saúde',
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _isRegister ? 'Criar conta' : 'Bem-vindo(a)',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.2,
                            color: p.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _isRegister
                              ? 'Cadastre-se para acompanhar sua saúde e bem-estar.'
                              : 'Entre para acessar seu painel de saúde.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: p.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _Tabs(isRegister: _isRegister, onChanged: _switchMode),
                        const SizedBox(height: 20),
                        if (_isRegister) ...[
                          LabeledTextField(
                            label: 'Nome',
                            controller: _name,
                            hint: 'Seu nome',
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.name],
                          ),
                          const SizedBox(height: 16),
                        ],
                        LabeledTextField(
                          label: 'E-mail',
                          controller: _email,
                          hint: 'voce@email.com',
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
                        ),
                        const SizedBox(height: 16),
                        FieldShell(
                          label: 'Senha',
                          child: TextField(
                            controller: _password,
                            obscureText: !_showPassword,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _submit(),
                            style: TextStyle(
                              fontSize: 15,
                              color: p.textPrimary,
                            ),
                            cursorColor: Brand.blue,
                            decoration: appInputDecoration(
                              context,
                              hint: 'Mínimo de 6 caracteres',
                              suffixIcon: IconButton(
                                onPressed: () => setState(
                                  () => _showPassword = !_showPassword,
                                ),
                                icon: Icon(
                                  _showPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  size: 20,
                                  color: p.textTertiary,
                                ),
                                tooltip: _showPassword
                                    ? 'Ocultar senha'
                                    : 'Mostrar senha',
                              ),
                            ),
                          ),
                        ),
                        if (_error.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: p.dangerBg,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.error,
                                  size: 18,
                                  color: p.dangerText,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _error,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      height: 1.4,
                                      color: p.dangerText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        _GradientButton(
                          label: _submitting
                              ? 'Aguarde…'
                              : (_isRegister ? 'Criar conta' : 'Entrar'),
                          onPressed: _submitting ? null : _submit,
                        ),
                        if (!_isRegister) ...[
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: _fillDemo,
                            style: TextButton.styleFrom(
                              foregroundColor: p.textLink,
                            ),
                            child: const Text(
                              'Usar conta de demonstração',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Text(
                          'Dados fictícios, apenas para demonstração do TCC.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: p.textTertiary),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Botão de tema (não muda com o tema, porque o fundo é sempre azul-marinho)
          Positioned(
            top: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Material(
                  color: const Color(0x14F3F6FA),
                  shape: const CircleBorder(
                    side: BorderSide(color: Color(0x33F3F6FA)),
                  ),
                  child: IconButton(
                    onPressed: () =>
                        context.read<ThemeController>().toggle(context),
                    icon: Icon(
                      context.isDark ? Icons.light_mode : Icons.dark_mode,
                      size: 20,
                    ),
                    color: const Color(0xFFF3F6FA),
                    tooltip: context.isDark
                        ? 'Ativar modo claro'
                        : 'Ativar modo escuro',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.isRegister, required this.onChanged});

  final bool isRegister;
  final ValueChanged<bool> onChanged;

  Widget _tab(
    BuildContext context,
    String label,
    bool active,
    VoidCallback onTap,
  ) {
    final p = context.pal;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? p.bgRaised : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            boxShadow: active
                ? const [
                    BoxShadow(
                      color: Color(0x2E06152D),
                      blurRadius: 4,
                      offset: Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: active ? p.textPrimary : p.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: p.bgSubtle,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          _tab(context, 'Entrar', !isRegister, () => onChanged(false)),
          const SizedBox(width: 4),
          _tab(context, 'Criar conta', isRegister, () => onChanged(true)),
        ],
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  const _GradientButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onPressed == null ? 0.65 : 1,
      child: Container(
        decoration: BoxDecoration(
          gradient: Brand.gradientAction,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x4720D6C0),
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: Brand.navy,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
