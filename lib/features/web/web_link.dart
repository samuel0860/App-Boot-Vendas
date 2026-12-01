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

/// Abre uma página do painel no "Painel completo".
void openPanel(BuildContext context, String path, {String? title}) {
  context.push(Uri(path: '/web', queryParameters: {'path': path, 'title': ?title}).toString());
}
