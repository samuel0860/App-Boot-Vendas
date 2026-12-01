import '../../core/api/api_client.dart';
import '../../features/bots/bot_models.dart';
import '../api_repository.dart';
import '../models/offers.dart';
import '../models/stores.dart';

/// Configuração completa dos bots de ofertas — api/v1_bots.py.
extension BotsApi on ApiRepository {
  Future<BotOptions> botOptions() => client.get('/bots/options', (d) => BotOptions(asMap(d)));

  Future<BotDetail> bot(int id, {bool whatsapp = false}) =>
      client.get('/bots/$id', (d) => BotDetail(asMap(d)), query: {if (whatsapp) 'whatsapp': 1});

  /// Ações que respondem `{message, bot}`.
  static BotChange _change(Object? d) {
    final m = asMap(d);
    return BotChange('${m['message'] ?? 'Salvo.'}', m['bot'] is Map ? BotDetail(Map<String, dynamic>.from(m['bot'] as Map)) : null);
  }

  Future<BotChange> createBot(String name) => client.post('/bots', _change, body: {'name': name.trim()});

  Future<BotChange> renameBot(int id, String name) => client.patch('/bots/$id', _change, body: {'name': name.trim()});

  Future<BotChange> copyBot(int id, {required int sourceId, required List<String> groups}) =>
      client.post('/bots/$id/copy', _change, body: {'source_id': sourceId, 'groups': groups});

  Future<String> deleteBot(int id, String confirmName) =>
      client.post('/bots/$id/delete', (d) => '${asMap(d)['message'] ?? 'Bot excluído.'}', body: {'confirm_name': confirmName});

  Future<String> pauseAll() => client.post('/bots/pause-all', (d) => '${asMap(d)['message'] ?? 'Bots pausados.'}');

  Future<String> resumeAll() => client.post('/bots/resume-all', (d) => '${asMap(d)['message'] ?? 'Bots retomados.'}');

  Future<BotChange> saveSearch(int id, Map<String, Object?> changed) => client.patch('/bots/$id/search', _change, body: changed);

  Future<BotChange> saveTemplate(int id, {String? template, String? headline, String? footer, bool reset = false}) =>
      client.patch('/bots/$id/template', _change, body: {
        'template': ?template,
        'default_headline': ?headline,
        'footer': ?footer,
        if (reset) 'reset': true,
      });

  Future<TemplatePreview> previewTemplate(int id, {String? template, String? headline, String? footer}) =>
      client.post('/bots/$id/template/preview', (d) => TemplatePreview(asMap(d)), body: {
        'template': ?template,
        'default_headline': ?headline,
        'footer': ?footer,
      });

  Future<BotChange> setTelegramToken(int id, String token) =>
      client.put('/bots/$id/telegram/token', _change, body: {'token': token.trim()});

  Future<BotChange> removeTelegramToken(int id) => client.deleteWith('/bots/$id/telegram/token', _change);

  Future<BotChange> addTarget(int id, {required String targetId, String? name}) => client.post('/bots/$id/targets', _change,
      body: {'target_id': targetId.trim(), if (name != null && name.trim().isNotEmpty) 'name': name.trim()});

  Future<BotChange> toggleTarget(int id, int targetId) => client.post('/bots/$id/targets/$targetId/toggle', _change);

  Future<BotChange> removeTarget(int id, int targetId) => client.deleteWith('/bots/$id/targets/$targetId', _change);

  Future<StoreTestResult> testBot(int id) => client.post('/bots/$id/test', (d) => StoreTestResult.fromJson(asMap(d)));

  Future<RunResult> runBot(int id) => client.post('/bots/$id/run', (d) => RunResult(asMap(d)));

  // ------------------------------------------------------------------ ofertas
  Future<(String, Offer)> restoreOffer(int botId, int offerId) =>
      client.post('/bots/$botId/offers/$offerId/restore', (d) {
        final m = asMap(d);
        return ('${m['message'] ?? 'Oferta restaurada.'}', Offer.fromJson(Map<String, dynamic>.from(m['offer'] as Map)));
      });

  /// Campo null não muda; "" apaga.
  Future<(String, Map<String, dynamic>)> editOffer(int botId, int offerId, {String? affiliateUrl, String? headline, String? coupon}) =>
      client.patch('/bots/$botId/offers/$offerId', (d) {
        final m = asMap(d);
        return ('${m['message'] ?? 'Oferta salva.'}', Map<String, dynamic>.from(m['offer'] as Map? ?? const {}));
      }, body: {'affiliate_url': ?affiliateUrl, 'headline': ?headline, 'coupon': ?coupon});

  // ------------------------------------------------------------------ WhatsApp
  Future<WhatsappInfo> whatsapp(int id, {bool newQr = false}) =>
      client.get('/bots/$id/whatsapp', (d) => WhatsappInfo(asMap(d)), query: {if (newQr) 'qr': 1});

  Future<WhatsappInfo> whatsappConnect(int id) => client.post('/bots/$id/whatsapp/connect', (d) => WhatsappInfo(asMap(d)));

  Future<BotChange> whatsappGroups(int id, List<String> groupIds) =>
      client.put('/bots/$id/whatsapp/groups', _change, body: {'group_ids': groupIds});

  Future<BotChange> whatsappSettings(int id, Map<String, Object?> changed) =>
      client.patch('/bots/$id/whatsapp/settings', _change, body: changed);

  Future<BotChange> whatsappToggle(int id) => client.post('/bots/$id/whatsapp/toggle', _change);

  Future<String> whatsappTest(int id, String groupId) =>
      client.post('/bots/$id/whatsapp/test', (d) => '${asMap(d)['message'] ?? 'Teste enviado.'}', body: {'group_id': groupId});

  Future<BotChange> whatsappWarmupReset(int id) => client.post('/bots/$id/whatsapp/warmup/reset', _change);

  Future<BotChange> whatsappLogout(int id) => client.post('/bots/$id/whatsapp/logout', _change);
}
