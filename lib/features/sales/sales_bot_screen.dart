import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/sales.dart';
import '../../data/repos/sales_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/states.dart';
import 'sales_common.dart';

final salesBotProvider = FutureProvider.autoDispose<SalesBot>((ref) => ref.read(apiProvider).salesBot());

/// Bot de vendas: situação, token do Telegram, Mercado Pago e resumo do catálogo.
class SalesBotScreen extends ConsumerWidget {
  const SalesBotScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(salesBotProvider);
    await ref.read(salesBotProvider.future).then((_) {}, onError: (_) {});
  }

  Future<void> _act(BuildContext context, WidgetRef ref, Future<(String, SalesBot)> Function() call) async {
    try {
      final (msg, _) = await call();
      if (context.mounted) showMessage(context, msg);
      ref.invalidate(salesBotProvider);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(salesBotProvider);
    final api = ref.read(apiProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Bot de vendas')),
      body: AsyncBody<SalesBot>(
        value: value,
        onRefresh: () => _refresh(ref),
        errorBuilder: (e) => salesErrorBuilder(context, e),
        builder: (b) {
          if (!b.allowed) {
            return [
              EmptyState(
                icon: Icons.workspace_premium_outlined,
                title: b.upgradeTitle ?? 'Disponível em outro plano',
                message: b.upgradeMessage,
                action: FilledButton(onPressed: () => context.push('/plan'), child: const Text('Ver planos')),
              ),
              if (b.botConnected)
                Center(
                  child: TextButton(
                    onPressed: () => _act(context, ref, api.salesBotRemoveToken),
                    child: const Text('Desconectar o bot'),
                  ),
                ),
            ];
          }
          final statusColor = switch (b.botStatus) {
            'online' => context.colors.ok,
            'starting' => context.colors.warn,
            _ => context.colors.muted,
          };
          return [
            for (final t in b.tiles)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: Icon(Icons.circle, size: 14, color: toneColor(context, t.tone)),
                    title: Text(t.label, style: TextStyle(color: context.colors.muted, fontSize: 13)),
                    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t.value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      if (t.hint != null) Text(t.hint!, style: TextStyle(color: context.colors.muted, fontSize: 12)),
                    ]),
                  ),
                ),
              ),
            const SizedBox(height: 6),
            SectionCard(
              title: 'Bot do Telegram',
              trailing: Pill(
                label: switch (b.botStatus) { 'online' => 'No ar', 'starting' => 'Ligando', _ => 'Sem bot' },
                color: statusColor,
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (b.botConnected) ...[
                  KeyValueRow(label: 'Bot', value: b.botUsername != null ? '@${b.botUsername}' : '—'),
                  if (b.tokenMasked != null) KeyValueRow(label: 'Token', value: b.tokenMasked!),
                  if (b.botStatusHint != null) Text(b.botStatusHint!, style: TextStyle(color: context.colors.muted, fontSize: 13)),
                  if (b.botFromEnv)
                    Text('Configurado no servidor.', style: TextStyle(color: context.colors.muted, fontSize: 13)),
                ] else
                  const Text('Crie um bot no @BotFather e cole o token aqui. Ele vende seus planos por PIX.'),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
                  if (b.botLink != null)
                    OutlinedButton.icon(
                      onPressed: () => openExternal(b.botLink!),
                      icon: const Icon(Icons.open_in_new, size: 18),
                      label: const Text('Abrir'),
                    ),
                  if (b.canEdit && b.botConnected && b.botCanRemove)
                    OutlinedButton(
                      onPressed: () async {
                        if (await confirm(context,
                            title: 'Desconectar o bot?', message: 'O bot para de vender até você conectar de novo.', confirmLabel: 'Desconectar', danger: true)) {
                          if (context.mounted) await _act(context, ref, api.salesBotRemoveToken);
                        }
                      },
                      child: Text('Desconectar', style: TextStyle(color: context.colors.danger)),
                    ),
                  if (b.canEdit && !b.botFromEnv)
                    FilledButton(
                      onPressed: () async {
                        final token = await askText(context,
                            title: 'Token do bot',
                            label: 'Token do @BotFather',
                            helper: 'Exemplo: 123456789:ABC... Use um bot só para vendas.',
                            confirmLabel: 'Conectar');
                        if (token == null || token.trim().isEmpty || !context.mounted) return;
                        await _act(context, ref, () => api.salesBotSetToken(token));
                      },
                      child: Text(b.botConnected ? 'Trocar token' : 'Conectar bot'),
                    ),
                ]),
              ]),
            ),
            const SizedBox(height: 12),
            _PaymentsCard(bot: b, onSaved: () => ref.invalidate(salesBotProvider)),
            const SizedBox(height: 12),
            SectionCard(
              title: 'Catálogo',
              child: Column(children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.workspace_premium_outlined),
                  title: Text('${b.plansActive} plano(s) ativo(s)'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/sales/plans'),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: Text('${b.productsActive} conteúdo(s) ativo(s)'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/sales/products'),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.confirmation_number_outlined),
                  title: Text('${b.couponsActive} cupom(ns) ativo(s)'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/sales/coupons'),
                ),
              ]),
            ),
          ];
        },
      ),
    );
  }
}

