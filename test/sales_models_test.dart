import 'package:achadinhopro/core/api/api_exception.dart';
import 'package:achadinhopro/data/models/sales.dart';
import 'package:achadinhopro/data/repos/sales_repo.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

// JSONs de exemplo do docs/API.md (seção "Bot de vendas e catálogo").
const _salesBot = {
  'allowed': true, 'can_edit': true, 'plan': {'key': 'pro', 'name': 'Pro'}, 'upgrade': null, 'online': false,
  'bot': {'connected': true, 'username': 'LojaMariaVendasBot', 'link': 'https://t.me/LojaMariaVendasBot',
    'token_masked': '9876…hijk', 'from_env': false, 'can_remove': true, 'status': 'starting', 'status_hint': 'ligando… (até 1 minuto)'},
  'payments': {'provider': 'mercadopago', 'provider_name': 'Mercado Pago', 'method': 'pix', 'connected': true,
    'access_token_masked': 'APP_USR-…7890', 'test_mode': false, 'from_env': false, 'webhook_ready': false,
    'webhook_secret_masked': null, 'webhook_url': 'https://exemplo.com.br/webhooks/mercadopago/2'},
  'support': '@maria',
  'tiles': [
    {'key': 'bot', 'label': 'Bot do Telegram', 'value': '@LojaMariaVendasBot', 'hint': 'ligando… (até 1 minuto)', 'tone': 'amber'},
    {'key': 'payments', 'label': 'Mercado Pago', 'value': 'conectado', 'hint': 'o PIX cai na sua conta', 'tone': 'green'},
  ],
  'catalog': {'plans_active': 1, 'products_active': 1, 'coupons_active': 1},
};

const _product = {
  'id': 1, 'name': 'Grupo', 'slug': 'grupo-2', 'description': null, 'category': {'id': 1, 'name': 'VIP'},
  'content_type': 'telegram_chat', 'content_type_label': 'Grupo/canal do Telegram', 'sort_order': 0, 'is_active': true,
  'plans': [{'id': 1, 'name': 'Mensal', 'is_active': true}],
  'created_at': '2026-12-01T18:49:04.457196+00:00', 'updated_at': '2026-12-01T18:49:04.457196+00:00', 'content_value': '-1001234567890',
};

const _order = {
  'id': 1, 'public_id': 'e0757186-a6ac-4628-9746-54d35b140e44', 'code': 'e0757186', 'plan': {'id': 1, 'name': 'Mensal'},
  'amount': '13.50', 'currency': 'BRL', 'status': 'paid', 'status_label': 'Pago', 'status_tone': 'ok',
  'coupon': {'id': 1, 'code': 'PROMO10', 'percent_off': 10},
  'created_at': '2026-12-01T18:49:04.491780+00:00', 'expires_at': '2026-12-01T19:19:04.486500+00:00',
  'paid_at': '2026-12-01T18:49:04.587887+00:00', 'delivered_at': null, 'delivery': 'waiting', 'delivery_attempts': 0,
  'delivery_error': null, 'user': {'id': 1, 'telegram_id': 555000111, 'display_name': 'Ana (@cliente)'},
  'payments': [
    {'id': 1, 'order_id': 1, 'provider': 'mercadopago', 'provider_payment_id': '1000', 'method': 'pix', 'amount': '13.50',
      'currency': 'BRL', 'status': 'approved', 'status_label': 'Aprovado', 'status_tone': 'ok', 'status_detail': null,
      'validation_error': null, 'created_at': '2026-12-01T18:49:04.543668+00:00', 'approved_at': '2026-12-01T18:49:04.571859+00:00'},
  ],
  'subscription': {'id': 1, 'plan': {'id': 1, 'name': 'Mensal'}, 'order_id': 1, 'status': 'active', 'status_label': 'Ativo',
    'status_tone': 'ok', 'starts_at': '2026-12-01T18:49:04.592561+00:00', 'expires_at': '2026-12-31T18:49:04.592561+00:00',
    'lifetime': false, 'revoked_at': null, 'revoke_reason': null, 'access_removed_at': null, 'can_revoke': true},
};

