import 'package:achadinhopro/core/env.dart';
import 'package:achadinhopro/core/format.dart';
import 'package:achadinhopro/core/providers.dart';
import 'package:achadinhopro/core/router.dart';
import 'package:achadinhopro/core/validators.dart';
import 'package:achadinhopro/data/models/me.dart';
import 'package:achadinhopro/features/web/web_panel_screen.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  group('CPF e CNPJ', () {
    test('CPF válido e inválido', () {
      expect(Validators.cpf('529.982.247-25'), isTrue);
      expect(Validators.cpf('529.982.247-24'), isFalse);
      expect(Validators.cpf('111.111.111-11'), isFalse);
    });
    test('CNPJ válido e inválido', () {
      expect(Validators.cnpj('11.222.333/0001-81'), isTrue);
      expect(Validators.cnpj('11.222.333/0001-82'), isFalse);
      expect(Validators.cnpj('00000000000000'), isFalse);
    });
    test('mensagem do campo', () {
      expect(Validators.document('52998224725'), isNull);
      expect(Validators.document('11222333000181'), isNull);
      expect(Validators.document('123'), isNotNull);
      expect(Validators.document(''), 'Digite seu CPF ou CNPJ.');
    });
    test('máscaras', () {
      expect(Validators.maskDocument('52998224725'), '529.982.247-25');
      expect(Validators.maskDocument('11222333000181'), '11.222.333/0001-81');
      expect(Validators.maskPhone('11912345678'), '(11) 91234-5678');
    });
    test('senha', () {
      expect(Validators.password('curta1'), isNotNull);
      expect(Validators.password('somenteletras'), isNotNull);
      expect(Validators.password('senhaboa123'), isNull);
    });
  });

  group('formatação pt-BR', () {
    test('dinheiro', () {
      expect(Fmt.money(Decimal.parse('1234.5')), r'R$ 1.234,50');
      expect(Fmt.money(Decimal.parse('0.1')), r'R$ 0,10');
      expect(Fmt.money(Decimal.parse('-14.3')), r'-R$ 14,30');
      expect(Fmt.money(null), '—');
      expect(Fmt.planPricePerMonth(Decimal.zero), 'Grátis');
    });
    test('datas no fuso de São Paulo', () {
      expect(Fmt.dateTime(DateTime.parse('2026-11-30T13:05:00+00:00')), '30/11 às 10:05');
      expect(Fmt.day(DateTime.parse('2026-11-02')), '02/11');
      expect(Fmt.date(DateTime.parse('2026-12-01T02:00:00+00:00')), '30/11/2026');
    });
    test('legenda do Telegram vira texto', () {
      expect(Fmt.telegramHtmlToText('<b>Fone</b> &amp; capa<br>R\$ 10'), 'Fone & capa\nR\$ 10');
    });
    test('versões', () {
      expect(compareVersions('1.0.0', '1.0.1'), lessThan(0));
      expect(compareVersions('1.2.10', '1.2.9'), greaterThan(0));
      expect(compareVersions('1.0.0+5', '1.0.0'), 0);
    });
  });

  group('segurança', () {
    test('produção só com HTTPS', () {
      expect(() => Env.checkSecure(Uri.parse('http://10.10.0.111:8765'), isDev: false), throwsStateError);
      Env.checkSecure(Uri.parse('http://10.10.0.111:8765'), isDev: true);
      Env.checkSecure(Uri.parse('https://bot.salesstack.tech'), isDev: false);
    });
    test('WebView só abre o próprio domínio', () {
      final site = Uri.parse('https://bot.salesstack.tech');
      expect(isSameSite(Uri.parse('https://bot.salesstack.tech/admin/ajuda'), site), isTrue);
      expect(isSameSite(Uri.parse('https://BOT.salesstack.tech/admin'), site), isTrue);
      expect(isSameSite(Uri.parse('http://bot.salesstack.tech/admin'), site), isFalse);
      expect(isSameSite(Uri.parse('https://bot.salesstack.tech.evil.com/admin'), site), isFalse);
      expect(isSameSite(Uri.parse('https://checkout.infinitepay.com.br/x'), site), isFalse);
      expect(isSameSite(Uri.parse('javascript:alert(1)'), site), isFalse);
    });
    test('só caminhos do painel', () {
      expect(isPanelPath('/admin/ajuda'), isTrue);
      expect(isPanelPath('/admin'), isTrue);
      expect(isPanelPath('//evil.com/admin/'), isFalse);
      expect(isPanelPath('/termos'), isFalse);
      expect(isPanelPath('/administrador'), isFalse);
    });
  });

  group('redirecionamento', () {
    final me = AuthResponse.fromJson(fixture('login')).me;
    final complete = me.copyWith(signup: me.signup.copyWith(missing: []));

    String? go(String loc, SessionState s, {bool update = false}) =>
        redirectFor(location: loc, session: s, updateRequired: update);

    test('abrindo o app', () => expect(go('/home', SessionState.unknown), '/splash'));
    test('sem login vai para o login', () {
      expect(go('/home', SessionState.loggedOut), '/login');
      expect(go('/signup', SessionState.loggedOut), isNull);
      expect(go('/data', SessionState.loggedOut), isNull);
    });
    test('cadastro incompleto vai para completar', () {
      final s = SessionState(SessionStatus.loggedIn, me);
      expect(go('/home', s), '/complete-signup');
      expect(go('/complete-signup', s), isNull);
    });
    test('logado e completo vai para o início', () {
      final s = SessionState(SessionStatus.loggedIn, complete);
      expect(go('/login', s), '/home');
      expect(go('/offers', s), isNull);
    });
    test('sem internet ao abrir (sem /me) não trava no cadastro', () {
      expect(go('/home', const SessionState(SessionStatus.loggedIn)), isNull);
    });
    test('versão antiga pede atualização', () {
      expect(go('/home', SessionState(SessionStatus.loggedIn, complete), update: true), '/update');
    });
  });
}
