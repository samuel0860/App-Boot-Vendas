import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_exception.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';
import 'bot_models.dart';
import 'bot_screen.dart';
import 'bots_screen.dart';

/// Como os campos aparecem na tela (só a arrumação; rótulos, limites e ajuda vêm da API).
/// Campo que a API mandar e não estiver aqui vai para "Outros ajustes".
const _sections = <(String, String?, List<String>)>[
  ('Como publica', null, ['mode', 'interval_minutes', 'max_posts_per_cycle', 'spacing_seconds', 'no_repeat_days', 'repost_min_drop', 'diverse', 'diverse_hours', 'rank_by', 'active_hours']),
  ('Filtros', null, ['min_discount', 'min_price', 'max_price', 'blocked_words', 'skip_fake']),
  ('Mercado Livre', 'mercadolivre', ['categories', 'keywords', 'ml_require_affiliate']),
  ('Shopee', 'shopee', ['shopee_keywords', 'shopee_categories', 'shopee_sort', 'track_links']),
  ('Amazon', 'amazon', ['amazon_keywords', 'amazon_nodes', 'amazon_sort']),
  ('TikTok Shop', 'tiktok', ['tiktok_keywords', 'tiktok_sort', 'tiktok_min_commission']),
];

String _listText(Object? v) => v is List ? v.join(', ') : (v == null ? '' : '$v');

List<String> _splitList(String text) =>
    text.split(RegExp(r'[,\n]')).map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

String _priceText(Object? v) => v == null ? '' : '$v'.replaceAll('.', ',');

/// Busca e filtros: monta o formulário a partir de options.fields.search e envia só o que mudou.
class BotSearchTab extends ConsumerStatefulWidget {
  const BotSearchTab({super.key, required this.botId});

  final int botId;

  @override
  ConsumerState<BotSearchTab> createState() => _BotSearchTabState();
}

