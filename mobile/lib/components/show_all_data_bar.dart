import 'package:flutter/material.dart';
import 'package:saude_mobile/components/panel.dart';
import 'package:saude_mobile/styles/app_palette.dart';

class ShowAllDataBar extends StatelessWidget {
  const ShowAllDataBar({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Panel(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Brand.pink, Brand.red],
              ),
            ),
            child: const Icon(
              Icons.grid_view_rounded,
              size: 16,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Mostrar Todos os Dados de Saúde',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: p.textPrimary,
              ),
            ),
          ),
          Icon(Icons.chevron_right, size: 20, color: p.textTertiary),
        ],
      ),
    );
  }
}
