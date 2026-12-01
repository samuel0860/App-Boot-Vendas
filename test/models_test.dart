import 'package:achadinhopro/data/models/bots.dart';
import 'package:achadinhopro/data/models/converters.dart';
import 'package:achadinhopro/data/models/dashboard.dart';
import 'package:achadinhopro/data/models/finance.dart';
import 'package:achadinhopro/data/models/me.dart';
import 'package:achadinhopro/data/models/misc.dart';
import 'package:achadinhopro/data/models/offers.dart';
import 'package:achadinhopro/data/models/plans.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  group('dinheiro', () {
    test('texto vira Decimal sem perder centavos', () {
      expect(parseMoney('14.30'), Decimal.parse('14.30'));
      expect(parseMoney('0.10') + parseMoney('0.20'), Decimal.parse('0.30'));
    });
    test('preço de plano em número', () {
      expect(parseMoney(49), Decimal.fromInt(49));
      expect(parseMoney(129.9), Decimal.parse('129.9'));
    });
    test('volta para texto com 2 casas', () {
      expect(const MoneyConverter().toJson(Decimal.parse('9.5')), '9.50');
      expect(const MoneyOrNullConverter().fromJson(null), isNull);
    });
  });

  test('login (resposta completa)', () {
    final r = AuthResponse.fromJson(fixture('login'));
    expect(r.token, 'ap_teste_123');
    expect(r.user.isSuperuser, isTrue);
    expect(r.account!.document, '***.982.***-25');
    expect(r.signup.missing, ['terms']);
    expect(r.signup.complete, isFalse);
    expect(r.plan!.limited, isTrue);
    expect(r.plan!.dailyPosts, 3);
    expect(r.plan!.usage, closeTo(2 / 3, .001));
    expect(r.me.user.id, 7);
    expect(r.toString(), isNot(contains('ap_')), reason: 'o token nunca aparece em log');
  });

  test('planos', () {
    final r = PlansResponse.fromJson(fixture('plans'));
    expect(r.plans.map((p) => p.key), ['gratis', 'pro', 'agencia']);
    expect(r.plans.first.price, Decimal.zero);
    expect(r.plans.first.dailyPosts, 3);
    expect(r.plans[1].dailyPosts, isNull);
    expect(r.current!.limited, isFalse);
    expect(r.plans.first.features, isNotEmpty);
  });

  test('dashboard', () {
    final d = Dashboard.fromJson(fixture('dashboard'));
    expect(d.commissionToday, isNull, reason: 'sem Shopee vem null');
    expect(d.earned30d, Decimal.zero);
    expect(d.botsTotal, 1);
    expect(d.daily, hasLength(30));
    expect(d.daily.first.total, Decimal.zero);
  });

  test('dashboard com Shopee conectada', () {
    final d = Dashboard.fromJson({
      ...fixture('dashboard'),
      'shopee_connected': true,
      'commission_today': '9.50',
      'orders_today': 2,
      'posts_24h': 12,
    });
    expect(d.commissionToday, Decimal.parse('9.50'));
    expect(d.posts24h, 12);
  });

  test('financeiro', () {
    final f = Finance.fromJson(fixture('finance'));
    expect(f.period, '30');
    expect(f.label, '30 dias');
    expect(f.forecast, isNull);
    expect(f.stores, isNotEmpty);
    expect(f.daily, hasLength(30));
  });

  test('bots', () {
    final r = BotsResponse.fromJson(fixture('bots'));
    final b = r.items.single;
    expect(b.levelEnum, BotLevel.setup);
    expect(b.problems, isNotEmpty);
    expect(b.setup.required, 4);
    expect(b.setup.steps, isNotEmpty);
    expect(botLevelFrom('novo'), BotLevel.unknown);
  });

  test('ofertas', () {
    final p = OffersPage.fromJson(fixture('offers'));
    final o = p.items.single;
    expect(p.pages, 2);
    expect(o.price, Decimal.parse('49.90'));
    expect(o.originalPrice, Decimal.parse('99.90'));
    expect(o.rating, '4.80');
    expect(o.sold, 1200);
    expect(OfferStatus.waiting.api, 'new');
  });

  test('aparelhos', () {
    final items = (fixture('devices')['items'] as List).map((e) => Device.fromJson(e as Map<String, dynamic>)).toList();
    expect(items.single.current, isTrue);
    expect(items.single.lastUsedAt, isNotNull);
  });

  test('configuração remota', () {
    final c = AppConfig.fromJson(fixture('app_config'));
    expect(c.minVersion, '1.0.0');
    expect(c.webMenu, isNotEmpty);
    expect(c.webMenu.every((m) => m.path.startsWith('/admin')), isTrue);
    expect(c.feature('dashboard'), isTrue);
    expect(c.feature('chave_que_nao_existe'), isTrue, reason: 'sem chave = ligada');
    expect(const AppConfig(features: {'offers': false}).feature('offers'), isFalse);
  });
}
