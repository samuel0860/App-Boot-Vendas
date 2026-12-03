import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';
import '../../widgets/brand.dart';

/// Guia rápido dentro do app: o passo a passo para o primeiro bot funcionar, sem sair para o site.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const _steps = <_Step>[
    _Step('Crie seu bot', Icons.smart_toy_outlined,
        'Na aba Bots, toque em Novo bot e dê um nome. Cada bot tem o seu próprio grupo, as suas lojas e os seus filtros.', '/bots', 'Ir para Bots'),
    _Step('Conecte as lojas', Icons.storefront_outlined,
        'Em Menu → Lojas e APIs, informe as credenciais de afiliado da Shopee, Mercado Livre, Amazon ou TikTok Shop. Sem isso o bot não encontra ofertas.', '/stores', 'Abrir Lojas e APIs'),
    _Step('Ligue o Telegram', null,
        'Crie um bot no @BotFather, copie o token e cole na aba Telegram do seu bot. Depois adicione o bot como administrador do seu canal ou grupo e informe o destino.', null, null,
        brand: Brand.telegram),
    _Step('WhatsApp (opcional)', null,
        'Na aba WhatsApp do bot, leia o QR Code com o celular que vai publicar e escolha os grupos. Planos pagos incluem o WhatsApp.', null, null,
        brand: Brand.whatsapp),
    _Step('Ajuste busca e modelo', Icons.tune_rounded,
        'Escolha palavras-chave, desconto mínimo, horários e o modelo do post. Ligue "produtos diversos" para não repetir itens parecidos.', null, null),
    _Step('Buscar e publicar', Icons.travel_explore_rounded,
        'Toque em Buscar agora para testar. Depois ligue o bot: ele busca sozinho e publica no ritmo que você definiu.', null, null),
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: AppBar(title: const Text('Guia rápido')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppTheme.azulEscuro, borderRadius: BorderRadius.circular(20)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Seu primeiro bot em 6 passos',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
              const SizedBox(height: 6),
              const Text('Tudo é feito aqui no app. Siga na ordem e, em poucos minutos, as ofertas começam a sair no seu grupo.',
                  style: TextStyle(color: Color(0xFFEAEEFF), height: 1.4)),
            ]),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < _steps.length; i++) ...[
            _StepCard(index: i + 1, step: _steps[i]),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 6),
          Card(
            color: c.infoSoft,
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.lightbulb_outline_rounded),
                SizedBox(width: 10),
                Expanded(child: Text('Dica: na tela do bot, "O que falta" mostra exatamente o próximo passo e leva você direto para ele.')),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Step {
  const _Step(this.title, this.icon, this.text, this.route, this.action, {this.brand});
  final String title;
  final IconData? icon;
  final String text;
  final String? route;
  final String? action;
  final Brand? brand;
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.index, required this.step});

  final int index;
  final _Step step;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppTheme.limao, borderRadius: BorderRadius.circular(13)),
            child: step.brand != null
                ? BrandIcon(step.brand!, size: 22)
                : Text('$index', style: const TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w800, color: AppTheme.azulNoite, fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                if (step.icon != null) ...[Icon(step.icon, size: 18, color: dark ? AppTheme.limao : AppTheme.azul), const SizedBox(width: 6)],
                Expanded(child: Text(step.title, style: Theme.of(context).textTheme.titleMedium)),
              ]),
              const SizedBox(height: 4),
              Text(step.text, style: TextStyle(color: context.colors.muted, height: 1.4)),
              if (step.route != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(onPressed: () => context.go(step.route!), child: Text(step.action ?? 'Abrir')),
                ),
            ]),
          ),
        ]),
      ),
    );
  }
}
