// Capturas das telas principais em 360 e 430 px, claro e escuro, com dados de exemplo (servidor falso).
// Serve para conferir o layout (nada pode estourar a largura) e como base das imagens das lojas.
// Rodar: flutter test tool/screenshots_test.dart   → build/screenshots/*.png
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:achadinhopro/core/format.dart';
import 'package:achadinhopro/core/providers.dart';
import 'package:achadinhopro/core/push/push_gateway.dart';
import 'package:achadinhopro/core/push/push_service.dart';
import 'package:achadinhopro/core/router.dart';
import 'package:achadinhopro/core/theme_mode.dart';
import 'package:achadinhopro/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../test/helpers.dart';

Future<void> _loadFonts() async {
  final dir = '${Platform.environment['HOME']}/flutter/bin/cache/artifacts/material_fonts';
  Future<ByteData> read(String f) async => ByteData.view(Uint8List.fromList(File('$dir/$f').readAsBytesSync()).buffer);
  final roboto = FontLoader('Roboto');
  for (final f in ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf', 'Roboto-Black.ttf']) {
    roboto.addFont(read(f));
  }
  await roboto.load();
  // botões sem fontFamily usam a fonte padrão do teste: troca pela Roboto
  final fallback = FontLoader('FlutterTest');
  for (final f in ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf']) {
    fallback.addFont(read(f));
  }
  await fallback.load();
  Future<void> own(String family, List<String> files) async {
    final l = FontLoader(family);
    for (final f in files) {
      l.addFont(Future.value(ByteData.view(File('assets/fonts/$f').readAsBytesSync().buffer)));
    }
    await l.load();
  }

  await own('Sora', ['Sora-700.ttf', 'Sora-800.ttf']);
  await own('Inter', ['Inter-400.ttf', 'Inter-500.ttf', 'Inter-600.ttf', 'Inter-700.ttf']);
  await (FontLoader('MaterialIcons')..addFont(read('MaterialIcons-Regular.otf'))).load();
}

Map<String, dynamic> _me() {
  final m = fixture('login')..remove('token');
  (m['signup'] as Map)['missing'] = <String>[];
  return m;
}

Map<String, dynamic> _dashboard() {
  final d = fixture('dashboard');
  final daily = (d['daily'] as List).cast<Map<String, dynamic>>();
  for (var i = 0; i < daily.length; i++) {
    final v = ((i * 7) % 23 + (i > 20 ? 12 : 3)).toString();
    daily[i] = {...daily[i], 'shopee': '$v.40', 'sales': i % 5 == 0 ? '9.90' : '0.00', 'total': i % 5 == 0 ? '${int.parse(v) + 9}.30' : '$v.40'};
  }
  return {
    ...d,
    'daily': daily,
    'shopee_connected': true,
    'commission_today': '38.70',
    'orders_today': 6,
    'earned_30d': '1284.55',
    'posts_24h': 42,
    'whatsapp_24h': 18,
    'bots_active': 2,
    'bots_total': 2,
    'offers_waiting': 14,
  };
}

Map<String, dynamic> _bots() {
  final b = (fixture('bots')['items'] as List).first as Map<String, dynamic>;
  return {
    'offers_module_online': true,
    'items': [
      {...b, 'id': 1, 'name': 'Achadinhos da Julya', 'is_active': true, 'level': 'ok', 'level_label': 'Funcionando', 'problems': <String>[],
        'telegram_username': 'achadinhos_ana_bot', 'stores': ['Shopee', 'Mercado Livre', 'Amazon'], 'whatsapp_targets': 2,
        'posted_24h': 31, 'whatsapp_24h': 18, 'queued': 3, 'waiting': 14, 'last_post_at': DateTime.now().toUtc().subtract(const Duration(minutes: 12)).toIso8601String(),
        'setup': {'done': 4, 'required': 4, 'steps': <Object>[]}},
      {...b, 'id': 2, 'name': 'Ofertas Casa e Cozinha'},
    ],
  };
}