void main() {
  test('bot de vendas', () {
    final b = SalesBot.fromJson(Map<String, dynamic>.from(_salesBot));
    expect(b.allowed, isTrue);
    expect(b.botStatus, 'starting');
    expect(b.botUsername, 'LojaMariaVendasBot');
    expect(b.webhookReady, isFalse);
    expect(b.webhookUrl, contains('/webhooks/mercadopago/'));
    expect(b.tiles, hasLength(2));
    expect(b.tiles.first.tone, 'amber');
    expect(b.plansActive, 1);
  });

  test('bot de vendas no plano Grátis', () {
    final b = SalesBot.fromJson({
      'allowed': false, 'can_edit': true, 'upgrade': {'title': 'Disponível no plano Pro', 'message': 'Venda por PIX.'},
      'bot': {'connected': false, 'status': 'missing'}, 'payments': {}, 'tiles': [], 'catalog': {},
    });
    expect(b.allowed, isFalse);
    expect(b.upgradeTitle, 'Disponível no plano Pro');
  });

  test('produto', () {
    final p = Product.fromJson(Map<String, dynamic>.from(_product));
    expect(p.category!.name, 'VIP');
    expect(p.contentType, 'telegram_chat');
    expect(p.plans.single.name, 'Mensal');
    expect(p.contentValue, '-1001234567890');
    final semValor = Product.fromJson({...Map<String, dynamic>.from(_product)}..remove('content_value'));
    expect(semValor.contentValue, isNull, reason: 'só o administrador principal recebe o conteúdo');
  });

  test('pedido com pagamento e assinatura', () {
    final o = SalesOrder.fromJson(Map<String, dynamic>.from(_order));
    expect(o.amount, Decimal.parse('13.50'));
    expect(o.coupon!.code, 'PROMO10');
    expect(o.delivery, 'waiting');
    expect(o.user!.title, 'Ana (@cliente)');
    expect(o.payments.single.statusLabel, 'Aprovado');
    expect(o.subscription!.canRevoke, isTrue);
    expect(o.subscription!.lifetime, isFalse);
  });

  test('plano do bot e cupom', () {
    final p = SalesPlan.fromJson({'id': 1, 'name': 'Mensal', 'price': '15.00', 'access_type': 'subscription', 'duration_days': 30, 'sold': 1, 'products': []});
    expect(p.price, Decimal.parse('15.00'));
    expect(p.durationDays, 30);
    final c = Coupon.fromJson({'id': 1, 'code': 'PROMO10', 'percent_off': 10, 'plan': null, 'max_uses': null, 'uses': 1, 'revenue': '13.50', 'is_active': true});
    expect(c.revenue, Decimal.parse('13.50'));
    expect(c.plan, isNull);
  });

  test('funil', () {
    final f = Funnel.fromJson({
      'period': '30',
      'periods': [{'value': '7', 'label': '7 dias'}, {'value': '30', 'label': '30 dias'}],
      'rows': [{'source': 'tiktok', 'users': 1, 'checkout_users': 1, 'checkout_rate': '100.0', 'buyers': 1, 'conversion': '100.0', 'orders_paid': 1, 'revenue': '13.50', 'ticket': '13.50'}],
      'total': {'source': 'Total', 'users': 1, 'revenue': '13.50', 'ticket': '13.50'},
      'link_examples': [{'label': 'Bio do TikTok', 'link': 'https://t.me/X?start=tiktok-bio'}],
    });
    expect(f.rows.single.revenue, Decimal.parse('13.50'));
    expect(f.periods, hasLength(2));
    expect(f.linkExamples.single.label, 'Bio do TikTok');
  });

  test('API: listas paginadas, filtros e plano sem bot de vendas', () async {
    final t = makeApi({
      'GET /orders': (c) => (200, {'page': 1, 'pages': 2, 'total': 51, 'per_page': 50, 'items': [_order], 'statuses': [{'value': 'paid', 'label': 'Pago'}]}),
      'GET /products': (_) => (403, apiError('plan_required', 'Disponível no plano Pro.')),
      'PUT /sales-bot/payments': (c) => (200, {'message': 'Dados de pagamento salvos.', 'sales_bot': _salesBot}),
    });
    final page = await t.api.orders(status: 'paid', page: 1);
    expect(t.server.calls.first.query, {'page': '1', 'status': 'paid'});
    expect(page.pages, 2);
    expect(page.statuses.single.label, 'Pago');
    await expectLater(t.api.products(), throwsA(isA<ApiException>().having((e) => e.code, 'code', 'plan_required')));
    final (msg, _) = await t.api.salesBotPayments(accessToken: '', webhookSecret: '', support: '@maria');
    expect(msg, 'Dados de pagamento salvos.');
    expect(t.server.calls.last.body, {'support': '@maria'}, reason: 'token e assinatura vazios mantêm o valor atual');
  });
}
