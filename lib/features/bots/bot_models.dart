// Modelos da configuração completa dos bots (GET /bots/{id}, GET /bots/options...).
// Classes simples sobre o JSON: o formato é grande e quase tudo é só exibido ou reenviado.

Map<String, dynamic> _map(Object? v) => v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

List<Map<String, dynamic>> _list(Object? v) =>
    v is List ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList() : const [];

List<String> _strings(Object? v) => v is List ? v.map((e) => '$e').toList() : const [];

int _int(Object? v, [int fallback = 0]) => v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? fallback;

DateTime? _date(Object? v) => v is String ? DateTime.tryParse(v) : null;

String? _str(Object? v) => v == null ? null : '$v';

/// Resposta das ações que mudam o bot: `{message, bot}`.
class BotChange {
  const BotChange(this.message, this.bot);
  final String message;
  final BotDetail? bot;
}

/// Opção com valor, rótulo e ajuda (modos, ordenações...).
class Choice {
  const Choice(this.value, this.label, [this.help]);
  final String value;
  final String label;
  final String? help;

  factory Choice.fromJson(Map<String, dynamic> j) =>
      Choice('${j['value'] ?? j['key'] ?? j['id'] ?? ''}', '${j['label'] ?? j['name'] ?? j['value'] ?? ''}', _str(j['help'] ?? j['description']));
}

/// Um campo numérico/texto com rótulo, unidade, limites e ajuda (de options.fields).
class FieldSpec {
  const FieldSpec(this.key, this.raw);
  final String key;
  final Map<String, dynamic> raw;

  String get label => '${raw['label'] ?? key}';
  String? get unit => _str(raw['unit']);
  String? get help => (raw['help'] == null || '${raw['help']}'.isEmpty) ? null : '${raw['help']}';
  String? get placeholder => _str(raw['placeholder']);
  Object? get min => raw['min'];
  Object? get max => raw['max'];
  Object? get defaultValue => raw['default'];
  int? get maxItems => raw['max_items'] == null ? null : _int(raw['max_items']);
  int? get maxChars => raw['max_chars'] == null ? null : _int(raw['max_chars']);
  int? get maxLength => raw['max_length'] == null ? null : _int(raw['max_length']);
  String? get pattern => _str(raw['pattern']);
  List<String> get values => _strings(raw['values']);

  static Map<String, FieldSpec> group(Object? v) => _map(v).map((k, e) => MapEntry(k, FieldSpec(k, _map(e))));
}

class StoreOption {
  const StoreOption(this.raw);
  final Map<String, dynamic> raw;
  String get key => '${raw['key']}';
  String get name => '${raw['name'] ?? raw['label'] ?? key}';
  bool get accountReady => raw['account_ready'] == true;
  String? get missingMessage => _str(raw['missing_message']);
}

/// GET /bots/options — listas, limites e textos dos formulários.
class BotOptions {
  BotOptions(this.raw);
  final Map<String, dynamic> raw;

  bool get canEdit => raw['can_edit'] == true;
  Map<String, dynamic> get plan => _map(raw['plan']);
  bool get planWhatsapp => plan['whatsapp'] == true;

  Map<String, dynamic> get _bots => _map(raw['bots']);
  bool get canCreate => _bots['can_create'] == true;
  String? get limitMessage => _str(_bots['limit_message']);
  int get nameMaxLength => _int(_bots['name_max_length'], 80);
  int get botCount => _int(_bots['count']);
  int? get botMax => _bots['max'] == null ? null : _int(_bots['max']);

  List<StoreOption> get stores => _list(raw['stores']).map(StoreOption.new).toList();
  List<Choice> get mlCategories => _list(raw['ml_categories']).map(Choice.fromJson).toList();
  List<Choice> get modes => _list(raw['modes']).map(Choice.fromJson).toList();
  List<Choice> get rankBy => _list(raw['rank_by']).map(Choice.fromJson).toList();
  List<Choice> sorts(String store) => _list(_map(raw['sorts'])[store]).map(Choice.fromJson).toList();

  Map<String, dynamic> get _fields => _map(raw['fields']);
  Map<String, dynamic> get _search => _map(_fields['search']);
  Map<String, FieldSpec> get intFields => FieldSpec.group(_search['int']);
  Map<String, FieldSpec> get priceFields => FieldSpec.group(_search['price']);
  Map<String, FieldSpec> get boolFields => FieldSpec.group(_search['bool']);
  Map<String, FieldSpec> get listFields => FieldSpec.group(_search['list']);
  Map<String, FieldSpec> get choiceFields => FieldSpec.group(_search['choice']);
  FieldSpec get activeHours => FieldSpec('active_hours', _map(_search['active_hours']));
  Map<String, FieldSpec> get whatsappFields => FieldSpec.group(_fields['whatsapp']);
  Map<String, FieldSpec> get templateFields => FieldSpec.group(_fields['template']);

