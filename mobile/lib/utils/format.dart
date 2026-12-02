import 'package:flutter/material.dart';
import 'package:saude_mobile/styles/app_palette.dart';

/// 62.0 -> "62", 7.5 -> "7.5"
String fmtNum(num n) =>
    n == n.roundToDouble() ? n.toInt().toString() : n.toString();

/// 22.74 -> "22,7" (vírgula como separador decimal)
String fmtDecimal(double value, {int digits = 1}) =>
    value.toStringAsFixed(digits).replaceAll('.', ',');

num asNum(dynamic v, [num fallback = 0]) {
  if (v is num) return v;
  return num.tryParse('$v') ?? fallback;
}

String asStr(dynamic v, [String fallback = '']) =>
    v == null ? fallback : v.toString();

Map<String, dynamic>? asMap(dynamic v) =>
    v is Map ? Map<String, dynamic>.from(v) : null;

List<dynamic> asList(dynamic v) => v is List ? v : const [];

/// Converte "#RRGGBB" (vindo do backend) em Color.
Color hexColor(dynamic hex, {Color fallback = Brand.blue}) {
  if (hex == null) return fallback;
  var h = hex.toString().replaceAll('#', '').trim();
  if (h.length == 3) h = h.split('').map((c) => '$c$c').join();
  if (h.length != 6) return fallback;
  final value = int.tryParse(h, radix: 16);
  if (value == null) return fallback;
  return Color(0xFF000000 | value);
}

/// Quantas colunas cabem em [width], com itens de no mínimo [minItemWidth].
int adaptiveColumns(
  double width, {
  required double minItemWidth,
  double gap = 16,
}) {
  final n = ((width + gap) / (minItemWidth + gap)).floor();
  return n < 1 ? 1 : n;
}

String isoDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// "2000-05-17" -> "17/05/2000"
String brDate(String iso) {
  final parts = iso.split('-');
  if (parts.length != 3) return '';
  return '${parts[2]}/${parts[1]}/${parts[0]}';
}
