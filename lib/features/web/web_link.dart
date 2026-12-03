import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Páginas do painel usadas pelo app (o resto vem do `web_menu` do servidor).
class PanelPaths {
  const PanelPaths._();

  static const home = '/admin/';
  static const help = '/admin/ajuda';
  static const bots = '/admin/offers/bots';
  static String bot(int id) => '/admin/offers/bots/$id';
  static const offers = '/admin/offers';
  static const storesSettings = '/admin/offers/settings';
  static const finance = '/admin/finance';
  static const billing = '/admin/billing';
  static const account = '/admin/account';

  /// Tela nativa desligada pela configuração remota → abre esta página do painel.
  static const fallbackFor = {
    'dashboard': home,
    'bots': bots,
    'offers': offers,
    'finance': finance,
    'plan': billing,
    'account': account,
  };
}

/// Páginas do painel que já têm tela nativa: o app abre a tela nativa no lugar do WebView.
/// Cada função nova do site entra aqui quando ganhar tela (veja PARIDADE.md).
final nativeRoutes = <String, String>{
  '/admin/ajuda': '/help',
  '/admin/offers/settings': '/stores',
  '/admin/offers/stats': '/stats',
  '/admin/logs': '/history',
  '/admin/account': '/security',
  '/admin/admins': '/admins',
  '/admin/offers/bots': '/bots',
  '/admin/offers': '/offers',
  '/admin/finance': '/finance',
  // bot de vendas e catálogo
  '/admin/sales-bot': '/sales/bot',
  '/admin/products': '/sales/products',
  '/admin/plans': '/sales/plans',
  '/admin/categories': '/sales/categories',
  '/admin/coupons': '/sales/coupons',
  '/admin/orders': '/sales/orders',
  '/admin/payments': '/sales/payments',
  '/admin/subscriptions': '/sales/subscriptions',
  '/admin/users': '/sales/customers',
  '/admin/funnel': '/sales/funnel',
};

String? nativeRouteFor(String path) {
  final uri = Uri.parse(path);
  final clean = uri.path.replaceAll(RegExp(r'/+$'), '');
  // página de um bot: /admin/offers/bots/{id}
  final bot = RegExp(r'^/admin/offers/bots/(\d+)$').firstMatch(clean);
  if (bot != null) {
    final tab = uri.queryParameters['tab'];
    return '/bots/${bot.group(1)}${tab == null ? '' : '?section=${_botSection[tab] ?? tab}'}';
  }
  return nativeRoutes[clean];
}

/// Nome da aba no site (?tab=) → `section` do app.
const _botSection = {'busca': 'search', 'post': 'template', 'modelo': 'template', 'fluxo': 'overview'};

/// Abre uma página do painel: tela nativa se existir, senão o "Painel completo".
void openPanel(BuildContext context, String path, {String? title, bool preferNative = true}) {
  final native = preferNative ? nativeRouteFor(path) : null;
  if (native != null) {
    if (const {'/bots', '/offers', '/finance'}.contains(native)) {
      context.go(native);
    } else {
      context.push(native);
    }
    return;
  }
  context.push(Uri(path: '/web', queryParameters: {'path': path, 'title': ?title}).toString());
}
