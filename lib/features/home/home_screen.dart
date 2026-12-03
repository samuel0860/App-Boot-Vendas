import 'package:decimal/decimal.dart';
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
import '../../core/theme_mode.dart';
import '../bots/bots_screen.dart';
import 'onboarding.dart';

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
    ref.invalidate(botsProvider);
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
          const ThemeToggleButton(),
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
          _Hero(name: firstName(name), summary: d),
          const SizedBox(height: 14),
          const _QuickActions(),
          const SizedBox(height: 16),
          const _OnboardingCard(),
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
              action: 'Ver bots',
              onTap: () => context.go('/bots'),
            ),
            const SizedBox(height: 12),
          ],
          const _SectionTitle(
            icon: Icons.campaign_outlined,
            title: 'Promoções e afiliados',
            subtitle: 'O que os bots postam e a comissão dos seus links.',
          ),
          _StatsGrid(d: d),
          if (!d.shopeeConnected) ...[
            const SizedBox(height: 12),
            _Notice(
              icon: Icons.link_rounded,
              color: context.colors.info,
              text: 'Conecte a Shopee para ver suas comissões aqui.',
              action: 'Conectar',
              onTap: () => context.push('/stores'),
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
          if (d.sales30d != null && (d.sales30d! > Decimal.zero || d.clients > 0)) ...[
            const SizedBox(height: 22),
            const _SectionTitle(
              icon: Icons.shopping_cart_outlined,
              title: 'Bot de vendas (X1 no Telegram)',
              subtitle: 'Quem compra seus planos e conteúdos direto pelo bot.',
            ),
            _SalesGrid(d: d),
          ],
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppTheme.limao,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppTheme.azulNoite),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                Text(subtitle, style: TextStyle(color: c.muted, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SalesGrid extends StatelessWidget {
  const _SalesGrid({required this.d});

  final Dashboard d;

  @override
  Widget build(BuildContext context) {
    final tiles = [
      PaletteTile(
        label: 'Vendas em 30 dias',
        value: Fmt.money(d.sales30d),
        icon: Icons.shopping_cart_outlined,
        tone: TileTone.navy,
        hint: 'pagas pelo bot',
        onTap: () => context.push('/sales/orders'),
      ),
      PaletteTile(
        label: 'Clientes',
        value: Fmt.integer(d.clients),
        icon: Icons.people_outline_rounded,
        tone: TileTone.white,
        hint: 'no bot de vendas',
        onTap: () => context.push('/sales/customers'),
      ),
    ];
    return Row(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 124 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.5),
              child: tiles[i],
            ),
          ),
        ],
      ],
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.d});

  final Dashboard d;

  @override
  Widget build(BuildContext context) {
    final tiles = [
      PaletteTile(
        label: 'Comissão hoje',
        value: Fmt.money(d.commissionToday),
        icon: Icons.payments_outlined,
        tone: TileTone.navy,
        hint: d.shopeeConnected ? 'Shopee' : 'Shopee não conectada',
        onTap: () => context.go('/finance'),
      ),
      PaletteTile(
        label: 'Pedidos hoje',
        value: Fmt.integer(d.ordersToday),
        icon: Icons.shopping_bag_outlined,
        tone: TileTone.lime,
        hint: 'pelos seus links',
        onTap: () => context.go('/finance'),
      ),
      PaletteTile(
        label: 'Comissão em 30 dias',
        value: Fmt.money(d.earned30d - (d.sales30d ?? Decimal.zero)),
        icon: Icons.trending_up_rounded,
        tone: TileTone.white,
        hint: 'pelos seus links',
        onTap: () => context.go('/finance'),
      ),
      PaletteTile(
        label: 'Posts em 24h',
        value: Fmt.integer(d.posts24h),
        icon: Icons.send_rounded,
        brand: Brand.telegram,
        tone: TileTone.blue,
        hint: d.whatsapp24h > 0 ? '${d.whatsapp24h} no WhatsApp' : 'no Telegram',
        onTap: () => context.go('/offers'),
      ),
      PaletteTile(
        label: 'Bots ligados',
        value: '${d.botsActive} de ${d.botsTotal}',
        icon: Icons.smart_toy_outlined,
        tone: TileTone.navy,
        hint: d.offersModuleOnline ? 'módulo online' : 'módulo fora do ar',
        onTap: () => context.go('/bots'),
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
                    124 *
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
    final limit = plan.dailyPosts ?? 0;
    final reached = plan.limitReached;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.azulEscuro,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: .2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: AppTheme.limao, borderRadius: BorderRadius.circular(11)),
              child: const Icon(Icons.bolt_rounded, color: AppTheme.azulNoite, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Plano ${plan.name} · ${plan.postsToday} de $limit posts hoje',
                style: const TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w700, color: Colors.white, fontSize: 15),
              ),
            ),
          ]),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: plan.usage,
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: .2),
              color: reached ? const Color(0xFFFFC4C9) : AppTheme.limao,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            reached
                ? 'Limite de hoje atingido. As ofertas ficam na fila até amanhã.'
                : 'Quando chegar no limite, as ofertas ficam na fila até amanhã.',
            style: const TextStyle(color: Color(0xFFEAEEFF), fontSize: 13, height: 1.35),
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

