import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_exception.dart';
import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/states.dart';
import 'bot_models.dart';
import 'bot_screen.dart';

/// Modelo do post: editor com marcadores, prévia ao vivo (Telegram e WhatsApp) e voltar ao padrão.
class BotTemplateTab extends ConsumerStatefulWidget {
  const BotTemplateTab({super.key, required this.botId});

  final int botId;

  @override
  ConsumerState<BotTemplateTab> createState() => _BotTemplateTabState();
}

class _BotTemplateTabState extends ConsumerState<BotTemplateTab> with AutomaticKeepAliveClientMixin {
  final _template = TextEditingController();
  final _headline = TextEditingController();
  final _footer = TextEditingController();
  bool _loaded = false;
  bool _busy = false;
  bool _whatsapp = false;
  TemplatePreview? _preview;
  Map<String, String> _errors = const {};
  Timer? _debounce;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _debounce?.cancel();
    _template.dispose();
    _headline.dispose();
    _footer.dispose();
    super.dispose();
  }

  void _load(BotDetail bot) {
    _template.text = bot.templateText;
    _headline.text = bot.defaultHeadline;
    _footer.text = bot.footer;
    _preview = bot.preview;
    _loaded = true;
  }

  void _changed() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), _refreshPreview);
    setState(() {});
  }

  Future<void> _refreshPreview() async {
    try {
      final p = await ref.read(apiProvider).previewTemplate(widget.botId,
          template: _template.text, headline: _headline.text, footer: _footer.text);
      if (mounted) setState(() => _preview = p);
    } catch (_) {
      // a prévia é só ajuda; erro de rede não atrapalha a edição
    }
  }

  void _insert(String token) {
    final sel = _template.selection;
    final text = _template.text;
    final start = sel.isValid ? sel.start : text.length;
    final end = sel.isValid ? sel.end : text.length;
    _template.value = TextEditingValue(
      text: text.replaceRange(start, end, token),
      selection: TextSelection.collapsed(offset: start + token.length),
    );
    _changed();
  }

  Future<void> _save({bool reset = false}) async {
    setState(() => _busy = true);
    try {
      final r = await ref.read(apiProvider).saveTemplate(widget.botId,
          template: reset ? null : _template.text,
          headline: reset ? null : _headline.text,
          footer: reset ? null : _footer.text,
          reset: reset);
      _errors = const {};
      if (r.bot != null) {
        ref.read(botDetailProvider(widget.botId).notifier).set(r.bot!);
        _load(r.bot!);
      }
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
    if (!_loaded) _load(bot);
    final f = o.templateFields;
    final edit = bot.canEdit && !_busy;
    final c = context.colors;
    final p = _preview;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
      children: [
        if (bot.templateIsDefault)
          Padding(padding: const EdgeInsets.only(bottom: 12), child: Pill(label: 'Usando o modelo padrão', color: c.info)),
        SectionCard(
          title: f['template']?.label ?? 'Modelo',
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextField(
              controller: _template,
              enabled: edit,
              minLines: 6,
              maxLines: 14,
              onChanged: (_) => _changed(),
              inputFormatters: [if (f['template']?.maxLength != null) LengthLimitingTextInputFormatter(f['template']!.maxLength)],
              style: const TextStyle(fontSize: 14, height: 1.4),
              decoration: InputDecoration(helperText: f['template']?.help, helperMaxLines: 4, errorText: _errors['template']),
            ),
            const SizedBox(height: 10),
            Text('Toque para inserir:', style: TextStyle(color: c.muted, fontSize: 12)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final ph in o.placeholders)
                Tooltip(
                  message: ph.description,
                  child: ActionChip(
                    label: Text(ph.token, style: const TextStyle(fontSize: 12)),
                    onPressed: edit ? () => _insert(ph.token) : null,
                  ),
                ),
            ]),
            if (o.formatting.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(o.formatting.map((x) => '${x.syntax} = ${x.label}').join(' · '), style: TextStyle(color: c.muted, fontSize: 12)),
            ],
            for (final r in o.templateRules) Text('• $r', style: TextStyle(color: c.muted, fontSize: 12)),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          child: Column(children: [
            TextField(
              controller: _headline,
              enabled: edit,
              onChanged: (_) => _changed(),
              inputFormatters: [if (f['default_headline']?.maxLength != null) LengthLimitingTextInputFormatter(f['default_headline']!.maxLength)],
              decoration: InputDecoration(
                labelText: f['default_headline']?.label ?? 'Chamada fixa',
                hintText: f['default_headline']?.placeholder,
                helperText: f['default_headline']?.help,
                helperMaxLines: 4,
                errorText: _errors['default_headline'],
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _footer,
              enabled: edit,
              minLines: 1,
              maxLines: 4,
              onChanged: (_) => _changed(),
              inputFormatters: [if (f['footer']?.maxLength != null) LengthLimitingTextInputFormatter(f['footer']!.maxLength)],
              decoration: InputDecoration(
                labelText: f['footer']?.label ?? 'Rodapé',
                helperText: f['footer']?.help,
                helperMaxLines: 3,
                errorText: _errors['footer'],
              ),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Prévia',
          trailing: SegmentedButton<bool>(
            showSelectedIcon: false,
            style: const ButtonStyle(visualDensity: VisualDensity.compact),
            segments: const [ButtonSegment(value: false, label: Text('Telegram')), ButtonSegment(value: true, label: Text('WhatsApp'))],
            selected: {_whatsapp},
            onSelectionChanged: (s) => setState(() => _whatsapp = s.first),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final e in p?.errors ?? const <String>[])
              Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('• $e', style: TextStyle(color: c.danger))),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: c.surface2, borderRadius: BorderRadius.circular(12)),
              child: SelectableText(
                p == null ? '' : (_whatsapp ? p.whatsappText : Fmt.telegramHtmlToText(p.telegramHtml)),
                style: const TextStyle(height: 1.4),
              ),
            ),
          ]),
        ),
        if (bot.canEdit) ...[
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: edit ? () => _save() : null,
            icon: const Icon(Icons.save_outlined),
            label: const Text('Salvar modelo'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: edit
                ? () async {
                    if (await confirm(context,
                        title: 'Voltar ao modelo padrão?',
                        message: 'O modelo, a chamada fixa e o rodapé deste bot voltam ao padrão.',
                        confirmLabel: 'Voltar ao padrão')) {
                      await _save(reset: true);
                    }
                  }
                : null,
            child: const Text('Voltar ao modelo padrão'),
          ),
        ],
      ],
    );
  }
}
