import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/sales.dart';
import '../../data/repos/sales_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/states.dart';
import 'sales_common.dart';

// =========================================================================== pedidos
class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.read(apiProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos')),
      body: PagedList<SalesOrder>(
        load: (status, page) => api.orders(status: status, page: page),
        emptyIcon: Icons.receipt_long_outlined,
        emptyTitle: 'Nenhum pedido',
        emptyText: 'Os pedidos feitos no bot de vendas aparecem aqui.',
        itemBuilder: (context, o, reload) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text('${o.plan?.name ?? 'Pedido'} · ${Fmt.money(o.amount)}', style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text([o.user?.title ?? '—', '#${o.code} · ${Fmt.dateTime(o.createdAt)}'].join('\n')),
            isThreeLine: true,
            trailing: Pill(label: o.statusLabel, color: toneColor(context, o.statusTone)),
            onTap: () async {
              await Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderDetailScreen(id: o.id)));
              reload();
            },
          ),
        ),
      ),
    );
  }
}

class OrderDetailScreen extends ConsumerStatefulWidget {
  const OrderDetailScreen({super.key, required this.id});

  final int id;

  @override
  ConsumerState<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends ConsumerState<OrderDetailScreen> {
  late Future<SalesOrder> _future = ref.read(apiProvider).order(widget.id);

  Future<void> _reload() async {
    setState(() => _future = ref.read(apiProvider).order(widget.id));
    await _future.then((_) {}, onError: (_) {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pedido')),
      body: FutureBuilder<SalesOrder>(
        future: _future,
        builder: (context, snap) => AsyncBody<SalesOrder>(
          value: snap.hasError
              ? AsyncError(snap.error!, StackTrace.empty)
              : (snap.hasData ? AsyncData(snap.data!) : const AsyncLoading()),
          onRefresh: _reload,
          errorBuilder: (e) => salesErrorBuilder(context, e),
          builder: (o) => [
            SectionCard(
              title: '#${o.code}',
              trailing: Pill(label: o.statusLabel, color: toneColor(context, o.statusTone)),
              child: Column(children: [
                KeyValueRow(label: 'Plano', value: o.plan?.name ?? '—'),
                KeyValueRow(label: 'Valor', value: Fmt.money(o.amount), bold: true),
                if (o.coupon != null) KeyValueRow(label: 'Cupom', value: '${o.coupon!.code} (${o.coupon!.percentOff}%)'),
                KeyValueRow(label: 'Cliente', value: o.user?.title ?? '—'),
                KeyValueRow(label: 'Criado', value: Fmt.dateTime(o.createdAt)),
                if (o.paidAt != null) KeyValueRow(label: 'Pago', value: Fmt.dateTime(o.paidAt)),
                if (o.paidAt == null && o.expiresAt != null) KeyValueRow(label: 'PIX vence', value: Fmt.dateTime(o.expiresAt)),
                if (o.delivery == 'delivered') KeyValueRow(label: 'Entregue', value: Fmt.dateTime(o.deliveredAt), valueColor: context.colors.ok),
                if (o.delivery == 'waiting')
                  KeyValueRow(label: 'Entrega', value: 'aguardando (${o.deliveryAttempts} tentativa(s))', valueColor: context.colors.warn),
                if (o.deliveryError != null)
                  Padding(padding: const EdgeInsets.only(top: 6), child: Text(o.deliveryError!, style: TextStyle(color: context.colors.danger))),
              ]),
            ),
            if (o.subscription != null) ...[
              const SizedBox(height: 12),
              SubscriptionCard(sub: o.subscription!, onChanged: _reload),
            ],
            if (o.payments.isNotEmpty) ...[
              const SizedBox(height: 12),
              SectionCard(
                title: 'Pagamentos',
                child: Column(children: [
                  for (final p in o.payments)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('${(p.method ?? 'pix').toUpperCase()} · ${Fmt.money(p.amount)}'),
                      subtitle: Text(Fmt.dateTime(p.createdAt)),
                      trailing: Pill(label: p.statusLabel, color: toneColor(context, p.statusTone)),
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PaymentDetailScreen(id: p.id))),
                    ),
                ]),
              ),
            ],
            const SizedBox(height: 12),
            Text('A entrega é automática. Estornos são feitos no Mercado Pago.', style: TextStyle(color: context.colors.muted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

// =========================================================================== transações
class PaymentsScreen extends ConsumerWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.read(apiProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Transações')),
      body: PagedList<Payment>(
        load: (status, page) => api.payments(status: status, page: page),
        emptyIcon: Icons.pix_rounded,
        emptyTitle: 'Nenhuma transação',
        emptyText: 'Os pagamentos PIX aparecem aqui.',
        itemBuilder: (context, p, _) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text('${p.plan?.name ?? 'Pagamento'} · ${Fmt.money(p.amount)}', style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text([p.user?.title ?? '—', Fmt.dateTime(p.createdAt)].join('\n')),
            isThreeLine: true,
            trailing: Pill(label: p.statusLabel, color: toneColor(context, p.statusTone)),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PaymentDetailScreen(id: p.id))),
          ),
        ),
      ),
    );
  }
}

class PaymentDetailScreen extends ConsumerStatefulWidget {
  const PaymentDetailScreen({super.key, required this.id});

  final int id;

  @override
  ConsumerState<PaymentDetailScreen> createState() => _PaymentDetailScreenState();
}

class _PaymentDetailScreenState extends ConsumerState<PaymentDetailScreen> {
  late Future<Payment> _future = ref.read(apiProvider).payment(widget.id);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transação')),
      body: FutureBuilder<Payment>(
        future: _future,
        builder: (context, snap) => AsyncBody<Payment>(
          value: snap.hasError ? AsyncError(snap.error!, StackTrace.empty) : (snap.hasData ? AsyncData(snap.data!) : const AsyncLoading()),
          onRefresh: () async {
            setState(() => _future = ref.read(apiProvider).payment(widget.id));
            await _future.then((_) {}, onError: (_) {});
          },
          errorBuilder: (e) => salesErrorBuilder(context, e),
          builder: (p) => [
            SectionCard(
              title: Fmt.money(p.amount),
              trailing: Pill(label: p.statusLabel, color: toneColor(context, p.statusTone)),
              child: Column(children: [
                KeyValueRow(label: 'Plano', value: p.plan?.name ?? '—'),
                KeyValueRow(label: 'Cliente', value: p.user?.title ?? '—'),
                KeyValueRow(label: 'Forma', value: (p.method ?? 'pix').toUpperCase()),
                if (p.providerPaymentId != null) KeyValueRow(label: 'ID no Mercado Pago', value: p.providerPaymentId!),
                if (p.orderId != null) KeyValueRow(label: 'Pedido', value: '#${p.orderId}'),
                KeyValueRow(label: 'Criado', value: Fmt.dateTime(p.createdAt)),
                if (p.approvedAt != null) KeyValueRow(label: 'Aprovado', value: Fmt.dateTime(p.approvedAt)),
                if (p.approvedAt == null && p.expiresAt != null) KeyValueRow(label: 'Vence', value: Fmt.dateTime(p.expiresAt)),
                if (p.statusDetail != null) KeyValueRow(label: 'Detalhe', value: p.statusDetail!),
                if (p.validationError != null)
                  Padding(padding: const EdgeInsets.only(top: 6), child: Text(p.validationError!, style: TextStyle(color: context.colors.danger))),
              ]),
            ),
            if (p.pixQrCode != null && p.status == 'pending') ...[
              const SizedBox(height: 12),
              SectionCard(
                title: 'PIX copia e cola',
                child: Column(children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: QrImageView(data: p.pixQrCode!, size: 200, backgroundColor: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: () => copyText(context, p.pixQrCode!, 'Código PIX copiado.'),
                    icon: const Icon(Icons.copy_rounded),
                    label: const Text('Copiar código PIX'),
                  ),
                  if (p.pixTicketUrl != null)
                    TextButton(onPressed: () => openExternal(p.pixTicketUrl!), child: const Text('Abrir no Mercado Pago')),
                ]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// =========================================================================== assinaturas
class SubscriptionsScreen extends ConsumerWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.read(apiProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Assinaturas')),
      body: PagedList<Subscription>(
        load: (status, page) => api.subscriptions(status: status ?? 'active', page: page),
        initialStatus: 'active',
        showAll: false,
        emptyIcon: Icons.verified_outlined,
        emptyTitle: 'Nenhuma assinatura',
        emptyText: 'Quem comprou um plano aparece aqui.',
        itemBuilder: (context, s, reload) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SubscriptionCard(sub: s, onChanged: () async => reload()),
        ),
      ),
    );
  }
}

class SubscriptionCard extends ConsumerWidget {
  const SubscriptionCard({super.key, required this.sub, required this.onChanged});

  final Subscription sub;
  final Future<void> Function() onChanged;

  Future<void> _revoke(BuildContext context, WidgetRef ref) async {
    if (!await confirm(context,
        title: 'Encerrar o acesso?',
        message: 'O bot remove a pessoa dos grupos e canais deste plano. Não há reembolso automático.',
        confirmLabel: 'Continuar',
        danger: true)) {
      return;
    }
    if (!context.mounted) return;
    final reason = await askText(context, title: 'Motivo (opcional)', label: 'Motivo', confirmLabel: 'Encerrar acesso');
    if (reason == null || !context.mounted) return;
    try {
      final msg = await ref.read(apiProvider).revokeSubscription(sub.id, reason: reason);
      if (context.mounted) showMessage(context, msg);
      await onChanged();
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(sub.plan?.name ?? 'Acesso', style: const TextStyle(fontWeight: FontWeight.w700))),
            Pill(label: sub.statusLabel, color: toneColor(context, sub.statusTone)),
          ]),
          if (sub.user != null) Text(sub.user!.title),
          Text(
            [
              'Início ${Fmt.date(sub.startsAt)}',
              sub.lifetime ? 'vitalício' : 'até ${Fmt.date(sub.expiresAt)}',
            ].join(' · '),
            style: TextStyle(color: context.colors.muted, fontSize: 13),
          ),
          if (sub.revokedAt != null)
            Text('Encerrado em ${Fmt.date(sub.revokedAt)}${sub.revokeReason != null ? ': ${sub.revokeReason}' : ''}',
                style: TextStyle(color: context.colors.danger, fontSize: 13)),
          if (sub.canRevoke)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => _revoke(context, ref),
                child: Text('Encerrar acesso', style: TextStyle(color: context.colors.danger)),
              ),
            ),
        ]),
      ),
    );
  }
}
