import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/dashboard.dart';
import '../../data/models/me.dart';
import '../../data/models/plans.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/earnings_chart.dart';
import '../../widgets/states.dart';
import '../web/web_link.dart';

final dashboardProvider = FutureProvider.autoDispose<Dashboard>(
  (ref) => ref.read(apiProvider).dashboard(),
);
final plansProvider = FutureProvider.autoDispose<PlansResponse>(
  (ref) => ref.read(apiProvider).plans(),
);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(dashboardProvider);
    ref.invalidate(plansProvider);
    await Future.wait([
      ref.read(dashboardProvider.future).then((_) {}, onError: (_) {}),
      ref.read(plansProvider.future).then((_) {}, onError: (_) {}),
    ]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dash = ref.watch(dashboardProvider);
    final plan =
        ref.watch(plansProvider).value?.current ??
        ref.watch(sessionProvider).me?.plan;
    final name = ref.watch(sessionProvider).me?.account?.name;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Início'),
        actions: [
          if (plan != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ActionChip(
                avatar: const Icon(Icons.workspace_premium_outlined, size: 18),
                label: Text(plan.name),
                onPressed: () => context.push('/plan'),
              ),
            ),
        ],
      ),
      body: AsyncBody<Dashboard>(
        value: dash,
        onRefresh: () => _refresh(ref),
        skeleton: const SkeletonList(grid: true, count: 2, itemHeight: 180),
        builder: (d) => [
          if (name != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                'Olá, $name',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          if (plan != null && plan.limited) ...[
            PlanUsageCard(plan: plan),
            const SizedBox(height: 12),
          ],
          if (!d.offersModuleOnline) ...[
            _Notice(
              icon: Icons.cloud_off_rounded,
              color: context.colors.danger,
              text:
                  'O robô de ofertas está fora do ar. Os posts voltam sozinhos quando ele voltar.',
            ),
            const SizedBox(height: 12),
          ],
          if (d.attention > 0) ...[
            _Notice(
              icon: Icons.notification_important_outlined,
              color: context.colors.warn,
              text: d.attention == 1
                  ? '1 item precisa da sua atenção.'
                  : '${d.attention} itens precisam da sua atenção.',
              action: 'Ver no painel',
              onTap: () => openPanel(context, PanelPaths.home, title: 'Painel'),
            ),
            const SizedBox(height: 12),
          ],
          _StatsGrid(d: d),
          if (!d.shopeeConnected) ...[
            const SizedBox(height: 12),
            _Notice(
              icon: Icons.link_rounded,
              color: context.colors.info,
              text: 'Conecte a Shopee para ver suas comissões aqui.',
              action: 'Conectar',
              onTap: () => openPanel(
                context,
                PanelPaths.storesSettings,
                title: 'Lojas e APIs',
              ),
            ),
          ],
          const SizedBox(height: 16),
          SectionCard(
            title: 'Ganhos por dia',
            trailing: TextButton(
              onPressed: () => context.go('/finance'),
              child: const Text('Ver mais'),
            ),
            child: EarningsChart(daily: d.daily),
          ),
          if (d.offersWaiting > 0) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.local_offer_outlined),
                title: Text(
                  d.offersWaiting == 1
                      ? '1 oferta aguardando'
                      : '${d.offersWaiting} ofertas aguardando',
                ),
                subtitle: const Text('Escolha o que publicar'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/offers'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.d});

  final Dashboard d;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final tiles = [
      StatTile(
        label: 'Comissão hoje',
        value: Fmt.money(d.commissionToday),
        icon: Icons.payments_outlined,
        color: c.ok,
        hint: d.shopeeConnected ? null : 'Shopee não conectada',
      ),
      StatTile(
        label: 'Pedidos hoje',
        value: Fmt.integer(d.ordersToday),
        icon: Icons.shopping_bag_outlined,
        color: c.series[0],
      ),
      StatTile(
        label: 'Ganho 30 dias',
        value: Fmt.money(d.earned30d),
        icon: Icons.trending_up_rounded,
        color: Theme.of(context).colorScheme.primary,
      ),
      StatTile(
        label: 'Posts em 24h',
        value: Fmt.integer(d.posts24h),
        icon: Icons.send_rounded,
        brand: Brand.telegram,
        color: c.series[1],
        hint: d.whatsapp24h > 0 ? '${d.whatsapp24h} no WhatsApp' : null,
      ),
      StatTile(
        label: 'Bots ligados',
        value: '${d.botsActive} de ${d.botsTotal}',
        icon: Icons.smart_toy_outlined,
        color: d.botsActive > 0 ? c.ok : c.warn,
      ),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final w = (box.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (var i = 0; i < tiles.length; i++)
              SizedBox(
                // o último ocupa a linha inteira quando sobra sozinho
                width: (i == tiles.length - 1 && tiles.length.isOdd)
                    ? box.maxWidth
                    : w,
                height:
                    116 *
                    MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.5),
                child: tiles[i],
              ),
          ],
        );
      },
    );
  }
}

/// Aviso do plano com limite: "X de 3 posts hoje" + barra + Ver planos.
class PlanUsageCard extends StatelessWidget {
  const PlanUsageCard({super.key, required this.plan});

  final PlanUsage plan;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final limit = plan.dailyPosts ?? 0;
    return Card(
      color: plan.limitReached ? c.dangerSoft : c.primarySoft,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Plano ${plan.name}: ${plan.postsToday} de $limit posts hoje',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            UsageBar(value: plan.usage, danger: plan.limitReached),
            const SizedBox(height: 10),
            Text(
              plan.limitReached
                  ? 'Limite de hoje atingido. As ofertas ficam na fila até amanhã.'
                  : 'Quando chegar no limite, as ofertas ficam na fila até amanhã.',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => context.push('/plan'),
                icon: const Icon(Icons.workspace_premium_outlined),
                label: const Text('Ver planos'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({
    required this.icon,
    required this.color,
    required this.text,
    this.action,
    this.onTap,
  });

  final IconData icon;
  final Color color;
  final String text;
  final String? action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .1),
      borderRadius: BorderRadius.circular(AppTheme.radius),
      border: Border.all(color: color.withValues(alpha: .3)),
    ),
    child: Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
        if (action != null) TextButton(onPressed: onTap, child: Text(action!)),
      ],
    ),
  );
}
