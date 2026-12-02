import 'package:flutter/material.dart';

/// Cores da marca (iguais ao front web).
class Brand {
  static const navy = Color(0xFF06152D);
  static const blue = Color(0xFF269DDB);
  static const teal = Color(0xFF20D6C0);
  static const purple = Color(0xFF8861E8);
  static const white = Color(0xFFFFFFFF);
  static const grayLight = Color(0xFFF3F6FA);

  // Cores semânticas (categorias e alertas)
  static const pink = Color(0xFFFF5F9E);
  static const red = Color(0xFFFF3B5C);
  static const orange = Color(0xFFFF7A00);
  static const green = Color(0xFF32C673);

  static const gradientAction = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [teal, blue],
  );

  static const gradientAvatar = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blue, purple],
  );
}

/// Cores que mudam entre o tema claro e o escuro.
class AppPalette {
  const AppPalette({
    required this.bgApp,
    required this.bgCard,
    required this.bgSidebar,
    required this.bgInput,
    required this.bgSubtle,
    required this.bgRaised,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textLink,
    required this.tealText,
    required this.dangerText,
    required this.borderSubtle,
    required this.borderInput,
    required this.hoverBg,
    required this.hoverAccent,
    required this.dangerBg,
    required this.selectedBg,
    required this.selectedText,
    required this.overlay,
    required this.headerGradient,
    required this.shadowCard,
  });

  final Color bgApp;
  final Color bgCard;
  final Color bgSidebar;
  final Color bgInput;
  final Color bgSubtle;
  final Color bgRaised;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textLink;
  final Color tealText;
  final Color dangerText;
  final Color borderSubtle;
  final Color borderInput;
  final Color hoverBg;
  final Color hoverAccent;
  final Color dangerBg;
  final Color selectedBg;
  final Color selectedText;
  final Color overlay;
  final List<Color> headerGradient;
  final List<BoxShadow> shadowCard;

  static const light = AppPalette(
    bgApp: Color(0xFFF3F6FA),
    bgCard: Color(0xFFFFFFFF),
    bgSidebar: Color(0xFFFFFFFF),
    bgInput: Color(0xFFFFFFFF),
    bgSubtle: Color(0xFFE9EEF5),
    bgRaised: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF06152D),
    textSecondary: Color(0xAD06152D),
    textTertiary: Color(0x8506152D),
    textLink: Color(0xFF1A78AD),
    tealText: Color(0xFF0E8F80),
    dangerText: Color(0xFFC4223F),
    borderSubtle: Color(0x1406152D),
    borderInput: Color(0x2E06152D),
    hoverBg: Color(0x0D06152D),
    hoverAccent: Color(0x1F269DDB),
    dangerBg: Color(0x1AFF3B5C),
    selectedBg: Color(0xFFE1F1FA),
    selectedText: Color(0xFF17709F),
    overlay: Color(0x8006152D),
    headerGradient: [
      Color(0xFFDDF0FA),
      Color(0xFFDDF8F4),
      Color(0xFFECE6FC),
      Color(0xFFF3F6FA),
    ],
    shadowCard: [
      BoxShadow(color: Color(0x0D06152D), blurRadius: 2, offset: Offset(0, 1)),
      BoxShadow(color: Color(0x1206152D), blurRadius: 24, offset: Offset(0, 8)),
    ],
  );

  static const dark = AppPalette(
    bgApp: Color(0xFF06152D),
    bgCard: Color(0xFF0C2146),
    bgSidebar: Color(0xFF081A38),
    bgInput: Color(0xFF0A1C3C),
    bgSubtle: Color(0xFF0A1C3C),
    bgRaised: Color(0xFF16346A),
    textPrimary: Color(0xFFF3F6FA),
    textSecondary: Color(0xB8F3F6FA),
    textTertiary: Color(0x85F3F6FA),
    textLink: Color(0xFF5CBDF0),
    tealText: Color(0xFF20D6C0),
    dangerText: Color(0xFFFF8095),
    borderSubtle: Color(0x17F3F6FA),
    borderInput: Color(0x33F3F6FA),
    hoverBg: Color(0x12F3F6FA),
    hoverAccent: Color(0x33269DDB),
    dangerBg: Color(0x29FF3B5C),
    selectedBg: Color(0x38269DDB),
    selectedText: Color(0xFF8AD3F5),
    overlay: Color(0xA6020814),
    headerGradient: [Color(0x4D269DDB), Color(0x2920D6C0), Color(0x4D8861E8)],
    shadowCard: [
      BoxShadow(color: Color(0x4D000000), blurRadius: 2, offset: Offset(0, 1)),
      BoxShadow(color: Color(0x4D000000), blurRadius: 24, offset: Offset(0, 8)),
    ],
  );
}

extension PaletteContext on BuildContext {
  AppPalette get pal => Theme.of(this).brightness == Brightness.dark
      ? AppPalette.dark
      : AppPalette.light;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