  /// Opções de uma escolha (modo, ordenação...) com rótulo.
  List<Choice> choicesFor(String key) {
    final labeled = switch (key) {
      'mode' => modes,
      'rank_by' => rankBy,
      'shopee_sort' => sorts('shopee'),
      'amazon_sort' => sorts('amazon'),
      'tiktok_sort' => sorts('tiktok'),
      _ => const <Choice>[],
    };
    if (labeled.isNotEmpty) return labeled;
    return [for (final v in choiceFields[key]?.values ?? const <String>[]) Choice(v, v)];
  }

  Map<String, dynamic> get template => _map(raw['template']);
  String get defaultTemplate => '${template['default_template'] ?? ''}';
  List<({String token, String name, String description})> get placeholders => [
        for (final p in _list(template['placeholders']))
          (token: '${p['token'] ?? '{${p['name']}}'}', name: '${p['name'] ?? ''}', description: '${p['description'] ?? ''}'),
      ];
  List<({String syntax, String label})> get formatting =>
      [for (final f in _list(template['formatting'])) (syntax: '${f['syntax'] ?? ''}', label: '${f['label'] ?? ''}')];
  List<String> get templateRules => _strings(template['rules']);

  List<({String key, String label, bool isDefault})> get copyGroups => [
        for (final g in _list(raw['copy_groups'])) (key: '${g['key']}', label: '${g['label'] ?? g['key']}', isDefault: g['default'] == true),
      ];

  Map<String, dynamic> get telegram => _map(raw['telegram']);
  List<String> get tokenSteps => _strings(telegram['token_steps']);
  String? get botfatherUrl => _str(telegram['botfather_url']);
  String? get targetHelp => _str(telegram['target_help']);
  String? get targetExample => _str(telegram['target_example']);
  String? get tokenExample => _str(telegram['token_example']);

  Map<String, dynamic> get whatsapp => _map(raw['whatsapp']);
  List<String> get connectSteps => _strings(whatsapp['connect_steps']);
  int get pollSeconds => _int(whatsapp['poll_seconds'], 3);
  int get qrRefreshSeconds => _int(whatsapp['qr_refresh_seconds'], 20);
  int get maxGroups => _int(whatsapp['max_groups'], 20);
  String? get whatsappHelp => _str(whatsapp['help']);

  Map<String, dynamic> get offerFields => _map(raw['offer_fields']);
  String? help(String key) => _str(_map(raw['help'])[key]);
}

class BotTarget {
  const BotTarget(this.raw);
  final Map<String, dynamic> raw;
  int get id => _int(raw['id']);
  String get targetId => '${raw['target_id'] ?? ''}';
  String get name => '${raw['name'] ?? targetId}';
  bool get isActive => raw['is_active'] != false;
}

class FlowBlock {
  const FlowBlock(this.raw);
  final Map<String, dynamic> raw;
  String get key => '${raw['key'] ?? ''}';
  String get title => '${raw['title'] ?? ''}';
  String? get subtitle => _str(raw['subtitle']);
  String get icon => '${raw['icon'] ?? ''}';

  /// ok, warn, off, lock
  String get status => '${raw['status'] ?? 'off'}';
  List<String> get lines => _strings(raw['lines']);
  String? get hint => (raw['hint'] == null || '${raw['hint']}'.isEmpty) ? null : '${raw['hint']}';
  String? get section => _str(raw['section']);
}

class ChecklistItem {
  const ChecklistItem(this.raw);
  final Map<String, dynamic> raw;
  String get label => '${raw['label'] ?? ''}';
  bool get done => raw['done'] == true;
  bool get optional => raw['optional'] == true;
  String? get section => _str(raw['section']);
}

/// Situação ao vivo do número (GET /bots/{id}/whatsapp, connect).
class WhatsappConnection {
  const WhatsappConnection(this.raw);
  final Map<String, dynamic> raw;

  /// open, connecting, close, missing, unknown
  String get state => '${raw['state'] ?? 'unknown'}';
  String get stateLabel => '${raw['state_label'] ?? state}';
  bool get connected => raw['connected'] == true || state == 'open';
  String? get number => _str(raw['number']);
  String? get qrImage => _str(raw['qr_image']);
  bool get waitingQr => raw['waiting_qr'] == true;
  String? get error => _str(raw['error']);
  int get pollSeconds => _int(raw['poll_seconds'], 3);
  int get qrRefreshSeconds => _int(raw['qr_refresh_seconds'], 20);
  List<({String id, String name, int? size, bool selected})> get availableGroups => [
        for (final g in _list(raw['available_groups']))
          (id: '${g['id']}', name: '${g['name'] ?? g['id']}', size: g['size'] == null ? null : _int(g['size']), selected: g['selected'] == true),
      ];
}

/// Bloco `whatsapp` do detalhe (e resposta de /whatsapp e /whatsapp/connect).
class WhatsappInfo {
  WhatsappInfo(this.raw);
  final Map<String, dynamic> raw;

