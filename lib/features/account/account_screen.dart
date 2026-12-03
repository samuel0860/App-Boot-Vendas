import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/misc.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/push_widgets.dart';
import '../../widgets/states.dart';
import 'delete_account.dart';

final devicesProvider = FutureProvider.autoDispose<List<Device>>((ref) => ref.read(apiProvider).devices());

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    await ref.read(sessionProvider.notifier).refreshMe();
    ref.invalidate(devicesProvider);
    await ref.read(devicesProvider.future).catchError((_) => <Device>[]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).me;
    final devices = ref.watch(devicesProvider);
    final legal = ref.watch(legalUrlsProvider);
    final c = context.colors;
    return Scaffold(
      appBar: AppBar(title: const Text('Minha conta')),
      body: RefreshIndicator(
        onRefresh: () => _refresh(ref),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
          children: [
            if (me == null)
              ErrorState(
                error: const _NoData(),
                onRetry: () => _refresh(ref),
              )
            else ...[
              if (me.account?.deletionRequestedAt != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    color: c.dangerSoft,
                    child: ListTile(
                      leading: Icon(Icons.warning_amber_rounded, color: c.danger),
                      title: const Text('Exclusão da conta pedida'),
                      subtitle: Text('Em ${Fmt.date(me.account!.deletionRequestedAt)}. Toque para cancelar.'),
                      onTap: () => showDeleteAccountFlow(context, ref),
                    ),
                  ),
                ),
              SectionCard(
                title: 'Seus dados',
                child: Column(children: [
                  KeyValueRow(label: 'Conta', value: me.account?.name ?? '—'),
                  KeyValueRow(label: 'E-mail', value: me.user.email ?? me.user.username),
                  KeyValueRow(label: 'Celular', value: me.account?.phone ?? '—'),
                  KeyValueRow(label: 'CPF/CNPJ', value: me.account?.document ?? '—'),
                  KeyValueRow(label: 'Plano', value: me.plan?.name ?? me.account?.plan ?? '—'),
                  if (me.user.googleEmail != null) KeyValueRow(label: 'Google', value: me.user.googleEmail!),
                  KeyValueRow(
                      label: 'Verificação em duas etapas', value: me.user.totpEnabled ? 'Ligada' : 'Desligada'),
                ]),
              ),
              const SizedBox(height: 6),
              Text('Para mudar senha, e-mail ou verificação em duas etapas, use o site em Minha conta.',
                  style: TextStyle(color: c.muted, fontSize: 12)),
            ],
            const SizedBox(height: 16),
            SectionCard(
              title: 'Aparelhos conectados',
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
              child: devices.when(
                loading: () => const Padding(padding: EdgeInsets.all(8), child: Skeleton(height: 48)),
                error: (e, _) => TextButton.icon(
                  onPressed: () => ref.invalidate(devicesProvider),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Não carregou. Tentar de novo'),
                ),
                data: (items) => Column(children: [
                  for (final d in items)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(d.device.toLowerCase().contains('iphone') ? Icons.phone_iphone : Icons.smartphone),
                      title: Text(d.current ? '${d.device} (este aparelho)' : d.device),
                      subtitle: Text('Último uso: ${Fmt.dateTime(d.lastUsedAt)}'),
                      trailing: TextButton(
                        onPressed: () => _revoke(context, ref, d),
                        child: Text('Desconectar', style: TextStyle(color: c.danger)),
                      ),
                    ),
                  if (items.isEmpty) const Text('Nenhum aparelho.'),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(children: [
                const NotificationsTile(),
                ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: const Text('Segurança e dados'),
                  subtitle: const Text('Senha, verificação em duas etapas, Google, Telegram, alertas'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/security'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: const Text('Baixar meus dados'),
                  subtitle: const Text('Cópia de tudo da sua conta (LGPD)'),
                  onTap: () => _export(context, ref),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Termos de Uso'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => openExternal(legal.terms),
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Política de Privacidade'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => openExternal(legal.privacy),
                ),
                ListTile(
                  leading: const Icon(Icons.fact_check_outlined),
                  title: const Text('Dados coletados pelo app'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/data'),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(children: [
                ListTile(
                  leading: Icon(Icons.delete_forever_outlined, color: c.danger),
                  title: Text('Excluir minha conta', style: TextStyle(color: c.danger, fontWeight: FontWeight.w600)),
                  onTap: () => showDeleteAccountFlow(context, ref),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Sair'),
                  onTap: () => confirmLogout(context, ref),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _revoke(BuildContext context, WidgetRef ref, Device d) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Desconectar aparelho?'),
        content: Text(d.current
            ? 'Este aparelho vai sair da conta e voltar para a tela de entrada.'
            : '"${d.device}" vai sair da conta. Para usar de novo, é só entrar outra vez.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Desconectar')),
        ],
      ),
    );
    if (ok != true) return;
    try {
      if (d.current) {
        await ref.read(sessionProvider.notifier).logout();
        return;
      }
      await ref.read(apiProvider).revokeDevice(d.id);
      ref.invalidate(devicesProvider);
      if (context.mounted) showMessage(context, 'Aparelho desconectado.');
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    showMessage(context, 'Preparando seus dados...');
    try {
      final data = await ref.read(apiProvider).accountExport();
      final bytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(data));
      await SharePlus.instance.share(ShareParams(
        files: [XFile.fromData(bytes, mimeType: 'application/json', name: 'meus-dados-achadinho-pro.json')],
        fileNameOverrides: ['meus-dados-achadinho-pro.json'],
        subject: 'Meus dados — Achadinho Pro',
      ));
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }
}

class _NoData implements Exception {
  const _NoData();
}

Future<void> confirmLogout(BuildContext context, WidgetRef ref) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Sair do app?'),
      content: const Text('Seus bots continuam funcionando. Para voltar, é só entrar de novo.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Sair')),
      ],
    ),
  );
  if (ok == true) await ref.read(sessionProvider.notifier).logout();
}
