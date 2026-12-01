import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import 'bot_models.dart';
import 'bot_screen.dart';

/// Telegram: token do bot (@BotFather) e canais/grupos onde ele publica.
class BotTelegramTab extends ConsumerWidget {
  const BotTelegramTab({super.key, required this.botId, required this.onRefresh});

  final int botId;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bot = ref.watch(botDetailProvider(botId)).value;
    final o = ref.watch(botOptionsProvider).value;
    if (bot == null || o == null) return const SizedBox.shrink();
    final api = ref.read(apiProvider);
    final c = context.colors;
    final edit = bot.canEdit;
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: [
          SectionCard(
            title: 'Bot do Telegram',
            trailing: Pill(label: bot.telegramConnected ? 'Conectado' : 'Sem token', color: bot.telegramConnected ? c.ok : c.warn),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (bot.telegramConnected) ...[
                if (bot.telegramUsername != null)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.smart_toy_outlined),
                    title: Text('@${bot.telegramUsername}'),
                    subtitle: bot.tokenMasked == null ? null : Text('Token: ${bot.tokenMasked}'),
                    trailing: bot.telegramLink == null
                        ? null
                        : IconButton(tooltip: 'Abrir no Telegram', icon: const Icon(Icons.open_in_new), onPressed: () => openExternal(bot.telegramLink!)),
                  ),
              ] else ...[
                for (final (i, step) in o.tokenSteps.indexed)
                  Padding(padding: const EdgeInsets.only(bottom: 6), child: Text('${i + 1}. $step')),
                if (o.botfatherUrl != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => openExternal(o.botfatherUrl!),
                      icon: const Icon(Icons.open_in_new, size: 18),
                      label: const Text('Abrir o @BotFather'),
                    ),
                  ),
              ],
              if (edit)
                Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
                  if (bot.telegramConnected)
                    OutlinedButton(
                      onPressed: () async {
                        if (await confirm(context,
                            title: 'Remover o token?', message: 'O bot para de publicar no Telegram até você colar um token de novo.', confirmLabel: 'Remover', danger: true)) {
                          if (context.mounted) await runBotChange(context, ref, botId, () => api.removeTelegramToken(botId));
                        }
                      },
                      child: Text('Remover token', style: TextStyle(color: c.danger)),
                    ),
                  FilledButton(
                    onPressed: () async {
                      final token = await askText(context,
                          title: bot.telegramConnected ? 'Trocar token' : 'Colar token',
                          label: 'Token do @BotFather',
                          helper: o.tokenExample == null ? null : 'Parecido com ${o.tokenExample}',
                          confirmLabel: 'Salvar');
                      if (token == null || token.trim().isEmpty || !context.mounted) return;
                      await runBotChange(context, ref, botId, () => api.setTelegramToken(botId, token));
                    },
                    child: Text(bot.telegramConnected ? 'Trocar token' : 'Colar token'),
                  ),
                ]),
            ]),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Canais e grupos',
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (o.targetHelp != null) Text(o.targetHelp!, style: TextStyle(color: c.muted, fontSize: 13)),
              const SizedBox(height: 8),
              for (final t in bot.targets) _TargetTile(botId: botId, target: t, canEdit: edit),
              if (bot.targets.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text('Nenhum canal ainda. Sem canal, o bot não publica.', style: TextStyle(color: c.warn)),
                ),
              if (edit && bot.seenChats.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text('O bot já está nestes chats. Toque para adicionar:', style: TextStyle(color: c.muted, fontSize: 12)),
                for (final chat in bot.seenChats)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.add_circle_outline),
                    title: Text(chat.title),
                    subtitle: Text([chat.type, if (!chat.canPost) 'sem permissão de publicar'].whereType<String>().join(' · ')),
                    onTap: () => runBotChange(context, ref, botId, () => api.addTarget(botId, targetId: chat.id, name: chat.title)),
                  ),
              ],
              if (edit)
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    onPressed: () => _addTarget(context, ref, o),
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Adicionar canal'),
                  ),
                ),
            ]),
          ),
        ],
      ),
    );
  }

  Future<void> _addTarget(BuildContext context, WidgetRef ref, BotOptions o) async {
    final id = TextEditingController();
    final name = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Adicionar canal'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            controller: id,
            autofocus: true,
            inputFormatters: [LengthLimitingTextInputFormatter((o.telegram['target_max_length'] as num?)?.toInt() ?? 64)],
            decoration: InputDecoration(labelText: 'Canal ou grupo', hintText: o.targetExample ?? '@meucanal'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: name,
            inputFormatters: [LengthLimitingTextInputFormatter((o.telegram['target_name_max_length'] as num?)?.toInt() ?? 120)],
            decoration: const InputDecoration(labelText: 'Nome (opcional)'),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Adicionar')),
        ],
      ),
    );
    final targetId = id.text, targetName = name.text;
    id.dispose();
    name.dispose();
    if (ok != true || targetId.trim().isEmpty || !context.mounted) return;
    await runBotChange(context, ref, botId, () => ref.read(apiProvider).addTarget(botId, targetId: targetId, name: targetName));
  }
}

class _TargetTile extends ConsumerWidget {
  const _TargetTile({required this.botId, required this.target, required this.canEdit});

  final int botId;
  final BotTarget target;
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.read(apiProvider);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(Icons.campaign_outlined, color: target.isActive ? context.colors.ok : context.colors.muted),
      title: Text(target.name, overflow: TextOverflow.ellipsis),
      subtitle: Text(target.isActive ? target.targetId : '${target.targetId} · pausado'),
      trailing: canEdit
          ? PopupMenuButton<String>(
              onSelected: (v) async {
                if (v == 'toggle') {
                  await runBotChange(context, ref, botId, () => api.toggleTarget(botId, target.id));
                } else if (v == 'remove' &&
                    await confirm(context, title: 'Remover ${target.name}?', message: 'O bot deixa de publicar aqui.', confirmLabel: 'Remover', danger: true) &&
                    context.mounted) {
                  await runBotChange(context, ref, botId, () => api.removeTarget(botId, target.id));
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'toggle', child: Text(target.isActive ? 'Pausar' : 'Retomar')),
                const PopupMenuItem(value: 'remove', child: Text('Remover')),
              ],
            )
          : null,
    );
  }
}