  bool get availableInPlan => raw['available_in_plan'] != false;
  bool get enabled => raw['enabled'] == true;
  bool get ready => raw['ready'] == true;
  DateTime? get startedAt => _date(raw['started_at']);
  List<BotTarget> get groups => _list(raw['groups']).map(BotTarget.new).toList();
  Map<String, dynamic> get settings => _map(raw['settings']);
  Map<String, dynamic> get limits => _map(raw['limits']);
  WhatsappConnection? get connection => raw['connection'] is Map ? WhatsappConnection(_map(raw['connection'])) : null;
}

/// GET /bots/{id}
class BotDetail {
  BotDetail(this.raw);
  final Map<String, dynamic> raw;

  int get id => _int(raw['id']);
  String get name => '${raw['name'] ?? ''}';
  bool get isActive => raw['is_active'] == true;
  bool get canEdit => raw['can_edit'] == true;

  Map<String, dynamic> get status => _map(raw['status']);
  String get level => '${status['level'] ?? 'off'}';
  String get levelLabel => '${status['level_label'] ?? ''}';
  String get statusLabel => '${status['label'] ?? ''}';
  String? get statusHint => _str(status['hint']);
  List<String> get problems => _strings(status['problems']);
  bool get pausedByAll => status['paused_by_all'] == true;
  bool get offersModuleOnline => status['offers_module_online'] != false;
  DateTime? get lastPostAt => _date(status['last_post_at']);
  DateTime? get nextSearchAt => _date(status['next_search_at']);
  Map<String, dynamic>? get lastSearch => status['last_search'] is Map ? _map(status['last_search']) : null;

  Map<String, dynamic> get stats => _map(raw['stats']);
  int stat(String key) => _int(stats[key]);

  Map<String, dynamic> get setup => _map(raw['setup']);
  int get setupDone => _int(setup['done']);
  int get setupRequired => _int(setup['required']);
  List<ChecklistItem> get checklist => _list(raw['checklist']).map(ChecklistItem.new).toList();

  Map<String, dynamic> get flow => _map(raw['flow']);
  List<FlowBlock> get flowChain => _list(flow['chain']).map(FlowBlock.new).toList();
  List<FlowBlock> get flowOutputs => _list(flow['outputs']).map(FlowBlock.new).toList();

  /// Lojas do bloco "Lojas" do fluxograma: key, name, short, label, on, ready.
  List<Map<String, dynamic>> get flowStores => _list(flow['stores']);

  /// Mesma regra do site: ligado e sem nenhum bloco pendente (o Telegram precisa estar ok).
  bool get flowRunning {
    final chain = flowChain;
    final telegram = flowOutputs.where((b) => b.key == 'telegram');
    return isActive &&
        chain.skip(1).every((b) => b.status == 'ok' || b.status == 'off') &&
        telegram.isNotEmpty &&
        telegram.first.status == 'ok';
  }

  /// Lojas neste bot: key, name, enabled, account_ready, missing_message.
  List<Map<String, dynamic>> get stores => _list(raw['stores']);

  Map<String, dynamic> get search => _map(raw['search']);

  Map<String, dynamic> get template => _map(raw['template']);
  String get templateText => '${template['template'] ?? ''}';
  bool get templateIsDefault => template['is_default'] == true;
  String get defaultHeadline => '${template['default_headline'] ?? ''}';
  String get footer => '${template['footer'] ?? ''}';
  TemplatePreview get preview => TemplatePreview(_map(template['preview']));

  Map<String, dynamic> get telegram => _map(raw['telegram']);
  bool get telegramConnected => telegram['connected'] == true;
  String? get telegramUsername => _str(telegram['username']);
  String? get telegramLink => _str(telegram['link']);
  String? get tokenMasked => _str(telegram['token_masked']);
  List<BotTarget> get targets => _list(telegram['targets']).map(BotTarget.new).toList();
  List<({String id, String title, String? type, bool canPost})> get seenChats => [
        for (final c in _list(telegram['seen_chats']))
          (id: '${c['id']}', title: '${c['title'] ?? c['id']}', type: _str(c['type']), canPost: c['can_post'] != false),
      ];

  WhatsappInfo get whatsapp => WhatsappInfo(_map(raw['whatsapp']));

  List<({int id, String name})> get copySources =>
      [for (final s in _list(raw['copy_sources'])) (id: _int(s['id']), name: '${s['name'] ?? ''}')];

  /// Troca só o bloco do WhatsApp (depois de consultar a situação).
  BotDetail withWhatsapp(WhatsappInfo info) => BotDetail({...raw, 'whatsapp': info.raw});
}

class TemplatePreview {
  TemplatePreview(this.raw);
  final Map<String, dynamic> raw;
  List<String> get errors => _strings(raw['errors']);
  String get telegramHtml => '${raw['telegram_html'] ?? ''}';
  String get whatsappText => '${raw['whatsapp_text'] ?? ''}';
}

/// Resultado de "Buscar agora".
class RunResult {
  RunResult(this.raw);
  final Map<String, dynamic> raw;

  /// ok, warn, error
  String get kind => '${raw['kind'] ?? 'ok'}';
  String get message => '${raw['message'] ?? ''}';
  String? get summary => _str(raw['summary']);
  List<String> get errors => _strings(raw['errors']);
}
