import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/sales.dart';
import '../../data/repos/sales_repo.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/states.dart';
import 'orders_screens.dart';
import 'sales_common.dart';

// =========================================================================== clientes
class CustomersScreen extends ConsumerStatefulWidget {
  const CustomersScreen({super.key});

  @override
  ConsumerState<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends ConsumerState<CustomersScreen> {
  final _search = TextEditingController();
  final _listKey = GlobalKey<PagedListState<Customer>>();
  bool _active = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final api = ref.read(apiProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clientes'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(108),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Column(children: [
              TextField(
                controller: _search,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Nome, @usuário ou ID do Telegram',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    tooltip: 'Limpar busca',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _search.clear();
                      _listKey.currentState?.reload();
                    },
                  ),
                ),
                onSubmitted: (_) => _listKey.currentState?.reload(),
              ),
              const SizedBox(height: 6),
              Row(children: [
                FilterChip(
                  label: const Text('Usaram o bot nos últimos 7 dias'),
                  selected: _active,
                  onSelected: (v) {
                    setState(() => _active = v);
                    _listKey.currentState?.reload();
                  },
                ),
              ]),
            ]),
          ),
        ),
      ),
      body: PagedList<Customer>(
        key: _listKey,
        load: (_, page) => api.customers(q: _search.text, active: _active, page: page),
        emptyIcon: Icons.people_outline_rounded,
        emptyTitle: 'Nenhum cliente',
        emptyText: 'Quem iniciar o bot de vendas aparece aqui.',
        itemBuilder: (context, c, reload) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(child: Text(c.title.isEmpty ? '?' : c.title.characters.first.toUpperCase())),
            title: Text(c.title, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text([
              if (c.source != null) 'origem: ${c.source}',
              'visto ${Fmt.ago(c.lastSeenAt)}',
            ].join(' · ')),
            trailing: c.isBlocked ? Pill(label: 'Bloqueado', color: context.colors.danger) : const Icon(Icons.chevron_right_rounded),
            onTap: () async {
              await Navigator.of(context).push(MaterialPageRoute(builder: (_) => CustomerDetailScreen(id: c.id)));
              reload();
            },
          ),
        ),
      ),
    );
  }
}

class CustomerDetailScreen extends ConsumerStatefulWidget {
  const CustomerDetailScreen({super.key, required this.id});

  final int id;

  @override
  ConsumerState<CustomerDetailScreen> createState() => _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends ConsumerState<CustomerDetailScreen> {
  late Future<CustomerDetail> _future = ref.read(apiProvider).customer(widget.id);

  Future<void> _reload() async {
    setState(() => _future = ref.read(apiProvider).customer(widget.id));
    await _future.then((_) {}, onError: (_) {});
  }

  Future<void> _block(Customer c) async {
    final blocking = !c.isBlocked;
    if (blocking &&
        !await confirm(context,
            title: 'Bloquear ${c.title}?', message: 'A pessoa não consegue mais usar o bot de vendas.', confirmLabel: 'Bloquear', danger: true)) {
      return;
    }
    try {
      final msg = await ref.read(apiProvider).blockCustomer(c.id, blocking);
      if (mounted) showMessage(context, msg);
      await _reload();
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  Future<void> _anonymize(Customer c) async {
    if (!await confirm(context,
        title: 'Apagar dados pessoais?',
        message: 'Nome, @usuário, idioma e histórico de ${c.title} serão apagados (LGPD). Pedidos e pagamentos ficam. '
            'Não dá para desfazer.',
        confirmLabel: 'Continuar',
        danger: true)) {
      return;
    }
    if (!mounted) return;
    final typed = await askText(context, title: 'Confirme', label: 'Digite APAGAR', confirmLabel: 'Apagar dados');
    if (typed?.trim().toUpperCase() != 'APAGAR') {
      if (mounted && typed != null) showMessage(context, 'Nada foi apagado.');
      return;
    }
    try {
      final msg = await ref.read(apiProvider).anonymizeCustomer(c.id);
      if (mounted) showMessage(context, msg);
      await _reload();
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cliente')),
      body: FutureBuilder<CustomerDetail>(
        future: _future,
        builder: (context, snap) => AsyncBody<CustomerDetail>(
          value: snap.hasError ? AsyncError(snap.error!, StackTrace.empty) : (snap.hasData ? AsyncData(snap.data!) : const AsyncLoading()),
          onRefresh: _reload,
          errorBuilder: (e) => salesErrorBuilder(context, e),
          builder: (d) {
            final c = d.customer;
            return [
              SectionCard(
                title: c.title,
                trailing: c.isBlocked ? Pill(label: 'Bloqueado', color: context.colors.danger) : null,
                child: Column(children: [
                  if (c.telegramId != null) KeyValueRow(label: 'ID do Telegram', value: '${c.telegramId}'),
                  if (c.username != null) KeyValueRow(label: 'Usuário', value: '@${c.username}'),
                  if (c.source != null) KeyValueRow(label: 'Origem', value: c.source!),
                  if (c.languageCode != null) KeyValueRow(label: 'Idioma', value: c.languageCode!),
                  KeyValueRow(label: 'Desde', value: Fmt.date(c.createdAt)),
                  KeyValueRow(label: 'Último uso', value: Fmt.dateTime(c.lastSeenAt)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
                    OutlinedButton(onPressed: () => _block(c), child: Text(c.isBlocked ? 'Desbloquear' : 'Bloquear')),
                    if (d.canAnonymize)
                      OutlinedButton(
                        onPressed: () => _anonymize(c),
                        child: Text('Apagar dados (LGPD)', style: TextStyle(color: context.colors.danger)),
                      ),
                  ]),
                ]),
              ),
              if (d.subscriptions.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Assinaturas', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                for (final s in d.subscriptions)
                  Padding(padding: const EdgeInsets.only(bottom: 8), child: SubscriptionCard(sub: s, onChanged: _reload)),
              ],
              if (d.orders.isNotEmpty) ...[
                const SizedBox(height: 16),
                SectionCard(
                  title: 'Pedidos',
                  child: Column(children: [
                    for (final o in d.orders)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('${o.plan?.name ?? 'Pedido'} · ${Fmt.money(o.amount)}'),
                        subtitle: Text(Fmt.dateTime(o.createdAt)),
                        trailing: Pill(label: o.statusLabel, color: toneColor(context, o.statusTone)),
                        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderDetailScreen(id: o.id))),
                      ),
                  ]),
                ),
              ],
              if (d.history.isNotEmpty) ...[
                const SizedBox(height: 16),
                SectionCard(
                  title: 'Histórico',
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    for (final h in d.history)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(h.action, style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                            [Fmt.dateTime(h.at), for (final e in h.details.entries) '${e.key}: ${e.value}'].join(' · '),
                            style: TextStyle(color: context.colors.muted, fontSize: 12),
                          ),
                        ]),
                      ),
                  ]),
                ),
              ],
            ];
          },
        ),
      ),
    );
  }
}

