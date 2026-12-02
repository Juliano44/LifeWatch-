import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saude_mobile/context/theme_context.dart';
import 'package:saude_mobile/data/health_data.dart';
import 'package:saude_mobile/styles/app_palette.dart';

/// Menu lateral (equivalente à Sidebar do web).
class AppDrawer extends StatefulWidget {
  const AppDrawer({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.onLogout,
  });

  final String selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onLogout;

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  final _search = TextEditingController();
  bool _categoriesOpen = true;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Widget _item({
    required String id,
    required IconData icon,
    required Color color,
    required String label,
  }) {
    final p = context.pal;
    final selected = widget.selected == id;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Material(
        color: selected ? p.selectedBg : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => widget.onSelect(id),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                SizedBox(width: 22, child: Icon(icon, size: 19, color: color)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: selected ? p.selectedText : p.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final isDark = context.isDark;
    final query = _search.text.trim().toLowerCase();
    final filtered = healthCategories
        .where((c) => c.label.toLowerCase().contains(query))
        .toList();

    return Drawer(
      backgroundColor: p.bgSidebar,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                controller: _search,
                onChanged: (_) => setState(() {}),
                style: TextStyle(fontSize: 14, color: p.textPrimary),
                cursorColor: Brand.blue,
                decoration: InputDecoration(
                  hintText: 'Buscar',
                  hintStyle: TextStyle(color: p.textTertiary),
                  prefixIcon: Icon(
                    Icons.search,
                    size: 18,
                    color: p.textTertiary,
                  ),
                  filled: true,
                  fillColor: p.bgInput,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: BorderSide(color: p.borderSubtle),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: const BorderSide(color: Brand.blue, width: 1.5),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _item(
                    id: 'resumo',
                    icon: Icons.favorite,
                    color: Brand.red,
                    label: 'Resumo',
                  ),
                  _item(
                    id: 'compartilhamento',
                    icon: Icons.group,
                    color: Brand.blue,
                    label: 'Compartilhamento',
                  ),
                  _item(
                    id: 'perfil',
                    icon: Icons.account_circle,
                    color: Brand.purple,
                    label: 'Perfil',
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () =>
                        setState(() => _categoriesOpen = !_categoriesOpen),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'CATEGORIAS DE SAÚDE',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                                color: p.textSecondary,
                              ),
                            ),
                          ),
                          Icon(
                            _categoriesOpen
                                ? Icons.expand_more
                                : Icons.chevron_right,
                            size: 18,
                            color: p.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_categoriesOpen) ...[
                    for (final c in filtered)
                      _item(
                        id: c.id,
                        icon: c.icon,
                        color: c.color,
                        label: c.label,
                      ),
                    if (filtered.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          'Nenhuma categoria encontrada',
                          style: TextStyle(fontSize: 13, color: p.textTertiary),
                        ),
                      ),
                  ],
                ],
              ),
            ),
            Divider(height: 1, color: p.borderSubtle),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Column(
                children: [
                  Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () =>
                          context.read<ThemeController>().toggle(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 11,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isDark ? Icons.light_mode : Icons.dark_mode,
                              size: 19,
                              color: p.textPrimary,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              isDark ? 'Modo claro' : 'Modo escuro',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: p.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: widget.onLogout,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 11,
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.logout, size: 19, color: p.dangerText),
                            const SizedBox(width: 12),
                            Text(
                              'Sair',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: p.dangerText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