class _BotSearchTabState extends ConsumerState<BotSearchTab> with AutomaticKeepAliveClientMixin {
  final _text = <String, TextEditingController>{};
  final _values = <String, Object?>{};
  Map<String, bool> _stores = {};
  Map<String, dynamic> _original = const {};
  Map<String, String> _errors = const {};
  bool _busy = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    for (final c in _text.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _load(BotDetail bot, BotOptions o) {
    _original = Map.of(bot.search);
    final s = bot.search;
    _stores = {for (final e in (s['stores'] as Map? ?? const {}).entries) '${e.key}': e.value == true};
    for (final k in [...o.intFields.keys, ...o.priceFields.keys, ...o.listFields.keys, 'active_hours']) {
      if (k == 'categories') continue;
      final c = _text[k] ??= TextEditingController();
      c.text = o.priceFields.containsKey(k) ? _priceText(s[k]) : (o.listFields.containsKey(k) ? _listText(s[k]) : '${s[k] ?? ''}');
    }
    final known = o.mlCategories.map((e) => e.value).toSet();
    final cats = (s['categories'] as List? ?? const []).map((e) => '$e').toList();
    _values['categories'] = cats.where(known.contains).toSet();
    (_text['categories_extra'] ??= TextEditingController()).text = cats.where((c) => !known.contains(c)).join(', ');
    for (final k in o.boolFields.keys) {
      _values[k] = s[k] == true;
    }
    for (final k in o.choiceFields.keys) {
      _values[k] = s[k]?.toString();
    }
  }

  Map<String, Object?> _changed(BotOptions o) {
    final out = <String, Object?>{};
    final origStores = {for (final e in (_original['stores'] as Map? ?? const {}).entries) '${e.key}': e.value == true};
    final storeDiff = {for (final e in _stores.entries) if (origStores[e.key] != e.value) e.key: e.value};
    if (storeDiff.isNotEmpty) out['stores'] = storeDiff;
    for (final k in o.intFields.keys) {
      final v = int.tryParse(_text[k]!.text.trim());
      if (v != null && v != (_original[k] as num?)?.toInt()) out[k] = v;
      if (v == null && _text[k]!.text.trim().isNotEmpty) out[k] = _text[k]!.text.trim(); // a API explica o erro
    }
    for (final k in o.priceFields.keys) {
      final v = _text[k]!.text.trim().replaceAll('.', '').replaceAll(',', '.');
      final orig = '${_original[k] ?? ''}';
      if (v.isNotEmpty && (double.tryParse(v) != double.tryParse(orig))) out[k] = v;
    }
    for (final k in o.listFields.keys) {
      if (k == 'categories') continue;
      final v = _splitList(_text[k]!.text);
      final orig = (_original[k] as List? ?? const []).map((e) => '$e').toList();
      if (v.join('|') != orig.join('|')) out[k] = v;
    }
    if (o.listFields.containsKey('categories')) {
      final chosen = [...(_values['categories'] as Set<String>), ..._splitList(_text['categories_extra']!.text)];
      final orig = (_original['categories'] as List? ?? const []).map((e) => '$e').toList();
      if ((chosen.toSet()..removeAll(orig)).isNotEmpty || (orig.toSet()..removeAll(chosen)).isNotEmpty) out['categories'] = chosen;
    }
    final hours = _text['active_hours']!.text.trim();
    if (hours != '${_original['active_hours'] ?? ''}') out['active_hours'] = hours;
    for (final k in [...o.boolFields.keys, ...o.choiceFields.keys]) {
      if (_values[k] != null && _values[k] != (o.boolFields.containsKey(k) ? _original[k] == true : _original[k]?.toString())) {
        out[k] = _values[k];
      }
    }
    return out;
  }

  Future<void> _save(BotOptions o) async {
    final changed = _changed(o);
    if (changed.isEmpty) {
      showMessage(context, 'Nada mudou.');
      return;
    }
    setState(() => _busy = true);
    try {
      final r = await ref.read(apiProvider).saveSearch(widget.botId, changed);
      _errors = const {};
      if (r.bot != null) {
        ref.read(botDetailProvider(widget.botId).notifier).set(r.bot!);
        _load(r.bot!, o);
      }
      ref.invalidate(botsProvider);
      if (mounted) showMessage(context, r.message);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() => _errors = e.fieldErrors);
        showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final bot = ref.watch(botDetailProvider(widget.botId)).value;
    final o = ref.watch(botOptionsProvider).value;
    if (bot == null || o == null) return const SizedBox.shrink();
    if (_original.isEmpty) _load(bot, o);
    final edit = bot.canEdit && !_busy;
    final placed = _sections.expand((s) => s.$3).toSet();
    final allKeys = {...o.intFields.keys, ...o.priceFields.keys, ...o.boolFields.keys, ...o.listFields.keys, ...o.choiceFields.keys};
    final others = allKeys.where((k) => !placed.contains(k)).toList();
    return Stack(children: [
      ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
        children: [
          if (!bot.canEdit)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Pill(label: 'Só o administrador principal altera a configuração', color: context.colors.info),
            ),
          SectionCard(
            title: 'Lojas deste bot',
            child: Column(children: [
              for (final st in o.stores)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(st.name),
                  subtitle: st.accountReady
                      ? null
                      : InkWell(
                          onTap: () => context.push('/stores'),
                          child: Text('${st.missingMessage ?? 'Conta da loja não configurada.'} Toque para configurar.',
                              style: TextStyle(color: context.colors.warn, fontSize: 12)),
                        ),
                  value: _stores[st.key] ?? false,
                  onChanged: edit ? (v) => setState(() => _stores[st.key] = v) : null,
                ),
              if (_errors['stores'] != null) Text(_errors['stores']!, style: TextStyle(color: context.colors.danger)),
            ]),
          ),
          for (final (title, store, keys) in _sections)
            if (store == null || (_stores[store] ?? false)) ...[
              const SizedBox(height: 12),
              SectionCard(
                title: title,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (final k in keys)
                    if (allKeys.contains(k) || k == 'active_hours') _field(context, o, k, edit),
                ]),
              ),
            ],
          if (others.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Outros ajustes',
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [for (final k in others) _field(context, o, k, edit)]),
            ),
          ],
        ],
      ),
      if (bot.canEdit)
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: SafeArea(
            child: FilledButton.icon(
              onPressed: _busy ? null : () => _save(o),
              icon: _busy
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.save_outlined),
              label: const Text('Salvar busca e filtros'),
            ),
          ),
        ),
    ]);
  }

  Widget _field(BuildContext context, BotOptions o, String k, bool edit) {
    final error = _errors[k];
    Widget pad(Widget w) => Padding(padding: const EdgeInsets.only(bottom: 14), child: w);
    if (k == 'active_hours') {
      final f = o.activeHours;
      return pad(TextField(
        controller: _text['active_hours'],
        enabled: edit,
        keyboardType: TextInputType.datetime,
        decoration: InputDecoration(labelText: f.label, hintText: f.placeholder, helperText: f.help, helperMaxLines: 4, errorText: error),
      ));
    }
    if (o.intFields.containsKey(k)) {
      final f = o.intFields[k]!;
      final range = (f.min != null && f.max != null) ? 'De ${f.min} a ${f.max}. ' : '';
      return pad(TextField(
        controller: _text[k],
        enabled: edit,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
            labelText: f.label, suffixText: f.unit, helperText: '$range${f.help ?? ''}'.trim(), helperMaxLines: 4, errorText: error),
      ));
    }
    if (o.priceFields.containsKey(k)) {
      final f = o.priceFields[k]!;
      return pad(TextField(
        controller: _text[k],
        enabled: edit,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
        decoration: InputDecoration(labelText: f.label, prefixText: f.unit == 'R\$' ? 'R\$ ' : null, helperText: f.help, helperMaxLines: 3, errorText: error),
      ));
    }
    if (o.boolFields.containsKey(k)) {
      final f = o.boolFields[k]!;
      return pad(SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(f.label),
        subtitle: f.help == null ? null : Text(f.help!, style: const TextStyle(fontSize: 12)),
        value: _values[k] == true,
        onChanged: edit ? (v) => setState(() => _values[k] = v) : null,
      ));
    }
    if (o.choiceFields.containsKey(k)) {
      final choices = o.choicesFor(k);
      final current = _values[k] as String?;
      final selected = choices.where((c) => c.value == current).firstOrNull;
      return pad(DropdownButtonFormField<String>(
        initialValue: selected?.value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: switch (k) { 'mode' => 'Modo', 'rank_by' => 'Ordem das ofertas', _ => 'Ordenar por' },
          helperText: selected?.help,
          helperMaxLines: 3,
          errorText: error,
        ),
        items: [for (final c in choices) DropdownMenuItem(value: c.value, child: Text(c.label, overflow: TextOverflow.ellipsis))],
        onChanged: edit ? (v) => setState(() => _values[k] = v) : null,
      ));
    }
    if (k == 'categories') {
      final f = o.listFields[k]!;
      final chosen = _values['categories'] as Set<String>;
      return pad(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(f.label, style: const TextStyle(fontWeight: FontWeight.w600)),
        if (f.help != null) Text(f.help!, style: TextStyle(color: context.colors.muted, fontSize: 12)),
        const SizedBox(height: 8),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (final c in o.mlCategories)
            FilterChip(
              label: Text(c.label),
              selected: chosen.contains(c.value),
              onSelected: edit ? (v) => setState(() => v ? chosen.add(c.value) : chosen.remove(c.value)) : null,
            ),
        ]),
        const SizedBox(height: 8),
        TextField(
          controller: _text['categories_extra'],
          enabled: edit,
          decoration: InputDecoration(labelText: 'Outros IDs (separados por vírgula)', hintText: f.placeholder, errorText: error),
        ),
      ]));
    }
    if (o.listFields.containsKey(k)) {
      final f = o.listFields[k]!;
      return pad(TextField(
        controller: _text[k],
        enabled: edit,
        minLines: 1,
        maxLines: 3,
        inputFormatters: [if (f.maxChars != null) LengthLimitingTextInputFormatter(f.maxChars)],
        decoration: InputDecoration(
          labelText: f.label,
          hintText: f.placeholder,
          helperText: ['Separe por vírgula.', if (f.help != null) f.help!].join(' '),
          helperMaxLines: 4,
          errorText: error,
        ),
      ));
    }
    return const SizedBox.shrink();
  }
}
