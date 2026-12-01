import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/env.dart';
import '../../core/providers.dart';
import '../../widgets/brand.dart';
import '../account/account_screen.dart';
import '../web/web_link.dart';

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
    final config = ref.watch(appConfigProvider).value;
    final version = ref.watch(packageInfoProvider).value;
    final webMenu = (config?.webMenu ?? const []).where((m) => nativeRouteFor(m.path) == null).toList();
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
                    () => openPanel(context, PanelPaths.help, title: 'Guia rápido')),
                _item(context, Icons.person_outline_rounded, 'Minha conta', () => context.push('/account')),
                _item(context, Icons.storefront_outlined, 'Lojas e APIs', () => context.push('/stores')),
                _item(context, Icons.bar_chart_rounded, 'Estatísticas', () => context.push('/stats')),
                _item(context, Icons.history_rounded, 'Histórico', () => context.push('/history')),
                _item(context, Icons.shield_outlined, 'Segurança e dados', () => context.push('/security')),
                _item(context, Icons.point_of_sale_outlined, 'Vendas', () => context.push('/sales'),
                    subtitle: 'Bot de vendas, catálogo, pedidos e clientes'),
                _item(context, Icons.dashboard_customize_outlined, 'Painel completo',
                    () => openPanel(context, PanelPaths.home, title: 'Painel completo', preferNative: false),
                    subtitle: 'Tudo o que existe no site'),
              ]),
            ),
            if (webMenu.isNotEmpty) ...[
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text('No painel', style: Theme.of(context).textTheme.labelLarge),
              ),
              Card(
                child: Column(children: [
                  for (final item in webMenu)
                    _item(context, webMenuIcon(item.icon), item.title, () => openPanel(context, item.path, title: item.title)),
                ]),
              ),
            ],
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
