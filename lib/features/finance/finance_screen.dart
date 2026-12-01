import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/finance.dart';
import '../../widgets/cards.dart';
import '../../widgets/earnings_chart.dart';
import '../../widgets/states.dart';

/// Períodos aceitos pela API (`period`).
const financePeriods = [
  ('hoje', 'Hoje'),
  ('7', '7 dias'),
  ('30', '30 dias'),
  ('mes', 'Este mês'),
  ('90', '90 dias'),
];

class FinancePeriod extends Notifier<String> {
  @override
  String build() => 'mes';

  void select(String p) => state = p;
}

final financePeriodProvider = NotifierProvider<FinancePeriod, String>(FinancePeriod.new);

final financeProvider =
    FutureProvider.autoDispose.family<Finance, String>((ref, period) => ref.read(apiProvider).finance(period));

class FinanceScreen extends ConsumerWidget {
  const FinanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(financePeriodProvider);
    final value = ref.watch(financeProvider(period));
    Future<void> refresh() async {
      ref.invalidate(financeProvider(period));
      await ref.read(financeProvider(period).future).then((_) {}, onError: (_) {});
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ganhos'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Row(children: [
              for (final p in financePeriods)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(p.$2),
                    selected: period == p.$1,
                    onSelected: (_) => ref.read(financePeriodProvider.notifier).select(p.$1),
                  ),
                ),
            ]),
          ),
        ),
      ),
      body: AsyncBody<Finance>(
        value: value,
        onRefresh: refresh,
        skeleton: const SkeletonList(count: 3, itemHeight: 160),
        builder: (f) => _content(context, f),
      ),
    );
  }

  List<Widget> _content(BuildContext context, Finance f) {
    final c = context.colors;
    return [
      if (f.reportError != null) ...[
        Card(
          color: c.warnSoft,
          child: ListTile(
            leading: Icon(Icons.warning_amber_rounded, color: c.warn),
            title: const Text('Não conseguimos ler o relatório da Shopee'),
            subtitle: Text(f.reportError!),
          ),
        ),
        const SizedBox(height: 12),
      ],
      SectionCard(
        title: 'Total ${f.label.toLowerCase()}',
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(Fmt.money(f.total), style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: c.money)),
          const SizedBox(height: 8),
          KeyValueRow(label: 'Garantida', value: Fmt.money(f.confirmed), valueColor: c.ok),
          KeyValueRow(label: 'Pendente', value: Fmt.money(f.pending), valueColor: c.warn),
          KeyValueRow(label: 'Cancelada', value: Fmt.money(f.cancelled), valueColor: c.danger),
          KeyValueRow(label: 'Pedidos', value: Fmt.integer(f.orders)),
          KeyValueRow(label: 'Vendas do bot (${f.salesCount})', value: Fmt.money(f.sales)),
          KeyValueRow(label: 'Média por dia', value: Fmt.money(f.avgDay)),
          if (f.forecast != null) KeyValueRow(label: 'Previsão do mês', value: Fmt.money(f.forecast), bold: true),
          if (f.updatedAt != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('Relatório da Shopee lido em ${Fmt.dateTime(f.updatedAt)}',
                  style: TextStyle(color: c.muted, fontSize: 12)),
            ),
        ]),
      ),
      if (f.daily.isNotEmpty) ...[
        const SizedBox(height: 12),
        SectionCard(title: 'Por dia', child: EarningsChart(daily: f.daily)),
      ],
      const SizedBox(height: 12),
      SectionCard(
        title: 'Produtos que mais renderam',
        child: f.products.isEmpty
            ? Text('Nenhuma comissão no período ainda.', style: TextStyle(color: c.muted))
            : Column(children: [
                for (final (i, p) in f.products.indexed)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: CircleAvatar(radius: 14, backgroundColor: c.primarySoft, child: Text('${i + 1}', style: const TextStyle(fontSize: 12))),
                    title: Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text(p.qty == 1 ? '1 venda' : '${p.qty} vendas'),
                    trailing: Text(Fmt.money(p.commission), style: TextStyle(fontWeight: FontWeight.w700, color: c.money)),
                  ),
              ]),
      ),
      if (f.stores.isNotEmpty) ...[
        const SizedBox(height: 12),
        SectionCard(
          title: 'Por loja',
          child: Column(children: [
            for (final s in f.stores)
              KeyValueRow(
                label: s.connected ? s.name : '${s.name} (não conectada)',
                value: s.connected ? '${Fmt.money(s.commission)} · ${s.orders} ped.' : '—',
              ),
          ]),
        ),
      ],
      if (f.published.isNotEmpty) ...[
        const SizedBox(height: 12),
        SectionCard(
          title: 'Mais divulgados',
          child: Column(children: [
            for (final p in f.published)
              KeyValueRow(label: p.title, value: p.posts == 1 ? '1 post' : '${p.posts} posts'),
          ]),
        ),
      ],
      if (f.plans.isNotEmpty) ...[
        const SizedBox(height: 12),
        SectionCard(
          title: 'Vendas por plano do bot',
          child: Column(children: [for (final p in f.plans) KeyValueRow(label: p.name, value: Fmt.money(p.total))]),
        ),
      ],
    ];
  }
}
