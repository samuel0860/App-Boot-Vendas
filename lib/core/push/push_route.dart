/// Rotas do app que uma notificação pode abrir. Qualquer outra coisa é ignorada.
const _tabRoutes = {'/home', '/bots', '/offers', '/finance', '/menu'};
const _pageRoutes = {
  '/offers/import', '/plan', '/account', '/help', '/stores', '/stats', '/history', '/security', '/admins',
  '/sales', '/sales/bot', '/sales/products', '/sales/plans', '/sales/categories', '/sales/coupons',
  '/sales/orders', '/sales/payments', '/sales/subscriptions', '/sales/customers', '/sales/funnel',
};
final _botRoute = RegExp(r'^/bots/\d{1,9}$');

/// Devolve o caminho se for uma tela interna conhecida do app; senão `null`.
/// Aceita `?query` simples (ex.: `/bots/1?section=whatsapp`), mas nunca outro endereço, esquema ou `..`.
String? safePushRoute(String? route) {
  if (route == null) return null;
  final raw = route.trim();
  if (raw.isEmpty || raw.length > 200 || !raw.startsWith('/') || raw.startsWith('//')) return null;
  if (raw.contains('\\') || raw.contains('..') || raw.contains(RegExp(r'[\u0000-\u001f]'))) return null;
  final uri = Uri.tryParse(raw);
  if (uri == null || uri.hasScheme || uri.hasAuthority || uri.hasFragment) return null;
  final path = uri.path;
  if (!(_tabRoutes.contains(path) || _pageRoutes.contains(path) || _botRoute.hasMatch(path))) return null;
  return uri.query.isEmpty ? path : '$path?${uri.query}';
}

/// Telas que ficam na barra de baixo: abrem com `go`; as outras são empilhadas sobre o Início.
bool isTabRoute(String route) => _tabRoutes.contains(Uri.parse(route).path);
