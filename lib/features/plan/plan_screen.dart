import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/theme.dart';
import '../../data/models/me.dart';
import '../../data/models/plans.dart';
import '../../widgets/brand.dart';
import '../../widgets/states.dart';
import '../home/home_screen.dart';

/// Meu plano: seu plano e o uso de hoje em destaque, depois os planos lado a lado (igual ao site).
///
/// Regra das lojas (README.md → Pagamento): a versão 1 NÃO vende plano no app.
/// Sem botão de assinar, sem link de pagamento e sem mandar para o site.
class PlanScreen extends ConsumerWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(plansProvider);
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
          const SizedBox(height: 22),
          Text('Compare os planos', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('Veja o que cada plano libera para os seus bots.', style: TextStyle(color: context.colors.muted)),
          const SizedBox(height: 14),
          for (final p in r.plans) ...[
            _PlanCard(plan: p, current: p.key == r.current?.key, featured: p.key == 'pro'),
            const SizedBox(height: 14),
          ],
          const _SoonNote(),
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final reached = plan.limitReached;
    Widget stat(IconData icon, String label, String value) => Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: .1), borderRadius: BorderRadius.circular(14)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(icon, size: 18, color: AppTheme.limao),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w800, fontSize: 17, color: Colors.white)),
              Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFFD6DFFF))),
            ]),
          ),
        );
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
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.limao, borderRadius: BorderRadius.circular(999)),
                child: const Text('SEU PLANO', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppTheme.azulNoite, letterSpacing: .6)),
              ),
              const Spacer(),
              if (plan.paidUntil != null)
                Text('Pago até ${Fmt.date(plan.paidUntil)}', style: const TextStyle(color: Color(0xFFEAEEFF), fontSize: 12.5)),
            ]),
            const SizedBox(height: 14),
            Text(plan.name, style: const TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w800, fontSize: 34, letterSpacing: -1, color: Colors.white)),
            Text(plan.price == Decimal.zero ? 'Sem mensalidade' : Fmt.planPricePerMonth(plan.price), style: const TextStyle(color: Color(0xFFEAEEFF), fontSize: 15)),
            const SizedBox(height: 16),
            Row(children: [
              stat(Icons.smart_toy_outlined, 'Bots de ofertas', plan.maxOfferBots == null ? 'Sem limite' : 'Até ${plan.maxOfferBots}'),
              const SizedBox(width: 10),
              stat(Icons.send_rounded, 'Posts por dia', plan.dailyPosts == null ? 'Sem limite' : '${plan.dailyPosts}'),
              const SizedBox(width: 10),
              stat(Icons.chat_outlined, 'WhatsApp', plan.whatsapp ? 'Incluído' : 'Não'),
            ]),
            if (plan.limited) ...[
              const SizedBox(height: 16),
              Row(children: [
                const Expanded(child: Text('Uso de hoje', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
                Text('${plan.postsToday} de ${plan.dailyPosts ?? 0}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ]),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: plan.usage,
                  minHeight: 10,
                  backgroundColor: Colors.white.withValues(alpha: .2),
                  color: reached ? const Color(0xFFFFC4C9) : AppTheme.limao,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                reached ? 'Limite de hoje atingido. As ofertas ficam na fila até amanhã.' : 'Restam ${plan.postsLeft ?? 0} posts hoje. O contador zera à meia-noite.',
                style: const TextStyle(color: Color(0xFFEAEEFF), fontSize: 13),
              ),
            ] else ...[
              const SizedBox(height: 14),
              Text('Hoje: ${Fmt.integer(plan.postsToday)} posts', style: const TextStyle(color: Color(0xFFEAEEFF))),
            ],
          ]),
        ),
      ]),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.plan, required this.current, required this.featured});

  final PlanOption plan;
  final bool current;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? AppTheme.limao : AppTheme.azul;
    final c = context.colors;
    final free = plan.price == Decimal.zero;
    return Stack(clipBehavior: Clip.none, children: [
      Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: featured ? accent : c.border, width: featured ? 2.2 : 1),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(plan.name, style: Theme.of(context).textTheme.titleLarge)),
              if (current)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppTheme.limao, borderRadius: BorderRadius.circular(999)),
                  child: const Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.check_rounded, size: 14, color: AppTheme.azulNoite),
                    SizedBox(width: 4),
                    Text('Seu plano', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.azulNoite)),
                  ]),
                ),
            ]),
            const SizedBox(height: 8),
            if (free)
              Text('Grátis', style: TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w800, fontSize: 34, letterSpacing: -1, color: accent))
            else
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('R\$ ', style: TextStyle(color: c.muted, fontWeight: FontWeight.w600))),
                Text(Fmt.planPriceNumber(plan.price), style: TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w800, fontSize: 38, letterSpacing: -1.2, color: accent)),
                Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(' /mês', style: TextStyle(color: c.muted))),
              ]),
            if (plan.tagline.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(plan.tagline, style: TextStyle(color: c.muted, height: 1.35)),
            ],
            const SizedBox(height: 14),
            Divider(color: c.border, height: 1),
            const SizedBox(height: 14),
            for (final f in plan.features)
              Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.only(top: 1),
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: AppTheme.limao),
                    child: const Icon(Icons.check_rounded, size: 14, color: AppTheme.azulNoite),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(f, style: const TextStyle(height: 1.35))),
                ]),
              ),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: current
                  ? const OutlinedButton(onPressed: null, child: Text('Seu plano atual'))
                  : const FilledButton(onPressed: null, child: Text('Assinatura em breve')),
            ),
          ]),
        ),
      ),
      if (featured)
        Positioned(
          top: -12,
          right: 18,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(color: AppTheme.limao, borderRadius: BorderRadius.circular(999)),
            child: const Text('Mais escolhido', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.azulNoite)),
          ),
        ),
    ]);
  }
}

class _SoonNote extends StatelessWidget {
  const _SoonNote();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.info_outline_rounded, size: 18, color: context.colors.muted),
          const SizedBox(width: 8),
          Expanded(
            child: Text('A assinatura pelo app chega em breve. Enquanto isso, seu plano atual continua funcionando normalmente.',
                style: TextStyle(color: context.colors.muted, fontSize: 13, height: 1.4)),
          ),
        ]),
      );
}
