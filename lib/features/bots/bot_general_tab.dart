import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/states.dart';
import 'bot_models.dart';
import 'bot_screen.dart';
import 'bots_screen.dart';

/// Geral: renomear, copiar a configuração de outro bot e excluir.
class BotGeneralTab extends ConsumerWidget {
  const BotGeneralTab({super.key, required this.botId});

  final int botId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bot = ref.watch(botDetailProvider(botId)).value;
    final o = ref.watch(botOptionsProvider).value;
    if (bot == null || o == null) return const SizedBox.shrink();
    final api = ref.read(apiProvider);
    final c = context.colors;
    if (!bot.canEdit) {
      return ListView(padding: const EdgeInsets.all(16), children: [
        const EmptyState(icon: Icons.lock_outline_rounded, title: 'Só o administrador principal', message: 'Renomear, copiar e excluir o bot é só do administrador principal da conta.'),
      ]);
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.drive_file_rename_outline),
            title: const Text('Nome do bot'),
            subtitle: Text(bot.name),
            trailing: const Icon(Icons.edit_outlined),
            onTap: () async {
              final name = await askText(context, title: 'Renomear bot', label: 'Nome', initial: bot.name);
              if (name == null || name.trim().isEmpty || name.trim() == bot.name || !context.mounted) return;
              await runBotChange(context, ref, botId, () => api.renameBot(botId, name.length > o.nameMaxLength ? name.substring(0, o.nameMaxLength) : name));
            },
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Copiar de outro bot',
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (o.help('copy') != null) Text(o.help('copy')!, style: TextStyle(color: c.muted, fontSize: 13)),
            const SizedBox(height: 8),
            if (bot.copySources.isEmpty)
              const Text('Você ainda não tem outro bot para copiar.')
            else
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton.icon(
                  onPressed: () => _copy(context, ref, bot, o),
                  icon: const Icon(Icons.copy_all_rounded),
                  label: const Text('Copiar configuração'),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Excluir bot',
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (o.help('delete') != null) Text(o.help('delete')!, style: TextStyle(color: c.muted, fontSize: 13)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: c.danger),
                onPressed: () => _delete(context, ref, bot),
                icon: const Icon(Icons.delete_forever_outlined),
                label: const Text('Excluir este bot'),
              ),
            ),
          ]),
        ),
      ],
    );
  }

  Future<void> _copy(BuildContext context, WidgetRef ref, BotDetail bot, BotOptions o) async {
    int? source = bot.copySources.first.id;
    final groups = {for (final g in o.copyGroups) if (g.isDefault) g.key};
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Copiar configuração'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              DropdownButtonFormField<int>(
                initialValue: source,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Copiar de'),
                items: [for (final s in bot.copySources) DropdownMenuItem(value: s.id, child: Text(s.name, overflow: TextOverflow.ellipsis))],
                onChanged: (v) => setState(() => source = v),
              ),
              const SizedBox(height: 8),
              for (final g in o.copyGroups)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: groups.contains(g.key),
                  title: Text(g.label),
                  onChanged: (v) => setState(() => v == true ? groups.add(g.key) : groups.remove(g.key)),
                ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
            FilledButton(onPressed: groups.isEmpty || source == null ? null : () => Navigator.pop(ctx, true), child: const Text('Copiar')),
          ],
        ),
      ),
    );
    if (ok != true || source == null || !context.mounted) return;
    await runBotChange(context, ref, botId, () => ref.read(apiProvider).copyBot(botId, sourceId: source!, groups: groups.toList()));
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, BotDetail bot) async {
    final controller = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir bot?'),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Para confirmar, digite o nome do bot: ${bot.name}'),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            autofocus: true,
            inputFormatters: [LengthLimitingTextInputFormatter(200)],
            decoration: const InputDecoration(labelText: 'Nome do bot'),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    final typed = controller.text;
    controller.dispose();
    if (ok != true || !context.mounted) return;
    try {
      final msg = await ref.read(apiProvider).deleteBot(botId, typed.trim());
      ref.invalidate(botsProvider);
      if (!context.mounted) return;
      showMessage(context, msg);
      context.pop();
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }
}
