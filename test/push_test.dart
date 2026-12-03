import 'dart:async';

import 'package:achadinhopro/core/providers.dart';
import 'package:achadinhopro/core/push/push_gateway.dart';
import 'package:achadinhopro/core/push/push_route.dart';
import 'package:achadinhopro/core/push/push_service.dart';
import 'package:achadinhopro/core/router.dart';
import 'package:achadinhopro/core/theme.dart';
import 'package:flutter/material.dart';
import 'package:achadinhopro/widgets/push_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

/// Firebase de mentira: o teste decide a permissão e dispara as mensagens.
class FakeGateway implements PushGateway {
  FakeGateway({this.configured = true, this.perm = PushPermission.granted, this.askResult = PushPermission.granted, this.tokenValue = 'tok-1'});

  final bool configured;
  PushPermission perm;
  final PushPermission askResult;
  String? tokenValue;
  int deleted = 0;
  int asked = 0;
  final refresh = StreamController<String>.broadcast();
  final foreground = StreamController<PushMessage>.broadcast();
  final opened = StreamController<PushMessage>.broadcast();
  PushMessage? initial;

  @override
  Future<bool> init() async => configured;
  @override
  Future<PushPermission> permission() async => perm;
  @override
  Future<PushPermission> requestPermission() async {
    asked++;
    perm = askResult;
    return perm;
  }

  @override
  Future<String?> token() async => tokenValue;
  @override
  Future<void> deleteToken() async => deleted++;
  @override
  Stream<String> get onTokenRefresh => refresh.stream;
  @override
  Stream<PushMessage> get onForeground => foreground.stream;
  @override
  Stream<PushMessage> get onOpened => opened.stream;
  @override
  Future<PushMessage?> initialMessage() async => initial;
}

Map<String, dynamic> _me() {
  final m = fixture('login')..remove('token');
  (m['signup'] as Map)['missing'] = <String>[];
  return m;
}

Future<void> _settle() async {
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

({ProviderContainer container, FakeServer server, FakeGateway gateway}) _setup(FakeGateway gateway, {bool pushEnabledOnServer = true}) {
  final t = makeApi({
    'GET /me': (_) => (200, _me()),
    'POST /push/register': (_) => (204, null),
    'DELETE /push/register': (_) => (204, null),
    'POST /push/test': (_) => (200, {'enabled': pushEnabledOnServer, 'sent': pushEnabledOnServer ? 1 : 0}),
    'POST /auth/logout': (_) => (204, null),
  });
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      tokenStorageProvider.overrideWithValue(t.storage),
      apiProvider.overrideWithValue(t.api),
      pushGatewayProvider.overrideWithValue(gateway),
      pushPlatformProvider.overrideWithValue('android'),
    ],
  );
  addTearDown(container.dispose);
  return (container: container, server: t.server, gateway: gateway);
}

