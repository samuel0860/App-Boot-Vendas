import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_exception.dart';
import '../../core/format.dart';
import '../../core/providers.dart';
import '../../widgets/states.dart';

/// "Excluir minha conta" — exigido pela Apple (5.1.1(v)) e pelo Google Play.
/// O pedido é o mesmo do site (Minha conta → Excluir conta).
Future<void> showDeleteAccountFlow(BuildContext context, WidgetRef ref) async {
  final me = ref.read(sessionProvider).me;
  final requestedAt = me?.account?.deletionRequestedAt;
  if (requestedAt != null) {
    await _showPending(context, ref, requestedAt);
    return;
  }
  final password = TextEditingController();
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      var hide = true;
      return StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Excluir minha conta'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text(
                'Sua conta, seus bots e suas ofertas serão apagados. Os bots param de publicar. '
                'Dados que a lei obriga a guardar (como notas fiscais) ficam pelo prazo legal.\n\n'
                'Se você tem um plano pago, não precisa cancelar nada: ele não renova sozinho.\n\n'
                'Para confirmar, digite sua senha.',
              ),
              const SizedBox(height: 12),
              TextField(
                controller: password,
                obscureText: hide,
                autofillHints: const [AutofillHints.password],
                decoration: InputDecoration(
                  labelText: 'Senha',
                  suffixIcon: IconButton(
                    tooltip: hide ? 'Mostrar senha' : 'Esconder senha',
                    icon: Icon(hide ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                    onPressed: () => setState(() => hide = !hide),
                  ),
                ),
              ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Excluir conta'),
            ),
          ],
        ),
      );
    },
  );
  final text = password.text;
  password.dispose();
  if (confirmed != true || !context.mounted) return;
  if (text.isEmpty) {
    showMessage(context, 'Digite sua senha para confirmar.');
    return;
  }
  try {
    final updated = await ref.read(apiProvider).requestAccountDeletion(text);
    ref.read(sessionProvider.notifier).setMe(updated);
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pedido registrado'),
        content: const Text('Recebemos seu pedido de exclusão. A equipe confirma por e-mail em até 15 dias. '
            'Até lá, você pode cancelar o pedido em Minha conta.'),
        actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Entendi'))],
      ),
    );
  } on ApiException catch (e) {
    if (context.mounted) showError(context, e);
  }
}

Future<void> _showPending(BuildContext context, WidgetRef ref, DateTime requestedAt) async {
  final cancel = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Exclusão pedida'),
      content: Text('Você pediu a exclusão da conta em ${Fmt.date(requestedAt)}. '
          'A equipe confirma por e-mail. Quer cancelar o pedido e continuar usando?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Fechar')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Cancelar exclusão')),
      ],
    ),
  );
  if (cancel != true || !context.mounted) return;
  try {
    final updated = await ref.read(apiProvider).cancelAccountDeletion();
    ref.read(sessionProvider.notifier).setMe(updated);
    if (context.mounted) showMessage(context, 'Pedido de exclusão cancelado.');
  } on ApiException catch (e) {
    if (context.mounted) showError(context, e);
  }
}
