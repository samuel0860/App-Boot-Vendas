// Teste de fumaça contra um servidor de verdade (não roda no `flutter test`).
//   SMOKE_URL=http://10.10.0.111:8765 SMOKE_EMAIL=... SMOKE_PASSWORD=... flutter test tool/smoke_test.dart
// Só lê dados; não publica nem descarta nada.
import 'dart:io';

import 'package:achadinhopro/core/api/api_client.dart';
import 'package:achadinhopro/core/api/api_exception.dart';
import 'package:achadinhopro/core/api/token_storage.dart';
import 'package:achadinhopro/data/api_repository.dart';
import 'package:achadinhopro/data/models/offers.dart';
import 'package:achadinhopro/data/repos/bots_repo.dart';
import 'package:achadinhopro/data/repos/sales_repo.dart';
import 'package:achadinhopro/data/repos/stores_repo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final env0 = Platform.environment;
  test('fumaça', () async {
    final failures = await _run();
    expect(failures, 0);
  }, skip: env0['SMOKE_PASSWORD'] == null ? 'defina SMOKE_EMAIL e SMOKE_PASSWORD' : false, timeout: const Timeout(Duration(minutes: 3)));
}

Future<int> _run() async {
  final env = Platform.environment;
  final base = env['SMOKE_URL'] ?? 'http://10.10.0.111:8765';
  final storage = MemoryTokenStorage();
  final api = ApiRepository(ApiClient(baseUrl: '$base/api/v1', storage: storage));
  var fails = 0;
  Future<void> check(String name, Future<Object?> Function() f) async {
    try {
      final r = await f();
      stdout.writeln('ok    $name ${r ?? ''}');
    } on ApiException catch (e) {
      fails++;
      stdout.writeln('FALHA $name ${e.status} ${e.code}: ${e.message}');
    } catch (e) {
      fails++;
      stdout.writeln('FALHA $name $e');
    }
  }

  await check('app/config', () async => 'web_menu=${(await api.appConfig()).webMenu.length}');
  final login = await api.login(email: env['SMOKE_EMAIL']!, password: env['SMOKE_PASSWORD']!, device: 'teste de fumaça');
  await storage.write(login.token);
  stdout.writeln('ok    login (missing=${login.signup.missing})');
  await check('me', () async => (await api.me()).plan?.name);
  await check('plans', () async => (await api.plans()).plans.length);
  await check('dashboard', () async => (await api.dashboard()).earned30d);
  for (final p in ['hoje', '7', '30', 'mes', '90']) {
    await check('finance $p', () async => (await api.finance(p)).total);
  }
  await check('bots', () async => (await api.bots()).items.length);
  for (final s in OfferStatus.values) {
    await check('offers ${s.api}', () async => (await api.offers(status: s)).total);
  }
  await check('devices', () async => (await api.devices()).length);
  await check('account/export', () async => (await api.accountExport()).keys.length);
  await check('stores', () async => (await api.stores()).items.map((e) => '${e.key}:${e.status}').join(','));
  await check('stats', () async => 'dias=${(await api.stats()).days}');
  await check('history', () async => (await api.history()).total);
  await check('account', () async => '2fa=${(await api.accountSettings()).twoFactor.enabled}');
  await check('admins', () async => (await api.admins()).items.length);
  await check('bots/options', () async => (await api.botOptions()).runtimeType);
  final firstBot = (await api.bots()).items.firstOrNull?.id;
  if (firstBot != null) {
    await check('bots/{id}', () async => (await api.bot(firstBot, whatsapp: true)).runtimeType);
    await check('bots/{id}/whatsapp', () async => (await api.whatsapp(firstBot)).runtimeType);
  }
  await check('sales-bot', () async => (await api.salesBot()).runtimeType);
  await check('products', () async => (await api.products()).items.length);
  await check('sales-plans', () async => (await api.salesPlans()).items.length);
  await check('categories', () async => (await api.categories()).items.length);
  await check('coupons', () async => (await api.coupons()).items.length);
  await check('orders', () async => (await api.orders()).runtimeType);
  await check('payments', () async => (await api.payments()).runtimeType);
  await check('subscriptions', () async => (await api.subscriptions()).runtimeType);
  await check('customers', () async => (await api.customers()).runtimeType);
  await check('sales-funnel', () async => (await api.salesFunnel('30')).runtimeType);
  await check('product form', () async => (await api.productForm()).runtimeType);
  await check('coupon form', () async => (await api.couponForm()).runtimeType);
  await check('sales plan form', () async => (await api.salesPlanForm()).runtimeType);
  await check('web-session', () async => (await api.webSession('/admin/ajuda')).url.split('?').first);
  await check('web-session recusa caminho externo', () async {
    try {
      await api.webSession('//evil.com/admin');
      throw StateError('aceitou');
    } on ApiException catch (e) {
      return e.code;
    }
  });
  await check('delete-request com senha errada', () async {
    try {
      await api.requestAccountDeletion('senha-errada-de-proposito');
      throw StateError('aceitou');
    } on ApiException catch (e) {
      return e.code;
    }
  });
  await check('auth/apple sem configuração', () async {
    try {
      await api.loginApple(identityToken: 'x', device: 'teste');
      throw StateError('aceitou');
    } on ApiException catch (e) {
      return e.code;
    }
  });
  await api.logout();
  stdout.writeln('ok    logout');
  return fails;
}
