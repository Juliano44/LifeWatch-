import 'package:flutter/material.dart';
import 'package:saude_mobile/components/panel.dart';
import 'package:saude_mobile/styles/app_palette.dart';

/// Card base dos itens fixados no resumo (ícone + título + hora + conteúdo).
class DashboardCard extends StatelessWidget {
  const DashboardCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.child,
    this.time,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String? time;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Panel(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: iconColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: p.textPrimary,
                  ),
                ),
              ),
              if (time != null)
                Text(
                  time!,
                  style: TextStyle(fontSize: 12, color: p.textTertiary),
                ),
              if (onTap != null)
                Icon(Icons.chevron_right, size: 18, color: p.textTertiary),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
