import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/me.dart';
import '../../data/models/plans.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';
import '../home/home_screen.dart';
import '../web/web_link.dart';

/// Meu plano: plano atual, uso de hoje e comparação — tudo do GET /plans.
///
/// Regra das lojas (README.md → Pagamento): a versão 1 NÃO vende plano no app.
/// Sem botão de assinar e sem link de pagamento. No iOS, nem link para o site.
class PlanScreen extends ConsumerWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(plansProvider);
    // Só no Android, e só se o servidor ligar `plan_web_link` (padrão: desligado).
    final allowLink = !kIsWeb &&
        Platform.isAndroid &&
        (ref.watch(appConfigProvider).value?.features['plan_web_link'] ?? false);
    Future<void> refresh() async {
      ref.invalidate(plansProvider);
      await ref.read(plansProvider.future).then((_) {}, onError: (_) {});
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Meu plano')),
      body: AsyncBody<PlansResponse>(
        value: value,
        onRefresh: refresh,
        skeleton: const SkeletonList(count: 3, itemHeight: 180),
        builder: (r) => [
          if (r.current != null) _CurrentPlan(plan: r.current!),
          const SizedBox(height: 20),
          Text('Planos', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          for (final p in r.plans) ...[
            _PlanCard(plan: p, current: p.key == r.current?.key),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 4),
          Card(
            color: context.colors.infoSoft,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.info_outline_rounded, color: context.colors.info),
                const SizedBox(width: 10),
                const Expanded(child: Text('Para mudar de plano, acesse sua conta pelo site.')),
              ]),
            ),
          ),
          if (allowLink) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => openPanel(context, PanelPaths.billing, title: 'Meu plano'),
              child: const Text('Abrir minha conta no site'),
            ),
          ],
        ],
      ),
    );
  }
}

class _CurrentPlan extends StatelessWidget {
  const _CurrentPlan({required this.plan});

  final PlanUsage plan;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SectionCard(
      title: 'Seu plano',
      trailing: Pill(label: plan.name, color: Theme.of(context).colorScheme.primary),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(Fmt.planPricePerMonth(plan.price),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        KeyValueRow(label: 'Bots de ofertas', value: plan.maxOfferBots == null ? 'Sem limite' : 'Até ${plan.maxOfferBots}'),
        KeyValueRow(label: 'WhatsApp', value: plan.whatsapp ? 'Incluído' : 'Não incluído'),
        KeyValueRow(label: 'Posts por dia', value: plan.dailyPosts == null ? 'Sem limite' : '${plan.dailyPosts}'),
        KeyValueRow(label: 'Posts hoje', value: Fmt.integer(plan.postsToday)),
        if (plan.paidUntil != null) KeyValueRow(label: 'Pago até', value: Fmt.date(plan.paidUntil)),
        if (plan.limited) ...[
          const SizedBox(height: 8),
          UsageBar(value: plan.usage, danger: plan.limitReached),
          const SizedBox(height: 6),
          Text(
            plan.limitReached
                ? 'Limite de hoje atingido. As ofertas ficam na fila até amanhã.'
                : 'Restam ${plan.postsLeft ?? 0} posts hoje.',
            style: TextStyle(color: plan.limitReached ? c.danger : c.muted, fontSize: 13),
          ),
        ],
      ]),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.plan, required this.current});

  final PlanOption plan;
  final bool current;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final c = context.colors;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        side: BorderSide(color: current ? primary : c.border, width: current ? 2 : 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(plan.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
            if (current) Pill(label: 'Seu plano', color: primary, icon: Icons.check_rounded),
          ]),
          const SizedBox(height: 4),
          Text(Fmt.planPricePerMonth(plan.price),
              style: TextStyle(fontWeight: FontWeight.w700, color: primary)),
          if (plan.tagline.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(plan.tagline, style: TextStyle(color: c.muted)),
          ],
          const SizedBox(height: 10),
          for (final f in plan.features)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.check_rounded, size: 18, color: c.ok),
                const SizedBox(width: 6),
                Expanded(child: Text(f)),
              ]),
            ),
        ]),
      ),
    );
  }
}
