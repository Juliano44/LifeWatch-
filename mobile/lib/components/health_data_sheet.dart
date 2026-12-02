import 'package:flutter/material.dart';
import 'package:saude_mobile/data/health_data.dart';
import 'package:saude_mobile/styles/app_palette.dart';

/// Painel que sobe da parte de baixo com todos os dados de saúde.
Future<void> showHealthDataSheet(BuildContext context) {
  final p = context.pal;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: p.bgCard,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * 0.85,
    ),
    builder: (sheetContext) {
      final sp = sheetContext.pal;
      return SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          shrinkWrap: true,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Todos os Dados de Saúde',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: sp.textPrimary,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  icon: const Icon(Icons.close, size: 20),
                  color: sp.textSecondary,
                  tooltip: 'Fechar',
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < allHealthData.length; i++)
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 4,
                ),
                decoration: BoxDecoration(
                  border: i == allHealthData.length - 1
                      ? null
                      : Border(bottom: BorderSide(color: sp.borderSubtle)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: allHealthData[i].color.withAlpha(41),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        allHealthData[i].icon,
                        size: 16,
                        color: allHealthData[i].color,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        allHealthData[i].label,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: sp.textPrimary,
                        ),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: allHealthData[i].value,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: sp.textPrimary,
                            ),
                          ),
                          if (allHealthData[i].unit.isNotEmpty)
                            TextSpan(
                              text: ' ${allHealthData[i].unit}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: sp.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    },
  );
}
