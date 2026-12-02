import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saude_mobile/styles/app_palette.dart';

InputDecoration appInputDecoration(
  BuildContext context, {
  String? hint,
  Widget? prefixIcon,
  Widget? suffixIcon,
  String? errorText,
  bool readOnly = false,
}) {
  final p = context.pal;
  OutlineInputBorder border(Color color, [double width = 1.5]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );

  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: p.textTertiary),
    filled: true,
    fillColor: readOnly ? p.bgSubtle : p.bgInput,
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    errorText: errorText,
    errorMaxLines: 3,
    errorStyle: TextStyle(
      color: p.dangerText,
      fontSize: 12.5,
      fontWeight: FontWeight.w600,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: border(p.borderInput),
    enabledBorder: border(p.borderInput),
    focusedBorder: border(Brand.blue, 2),
    errorBorder: border(p.dangerText),
    focusedErrorBorder: border(p.dangerText, 2),
  );
}

/// Rótulo pequeno acima do campo.
class FieldShell extends StatelessWidget {
  const FieldShell({
    super.key,
    required this.label,
    required this.child,
    this.hint,
  });

  final String label;
  final String? hint;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: p.textSecondary,
          ),
        ),
        const SizedBox(height: 6),
        child,
        if (hint != null) ...[
          const SizedBox(height: 6),
          Text(hint!, style: TextStyle(fontSize: 12.5, color: p.textTertiary)),
        ],
      ],
    );
  }
}

class LabeledTextField extends StatelessWidget {
  const LabeledTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.helper,
    this.errorText,
    this.keyboardType,
    this.readOnly = false,
    this.textInputAction,
    this.inputFormatters,
    this.autofillHints,
    this.maxLength,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? helper;
  final String? errorText;
  final TextInputType? keyboardType;
  final bool readOnly;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return FieldShell(
      label: label,
      hint: errorText == null ? helper : null,
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        inputFormatters: inputFormatters,
        autofillHints: autofillHints,
        maxLength: maxLength,
        style: TextStyle(
          fontSize: 15,
          color: readOnly ? p.textSecondary : p.textPrimary,
        ),
        cursorColor: Brand.blue,
        decoration: appInputDecoration(
          context,
          hint: hint,
          errorText: errorText,
          readOnly: readOnly,
        ).copyWith(counterText: ''),
      ),
    );
  }
}

class LabeledDropdown extends StatelessWidget {
  const LabeledDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.emptyLabel,
    required this.onChanged,
  });

  final String label;
  final String value; // '' = nenhum escolhido
  final List<String> options;
  final String emptyLabel;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final current = options.contains(value) ? value : '';
    return FieldShell(
      label: label,
      child: InputDecorator(
        decoration: appInputDecoration(context).copyWith(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: current,
            isExpanded: true,
            dropdownColor: p.bgCard,
            icon: Icon(Icons.expand_more, color: p.textTertiary),
            style: TextStyle(fontSize: 15, color: p.textPrimary),
            items: [
              DropdownMenuItem(
                value: '',
                child: Text(
                  emptyLabel,
                  style: TextStyle(color: p.textTertiary),
                ),
              ),
              for (final o in options)
                DropdownMenuItem(value: o, child: Text(o)),
            ],
            onChanged: (v) => onChanged(v ?? ''),
          ),
        ),
      ),
    );
  }
}

class LabeledDateField extends StatelessWidget {
  const LabeledDateField({
    super.key,
    required this.label,
    required this.text,
    required this.onTap,
    this.errorText,
    this.onClear,
  });

  final String label;
  final String text; // já formatado (dd/mm/aaaa) ou vazio
  final VoidCallback onTap;
  final VoidCallback? onClear;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return FieldShell(
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: InputDecorator(
          decoration: appInputDecoration(
            context,
            errorText: errorText,
            suffixIcon: text.isNotEmpty && onClear != null
                ? IconButton(
                    onPressed: onClear,
                    icon: Icon(Icons.close, size: 18, color: p.textTertiary),
                    tooltip: 'Limpar data',
                  )
                : Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                    color: p.textTertiary,
                  ),
          ),
          child: Text(
            text.isEmpty ? 'dd/mm/aaaa' : text,
            style: TextStyle(
              fontSize: 15,
              color: text.isEmpty ? p.textTertiary : p.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
