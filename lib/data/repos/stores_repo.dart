import '../../core/api/api_client.dart';
import '../api_repository.dart';
import '../models/account_settings.dart';
import '../models/stats.dart';
import '../models/stores.dart';

/// Lojas e APIs, estatísticas, histórico, Minha conta (completa) e acessos — api/v1_stores.py.
extension StoresApi on ApiRepository {
  // ------------------------------------------------------------------ lojas
  Future<StoresResponse> stores() => client.get('/stores', (d) => StoresResponse.fromJson(asMap(d)));

  /// Só os campos enviados mudam. Segredo vazio mantém o atual.
  Future<String> saveStore(String key, Map<String, Object?> values) =>
      client.post('/stores/$key', (d) => '${asMap(d)['message'] ?? 'Salvo.'}', body: values);

  Future<StoreTestResult> testStore(String key) =>
      client.post('/stores/$key/test', (d) => StoreTestResult.fromJson(asMap(d)));

  /// Link de 60 s para conectar a conta (abre no navegador).
  Future<String> connectStore(String key) => client.post('/stores/$key/connect', (d) => '${asMap(d)['url']}');

  Future<String> sendStoreCode(String key, String code) =>
      client.post('/stores/$key/code', (d) => '${asMap(d)['message'] ?? 'Conectado.'}', body: {'code': code.trim()});

  Future<String> disconnectStore(String key) =>
      client.post('/stores/$key/disconnect', (d) => '${asMap(d)['message'] ?? 'Desconectado.'}');

  // ------------------------------------------------------------------ estatísticas e histórico
  Future<OfferStats> stats({int? botId, int days = 30}) => client.get('/stats', (d) => OfferStats.fromJson(asMap(d)),
      query: {'days': days, 'bot': ?botId});

  Future<String> refreshShopee({int days = 30}) =>
      client.post('/stats/shopee-refresh?days=$days', (d) => '${asMap(d)['message'] ?? 'Relatório atualizado.'}');

  Future<HistoryPage> history({String? action, int page = 1}) =>
      client.get('/history', (d) => HistoryPage.fromJson(asMap(d)), query: {
        'page': page,
        if (action != null && action.isNotEmpty) 'action': action,
      });

  // ------------------------------------------------------------------ Minha conta (completa)
  Future<AccountSettings> accountSettings() => client.get('/account', (d) => AccountSettings.fromJson(asMap(d)));

  Future<String> changePassword({required String current, required String newPassword}) => client.post(
      '/account/password', (d) => '${asMap(d)['message'] ?? 'Senha trocada.'}',
      body: {'current_password': current, 'new_password': newPassword});

  Future<AccountSettings> updateAccountData({String? name, String? phone, String? document}) => client.patch(
      '/account/data', (d) => AccountSettings.fromJson(asMap(d)),
      body: {'name': ?name, 'phone': ?phone, 'document': ?document});

  Future<TwoFactorSetup> twoFactorSetup() =>
      client.post('/account/2fa/setup', (d) => TwoFactorSetup.fromJson(asMap(d)));

  Future<String> twoFactorConfirm(String setupToken, String code) => client.post(
      '/account/2fa/confirm', (d) => '${asMap(d)['message'] ?? 'Verificação ligada.'}',
      body: {'setup_token': setupToken, 'code': code});

  Future<String> twoFactorDisable({required String password, required String code}) => client.post(
      '/account/2fa/disable', (d) => '${asMap(d)['message'] ?? 'Verificação desligada.'}',
      body: {'password': password, 'code': code});

  Future<String> linkGoogle(String idToken) =>
      client.post('/account/google', (d) => '${asMap(d)['message'] ?? 'Google conectado.'}', body: {'id_token': idToken});

  Future<String> unlinkGoogle() =>
      client.deleteWith('/account/google', (d) => d is Map ? '${d['message'] ?? 'Google desconectado.'}' : 'Google desconectado.');

  Future<AccountSettings> telegramLinkCode() =>
      client.post('/account/telegram/code', (d) => AccountSettings.fromJson(asMap(d)));

  Future<void> telegramUnlink(int id) => client.delete('/account/telegram/$id');

  Future<AccountSettings> saveAlerts({required bool enabled, required int hour}) => client.put(
      '/account/alerts', (d) => AccountSettings.fromJson(asMap(d)),
      body: {'alerts_enabled': enabled, 'daily_summary_hour': hour});

  // ------------------------------------------------------------------ acessos
  Future<AdminsResponse> admins() => client.get('/admins', (d) => AdminsResponse.fromJson(asMap(d)));

  Future<AdminAccess> createAdmin({required String username, required String email, required String password, required bool superuser}) =>
      client.post('/admins', (d) => AdminAccess.fromJson(asMap(d)),
          body: {'username': username.trim(), 'email': email.trim(), 'password': password, 'is_superuser': superuser});

  Future<AdminAccess> setAdminActive(int id, bool active) =>
      client.patch('/admins/$id', (d) => AdminAccess.fromJson(asMap(d)), body: {'is_active': active});
}
