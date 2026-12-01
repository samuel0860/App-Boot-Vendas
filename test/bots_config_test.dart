import 'package:achadinhopro/core/api/api_exception.dart';
import 'package:achadinhopro/data/repos/bots_repo.dart';
import 'package:achadinhopro/features/bots/bot_models.dart';
import 'package:achadinhopro/features/bots/bot_screen.dart';
import 'package:achadinhopro/features/bots/bot_whatsapp_tab.dart';
import 'package:achadinhopro/features/web/web_link.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  group('GET /bots/{id}', () {
    final bot = BotDetail(fixture('bot_detail'));

    test('situação, números e checklist', () {
      expect(bot.id, 1);
      expect(bot.name, isNotEmpty);
      expect(bot.level, 'warn');
      expect(bot.problems, isNotEmpty);
      expect(bot.stat('posted_24h'), 0);
      expect(bot.setupRequired, greaterThan(0));
      expect(bot.checklist, isNotEmpty);
      expect(bot.checklist.every((i) => i.section != null), isTrue);
    });

    test('fluxo, lojas e busca', () {
      expect(bot.flowChain, isNotEmpty);
      expect(bot.flowChain.first.section, 'search');
      expect(bot.flowOutputs.map((b) => b.key), containsAll(['telegram', 'whatsapp']));
      expect(bot.stores.map((s) => s['key']), contains('mercadolivre'));
      expect(bot.search['interval_minutes'], 45);
      expect(bot.search['keywords'], isA<List>());
    });

    test('modelo, Telegram e WhatsApp', () {
      expect(bot.templateText, contains('{link}'));
      expect(bot.preview.telegramHtml, isNotEmpty);
      expect(bot.telegramConnected, isTrue);
      expect(bot.tokenMasked, contains('•'));
      expect(bot.targets.single.id, 1);
      expect(bot.whatsapp.availableInPlan, isTrue);
      expect(bot.whatsapp.groups, isNotEmpty);
      expect(bot.whatsapp.settings['max_per_day'], 20);
      final conn = bot.whatsapp.connection!;
      expect(conn.connected, isTrue);
      expect(conn.availableGroups.where((g) => g.selected), isNotEmpty);
      expect(conn.number, '+5500000000000');
    });

    test('troca só o bloco do WhatsApp', () {
      final info = WhatsappInfo(fixture('whatsapp_connect'));
      final updated = bot.withWhatsapp(info);
      expect(updated.name, bot.name);
      expect(updated.whatsapp.connection!.state, info.connection!.state);
    });
  });

  group('GET /bots/options', () {
    final o = BotOptions(fixture('bot_options'));

    test('limites e campos vêm da API', () {
      expect(o.canEdit, isTrue);
      expect(o.nameMaxLength, greaterThan(0));
      expect(o.stores.map((s) => s.key), containsAll(['shopee', 'mercadolivre', 'amazon', 'tiktok']));
      expect(o.intFields['interval_minutes']!.min, 10);
      expect(o.intFields['interval_minutes']!.unit, 'minutos');
      expect(o.priceFields.keys, contains('min_price'));
      expect(o.boolFields.keys, contains('skip_fake'));
      expect(o.listFields['keywords']!.maxItems, 10);
      expect(o.activeHours.placeholder, isNotEmpty);
      expect(o.whatsappFields.keys, contains('max_per_day'));
    });

    test('opções com rótulo', () {
      expect(o.choicesFor('mode').map((c) => c.value), ['auto', 'manual']);
      expect(o.choicesFor('mode').first.label, isNot('auto'));
      expect(o.choicesFor('shopee_sort'), isNotEmpty);
      expect(o.mlCategories.first.value, startsWith('MLB'));
    });

    test('modelo, WhatsApp e textos', () {
      expect(o.placeholders.map((p) => p.token), contains('{link}'));
      expect(o.defaultTemplate, contains('{link}'));
      expect(o.copyGroups.map((g) => g.key), contains('busca'));
      expect(o.tokenSteps, isNotEmpty);
      expect(o.connectSteps, isNotEmpty);
      expect(o.pollSeconds, 3);
      expect(o.qrRefreshSeconds, 20);
      expect(o.maxGroups, 20);
      expect(o.help('delete'), isNotNull);
    });
  });

  test('QR Code: data URL vira imagem', () {
    final info = WhatsappInfo(fixture('whatsapp_connect'));
    expect(qrBytes(info.connection?.qrImage ?? 'data:image/png;base64,iVBORw0KGgo='), isNotNull);
    expect(qrBytes(null), isNull);
    expect(qrBytes('data:image/png;base64,@@@'), isNull);
  });

  test('section abre a aba certa', () {
    expect(tabForSection('search'), 1);
    expect(tabForSection('filters'), 1);
    expect(tabForSection('template'), 2);
    expect(tabForSection('telegram'), 3);
    expect(tabForSection('whatsapp'), 4);
    expect(tabForSection(null), 0);
  });

  test('link do painel de um bot abre a tela nativa', () {
    expect(nativeRouteFor('/admin/offers/bots/7'), '/bots/7');
    expect(nativeRouteFor('/admin/offers/bots/7?tab=busca#publicacao'), '/bots/7?section=search');
    expect(nativeRouteFor('/admin/offers/bots'), '/bots');
    expect(nativeRouteFor('/admin/sales-bot/9'), isNull);
  });

  group('API dos bots', () {
    test('erros por campo como objeto', () async {
      final t = makeApi({
        'PATCH /bots/1/search': (_) => (422, {
              'detail': {
                'message': 'Confira os campos marcados.',
                'code': 'invalid_settings',
                'errors': {'interval_minutes': 'Use um valor de 10 a 1440.'},
              },
            }),
      });
      await expectLater(
        t.api.saveSearch(1, {'interval_minutes': 5}),
        throwsA(isA<ApiException>()
            .having((e) => e.fieldErrors['interval_minutes'], 'campo', 'Use um valor de 10 a 1440.')
            .having((e) => e.errors, 'lista', ['Use um valor de 10 a 1440.'])),
      );
    });

    test('ações devolvem {message, bot}', () async {
      final t = makeApi({
        'POST /bots': (c) => (201, {'message': 'Bot criado.', 'bot': fixture('bot_detail')}),
        'PATCH /bots/1/template': (c) => (200, {'message': 'Modelo salvo.', 'bot': fixture('bot_detail')}),
        'POST /bots/1/whatsapp/connect': (_) => (200, fixture('whatsapp_connect')),
        'GET /bots/1/whatsapp': (_) => (200, fixture('whatsapp_connect')),
      });
      final created = await t.api.createBot('  Ofertas Tech ');
      expect(created.message, 'Bot criado.');
      expect(created.bot!.id, 1);
      expect((t.server.calls.first.body as Map)['name'], 'Ofertas Tech');

      await t.api.saveTemplate(1, reset: true);
      expect(t.server.calls.last.body, {'reset': true});

      final wa = await t.api.whatsappConnect(1);
      expect(wa.connection, isNotNull);
      await t.api.whatsapp(1, newQr: true);
      expect(t.server.calls.last.query, {'qr': '1'});
    });

    test('editar oferta manda só o que mudou', () async {
      final t = makeApi({
        'PATCH /bots/1/offers/55': (_) => (200, {'message': 'Oferta salva.', 'offer': (fixture('offers')['items'] as List).first}),
      });
      final (msg, offer) = await t.api.editOffer(1, 55, coupon: 'DESC10');
      expect(msg, 'Oferta salva.');
      expect(offer['offer_id'], 55);
      expect(t.server.calls.single.body, {'coupon': 'DESC10'});
    });
  });
}
