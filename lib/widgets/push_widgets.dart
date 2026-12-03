import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/push/push_gateway.dart';
import '../core/push/push_service.dart';
import '../core/theme.dart';
import 'states.dart';

/// Faixa discreta no topo quando chega um aviso com o app aberto. Toque abre a tela do aviso.
class PushBanner extends ConsumerWidget {
  const PushBanner({super.key, required this.message});

  final PushMessage message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final controller = ref.read(pushProvider.notifier);
    final text = [message.title, message.body].where((e) => e.isNotEmpty).join(' — ');
    return Material(
      color: c.primarySoft,
      child: SafeArea(
        bottom: false,
        child: Semantics(
          liveRegion: true,
          child: InkWell(
            onTap: controller.openBanner,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(children: [
                  Icon(Icons.notifications_active_outlined, size: 18, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(text, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Fechar aviso',
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: controller.dismissBanner,
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Explica para que servem os avisos e só então pede a permissão do sistema (uma vez, depois do login).
class PushPromptHost extends ConsumerStatefulWidget {
  const PushPromptHost({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<PushPromptHost> createState() => _PushPromptHostState();
}

class _PushPromptHostState extends ConsumerState<PushPromptHost> {
  bool _showing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (!mounted || _showing || !ref.read(pushProvider).shouldAsk) return;
    _showing = true;
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Receber avisos?'),
        content: const Text(
            'Avisamos quando um bot parar, o WhatsApp desconectar ou um limite for atingido. '
            'Você pode mudar isso depois em Minha conta.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Agora não')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Ativar')),
        ],
      ),
    ).then((yes) async {
      final controller = ref.read(pushProvider.notifier);
      if (yes == true) {
        await controller.enable();
      } else {
        await controller.dismissPrompt();
      }
      _showing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(pushProvider.select((s) => s.shouldAsk), (_, ask) {
      if (ask) WidgetsBinding.instance.addPostFrameCallback((_) => _check());
    });
    return widget.child;
  }
}

/// Minha conta → Notificações: liga/desliga e envia um teste. Some quando o aparelho não tem push.
class NotificationsTile extends ConsumerWidget {
  const NotificationsTile({super.key});

  Future<void> _toggle(BuildContext context, WidgetRef ref, bool on) async {
    final controller = ref.read(pushProvider.notifier);
    await controller.setEnabled(on);
    if (on && !ref.read(pushProvider).active && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Permissão negada. Ative as notificações do app nas configurações do aparelho.')));
    }
  }

  Future<void> _test(BuildContext context, WidgetRef ref) async {
    try {
      final r = await ref.read(pushProvider.notifier).sendTest();
      if (!context.mounted) return;
      final text = !r.enabled
          ? 'Notificações ainda não estão ativadas no servidor.'
          : r.sent > 0
              ? 'Teste enviado. A notificação deve chegar em instantes.'
              : 'Nenhum aparelho recebeu o teste. Desligue e ligue as notificações e tente de novo.';
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(text)));
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(pushProvider);
    if (!s.available) return const SizedBox.shrink();
    return Column(children: [
      SwitchListTile(
        secondary: const Icon(Icons.notifications_outlined),
        title: const Text('Notificações'),
        subtitle: const Text('Avisos de bot parado, WhatsApp desconectado e limites'),
        value: s.active,
        onChanged: (v) => _toggle(context, ref, v),
      ),
      if (s.active)
        ListTile(
          leading: const Icon(Icons.send_outlined),
          title: const Text('Enviar notificação de teste'),
          onTap: () => _test(context, ref),
        ),
      const Divider(height: 1),
    ]);
  }
}
