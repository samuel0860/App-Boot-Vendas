import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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

/// `data:image/png;base64,...` → bytes.
Uint8List? qrBytes(String? dataUrl) {
  if (dataUrl == null || dataUrl.isEmpty) return null;
  final comma = dataUrl.indexOf(',');
  try {
    return base64Decode(comma >= 0 ? dataUrl.substring(comma + 1) : dataUrl);
  } catch (_) {
    return null;
  }
}

/// WhatsApp do bot: conectar o número pelo QR Code, grupos, ritmo de envio, teste e desconectar.
class BotWhatsappTab extends ConsumerStatefulWidget {
  const BotWhatsappTab({super.key, required this.botId, required this.tabs});

  final int botId;
  final TabController tabs;

  @override
  ConsumerState<BotWhatsappTab> createState() => _BotWhatsappTabState();
}

class _BotWhatsappTabState extends ConsumerState<BotWhatsappTab> with AutomaticKeepAliveClientMixin {
  WhatsappConnection? _conn;
  bool _loading = false;
  bool _busy = false;
  Timer? _poll;
  DateTime _lastQr = DateTime.fromMillisecondsSinceEpoch(0);
  Set<String>? _selected;
  bool _groupsSeen = false;
  final _settings = <String, TextEditingController>{};
  Map<String, String> _errors = const {};

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _check();
  }

  @override
  void dispose() {
    _poll?.cancel();
    for (final c in _settings.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _apply(WhatsappInfo info) {
    final bot = ref.read(botDetailProvider(widget.botId)).value;
    if (bot != null) ref.read(botDetailProvider(widget.botId).notifier).set(bot.withWhatsapp(info));
    final conn = info.connection;
    setState(() => _conn = conn);
    final waiting = conn != null && !conn.connected && (conn.waitingQr || conn.state == 'connecting');
    if (waiting) {
      _startPolling(conn);
    } else {
      _poll?.cancel();
      _poll = null;
    }
  }

  /// Situação ao vivo do número.
  Future<void> _check({bool newQr = false}) async {
    if (_loading) return;
    _loading = true;
    try {
      final info = await ref.read(apiProvider).whatsapp(widget.botId, newQr: newQr);
      if (newQr) _lastQr = DateTime.now();
      if (mounted) _apply(info);
    } catch (e) {
      if (mounted && _poll == null) showError(context, e);
    } finally {
      _loading = false;
    }
  }

  void _startPolling(WhatsappConnection conn) {
    if (_poll != null) return;
    final o = ref.read(botOptionsProvider).value;
    final every = Duration(seconds: conn.pollSeconds > 0 ? conn.pollSeconds : (o?.pollSeconds ?? 3));
    final refreshQr = Duration(seconds: conn.qrRefreshSeconds > 0 ? conn.qrRefreshSeconds : (o?.qrRefreshSeconds ?? 20));
    _poll = Timer.periodic(every, (_) {
      if (!mounted) return;
      final stale = DateTime.now().difference(_lastQr) >= refreshQr;
      _check(newQr: stale);
    });
  }

  Future<void> _connect() async {
    setState(() => _busy = true);
    try {
      final info = await ref.read(apiProvider).whatsappConnect(widget.botId);
      _lastQr = DateTime.now();
      if (mounted) _apply(info);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _change(Future<BotChange> Function() call) async {
    setState(() => _busy = true);
    await runBotChange(context, ref, widget.botId, call);
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _saveSettings(BotOptions o, WhatsappInfo wa) async {
    final changed = <String, Object?>{};
    for (final k in o.whatsappFields.keys) {
      final t = _settings[k]?.text.trim() ?? '';
      final v = int.tryParse(t);
      if (t.isEmpty) continue;
      if (v == null) {
        changed[k] = t;
      } else if (v != (wa.settings[k] as num?)?.toInt()) {
        changed[k] = v;
      }
    }
    if (changed.isEmpty) {
      showMessage(context, 'Nada mudou.');
      return;
    }
    setState(() => _busy = true);
    try {
      final r = await ref.read(apiProvider).whatsappSettings(widget.botId, changed);
      _errors = const {};
      if (r.bot != null) ref.read(botDetailProvider(widget.botId).notifier).set(r.bot!);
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

  Future<void> _test(WhatsappInfo wa) async {
    final groups = wa.groups;
    if (groups.isEmpty) {
      showMessage(context, 'Escolha um grupo antes.');
      return;
    }
    final g = await showModalBottomSheet<BotTarget>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(shrinkWrap: true, children: [
          const ListTile(title: Text('Enviar teste para qual grupo?', style: TextStyle(fontWeight: FontWeight.w700))),
          for (final t in groups) ListTile(leading: const Icon(Icons.group_outlined), title: Text(t.name), onTap: () => Navigator.pop(ctx, t)),
        ]),
      ),
    );
    if (g == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final msg = await ref.read(apiProvider).whatsappTest(widget.botId, g.targetId);
      if (mounted) showMessage(context, msg);
    } catch (e) {
      if (mounted) showError(context, e);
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
    final wa = bot.whatsapp;
    final c = context.colors;
    final api = ref.read(apiProvider);
    final edit = bot.canEdit && !_busy;

    if (!wa.availableInPlan) {
      return ListView(padding: const EdgeInsets.all(16), children: [
        EmptyState(
          icon: Icons.lock_outline_rounded,
          title: 'WhatsApp não está no seu plano',
          message: 'Veja os planos que incluem os grupos do WhatsApp.',
          action: FilledButton(onPressed: () => context.push('/plan'), child: const Text('Ver planos')),
        ),
      ]);
    }

    final conn = _conn ?? wa.connection;
    final connected = conn?.connected ?? false;
    final qr = qrBytes(conn?.qrImage);
    for (final k in o.whatsappFields.keys) {
      _settings.putIfAbsent(k, () => TextEditingController(text: '${wa.settings[k] ?? ''}'));
    }
    final groupIds = {for (final g in wa.groups) g.targetId};
    final available = conn?.availableGroups ?? const [];
    // escolhe os marcados só quando a lista de grupos chega (depois de conectar)
    if (_selected == null || (_selected!.isEmpty && available.isNotEmpty && !_groupsSeen)) {
      _selected = {for (final g in available) if (g.selected || groupIds.contains(g.id)) g.id};
      _groupsSeen = available.isNotEmpty;
    }

    return RefreshIndicator(
      onRefresh: () => _check(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: [
          if (o.whatsappHelp != null)
            Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(o.whatsappHelp!, style: TextStyle(color: c.muted, fontSize: 13))),
          SectionCard(
            title: 'Número do WhatsApp',
            trailing: conn == null
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Pill(label: conn.stateLabel, color: connected ? c.ok : (conn.state == 'connecting' ? c.warn : c.muted)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (conn?.number != null) Text(conn!.number!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              if (conn?.error != null) Text(conn!.error!, style: TextStyle(color: c.danger)),
              if (!connected && qr != null) ...[
                const SizedBox(height: 8),
                for (final (i, s) in o.connectSteps.indexed) Padding(padding: const EdgeInsets.only(bottom: 4), child: Text('${i + 1}. $s')),
                const SizedBox(height: 8),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Image.memory(qr, width: 240, height: 240, gaplessPlayback: true, semanticLabel: 'QR Code do WhatsApp'),
                  ),
                ),
                const SizedBox(height: 6),
                Text('O código muda sozinho a cada ${conn!.qrRefreshSeconds} segundos.',
                    textAlign: TextAlign.center, style: TextStyle(color: c.muted, fontSize: 12)),
              ],
              const SizedBox(height: 8),
              if (bot.canEdit)
                Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
                  if (connected)
                    OutlinedButton(
                      onPressed: !edit
                          ? null
                          : () async {
                              if (await confirm(context,
                                  title: 'Desconectar o número?',
                                  message: 'Os envios para o WhatsApp ficam pausados até você conectar de novo.',
                                  confirmLabel: 'Desconectar',
                                  danger: true)) {
                                await _change(() => api.whatsappLogout(widget.botId));
                                await _check();
                              }
                            },
                      child: Text('Desconectar', style: TextStyle(color: c.danger)),
                    )
                  else
                    FilledButton.icon(
                      onPressed: edit ? _connect : null,
                      icon: const Icon(Icons.qr_code_2_rounded),
                      label: Text(qr == null ? 'Conectar número' : 'Gerar novo QR'),
                    ),
                ]),
            ]),
          ),
          if (connected && available.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Escolher grupos',
              trailing: Text('${_selected!.length}/${o.maxGroups}', style: TextStyle(color: c.muted)),
              child: Column(children: [
                for (final g in available)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _selected!.contains(g.id),
                    title: Text(g.name),
                    subtitle: g.size == null ? null : Text('${g.size} participantes'),
                    onChanged: !edit
                        ? null
                        : (v) {
                            if (v == true && _selected!.length >= o.maxGroups) {
                              showMessage(context, 'No máximo ${o.maxGroups} grupos.');
                              return;
                            }
                            setState(() => v == true ? _selected!.add(g.id) : _selected!.remove(g.id));
                          },
                  ),
                if (bot.canEdit)
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      onPressed: edit ? () => _change(() => api.whatsappGroups(widget.botId, _selected!.toList())) : null,
                      child: const Text('Salvar grupos'),
                    ),
                  ),
              ]),
            ),
          ],
          if (wa.groups.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Grupos onde publica',
              child: Column(children: [
                for (final g in wa.groups)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.group_outlined, color: g.isActive ? c.ok : c.muted),
                    title: Text(g.name),
                    subtitle: g.isActive ? null : const Text('pausado'),
                    trailing: bot.canEdit
                        ? PopupMenuButton<String>(
                            onSelected: (v) async {
                              if (v == 'toggle') {
                                await _change(() => api.toggleTarget(widget.botId, g.id));
                              } else if (await confirm(context, title: 'Remover ${g.name}?', message: 'O bot deixa de publicar neste grupo.', confirmLabel: 'Remover', danger: true)) {
                                await _change(() => api.removeTarget(widget.botId, g.id));
                              }
                            },
                            itemBuilder: (_) => [
                              PopupMenuItem(value: 'toggle', child: Text(g.isActive ? 'Pausar' : 'Retomar')),
                              const PopupMenuItem(value: 'remove', child: Text('Remover')),
                            ],
                          )
                        : null,
                  ),
              ]),
            ),
          ],
          const SizedBox(height: 12),
          SectionCard(
            title: 'Envios',
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enviar ofertas para o WhatsApp'),
                subtitle: Text(wa.enabled ? 'Ligado (só publica com o bot ligado)' : 'Desligado'),
                value: wa.enabled,
                onChanged: bot.canEdit && !_busy ? (_) => _change(() => api.whatsappToggle(widget.botId)) : null,
              ),
              if (wa.limits.isNotEmpty) ...[
                KeyValueRow(label: 'Fase', value: '${wa.limits['phase'] ?? '—'}${wa.limits['warmup_day'] != null && wa.limits['phase'] == 'aquecimento' ? ' (dia ${wa.limits['warmup_day']})' : ''}'),
                KeyValueRow(label: 'Enviadas hoje', value: '${wa.limits['sent_today'] ?? 0} de ${wa.limits['daily_cap'] ?? '—'}'),
                if (wa.limits['window_cap'] != null)
                  KeyValueRow(label: 'Nesta janela', value: '${wa.limits['sent_in_window'] ?? 0} de ${wa.limits['window_cap']} (${wa.limits['window_hours']} h)'),
                KeyValueRow(label: 'Na fila do WhatsApp', value: '${wa.limits['pending'] ?? 0}'),
                if (wa.limits['next_allowed_at'] != null)
                  KeyValueRow(label: 'Próximo envio', value: Fmt.dateTime(DateTime.tryParse('${wa.limits['next_allowed_at']}'))),
              ],
              if (bot.canEdit)
                Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
                  OutlinedButton(onPressed: edit ? () => _test(wa) : null, child: const Text('Enviar teste')),
                ]),
            ]),
          ),
          if (o.whatsappFields.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Ritmo de envio',
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                for (final f in o.whatsappFields.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TextField(
                      controller: _settings[f.key],
                      enabled: edit,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: f.label,
                        suffixText: f.unit,
                        helperText: [if (f.min != null && f.max != null) 'De ${f.min} a ${f.max}.', if (f.help != null) f.help!].join(' '),
                        helperMaxLines: 3,
                        errorText: _errors[f.key],
                      ),
                    ),
                  ),
                if (bot.canEdit)
                  Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
                    OutlinedButton(
                      onPressed: !edit
                          ? null
                          : () async {
                              if (await confirm(context,
                                  title: 'Recomeçar o aquecimento?',
                                  message: 'O número volta ao ritmo mais lento dos primeiros dias.',
                                  confirmLabel: 'Recomeçar')) {
                                await _change(() => api.whatsappWarmupReset(widget.botId));
                              }
                            },
                      child: const Text('Recomeçar aquecimento'),
                    ),
                    FilledButton(onPressed: edit ? () => _saveSettings(o, wa) : null, child: const Text('Salvar ritmo')),
                  ]),
              ]),
            ),
          ],
        ],
      ),
    );
  }
}
