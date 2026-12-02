import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:saude_mobile/components/form_fields.dart';
import 'package:saude_mobile/components/panel.dart';
import 'package:saude_mobile/components/user_avatar.dart';
import 'package:saude_mobile/context/profile_context.dart';
import 'package:saude_mobile/context/theme_context.dart';
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/utils/format.dart';

const _bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
const _goals = [
  'Dormir melhor',
  'Ficar mais ativo(a)',
  'Reduzir o estresse',
  'Cuidar do coração',
  'Acompanhar minha saúde em geral',
];

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late ProfileData _saved;
  late final TextEditingController _email;
  late final TextEditingController _name;
  late final TextEditingController _height;
  late final TextEditingController _weight;
  late final TextEditingController _emName;
  late final TextEditingController _emPhone;

  String _photo = '';
  String _birth = '';
  String _blood = '';
  String _goal = '';

  Map<String, String> _errors = {};
  String _feedbackText = '';
  bool _feedbackOk = true;

  @override
  void initState() {
    super.initState();
    final ctrl = context.read<ProfileController>();
    _saved = ctrl.profile;
    _email = TextEditingController(text: ctrl.user.email);
    _name = TextEditingController(text: _saved.displayName);
    _height = TextEditingController(text: _saved.height);
    _weight = TextEditingController(text: _saved.weight);
    _emName = TextEditingController(text: _saved.emergencyName);
    _emPhone = TextEditingController(text: _saved.emergencyPhone);
    _photo = _saved.photo;
    _birth = _saved.birthDate;
    _blood = _saved.bloodType;
    _goal = _saved.goal;
    for (final c in [_name, _height, _weight, _emName, _emPhone]) {
      c.addListener(_onChanged);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    for (final c in [_name, _height, _weight, _emName, _emPhone]) {
      c.dispose();
    }
    super.dispose();
  }

  void _onChanged() {
    if (_feedbackText.isNotEmpty) _feedbackText = '';
    setState(() {});
  }

  ProfileData get _draft => ProfileData(
    displayName: _name.text.trim(),
    photo: _photo,
    birthDate: _birth,
    height: _height.text.trim(),
    weight: _weight.text.trim(),
    bloodType: _blood,
    goal: _goal,
    emergencyName: _emName.text.trim(),
    emergencyPhone: _emPhone.text.trim(),
  );

  bool get _dirty => _draft != _saved;

  Map<String, String> _validate(ProfileData d) {
    final errors = <String, String>{};
    if (d.displayName.length > 80)
      errors['name'] = 'Use no máximo 80 caracteres.';

    if (d.birthDate.isNotEmpty) {
      final born = DateTime.tryParse(d.birthDate);
      if (born == null) {
        errors['birth'] = 'Data inválida.';
      } else if (born.isAfter(DateTime.now())) {
        errors['birth'] = 'A data não pode estar no futuro.';
      } else if (born.year < 1900) {
        errors['birth'] = 'Informe uma data a partir de 1900.';
      }
    }

    if (d.height.isNotEmpty) {
      final h = double.tryParse(d.height.replaceAll(',', '.'));
      if (h == null || h < 50 || h > 260)
        errors['height'] = 'Informe a altura entre 50 e 260 cm.';
    }
    if (d.weight.isNotEmpty) {
      final w = double.tryParse(d.weight.replaceAll(',', '.'));
      if (w == null || w < 10 || w > 500)
        errors['weight'] = 'Informe o peso entre 10 e 500 kg.';
    }
    if (d.emergencyPhone.isNotEmpty &&
        d.emergencyPhone.replaceAll(RegExp(r'\D'), '').length < 8) {
      errors['phone'] = 'Informe o telefone com DDD.';
    }
    return errors;
  }

  Future<void> _pickPhoto() async {
    try {
      // maxWidth/maxHeight reduzem a foto antes de salvar (fica leve no aparelho).
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 256,
        maxHeight: 256,
        imageQuality: 85,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _photo = base64Encode(bytes);
        _feedbackText = '';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _feedbackOk = false;
        _feedbackText = 'Não foi possível carregar essa imagem. Tente outra.';
      });
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    var initial =
        DateTime.tryParse(_birth) ??
        DateTime(now.year - 25, now.month, now.day);
    if (initial.isAfter(now)) initial = now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: now,
      helpText: 'Data de nascimento',
    );
    if (picked == null || !mounted) return;
    setState(() {
      _birth = isoDate(picked);
      _feedbackText = '';
    });
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final draft = _draft;

    final found = _validate(draft);
    if (found.isNotEmpty) {
      setState(() {
        _errors = found;
        _feedbackOk = false;
        _feedbackText = 'Corrija os campos destacados para salvar.';
      });
      return;
    }

    final controller = context.read<ProfileController>();
    try {
      await controller.save(draft);
      if (!mounted) return;
      setState(() {
        _errors = {};
        _saved = draft;
        _feedbackOk = true;
        _feedbackText = 'Alterações salvas neste dispositivo.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _feedbackOk = false;
        _feedbackText = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  void _discard() {
    FocusScope.of(context).unfocus();
    setState(() {
      _name.text = _saved.displayName;
      _height.text = _saved.height;
      _weight.text = _saved.weight;
      _emName.text = _saved.emergencyName;
      _emPhone.text = _saved.emergencyPhone;
      _photo = _saved.photo;
      _birth = _saved.birthDate;
      _blood = _saved.bloodType;
      _goal = _saved.goal;
      _errors = {};
      _feedbackText = '';
    });
  }

  Widget _section(BuildContext context, String title, Widget child) {
    final p = context.pal;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Panel(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: p.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _chip(BuildContext context, String text) {
    final p = context.pal;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: p.selectedBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: p.selectedText,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final profileCtrl = context.read<ProfileController>();
    final user = profileCtrl.user;
    final shownName = _name.text.trim().isNotEmpty
        ? _name.text.trim()
        : user.name;
    final initials =
        (user.avatarInitials != null && user.avatarInitials!.isNotEmpty)
        ? user.avatarInitials!
        : (shownName.isNotEmpty ? shownName[0].toUpperCase() : '?');
    final age = calcAge(_birth);
    final bmi = calcBmi(_height.text, _weight.text);
    final dirty = _dirty;
    final themeCtrl = context.watch<ThemeController>();
    final isDark = context.isDark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ---------- Identificação ----------
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Panel(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                UserAvatar(
                  initials: initials,
                  photoBase64: _photo,
                  size: 104,
                  ring: true,
                ),
                const SizedBox(height: 16),
                Text(
                  shownName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    color: p.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: p.textSecondary),
                ),
                if (age != null || bmi != null) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      if (age != null) _chip(context, '$age anos'),
                      if (bmi != null) _chip(context, 'IMC ${fmtDecimal(bmi)}'),
                    ],
                  ),
                ],
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: _pickPhoto,
                      icon: const Icon(Icons.photo_camera, size: 18),
                      label: Text(
                        _photo.isEmpty ? 'Adicionar foto' : 'Trocar foto',
                      ),
                    ),
                    if (_photo.isNotEmpty)
                      TextButton.icon(
                        onPressed: () => setState(() {
                          _photo = '';
                          _feedbackText = '';
                        }),
                        icon: const Icon(Icons.delete_outline, size: 18),
                        label: const Text('Remover foto'),
                        style: TextButton.styleFrom(
                          foregroundColor: p.dangerText,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // ---------- Dados pessoais ----------
        _section(
          context,
          'Dados pessoais',
          Column(
            children: [
              LabeledTextField(
                label: 'Nome de exibição',
                controller: _name,
                hint: user.name,
                errorText: _errors['name'],
                textInputAction: TextInputAction.next,
                maxLength: 80,
              ),
              const SizedBox(height: 16),
              LabeledTextField(
                label: 'E-mail',
                controller: _email,
                readOnly: true,
                helper:
                    'O e-mail pertence à conta e não pode ser alterado aqui.',
              ),
              const SizedBox(height: 16),
              LabeledDateField(
                label: 'Data de nascimento',
                text: _birth.isEmpty ? '' : brDate(_birth),
                errorText: _errors['birth'],
                onTap: _pickDate,
                onClear: () => setState(() {
                  _birth = '';
                  _feedbackText = '';
                }),
              ),
              const SizedBox(height: 16),
              LabeledDropdown(
                label: 'Tipo sanguíneo',
                value: _blood,
                options: _bloodTypes,
                emptyLabel: 'Não informado',
                onChanged: (v) => setState(() {
                  _blood = v;
                  _feedbackText = '';
                }),
              ),
            ],
          ),
        ),

        // ---------- Medidas e objetivo ----------
        _section(
          context,
          'Medidas e objetivo',
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: LabeledTextField(
                      label: 'Altura (cm)',
                      controller: _height,
                      hint: 'Ex.: 168',
                      errorText: _errors['height'],
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LabeledTextField(
                      label: 'Peso (kg)',
                      controller: _weight,
                      hint: 'Ex.: 62,5',
                      errorText: _errors['weight'],
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      ],
                      textInputAction: TextInputAction.done,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LabeledDropdown(
                label: 'Meu objetivo',
                value: _goal,
                options: _goals,
                emptyLabel: 'Escolher um objetivo',
                onChanged: (v) => setState(() {
                  _goal = v;
                  _feedbackText = '';
                }),
              ),
            ],
          ),
        ),

        // ---------- Contato de emergência ----------
        _section(
          context,
          'Contato de emergência',
          Column(
            children: [
              LabeledTextField(
                label: 'Nome',
                controller: _emName,
                hint: 'Quem devemos avisar',
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              LabeledTextField(
                label: 'Telefone',
                controller: _emPhone,
                hint: '(11) 91234-5678',
                errorText: _errors['phone'],
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
              ),
            ],
          ),
        ),

        // ---------- Aparência ----------
        _section(
          context,
          'Aparência',
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: p.bgSubtle,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    _themeOption(
                      context,
                      'Claro',
                      Icons.light_mode,
                      !isDark,
                      () => themeCtrl.setMode(ThemeMode.light),
                    ),
                    const SizedBox(width: 4),
                    _themeOption(
                      context,
                      'Escuro',
                      Icons.dark_mode,
                      isDark,
                      () => themeCtrl.setMode(ThemeMode.dark),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'O tema é aplicado na hora e lembrado neste dispositivo.',
                style: TextStyle(fontSize: 12.5, color: p.textTertiary),
              ),
            ],
          ),
        ),

        // ---------- Ações ----------
        if (_feedbackText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Icon(
                  _feedbackOk ? Icons.check_circle : Icons.error,
                  size: 18,
                  color: _feedbackOk ? p.tealText : p.dangerText,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _feedbackText,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: _feedbackOk ? p.tealText : p.dangerText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: dirty ? _discard : null,
                style: OutlinedButton.styleFrom(
                  foregroundColor: p.textPrimary,
                  side: BorderSide(color: p.borderInput),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Descartar',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: Opacity(
                opacity: dirty ? 1 : 0.45,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: Brand.gradientAction,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: dirty ? _save : null,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          'Salvar alterações',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Brand.navy,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _themeOption(
    BuildContext context,
    String label,
    IconData icon,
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: active ? p.textPrimary : p.textSecondary,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: active ? p.textPrimary : p.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