/// Bot de exemplo "saudável" (sem avisos) para as capturas do site de vendas.
Map<String, dynamic> _botDetailSaudavel() {
  final d = fixture('bot_detail');
  final now = DateTime.now().toUtc();
  final flow = Map<String, dynamic>.from(d['flow'] as Map);
  flow['running'] = true;
  // a fonte Inter não tem o símbolo "≥": nas capturas usamos texto simples
  flow['chain'] = [
    for (final c in (flow['chain'] as List).cast<Map<String, dynamic>>())
      c['key'] == 'filtros' ? {...c, 'subtitle': 'desconto mínimo de 20%'} : c,
  ];
  flow['outputs'] = [
    for (final o in (flow['outputs'] as List).cast<Map<String, dynamic>>()) {...o, 'status': 'ok'},
  ];
  return {
    ...d,
    'status': {
      ...(d['status'] as Map<String, dynamic>),
      'level': 'ok',
      'level_label': 'Funcionando',
      'problems': <String>[],
      'offers_module_online': true,
      'last_post_at': now.subtract(const Duration(minutes: 12)).toIso8601String(),
      'next_search_at': now.add(const Duration(minutes: 28)).toIso8601String(),
    },
    'stats': {'posted_24h': 31, 'whatsapp_24h': 18, 'queued': 3, 'waiting': 14, 'posted': 412, 'discarded': 96, 'failed': 1, 'whatsapp_pending': 0},
    'flow': flow,
  };
}

Map<String, dynamic> _offers(String status) {
  final o = (fixture('offers')['items'] as List).first as Map<String, dynamic>;
  final titles = ['Fone de Ouvido Bluetooth com Cancelamento de Ruído', 'Air Fryer 4L Antiaderente 110V', 'Kit 3 Potes Herméticos de Vidro', 'Tênis Esportivo Masculino Corrida'];
  return {
    'bot_id': 1, 'status': status, 'page': 1, 'pages': 1, 'total': titles.length,
    'items': [
      for (final (i, t) in titles.indexed)
        {...o, 'offer_id': 50 + i, 'status': status, 'title': t, 'image_url': null, 'price': '${49 + i * 30}.90', 'original_price': '${99 + i * 40}.90',
          'discount_pct': 50 - i * 8, 'store_name': ['Shopee', 'Mercado Livre', 'Amazon', 'Shopee'][i]},
    ],
  };
}

Map<String, dynamic> _finance() {
  final f = fixture('finance');
  return {
    ...f, 'period': 'mes', 'label': 'Este mês', 'total': '1284.55', 'confirmed': '902.10', 'pending': '350.25', 'cancelled': '32.20',
    'orders': 87, 'sales': '119.40', 'sales_count': 6, 'avg_day': '42.81', 'forecast': '1690.00',
    'daily': _dashboard()['daily'],
    'products': [
      {'name': 'Air Fryer 4L Antiaderente', 'qty': 12, 'commission': '186.40'},
      {'name': 'Fone Bluetooth com Cancelamento de Ruído', 'qty': 9, 'commission': '121.05'},
      {'name': 'Kit Potes Herméticos', 'qty': 15, 'commission': '64.80'},
    ],
  };
}

Map<String, dynamic> _plans() {
  final p = fixture('plans');
  return {...p, 'current': (fixture('login')['plan'])};
}

/// Escala da imagem salva (1 = tamanho lógico). O tamanho 390 sai em 2x para as capturas do site de vendas.
double _shotRatio = 1;

Future<void> _shot(WidgetTester tester, GlobalKey key, String name) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 150));
  }
  await tester.runAsync(() async {
    final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: _shotRatio);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory('build/screenshots').createSync(recursive: true);
    File('build/screenshots/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
  });
  // nada pode estourar a largura
  final overflow = tester.takeException();
  expect(overflow, isNull, reason: '$name: $overflow');

}