class _PaymentsCard extends ConsumerStatefulWidget {
  const _PaymentsCard({required this.bot, required this.onSaved});

  final SalesBot bot;
  final VoidCallback onSaved;

  @override
  ConsumerState<_PaymentsCard> createState() => _PaymentsCardState();
}

class _PaymentsCardState extends ConsumerState<_PaymentsCard> {
  final _token = TextEditingController();
  final _secret = TextEditingController();
  late final _support = TextEditingController(text: widget.bot.support ?? '');
  bool _busy = false;

  @override
  void dispose() {
    _token.dispose();
    _secret.dispose();
    _support.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      final (msg, _) = await ref
          .read(apiProvider)
          .salesBotPayments(accessToken: _token.text, webhookSecret: _secret.text, support: _support.text.trim());
      _token.clear();
      _secret.clear();
      if (mounted) showMessage(context, msg);
      widget.onSaved();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.bot;
    final edit = b.canEdit && !b.paymentsFromEnv;
    return SectionCard(
      title: b.providerName ?? 'Pagamentos',
      trailing: Pill(
        label: b.paymentsConnected ? (b.testMode ? 'Modo teste' : 'Conectado') : 'Não conectado',
        color: b.paymentsConnected ? (b.testMode ? context.colors.warn : context.colors.ok) : context.colors.muted,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('O PIX cai direto na sua conta do Mercado Pago.'),
        const SizedBox(height: 12),
        if (b.paymentsFromEnv) Text('Configurado no servidor.', style: TextStyle(color: context.colors.muted)),
        if (edit) ...[
          TextField(
            controller: _token,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Access Token',
              hintText: b.accessTokenMasked != null ? 'Salvo (${b.accessTokenMasked}). Vazio mantém' : 'APP_USR-...',
              helperText: 'Começa com APP_USR- (produção) ou TEST- (teste).',
            ),
          ),
          const SizedBox(height: 12),
        ],
        const Text('Aviso de pagamento (webhook)', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(
          b.webhookReady
              ? 'Configurado: a liberação é na hora.'
              : 'Sem ele a liberação atrasa até 2 minutos. No Mercado Pago, em Webhooks, cole o endereço abaixo, marque "Pagamentos" e copie a assinatura secreta para cá.',
          style: TextStyle(color: context.colors.muted, fontSize: 13),
        ),
        if (b.webhookUrl != null)
          Row(children: [
            Expanded(child: SelectableText(b.webhookUrl!, style: const TextStyle(fontSize: 13))),
            IconButton(tooltip: 'Copiar', icon: const Icon(Icons.copy_rounded), onPressed: () => copyText(context, b.webhookUrl!, 'Endereço copiado.')),
          ]),
        if (edit) ...[
          const SizedBox(height: 8),
          TextField(
            controller: _secret,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Assinatura secreta',
              hintText: b.webhookSecretMasked != null ? 'Salva (${b.webhookSecretMasked}). Vazio mantém' : null,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _support,
            maxLength: 120,
            decoration: const InputDecoration(labelText: 'Suporte (mostrado aos clientes)', hintText: '@seuusuario'),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(onPressed: _busy ? null : _save, child: const Text('Salvar')),
          ),
        ] else if (b.support != null)
          KeyValueRow(label: 'Suporte', value: b.support!),
      ]),
    );
  }
}
