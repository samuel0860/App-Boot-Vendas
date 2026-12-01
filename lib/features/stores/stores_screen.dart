import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api/api_exception.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/stores.dart';
import '../../data/repos/stores_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/server_form.dart';
import '../../widgets/states.dart';

final storesProvider = FutureProvider.autoDispose<StoresResponse>((ref) => ref.read(apiProvider).stores());

IconData storeIcon(String name) => switch (name) {
      'tag' => Icons.sell_outlined,
      'package' => Icons.inventory_2_outlined,
      'play' => Icons.play_circle_outline_rounded,
      'key' => Icons.key_outlined,
      _ => Icons.storefront_outlined,
    };

/// Lojas e APIs: Shopee, Mercado Livre, Amazon, TikTok... (lista e campos vêm da API).
class StoresScreen extends ConsumerStatefulWidget {
  const StoresScreen({super.key});

  @override
  ConsumerState<StoresScreen> createState() => _StoresScreenState();
}

class _StoresScreenState extends ConsumerState<StoresScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Volta do navegador (conexão por OAuth): atualiza a situação.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) ref.invalidate(storesProvider);
  }

  Future<void> _refresh() async {
    ref.invalidate(storesProvider);
    await ref.read(storesProvider.future).then((_) {}, onError: (_) {});
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(storesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Lojas e APIs')),
      body: AsyncBody<StoresResponse>(
        value: value,
        onRefresh: _refresh,
        skeleton: const SkeletonList(count: 4, itemHeight: 110),
        builder: (r) => [
          if (r.secretsNote != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(children: [
                Icon(Icons.lock_outline, size: 16, color: context.colors.muted),
                const SizedBox(width: 6),
                Expanded(child: Text(r.secretsNote!, style: TextStyle(color: context.colors.muted, fontSize: 13))),
              ]),
            ),
          if (!r.canEdit)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Pill(label: 'Só o administrador principal altera as lojas', color: context.colors.info),
            ),
          for (final s in r.items) ...[
            StoreCard(store: s, canEdit: r.canEdit, onChanged: _refresh),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

Color storeStatusColor(BuildContext context, String status) => switch (status) {
      'configured' || 'connected' => context.colors.ok,
      'app_saved' => context.colors.warn,
      _ => context.colors.muted,
    };

class StoreCard extends ConsumerStatefulWidget {
  const StoreCard({super.key, required this.store, required this.canEdit, required this.onChanged});

  final StoreItem store;
  final bool canEdit;
  final Future<void> Function() onChanged;

  @override
  ConsumerState<StoreCard> createState() => _StoreCardState();
}

class _StoreCardState extends ConsumerState<StoreCard> {
  late ServerFormController _form = ServerFormController(widget.store.fields);
  bool _open = false;
  bool _busy = false;
  Map<String, String> _errors = const {};

  @override
  void didUpdateWidget(StoreCard old) {
    super.didUpdateWidget(old);
    if (old.store != widget.store) {
      _form.dispose();
      _form = ServerFormController(widget.store.fields);
    }
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() call) async {
    setState(() => _busy = true);
    try {
      await call();
    } on ApiException catch (e) {
      if (mounted) {
        setState(() => _errors = e.fieldErrors);
        showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() => _run(() async {
        final changed = _form.changed();
        if (changed.isEmpty) {
          showMessage(context, 'Nada mudou.');
          return;
        }
        final msg = await ref.read(apiProvider).saveStore(widget.store.key, changed);
        _errors = const {};
        if (mounted) showMessage(context, msg);
        await widget.onChanged();
      });

  Future<void> _test() => _run(() async {
        final r = await ref.read(apiProvider).testStore(widget.store.key);
        if (!mounted) return;
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(r.ok ? 'Tudo certo' : 'Encontramos um problema'),
            content: Column(mainAxisSize: MainAxisSize.min, children: [
              for (final s in r.results)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(s.ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
                      color: s.ok ? ctx.colors.ok : ctx.colors.danger),
                  title: Text(s.step),
                  subtitle: s.detail == null ? null : Text(s.detail!),
                ),
            ]),
            actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Fechar'))],
          ),
        );
      });

  Future<void> _connect() => _run(() async {
        final url = await ref.read(apiProvider).connectStore(widget.store.key);
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
        if (mounted) showMessage(context, 'Autorize no navegador e volte para o app.');
      });

  Future<void> _code() async {
    final code = await askText(context,
        title: 'Colar código', label: 'Código ou endereço inteiro', confirmLabel: 'Conectar',
        helper: 'Se a conexão não terminou sozinha, cole aqui o código (ou o endereço) que apareceu depois de autorizar.');
    if (code == null || code.trim().isEmpty) return;
    await _run(() async {
      final msg = await ref.read(apiProvider).sendStoreCode(widget.store.key, code);
      if (mounted) showMessage(context, msg);
      await widget.onChanged();
    });
  }

  Future<void> _disconnect() async {
    if (!await confirm(context, title: 'Desconectar ${widget.store.name}?', message: 'O bot para de usar esta loja até você conectar de novo.', confirmLabel: 'Desconectar', danger: true)) {
      return;
    }
    await _run(() async {
      final msg = await ref.read(apiProvider).disconnectStore(widget.store.key);
      if (mounted) showMessage(context, msg);
      await widget.onChanged();
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.store;
    final color = storeStatusColor(context, s.status);
    final oauth = s.oauth;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        InkWell(
          onTap: () => setState(() => _open = !_open),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              CircleAvatar(backgroundColor: color.withValues(alpha: .14), child: Icon(storeIcon(s.icon), color: color)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 4),
                  Pill(label: s.statusLabel.isEmpty ? s.status : s.statusLabel, color: color),
                ]),
              ),
              Icon(_open ? Icons.expand_less_rounded : Icons.expand_more_rounded),
            ]),
          ),
        ),
        if (_open)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (s.description != null) Text(s.description!),
              for (final n in s.notes)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text('• $n', style: TextStyle(color: context.colors.muted, fontSize: 13)),
                ),
              if (s.helpUrl != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => openExternal(s.helpUrl!),
                    icon: const Icon(Icons.help_outline, size: 18),
                    label: const Text('Como conseguir as chaves'),
                  ),
                ),
              if (oauth != null) ...[
                const SizedBox(height: 8),
                if (oauth.connected)
                  Pill(label: 'Conectado${oauth.accountName != null ? ': ${oauth.accountName}' : ''}', color: context.colors.ok, icon: Icons.link)
                else
                  for (final (i, step) in oauth.steps.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text('${i + 1}. $step', style: const TextStyle(fontSize: 13)),
                    ),
                if (oauth.redirectUri != null && !oauth.connected)
                  SelectableText('Endereço de retorno: ${oauth.redirectUri}', style: TextStyle(color: context.colors.muted, fontSize: 12)),
              ],
              if (s.fields.isNotEmpty) ...[
                const SizedBox(height: 16),
                ServerFormFields(controller: _form, enabled: widget.canEdit && s.actions.save && !_busy, errors: _errors),
              ],
              if (widget.canEdit)
                Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
                  if (s.actions.test) OutlinedButton(onPressed: _busy ? null : _test, child: const Text('Testar')),
                  if (s.actions.disconnect)
                    OutlinedButton(onPressed: _busy ? null : _disconnect, child: Text('Desconectar', style: TextStyle(color: context.colors.danger))),
                  if (s.actions.connect) ...[
                    OutlinedButton(onPressed: _busy ? null : _code, child: const Text('Colar código')),
                    FilledButton(onPressed: _busy ? null : _connect, child: const Text('Conectar conta')),
                  ],
                  if (s.actions.save)
                    FilledButton(
                      onPressed: _busy ? null : _save,
                      child: _busy
                          ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Text('Salvar'),
                    ),
                ]),
            ]),
          ),
      ]),
    );
  }
}
