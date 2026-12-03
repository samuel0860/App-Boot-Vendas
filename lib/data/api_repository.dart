import '../core/api/api_client.dart';
import 'models/bots.dart';
import 'models/dashboard.dart';
import 'models/finance.dart';
import 'models/me.dart';
import 'models/misc.dart';
import 'models/offers.dart';
import 'models/plans.dart';

/// Todas as chamadas da API v1 (contrato em Boot-Telegram/docs/API.md).
class ApiRepository {
  ApiRepository(this.client);

  final ApiClient client;

  static AuthResponse _auth(Object? d) => AuthResponse.fromJson(asMap(d));
  static Me _me(Object? d) => Me.fromJson(asMap(d));

  // ---------------------------------------------------------------- login
  Future<AuthResponse> login({required String email, required String password, String? code, required String device}) =>
      client.post('/auth/login', _auth, body: {
        'username': email.trim(),
        'password': password,
        if (code != null && code.isNotEmpty) 'code': code,
        'device': device,
      });

  Future<AuthResponse> loginGoogle({required String idToken, String? code, required String device}) =>
      client.post('/auth/google', _auth, body: {
        'id_token': idToken,
        if (code != null && code.isNotEmpty) 'code': code,
        'device': device,
      });

  Future<AuthResponse> loginApple({required String identityToken, String? name, String? code, required String device}) =>
      client.post('/auth/apple', _auth, body: {
        'identity_token': identityToken,
        if (name != null && name.isNotEmpty) 'name': name,
        if (code != null && code.isNotEmpty) 'code': code,
        'device': device,
      });

  /// Criar conta (plano Grátis). Com Google/Apple, `email` e `password` não são enviados.
  Future<AuthResponse> createAccount({
    required String name,
    String? email,
    required String phone,
    required String document,
    String? password,
    String? googleIdToken,
    String? appleIdentityToken,
    required bool acceptTerms,
    required String device,
  }) =>
      client.post('/auth/signup', _auth, body: {
        'name': name.trim(),
        'email': ?email?.trim(),
        'phone': phone,
        'document': document,
        'password': ?password,
        'id_token': ?googleIdToken,
        'apple_identity_token': ?appleIdentityToken,
        'accept_terms': acceptTerms,
        'device': device,
      });

  Future<String> forgotPassword(String email) => client.post('/auth/forgot',
      (d) => (d is Map ? d['message'] : null)?.toString() ?? 'Se existir uma conta com esse e-mail, o link chega em instantes.',
      body: {'email': email.trim()});

  Future<void> logout() => client.post('/auth/logout', (_) {});

  // ---------------------------------------------------------------- notificações (push)
  /// `platform`: `android` ou `ios`.
  Future<void> registerPush(String token, String platform) =>
      client.post('/push/register', (_) {}, body: {'token': token, 'platform': platform});

  Future<void> unregisterPush(String token) => client.deleteWith('/push/register', (_) {}, body: {'token': token});

  /// `enabled`: o servidor tem o push ligado. `sent`: quantos aparelhos receberam o teste.
  Future<({bool enabled, int sent})> pushTest() => client.post('/push/test', (d) {
        final m = d is Map ? d : const {};
        return (enabled: m['enabled'] == true, sent: (m['sent'] as num?)?.toInt() ?? 0);
      });

  // ---------------------------------------------------------------- conta
  Future<Me> me() => client.get('/me', _me);

  /// Completa o cadastro. Mande só os campos que faltam.
  Future<Me> completeSignup({String? name, String? phone, String? document, bool acceptTerms = false}) =>
      client.post('/signup', _me, body: {
        'name': ?name?.trim(),
        'phone': ?phone,
        'document': ?document,
        'accept_terms': acceptTerms,
      });

  Future<PlansResponse> plans() => client.get('/plans', (d) => PlansResponse.fromJson(asMap(d)));

  Future<Map<String, dynamic>> accountExport() => client.get('/account/export', asMap);

  Future<List<Device>> devices() => client.get('/devices',
      (d) => (asMap(d)['items'] as List).map((e) => Device.fromJson(Map<String, dynamic>.from(e as Map))).toList());

  Future<void> revokeDevice(int id) => client.delete('/devices/$id');

  Future<Me> requestAccountDeletion(String password) =>
      client.post('/account/delete-request', _me, body: {'password': password});

  Future<Me> cancelAccountDeletion() => client.post('/account/delete-request/cancel', _me);

  // ---------------------------------------------------------------- painel
  Future<Dashboard> dashboard() => client.get('/dashboard', (d) => Dashboard.fromJson(asMap(d)));

  /// `period`: hoje, 7, 30, mes ou 90.
  Future<Finance> finance(String period) =>
      client.get('/finance', (d) => Finance.fromJson(asMap(d)), query: {'period': period});

  // ---------------------------------------------------------------- bots e ofertas
  Future<BotsResponse> bots() => client.get('/bots', (d) => BotsResponse.fromJson(asMap(d)));

  Future<bool> toggleBot(int id) =>
      client.post('/bots/$id/toggle', (d) => asMap(d)['is_active'] as bool? ?? false);

  Future<OffersPage> offers({int? botId, required OfferStatus status, int page = 1}) =>
      client.get('/offers', (d) => OffersPage.fromJson(asMap(d)), query: {
        'bot': ?botId,
        'status': status.api,
        'page': page,
      });

  /// Postar pelo link. `target` = prepare (só prepara), both, telegram ou whatsapp.
  Future<ImportResult> importOffer({
    required int botId,
    required String link,
    String headline = '',
    String coupon = '',
    String target = 'prepare',
  }) =>
      client.post('/offers/import', (d) => ImportResult.fromJson(asMap(d)), body: {
        'bot_id': botId,
        'link': link.trim(),
        'headline': headline.trim(),
        'coupon': coupon.trim(),
        'target': target,
      });

  Future<void> queueOffer({required int botId, required int offerId, PostTarget target = PostTarget.both}) =>
      client.post('/bots/$botId/offers/$offerId/queue', (_) {}, body: {'target': target.api});

  Future<void> discardOffer({required int botId, required int offerId}) =>
      client.post('/bots/$botId/offers/$offerId/discard', (_) {});

  // ---------------------------------------------------------------- app
  Future<AppConfig> appConfig() =>
      client.get('/app/config', (d) => AppConfig.fromJson(asMap(d)), public: true);

  /// Link de uso único (60 s) para abrir o painel já logado em [next] (`/admin/...`).
  Future<WebSession> webSession(String next) =>
      client.post('/web-session', (d) => WebSession.fromJson(asMap(d)), body: {'next': next});
}
