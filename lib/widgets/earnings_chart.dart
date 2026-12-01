import 'package:decimal/decimal.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../core/format.dart';
import '../core/theme.dart';
import '../data/models/dashboard.dart';

/// Gráfico de ganhos por dia: Shopee + vendas do bot, empilhados.
class EarningsChart extends StatelessWidget {
  const EarningsChart({super.key, required this.daily, this.height = 190});

  final List<DailyPoint> daily;
  final double height;

  // só para desenhar a barra; os valores mostrados continuam em Decimal
  static double _h(Decimal d) => d.toDouble();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final primary = Theme.of(context).colorScheme.primary;
    if (daily.isEmpty) {
      return SizedBox(
        height: 80,
        child: Center(child: Text('Sem dados no período.', style: TextStyle(color: c.muted))),
      );
    }
    final allZero = daily.every((d) => d.total == Decimal.zero);
    final maxY = allZero ? 1.0 : daily.map((d) => _h(d.total)).reduce((a, b) => a > b ? a : b) * 1.15;
    final step = daily.length <= 8 ? 1 : (daily.length / 5).ceil();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: height,
          child: BarChart(
            BarChartData(
              maxY: maxY,
              minY: 0,
              alignment: BarChartAlignment.spaceBetween,
              gridData: FlGridData(
                drawVerticalLine: false,
                horizontalInterval: maxY / 4,
                getDrawingHorizontalLine: (_) => FlLine(color: c.border, strokeWidth: 1),
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                leftTitles: const AxisTitles(),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 22,
                    getTitlesWidget: (value, meta) {
                      final i = value.toInt();
                      final last = daily.length - 1;
                      if (i < 0 || i > last || (i % step != 0 && i != last) || (i != last && last - i < step)) {
                        return const SizedBox.shrink();
                      }
                      return SideTitleWidget(
                        meta: meta,
                        child: Text(Fmt.day(daily[i].day), style: TextStyle(fontSize: 10, color: c.muted)),
                      );
                    },
                  ),
                ),
              ),
              barTouchData: BarTouchData(
                touchTooltipData: BarTouchTooltipData(
                  getTooltipColor: (_) => Theme.of(context).colorScheme.inverseSurface,
                  getTooltipItem: (group, _, _, _) {
                    final d = daily[group.x];
                    return BarTooltipItem(
                      '${Fmt.day(d.day)}\n${Fmt.money(d.total)}',
                      TextStyle(color: Theme.of(context).colorScheme.onInverseSurface, fontWeight: FontWeight.w600),
                    );
                  },
                ),
              ),
              barGroups: [
                for (var i = 0; i < daily.length; i++)
                  BarChartGroupData(x: i, barRods: [
                    BarChartRodData(
                      toY: _h(daily[i].total),
                      width: daily.length > 40 ? 3 : (daily.length > 20 ? 6 : 12),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
                      rodStackItems: [
                        BarChartRodStackItem(0, _h(daily[i].shopee), primary),
                        BarChartRodStackItem(_h(daily[i].shopee), _h(daily[i].shopee) + _h(daily[i].sales), c.series[2]),
                      ],
                      color: primary,
                    ),
                  ]),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(spacing: 16, children: [
          _Legend(color: primary, label: 'Comissões'),
          _Legend(color: c.series[2], label: 'Vendas do bot'),
        ]),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(fontSize: 12, color: context.colors.muted)),
      ]);
}
