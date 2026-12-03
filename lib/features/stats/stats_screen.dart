import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/stats.dart';
import '../../data/repos/stores_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';

typedef StatsKey = ({int? botId, int days});

final statsProvider = FutureProvider.autoDispose.family<OfferStats, StatsKey>(
  (ref, k) => ref.read(apiProvider).stats(botId: k.botId, days: k.days),
);

/// Estatísticas: posts por dia, por loja, por tipo, por bot, as melhores ofertas e o relatório da Shopee.
class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  StatsKey _key = (botId: null, days: 30);
  bool _refreshing = false;

  Future<void> _reload() async {
    ref.invalidate(statsProvider(_key));
    await ref.read(statsProvider(_key).future).then((_) {}, onError: (_) {});
  }

  Future<void> _refreshShopee() async {
    setState(() => _refreshing = true);
    try {
      final msg = await ref.read(apiProvider).refreshShopee(days: _key.days);
      if (mounted) showMessage(context, msg);
      await _reload();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(statsProvider(_key));
    final data = value.value;
    return Scaffold(
      appBar: AppBar(title: const Text('Estatísticas')),
      body: AsyncBody<OfferStats>(
        value: value,
        onRefresh: _reload,
        skeleton: const SkeletonList(count: 4, itemHeight: 150),
        builder: (s) => [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final d in s.periods)
                ChoiceChip(
                  label: Text('$d dias'),
                  selected: _key.days == d,
                  onSelected: (_) =>
                      setState(() => _key = (botId: _key.botId, days: d)),
                ),
            ],
          ),
          if ((data?.bots.length ?? 0) > 1) ...[
            const SizedBox(height: 12),
            DropdownButtonFormField<int?>(
              initialValue: _key.botId,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Bot',
                isDense: true,
              ),
              items: [
                const DropdownMenuItem<int?>(
                  value: null,
                  child: Text('Todos os bots'),
                ),
                for (final b in s.bots)
                  DropdownMenuItem<int?>(
                    value: b.id,
                    child: Text(b.name, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: (v) =>
                  setState(() => _key = (botId: v, days: _key.days)),
            ),
          ],
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, box) {
              final w = (box.maxWidth - 12) / 2;
              final c = context.colors;
              final tiles = [
                StatTile(
                  label: 'Posts no Telegram',
                  value: Fmt.integer(s.telegram),
                  icon: Icons.send_rounded,
                  brand: Brand.telegram,
                  color: c.series[0],
                ),
                StatTile(
                  label: 'Posts no WhatsApp',
                  value: Fmt.integer(s.whatsapp),
                  icon: Icons.chat_outlined,
                  brand: Brand.whatsapp,
                  color: c.ok,
                ),
                StatTile(
                  label: 'Desconto médio',
                  value: '${s.avgDiscount}%',
                  icon: Icons.percent_rounded,
                  color: c.series[1],
                ),
                StatTile(
                  label: 'Preço suspeito',
                  value: Fmt.integer(s.suspicious),
                  icon: Icons.report_outlined,
                  color: c.warn,
                ),
              ];
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final t in tiles)
                    SizedBox(
                      width: w,
                      height:
                          104 *
                          MediaQuery.textScalerOf(
                            context,
                          ).scale(1).clamp(1.0, 1.5),
                      child: t,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          SectionCard(
            title: 'Posts por dia',
            child: _DailyChart(daily: s.daily),
          ),
          if (s.byStore.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Por loja',
              child: _Bars(items: s.byStore),
            ),
          ],
          if (s.types.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Por tipo de produto',
              child: _Bars(items: s.types),
            ),
          ],
          if (s.byBot != null && s.byBot!.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Por bot',
              child: _Bars(items: s.byBot!),
            ),
          ],
          if (s.top.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'Melhores ofertas publicadas',
              child: Column(
                children: [
                  for (final o in s.top)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        o.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        [
                          o.storeName,
                          Fmt.money(o.price),
                        ].whereType<String>().join(' · '),
                      ),
                      trailing: o.discountPct == null
                          ? null
                          : Pill(
                              label: '-${o.discountPct}%',
                              color: context.colors.ok,
                            ),
                      onTap: o.productUrl == null
                          ? null
                          : () => openExternal(o.productUrl!),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          _ShopeeSection(
            shopee: s.shopee,
            refreshing: _refreshing,
            onRefresh: _refreshShopee,
          ),
        ],
      ),
    );
  }
}

class _DailyChart extends StatelessWidget {
  const _DailyChart({required this.daily});

