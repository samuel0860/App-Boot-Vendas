import 'package:achadinhopro/core/api/api_exception.dart';
import 'package:achadinhopro/data/models/offers.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  test('manda o token em toda chamada', () async {
    final t = makeApi({'GET /dashboard': (_) => (200, fixture('dashboard'))});
    await t.api.dashboard();
    expect(t.server.calls.single.headers['Authorization'], 'Bearer ap_teste_123');
  });

  test('configuração pública vai sem token', () async {
    final t = makeApi({'GET /app/config': (_) => (200, fixture('app_config'))});
    await t.api.appConfig();
    expect(t.server.calls.single.headers.containsKey('Authorization'), isFalse);
  });

  test('401: apaga o token e avisa a sessão', () async {
    final t = makeApi({'GET /bots': (_) => (401, apiError('unauthorized', 'Sua sessão expirou.'))});
    var expired = false;
    t.client.onUnauthorized = () => expired = true;
    await expectLater(t.api.bots(), throwsA(isA<ApiException>().having((e) => e.status, 'status', 401)));
    expect(expired, isTrue);
    expect(t.storage.token, isNull);
  });

  test('401 no login (senha errada) não apaga nada', () async {
    final t = makeApi({'POST /auth/login': (_) => (401, apiError('invalid_credentials', 'Usuário ou senha inválidos.'))});
    var expired = false;
    t.client.onUnauthorized = () => expired = true;
    await expectLater(
      t.api.login(email: 'a@b.com', password: 'x', device: 'teste'),
      throwsA(isA<ApiException>()
          .having((e) => e.code, 'code', 'invalid_credentials')
          .having((e) => e.message, 'message', 'Usuário ou senha inválidos.')),
    );
    expect(expired, isFalse);
    expect(t.storage.token, 'ap_teste_123');
  });

  test('2FA: login pede o código', () async {
    final t = makeApi({
      'POST /auth/login': (c) => (c.body as Map)['code'] == '123456'
          ? (200, fixture('login'))
          : (401, apiError('2fa_required', 'Digite o código.')),
    });
    await expectLater(t.api.login(email: 'a@b.com', password: 'x', device: 'teste'),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', '2fa_required')));
    final ok = await t.api.login(email: 'a@b.com', password: 'x', code: '123456', device: 'teste');
    expect(ok.token, 'ap_teste_123');
    expect((t.server.calls.first.body as Map)['username'], 'a@b.com');
  });

  test('403 signup_required: avisa o que falta', () async {
    final t = makeApi({
      'GET /dashboard': (_) => (403, apiError('signup_required', 'Complete seu cadastro.', {'missing': ['phone', 'terms']})),
    });
    List<String>? missing;
    t.client.onSignupRequired = (m) => missing = m;
    await expectLater(t.api.dashboard(), throwsA(isA<ApiException>().having((e) => e.code, 'code', 'signup_required')));
    expect(missing, ['phone', 'terms']);
    expect(t.storage.token, isNotNull);
  });

  test('422 signup_invalid traz a lista de erros', () async {
    final t = makeApi({
      'POST /auth/signup': (_) => (422, apiError('signup_invalid', 'Dados inválidos.', {'errors': ['CPF ou CNPJ inválido.']})),
    });
    await expectLater(
      t.api.createAccount(name: 'Ana', email: 'a@b.com', phone: '11912345678', document: '1', password: 'x', acceptTerms: true, device: 'teste'),
      throwsA(isA<ApiException>().having((e) => e.errors, 'errors', ['CPF ou CNPJ inválido.'])),
    );
  });

  test('422 do FastAPI (validação) vira mensagem simples', () async {
    final t = makeApi({
      'POST /signup': (_) => (422, {'detail': [{'loc': ['body', 'phone'], 'msg': 'too long'}]}),
    });
    await expectLater(t.api.completeSignup(phone: '1'),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', ApiException.validation)));
  });

  test('completar cadastro manda só os campos pedidos', () async {
    final t = makeApi({'POST /signup': (_) => (200, fixture('login')..remove('token'))});
    await t.api.completeSignup(phone: '(11) 91234-5678', acceptTerms: true);
    final body = t.server.calls.single.body as Map;
    expect(body.keys.toSet(), {'phone', 'accept_terms'});
  });

  test('criar conta com Apple não manda e-mail nem senha', () async {
    final t = makeApi({'POST /auth/signup': (_) => (201, fixture('login'))});
    await t.api.createAccount(
        name: 'Ana', phone: '11912345678', document: '52998224725', appleIdentityToken: 'jwt', acceptTerms: true, device: 'iPhone');
    final body = t.server.calls.single.body as Map;
    expect(body['apple_identity_token'], 'jwt');
    expect(body.containsKey('email'), isFalse);
    expect(body.containsKey('password'), isFalse);
  });

  test('ofertas: filtros na URL', () async {
    final t = makeApi({'GET /offers': (_) => (200, fixture('offers'))});
    final p = await t.api.offers(botId: 2, status: OfferStatus.failed, page: 3);
    expect(t.server.calls.single.query, {'bot': '2', 'status': 'failed', 'page': '3'});
    expect(p.items.single.price, Decimal.parse('49.90'));
  });

  test('ofertas sem bot: não manda o parâmetro', () async {
    final t = makeApi({'GET /offers': (_) => (200, fixture('offers'))});
    await t.api.offers(status: OfferStatus.waiting);
    expect(t.server.calls.single.query.containsKey('bot'), isFalse);
  });

  test('publicar, descartar e postar pelo link', () async {
    final t = makeApi({
      'POST /bots/1/offers/55/queue': (_) => (200, {'queued': true}),
      'POST /bots/1/offers/55/discard': (_) => (200, {'discarded': true}),
      'POST /offers/import': (_) => (200, {'offer_id': 55, 'bot_id': 1, 'queued': false, 'caption': '<b>Fone</b>', 'image_url': null, 'link': 'x', 'discount_pct': 50}),
    });
    await t.api.queueOffer(botId: 1, offerId: 55, target: PostTarget.telegram);
    expect((t.server.calls.last.body as Map)['target'], 'telegram');
    await t.api.discardOffer(botId: 1, offerId: 55);
    final r = await t.api.importOffer(botId: 1, link: ' https://s.shopee.com.br/x ');
    expect(r.offerId, 55);
    expect((t.server.calls.last.body as Map)['link'], 'https://s.shopee.com.br/x');
    expect((t.server.calls.last.body as Map)['target'], 'prepare');
  });

  test('409 no_targets ao ligar bot', () async {
    final t = makeApi({'POST /bots/1/toggle': (_) => (409, apiError('no_targets', 'Cadastre um destino.'))});
    await expectLater(t.api.toggleBot(1), throwsA(isA<ApiException>().having((e) => e.code, 'code', 'no_targets')));
  });

  test('web-session e exclusão de conta', () async {
    final t = makeApi({
      'POST /web-session': (c) => (200, {'url': 'https://bot.exemplo.com.br/admin/app-login?t=wl_1', 'expires_at': '2026-12-01T10:00:00+00:00'}),
      'POST /account/delete-request': (c) => (c.body as Map)['password'] == 'certa'
          ? (200, fixture('login')..remove('token'))
          : (422, apiError('invalid_password', 'Senha incorreta.')),
    });
    final s = await t.api.webSession('/admin/ajuda');
    expect(s.url, contains('/admin/app-login'));
    expect((t.server.calls.first.body as Map)['next'], '/admin/ajuda');
    await expectLater(t.api.requestAccountDeletion('errada'),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', 'invalid_password')));
    final me = await t.api.requestAccountDeletion('certa');
    expect(me.user.id, 7);
  });

  test('sem resposta do servidor = sem internet', () {
    final e = ApiException.fromResponse(503, null);
    expect(e.code, ApiException.server);
    expect(const ApiException(code: ApiException.offline, message: '').isOffline, isTrue);
  });
}
