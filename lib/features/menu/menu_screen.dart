import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/env.dart';
import '../../core/providers.dart';
import '../../widgets/brand.dart';
import '../account/account_screen.dart';
import '../../core/theme_mode.dart';

/// Ícones dos itens que o servidor manda no `web_menu`.
IconData webMenuIcon(String name) => switch (name) {
      'store' || 'stores' => Icons.storefront_outlined,
      'bot' || 'bots' => Icons.smart_toy_outlined,
      'sales' || 'pix' => Icons.point_of_sale_outlined,
      'chart' || 'stats' => Icons.bar_chart_rounded,
      'help' => Icons.help_outline_rounded,
      'settings' => Icons.settings_outlined,
      'history' || 'logs' => Icons.history_rounded,
      'coupon' || 'coupons' => Icons.confirmation_number_outlined,
      'users' || 'clients' => Icons.people_outline_rounded,
      'money' || 'finance' => Icons.payments_outlined,
      'whatsapp' || 'chat' => Icons.chat_outlined,
      'telegram' || 'send' => Icons.send_rounded,
      'orders' => Icons.receipt_long_outlined,
      'products' => Icons.inventory_2_outlined,
      'plans' => Icons.workspace_premium_outlined,
      _ => Icons.open_in_browser_rounded,
    };

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).me;
    final version = ref.watch(packageInfoProvider).value;
    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(appConfigProvider.notifier).reload();
          await ref.read(sessionProvider.notifier).refreshMe();
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
          children: [
            if (me != null)
              Card(
                child: ListTile(
                  leading: const AppLogo(size: 40),
                  title: Text(me.account?.name ?? me.user.username, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text([me.user.email ?? me.user.username, if (me.plan != null) 'Plano ${me.plan!.name}'].join(' · ')),
                ),
              ),
            const SizedBox(height: 12),
            Card(
              child: Column(children: [
                _item(context, Icons.workspace_premium_outlined, 'Meu plano', () => context.push('/plan')),
                _item(context, Icons.menu_book_outlined, 'Guia rápido',
                    () => context.push('/help')),
                _item(context, Icons.person_outline_rounded, 'Minha conta', () => context.push('/account')),
                _item(context, Icons.storefront_outlined, 'Lojas e APIs', () => context.push('/stores')),
                _item(context, Icons.bar_chart_rounded, 'Estatísticas', () => context.push('/stats')),
                _item(context, Icons.history_rounded, 'Histórico', () => context.push('/history')),
                _item(context, Icons.shield_outlined, 'Segurança e dados', () => context.push('/security')),
                _item(context, Icons.point_of_sale_outlined, 'Vendas', () => context.push('/sales'),
                    subtitle: 'Bot de vendas, catálogo, pedidos e clientes'),
              ]),
            ),
            const SizedBox(height: 20),
            const _AppearanceCard(),
            const SizedBox(height: 20),
            Card(
              child: Column(children: [
                _item(context, Icons.fact_check_outlined, 'Dados coletados', () => context.push('/data')),
                _item(context, Icons.logout_rounded, 'Sair', () => confirmLogout(context, ref), chevron: false),
              ]),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                [
                  'Achadinho Pro',
                  if (version != null) 'versão ${version.version} (${version.buildNumber})',
                  if (Env.isDev) 'TESTE',
                ].join(' · '),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String title, VoidCallback onTap, {String? subtitle, bool chevron = true}) =>
      ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle),
        trailing: chevron ? const Icon(Icons.chevron_right_rounded) : null,
        onTap: onTap,
      );
}

/// Aparência: claro, escuro ou o do aparelho (igual ao site, que tem o botão da lua).
class _AppearanceCard extends ConsumerWidget {
  const _AppearanceCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Aparência', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<ThemeMode>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode_outlined, size: 18), label: Text('Claro')),
                ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode_outlined, size: 18), label: Text('Escuro')),
                ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.brightness_auto_outlined, size: 18), label: Text('Auto')),
              ],
              selected: {mode},
              onSelectionChanged: (v) => ref.read(themeModeProvider.notifier).set(v.first),
            ),
          ),
        ]),
      ),
    );
  }
}