// =========================================================================== funil
class FunnelScreen extends ConsumerStatefulWidget {
  const FunnelScreen({super.key});

  @override
  ConsumerState<FunnelScreen> createState() => _FunnelScreenState();
}

class _FunnelScreenState extends ConsumerState<FunnelScreen> {
  String _period = '30';
  late Future<Funnel> _future = ref.read(apiProvider).salesFunnel(_period);

  Future<void> _load() async {
    setState(() => _future = ref.read(apiProvider).salesFunnel(_period));
    await _future.then((_) {}, onError: (_) {});
  }

  Widget _row(BuildContext context, FunnelRow r, {bool total = false}) => Card(
        margin: const EdgeInsets.only(bottom: 8),
        color: total ? context.colors.primarySoft : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(r.source, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 6),
            KeyValueRow(label: 'Abriram o bot', value: Fmt.integer(r.users)),
            KeyValueRow(label: 'Geraram PIX', value: '${Fmt.integer(r.checkoutUsers)} (${r.checkoutRate.replaceAll('.', ',')}%)'),
            KeyValueRow(label: 'Compraram', value: '${Fmt.integer(r.buyers)} (${r.conversion.replaceAll('.', ',')}%)'),
            KeyValueRow(label: 'Pedidos pagos', value: Fmt.integer(r.ordersPaid)),
            KeyValueRow(label: 'Faturamento', value: Fmt.money(r.revenue), valueColor: context.colors.money, bold: true),
            KeyValueRow(label: 'Ticket médio', value: Fmt.money(r.ticket)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Funil por origem')),
      body: FutureBuilder<Funnel>(
        future: _future,
        builder: (context, snap) => AsyncBody<Funnel>(
          value: snap.hasError ? AsyncError(snap.error!, StackTrace.empty) : (snap.hasData ? AsyncData(snap.data!) : const AsyncLoading()),
          onRefresh: _load,
          errorBuilder: (e) => salesErrorBuilder(context, e),
          builder: (f) => [
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final p in f.periods)
                ChoiceChip(
                  label: Text(p.label),
                  selected: _period == p.value,
                  onSelected: (_) {
                    _period = p.value;
                    _load();
                  },
                ),
            ]),
            const SizedBox(height: 12),
            if (f.rows.isEmpty)
              const EmptyState(icon: Icons.filter_alt_outlined, title: 'Sem dados no período', message: 'Divulgue o link do bot com uma origem (exemplos abaixo).'),
            if (f.total != null && f.rows.isNotEmpty) _row(context, f.total!, total: true),
            for (final r in f.rows) _row(context, r),
            if (f.linkExamples.isNotEmpty) ...[
              const SizedBox(height: 8),
              SectionCard(
                title: 'Links com origem',
                child: Column(children: [
                  for (final l in f.linkExamples)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l.label),
                      subtitle: Text(l.link, style: const TextStyle(fontSize: 12)),
                      trailing: IconButton(tooltip: 'Copiar link', icon: const Icon(Icons.copy_rounded), onPressed: () => copyText(context, l.link, 'Link copiado.')),
                    ),
                ]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