  final List<StatsDay> daily;

  @override
  Widget build(BuildContext context) {
    if (daily.isEmpty) {
      return Text(
        'Sem posts no período.',
        style: TextStyle(color: context.colors.muted),
      );
    }
    final maxY = daily
        .map((d) => d.total)
        .fold<int>(0, (a, b) => a > b ? a : b);
    final step = daily.length <= 8 ? 1 : (daily.length / 5).ceil();
    final primary = Theme.of(context).colorScheme.primary;
    return SizedBox(
      height: 170,
      child: BarChart(
        BarChartData(
          maxY: maxY == 0 ? 1 : maxY * 1.15,
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: context.colors.border, strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 28),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 22,
                getTitlesWidget: (v, meta) {
                  final i = v.toInt();
                  if (i < 0 ||
                      i >= daily.length ||
                      (i % step != 0 && i != daily.length - 1) ||
                      (i != daily.length - 1 && daily.length - 1 - i < step)) {
                    return const SizedBox.shrink();
                  }
                  return SideTitleWidget(
                    meta: meta,
                    child: Text(
                      Fmt.day(daily[i].day),
                      style: TextStyle(
                        fontSize: 10,
                        color: context.colors.muted,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < daily.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: daily[i].total.toDouble(),
                    color: primary,
                    width: daily.length > 40 ? 3 : (daily.length > 20 ? 6 : 12),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(3),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Bars extends StatelessWidget {
  const _Bars({required this.items});

  final List<LabelCount> items;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final i in items)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(i.label, overflow: TextOverflow.ellipsis),
                  ),
                  Text(
                    Fmt.integer(i.count),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              UsageBar(value: (i.pct / 100).clamp(0, 1)),
            ],
          ),
        ),
    ],
  );
}

class _ShopeeSection extends StatelessWidget {
  const _ShopeeSection({
    required this.shopee,
    required this.refreshing,
    required this.onRefresh,
  });

  final ShopeeStats? shopee;
  final bool refreshing;
  final VoidCallback onRefresh;

  Widget _block(BuildContext context, String title, ShopeeBlock b) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      KeyValueRow(label: 'Pedidos', value: Fmt.integer(b.orders)),
      KeyValueRow(
        label: 'Comissão',
        value: Fmt.money(b.commission),
        valueColor: context.colors.money,
      ),
      KeyValueRow(label: 'Cancelados', value: Fmt.integer(b.cancelled)),
      for (final st in b.byStatus)
        KeyValueRow(label: '  ${st.label}', value: Fmt.integer(st.count)),
      if (b.products.isNotEmpty) ...[
        const SizedBox(height: 6),
        Text(
          'Produtos',
          style: TextStyle(color: context.colors.muted, fontSize: 13),
        ),
        for (final p in b.products)
          KeyValueRow(
            label: '${p.name} (${p.qty})',
            value: Fmt.money(p.commission),
          ),
      ],
      if (b.groups.isNotEmpty) ...[
        const SizedBox(height: 6),
        Text(
          'De onde vieram as vendas',
          style: TextStyle(color: context.colors.muted, fontSize: 13),
        ),
        for (final g in b.groups)
          KeyValueRow(
            label: '${g.bot} · ${g.channel} · ${g.hour}',
            value: '${g.orders} · ${Fmt.money(g.commission)}',
          ),
      ],
    ],
  );

  @override
  Widget build(BuildContext context) {
    final s = shopee;
    return SectionCard(
      title: 'Relatório da Shopee',
      trailing: s == null
          ? null
          : IconButton(
              tooltip: 'Atualizar relatório',
              onPressed: refreshing ? null : onRefresh,
              icon: refreshing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.refresh_rounded),
            ),
      child: s == null
          ? Text(
              'A Shopee não está configurada. Configure em Lojas e APIs.',
              style: TextStyle(color: context.colors.muted),
            )
          : !s.available
          ? Text(
              s.error ?? 'Não foi possível ler o relatório.',
              style: TextStyle(color: context.colors.danger),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (s.updatedAt != null)
                  Text(
                    'Lido em ${Fmt.dateTime(s.updatedAt)}',
                    style: TextStyle(color: context.colors.muted, fontSize: 12),
                  ),
                if (s.today != null) ...[
                  const SizedBox(height: 8),
                  _block(context, 'Hoje', s.today!),
                ],
                if (s.period != null) ...[
                  const Divider(height: 24),
                  _block(context, 'No período', s.period!),
                ],
              ],
            ),
    );
  }
}