Future<void> _login(ProviderContainer c) async {
  c.read(pushSessionBridgeProvider); // como no main(): o serviço já existe quando o login acontece
  await c.read(sessionProvider.notifier).bootstrap();
  await _settle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('safePushRoute', () {
    test('aceita telas internas conhecidas', () {
      expect(safePushRoute('/bots/1'), '/bots/1');
      expect(safePushRoute('/bots/12?section=whatsapp'), '/bots/12?section=whatsapp');
      expect(safePushRoute('/home'), '/home');
      expect(safePushRoute('/sales/orders'), '/sales/orders');
      expect(safePushRoute('  /offers '), '/offers');
    });

    test('recusa o resto', () {
      for (final bad in [
        null,
        '',
        'bots/1',
        '//evil.com/bots/1',
        'https://evil.com/home',
        'javascript:alert(1)',
        '/web?path=/admin',
        '/bots/abc',
        '/bots/1/../../admin',
        '/bots/1#x',
        '/desconhecida',
        '/login',
        r'/bots\1',
        '/ho\nme',
        '/bots/1234567890123',
      ]) {
        expect(safePushRoute(bad), isNull, reason: '$bad');
      }
    });

    test('abas abrem com go, o resto empilha', () {
      expect(isTabRoute('/bots'), isTrue);
      expect(isTabRoute('/bots/1'), isFalse);
      expect(isTabRoute('/plan'), isFalse);
    });
  });

  group('serviço de push', () {
    test('dormente: sem configuração do Firebase nada é registrado e nada aparece', () async {
      final s = _setup(FakeGateway(configured: false));
      await _login(s.container);
      final st = s.container.read(pushProvider);
      expect(st.available, isFalse);
      expect(st.shouldAsk, isFalse);
      expect(st.active, isFalse);
      expect(s.server.calls.where((c) => c.path.startsWith('/push')), isEmpty);
      // ligar à mão também não faz nada
      expect(await s.container.read(pushProvider.notifier).enable(), isFalse);
      expect(s.gateway.asked, 0);
    });

    test('permissão já dada: registra o aparelho sem perguntar nada', () async {
      final s = _setup(FakeGateway());
      await _login(s.container);
      final reg = s.server.calls.where((c) => c.method == 'POST' && c.path == '/push/register').toList();
      expect(reg, hasLength(1));
      expect(reg.single.body, {'token': 'tok-1', 'platform': 'android'});
      expect(s.gateway.asked, 0);
      expect(s.container.read(pushProvider).active, isTrue);
    });

    test('abertura fria não pede permissão: só marca que falta explicar', () async {
      final s = _setup(FakeGateway(perm: PushPermission.notDetermined));
      await _login(s.container);
      expect(s.container.read(pushProvider).shouldAsk, isTrue);
      expect(s.gateway.asked, 0);
      expect(s.server.calls.where((c) => c.path == '/push/register'), isEmpty);
    });

    test('depois da explicação: pede a permissão e registra', () async {
      final s = _setup(FakeGateway(perm: PushPermission.notDetermined));
      await _login(s.container);
      expect(await s.container.read(pushProvider.notifier).enable(), isTrue);
      expect(s.gateway.asked, 1);
      expect(s.server.calls.where((c) => c.method == 'POST' && c.path == '/push/register'), hasLength(1));
      expect(s.container.read(pushProvider).shouldAsk, isFalse);
    });

    test('permissão negada: não registra e não pergunta de novo', () async {
      final s = _setup(FakeGateway(perm: PushPermission.notDetermined, askResult: PushPermission.denied));
      await _login(s.container);
      expect(await s.container.read(pushProvider.notifier).enable(), isFalse);
      expect(s.server.calls.where((c) => c.path == '/push/register'), isEmpty);
      expect(s.container.read(pushProvider).shouldAsk, isFalse);
    });

    test('"agora não" não pergunta de novo', () async {
      final s = _setup(FakeGateway(perm: PushPermission.notDetermined));
      await _login(s.container);
      await s.container.read(pushProvider.notifier).dismissPrompt();
      expect(s.container.read(pushProvider).shouldAsk, isFalse);
      expect(s.gateway.asked, 0);
    });

    test('token novo do Firebase é reenviado ao servidor', () async {
      final s = _setup(FakeGateway());
      await _login(s.container);
      s.gateway.refresh.add('tok-2');
      await _settle();
      final bodies = s.server.calls.where((c) => c.method == 'POST' && c.path == '/push/register').map((c) => (c.body as Map)['token']);
      expect(bodies, ['tok-1', 'tok-2']);
    });

    test('desligar em Minha conta remove o aparelho no servidor', () async {
      final s = _setup(FakeGateway());
      await _login(s.container);
      await s.container.read(pushProvider.notifier).setEnabled(false);
      final del = s.server.calls.where((c) => c.method == 'DELETE' && c.path == '/push/register').toList();
      expect(del.single.body, {'token': 'tok-1'});
      expect(s.container.read(pushProvider).active, isFalse);
      expect(s.gateway.deleted, 1);
    });

    test('sair remove o aparelho ANTES de apagar o login', () async {
      final s = _setup(FakeGateway());
      await _login(s.container);
      await s.container.read(sessionProvider.notifier).logout();
      final order = s.server.calls.map((c) => '${c.method} ${c.path}').toList();
      expect(order.indexOf('DELETE /push/register'), greaterThan(-1));
      expect(order.indexOf('DELETE /push/register'), lessThan(order.indexOf('POST /auth/logout')));
      expect(s.container.read(sessionProvider).status, SessionStatus.loggedOut);
    });

    test('sem push no servidor: o teste avisa e o app segue', () async {
      final s = _setup(FakeGateway(), pushEnabledOnServer: false);
      await _login(s.container);
      final r = await s.container.read(pushProvider.notifier).sendTest();
      expect(r.enabled, isFalse);
      expect(r.sent, 0);
    });

    test('aviso com o app aberto vira faixa e some', () async {
      final s = _setup(FakeGateway());
      await _login(s.container);
      s.gateway.foreground.add(const PushMessage(title: 'Bot parou', body: 'O bot Ofertas parou de postar', route: '/bots/1'));
      await _settle();
      expect(s.container.read(pushProvider).banner?.title, 'Bot parou');
      s.container.read(pushProvider.notifier).dismissBanner();
      expect(s.container.read(pushProvider).banner, isNull);
    });

    test('toque na notificação: abre a tela certa e ignora rota estranha', () async {
      final s = _setup(FakeGateway());
      await _login(s.container);
      final router = s.container.read(routerProvider);
      final push = s.container.read(pushProvider.notifier);

      push.open(const PushMessage(route: '/finance'));
      await _settle();
      expect(router.routeInformationProvider.value.uri.path, '/finance');

      push.open(const PushMessage(route: 'https://evil.com/'));
      push.open(const PushMessage(route: '/web?path=/admin'));
      push.open(const PushMessage(route: '//evil.com'));
      await _settle();
      expect(router.routeInformationProvider.value.uri.path, '/finance');
    });
  });

  group('telas', () {
    Future<void> pumpTile(WidgetTester tester, ProviderContainer c) async {
      await tester.pumpWidget(UncontrolledProviderScope(
        container: c,
        child: MaterialApp(theme: AppTheme.light(), home: const Scaffold(body: NotificationsTile())),
      ));
    }

    testWidgets('Minha conta: sem Firebase não aparece nada', (tester) async {
      final s = _setup(FakeGateway(configured: false));
      await tester.runAsync(() => _login(s.container));
      await pumpTile(tester, s.container);
      expect(find.text('Notificações'), findsNothing);
    });

    testWidgets('Minha conta: com push ligado mostra a chave e o teste', (tester) async {
      final s = _setup(FakeGateway());
      await tester.runAsync(() => _login(s.container));
      await pumpTile(tester, s.container);
      expect(find.text('Notificações'), findsOneWidget);
      expect(find.text('Enviar notificação de teste'), findsOneWidget);
    });

    testWidgets('Minha conta: servidor sem push responde com aviso claro', (tester) async {
      final s = _setup(FakeGateway(), pushEnabledOnServer: false);
      await tester.runAsync(() => _login(s.container));
      await pumpTile(tester, s.container);
      await tester.tap(find.text('Enviar notificação de teste'));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('Notificações ainda não estão ativadas no servidor.'), findsOneWidget);
    });

    testWidgets('faixa do aviso mostra título e texto', (tester) async {
      final s = _setup(FakeGateway());
      await tester.pumpWidget(UncontrolledProviderScope(
        container: s.container,
        child: MaterialApp(theme: AppTheme.light(), home: const Scaffold(body: PushBanner(message: PushMessage(title: 'Bot parou', body: 'Veja o bot Ofertas')))),
      ));
      expect(find.text('Bot parou — Veja o bot Ofertas'), findsOneWidget);
      expect(find.byTooltip('Fechar aviso'), findsOneWidget);
    });
  });
}
