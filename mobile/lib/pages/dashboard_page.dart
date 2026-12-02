import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saude_mobile/components/app_drawer.dart';
import 'package:saude_mobile/components/health_cards.dart';
import 'package:saude_mobile/components/health_data_sheet.dart';
import 'package:saude_mobile/components/panel.dart';
import 'package:saude_mobile/components/profile_header.dart';
import 'package:saude_mobile/components/show_all_data_bar.dart';
import 'package:saude_mobile/components/trends_section.dart';
import 'package:saude_mobile/context/auth_context.dart';
import 'package:saude_mobile/context/health_context.dart';
import 'package:saude_mobile/context/profile_context.dart';
import 'package:saude_mobile/pages/category_page.dart';
import 'package:saude_mobile/pages/profile_page.dart';
import 'package:saude_mobile/pages/sharing_page.dart';
import 'package:saude_mobile/styles/app_palette.dart';
import 'package:saude_mobile/utils/format.dart';
import 'package:saude_mobile/utils/trends.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthController>();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProfileController(user)..load()),
        ChangeNotifierProvider(
          create: (_) => HealthController(onUnauthorized: auth.signOut)..load(),
        ),
      ],
      child: _DashboardView(user: user),
    );
  }
}

class _DashboardView extends StatefulWidget {
  const _DashboardView({required this.user});

  final AppUser user;

  @override
  State<_DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<_DashboardView> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  String _selected = 'resumo';

  void _select(String id) {
    setState(() => _selected = id);
    _scaffoldKey.currentState?.closeDrawer();
  }

  // Cards "fixados": cada um lê sua parte do resumo vindo do backend.
  List<Widget> _pinnedCards(
    BuildContext context,
    Map<String, dynamic> summary,
  ) {
    Widget card(
      String key,
      IconData icon,
      Color color,
      String title,
      Widget Function(Map<String, dynamic> data) build,
    ) {
      final data = asMap(summary[key]);
      return data != null
          ? build(data)
          : EmptyCard(icon: icon, iconColor: color, title: title);
    }

    return [
      card(
        'activity',
        Icons.local_fire_department,
        Brand.orange,
        'Atividade',
        (d) => ActivityCard(data: d),
      ),
      card(
        'cycle',
        Icons.spa,
        Brand.pink,
        'Acompanhamento de Ciclo',
        (d) => CycleCard(data: d, onOpen: () => showHealthDataSheet(context)),
      ),
      card(
        'audio',
        Icons.hearing,
        Brand.teal,
        'Níveis dos Fones de Ouvido',
        (d) => AudioCard(data: d),
      ),
      card(
        'heartRate',
        Icons.favorite,
        Brand.red,
        'Média de Batimentos em Repouso',
        (d) => HeartRateCard(data: d),
      ),
      card(
        'sleep',
        Icons.bedtime,
        Brand.purple,
        'Sono',
        (d) => SleepCard(data: d),
      ),
      card(
        'emotional',
        Icons.auto_awesome,
        Brand.teal,
        'Estado Emocional',
        (d) => EmotionalStateCard(data: d),
      ),
    ];
  }

  Widget _summary(BuildContext context, HealthController health) {
    final p = context.pal;
    final summary = health.summary;

    if (health.loading && summary == null) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 48),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (health.error.isNotEmpty && summary == null) {
      return Panel(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              health.error,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.5, color: p.dangerText),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: health.load,
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      );
    }

    final cards = _pinnedCards(context, summary ?? const {});
    final trends = buildTrends(health.trends);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fixado',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: p.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        AdaptiveGrid(minItemWidth: 320, children: cards),
        const SizedBox(height: 16),
        ShowAllDataBar(onTap: () => showHealthDataSheet(context)),
        const SizedBox(height: 24),
        TrendsSection(trends: trends),
      ],
    );
  }

  Widget _page(BuildContext context, HealthController health) {
    if (_selected == 'resumo') return _summary(context, health);
    if (_selected == 'compartilhamento') return const SharingPage();
    if (_selected == 'perfil') {
      final profile = context.watch<ProfileController>();
      // Espera os dados salvos carregarem para preencher o formulário.
      if (!profile.loaded) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 48),
          child: Center(child: CircularProgressIndicator()),
        );
      }
      return const ProfilePage();
    }
    return CategoryPage(categoryId: _selected);
  }

  @override
  Widget build(BuildContext context) {
    final health = context.watch<HealthController>();
    final profile = context.watch<ProfileController>();
    final user = widget.user;
    final name = profile.name;
    final initials =
        (user.avatarInitials != null && user.avatarInitials!.isNotEmpty)
        ? user.avatarInitials!
        : (name.isNotEmpty ? name[0].toUpperCase() : '?');
    final lastSync = health.summary?['lastSync']?.toString();

    return Scaffold(
      key: _scaffoldKey,
      drawer: AppDrawer(
        selected: _selected,
        onSelect: _select,
        onLogout: () => context.read<AuthController>().signOut(),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: health.load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              ProfileHeader(
                name: name,
                initials: initials,
                photo: profile.profile.photo,
                lastSync: lastSync,
                onOpenMenu: () => _scaffoldKey.currentState?.openDrawer(),
                onOpenProfile: () => _select('perfil'),
              ),
              const SizedBox(height: 20),
              _page(context, health),
            ],
          ),
        ),
      ),
    );
  }
}