/// Primeiro nome do jeito certo: "samuel@gmail.com" → "Samuel", "loja da ana" → "Loja".
String firstName(String? raw) {
  var n = (raw ?? '').trim();
  if (n.isEmpty) return '';
  if (n.contains('@')) n = n.split('@').first;
  n = n.split(RegExp(r'[\s._-]+')).first;
  return n.isEmpty ? '' : n[0].toUpperCase() + n.substring(1);
}

/// Boas-vindas: cartão azul com a grade do site, o nome e um resumo do dia.
class _Hero extends StatelessWidget {
  const _Hero({required this.name, required this.summary});

  final String name;
  final Dashboard summary;

  String get _greeting {
    final h = DateTime.now().hour;
    return h < 12 ? 'Bom dia' : (h < 18 ? 'Boa tarde' : 'Boa noite');
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: dark ? const [AppTheme.azulEscuro, AppTheme.azulNoite] : const [AppTheme.azul, AppTheme.azulEscuro],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: .2)),
      ),
      child: Stack(children: [
        const Positioned.fill(child: CustomPaint(painter: GridPainter())),
        Positioned(
          right: -40,
          top: -40,
          child: Container(width: 150, height: 150, decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.limao.withValues(alpha: .16))),
        ),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(_greeting, style: const TextStyle(color: Color(0xFFEAEEFF), fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 2),
            Row(children: [
              Flexible(
                child: Text(
                  name.isEmpty ? 'Olá!' : 'Olá, $name',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w800, fontSize: 28, letterSpacing: -.8, color: Colors.white),
                ),
              ),
              if (name.isNotEmpty) ...[
                const SizedBox(width: 8),
                const Icon(Icons.waving_hand_rounded, color: AppTheme.limao, size: 26),
              ],
            ]),
            const SizedBox(height: 6),
            Text(
              summary.botsActive > 0
                  ? '${summary.botsActive} ${summary.botsActive == 1 ? 'bot trabalhando' : 'bots trabalhando'} agora · ${summary.posts24h} posts em 24h'
                  : 'Seus bots estão desligados. Ligue um para as ofertas voltarem a sair.',
              style: const TextStyle(color: Color(0xFFEAEEFF), height: 1.35),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final items = <(IconData, String, VoidCallback)>[
      (Icons.add_rounded, 'Novo bot', () => context.go('/bots')),
      (Icons.local_offer_outlined, 'Ofertas', () => context.go('/offers')),
      (Icons.link_rounded, 'Postar link', () => context.push('/offers/import')),
      (Icons.menu_book_outlined, 'Guia', () => context.push('/help')),
    ];
    return Row(children: [
      for (var i = 0; i < items.length; i++) ...[
        if (i > 0) const SizedBox(width: 10),
        Expanded(child: _QuickAction(icon: items[i].$1, label: items[i].$2, onTap: items[i].$3, primary: i == 0)),
      ],
    ]);
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label, required this.onTap, this.primary = false});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = primary ? AppTheme.limao : (dark ? AppTheme.azulEscuro : Colors.white);
    final fg = primary ? AppTheme.azulNoite : (dark ? Colors.white : AppTheme.azul);
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: primary ? AppTheme.limao : context.colors.border),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, color: fg, size: 24),
              const SizedBox(height: 6),
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
      ),
    );
  }
}

/// "Falta X de N": passo a passo para o usuário novo. Some quando algum bot está pronto.
class _OnboardingCard extends ConsumerWidget {
  const _OnboardingCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bots = ref.watch(botsProvider).value;
    final plan = bots == null ? null : buildOnboarding(bots);
    if (plan == null) return const SizedBox.shrink();
    final c = context.colors;
    final next = plan.next;
    final title = plan.missing == 1 ? 'Falta 1 de ${plan.total}' : 'Faltam ${plan.missing} de ${plan.total}';
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Semantics(
              header: true,
              child: Text('$title para seu bot começar a postar',
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            ),
            const SizedBox(height: 10),
            Semantics(
              label: '${plan.done} de ${plan.total} passos concluídos',
              excludeSemantics: true,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(value: plan.done / plan.total, minHeight: 8),
              ),
            ),
            const SizedBox(height: 6),
            for (final s in plan.steps)
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: s.done ? null : () => context.push(s.route),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Row(children: [
                    Icon(s.done ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
                        size: 22, color: s.done ? c.ok : c.muted),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(s.label,
                          style: TextStyle(
                              decoration: s.done ? TextDecoration.lineThrough : null,
                              color: s.done ? c.muted : null)),
                    ),
                    if (!s.done) Icon(Icons.chevron_right_rounded, color: c.muted),
                  ]),
                ),
              ),
            if (next != null) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => context.push(next.route),
                  child: Text('Continuar: ${next.label}', maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}