void main() {
  setUpAll(() async {
    Fmt.init();
    await _loadFonts();
    // ignore: invalid_use_of_visible_for_testing_member
    PackageInfo.setMockInitialValues(
        appName: 'Achadinho Pro', packageName: 'br.com.raizdev.achadinhopro', version: '1.0.0', buildNumber: '1', buildSignature: '');
  });

  // (largura, altura, escala da fonte do sistema): celular pequeno, comum, grande, fonte enorme e iPad
  for (final (width, height, scale) in [
    (320.0, 568.0, 1.0),
    (360.0, 860.0, 1.0),
    (390.0, 844.0, 1.0),
    (430.0, 860.0, 1.0),
    (360.0, 860.0, 2.0),
    (820.0, 1180.0, 1.0),
  ]) {
    for (final dark in [false, true]) {
      final tag = '${width.toInt()}${scale > 1 ? 'f${scale.toInt()}' : ''}-${dark ? 'escuro' : 'claro'}';
      testWidgets('telas $tag', (tester) async {
        _shotRatio = width == 390 ? 2 : 1;
        tester.view.devicePixelRatio = 2;
        tester.view.physicalSize = Size(width * 2, height * 2);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        tester.platformDispatcher.platformBrightnessTestValue = dark ? Brightness.dark : Brightness.light;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

        final t = makeApi({
          'GET /me': (_) => (200, _me()),
          'GET /app/config': (_) => (200, fixture('app_config')),
          'GET /dashboard': (_) => (200, _dashboard()),
          'GET /plans': (_) => (200, _plans()),
          'GET /bots': (_) => (200, _bots()),
          'GET /offers': (c) => (200, _offers(c.query['status'] as String)),
          'GET /finance': (_) => (200, _finance()),
          'GET /devices': (_) => (200, fixture('devices')),
          'GET /bots/options': (_) => (200, fixture('bot_options')),
          'GET /bots/1': (_) => (200, width == 390 ? _botDetailSaudavel() : fixture('bot_detail')),
          'GET /bots/1/whatsapp': (_) => (200, fixture('whatsapp_connect')),
          'POST /bots/1/template/preview': (_) => (200, {'errors': <String>[], 'telegram_html': '<b>Prévia</b>', 'whatsapp_text': '*Prévia*'}),
        });
        final container = ProviderContainer(
          retry: (_, _) => null,
          overrides: [
            // o app começa no claro; o teste escolhe o tema da captura
            themeModeProvider.overrideWith(() => _FixedTheme(dark ? ThemeMode.dark : ThemeMode.light)),
            tokenStorageProvider.overrideWithValue(t.storage),
            apiProvider.overrideWithValue(t.api),
            onlineProvider.overrideWith((ref) => Stream.value(true)),
            pushGatewayProvider.overrideWithValue(const NoopPushGateway()),
          ],
        );
        addTearDown(container.dispose);
        final key = GlobalKey();
        await tester.pumpWidget(RepaintBoundary(
          key: key,
          child: UncontrolledProviderScope(container: container, child: const AchadinhoApp()),
        ));
        unawaited(container.read(sessionProvider.notifier).bootstrap());
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        final router = container.read(routerProvider);

        for (final (path, name) in [
          ('/home', 'inicio'),
          ('/bots', 'bots'),
          ('/offers', 'ofertas'),
          ('/finance', 'ganhos'),
          ('/menu', 'menu'),
          ('/plan', 'plano'),
          ('/account', 'conta'),
          ('/offers/import', 'postar-link'),
          ('/bots/1', 'bot-geral'),
          ('/bots/1?section=search', 'bot-busca'),
          ('/bots/1?section=template', 'bot-modelo'),
          ('/bots/1?section=telegram', 'bot-telegram'),
          ('/bots/1?section=whatsapp', 'bot-whatsapp'),
          ('/bots/1?section=general', 'bot-config'),
        ]) {
          router.go(path);
          await _shot(tester, key, '$name-$tag');
          if (width == 390 && name == 'bot-geral') {
            // tela alta para mostrar o fluxograma inteiro (capturas do site)
            tester.view.physicalSize = const Size(390 * 2, 1750 * 2);
            await _shot(tester, key, 'bot-fluxo-$tag');
            tester.view.physicalSize = Size(width * 2, height * 2);
          }
        }

        // sem login
        unawaited(container.read(sessionProvider.notifier).logout());
        await _shot(tester, key, 'entrar-$tag');
        unawaited(router.push('/signup'));
        await _shot(tester, key, 'criar-conta-$tag');
      }, timeout: const Timeout(Duration(minutes: 3)));
    }
  }
}

class _FixedTheme extends ThemeModeController {
  _FixedTheme(this._mode);
  final ThemeMode _mode;

  @override
  ThemeMode build() => _mode;
}
