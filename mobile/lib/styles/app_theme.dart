import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saude_mobile/styles/app_palette.dart';

ThemeData buildTheme(Brightness brightness) {
  final p = brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
  final base = ThemeData(brightness: brightness, useMaterial3: true);

  final textTheme = GoogleFonts.interTextTheme(base.textTheme)
      .apply(bodyColor: p.textPrimary, displayColor: p.textPrimary);

  return base.copyWith(
    scaffoldBackgroundColor: p.bgApp,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: Brand.blue,
      onPrimary: Brand.navy,
      secondary: Brand.teal,
      onSecondary: Brand.navy,
      error: Brand.red,
      onError: Colors.white,
      surface: p.bgCard,
      onSurface: p.textPrimary,
    ),
    textTheme: textTheme,
    drawerTheme: DrawerThemeData(backgroundColor: p.bgSidebar),
    dividerColor: p.borderSubtle,
    splashFactory: InkRipple.splashFactory,
  );
}
