import '../../data/models/bots.dart';

/// Um passo do "Falta X de N" do Início.
class OnboardingStep {
  const OnboardingStep({
    required this.label,
    required this.done,
    required this.route,
  });

  final String label;
  final bool done;

  /// Para onde o toque leva (rota do go_router).
  final String route;
}

class OnboardingPlan {
  const OnboardingPlan({required this.steps, this.botId});

  final List<OnboardingStep> steps;
  final int? botId;

  int get total => steps.length;
  int get done => steps.where((s) => s.done).length;
  int get missing => total - done;
  OnboardingStep? get next => steps.where((s) => !s.done).firstOrNull;
}

/// Rota de um passo do bot, a partir do texto que a API manda (o app não tem os textos escritos).
String routeForStep(String label, int botId) {
  final l = label.toLowerCase();
  if (l.contains('token') ||
      l.contains('telegram') ||
      l.contains('canal') ||
      l.contains('grupo')) {
    return '/bots/$botId?section=telegram';
  }
  if (l.contains('loja') || l.contains('conta')) return '/stores';
  return '/bots/$botId';
}

/// Passos para o usuário novo, ou null quando não há o que mostrar (tudo pronto ou sem dados).
///
/// Sem bot: o primeiro passo é criar o bot. Com bot: usa o checklist `setup` do bot mais adiantado
/// (só os passos obrigatórios). Some quando algum bot já tem tudo pronto.
OnboardingPlan? buildOnboarding(BotsResponse r) {
  if (r.items.isEmpty) {
    return const OnboardingPlan(
      steps: [
        OnboardingStep(
          label: 'Criar seu primeiro bot',
          done: false,
          route: '/bots',
        ),
        OnboardingStep(
          label: 'Conectar uma loja',
          done: false,
          route: '/stores',
        ),
        OnboardingStep(label: 'Token do Telegram', done: false, route: '/bots'),
        OnboardingStep(
          label: 'Canal ou grupo do Telegram',
          done: false,
          route: '/bots',
        ),
        OnboardingStep(label: 'Ligar o bot', done: false, route: '/bots'),
      ],
    );
  }
  final withSetup = r.items
      .where((b) => b.setup.steps.any((s) => !s.optional))
      .toList();
  if (withSetup.isEmpty) return null;
  double progress(Bot b) {
    final req = b.setup.steps.where((s) => !s.optional).toList();
    return req.where((s) => s.done).length / req.length;
  }

  if (withSetup.any((b) => progress(b) >= 1)) return null;
  final bot = withSetup.reduce((a, b) => progress(b) > progress(a) ? b : a);
  return OnboardingPlan(
    botId: bot.id,
    steps: [
      for (final s in bot.setup.steps.where((s) => !s.optional))
        OnboardingStep(
          label: s.label,
          done: s.done,
          route: routeForStep(s.label, bot.id),
        ),
    ],
  );
}
