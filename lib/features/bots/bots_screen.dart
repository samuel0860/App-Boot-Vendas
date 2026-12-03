import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/bots.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/states.dart';
import '../web/web_link.dart';
import 'bot_screen.dart';

final botsProvider = FutureProvider.autoDispose<BotsResponse>(
  (ref) => ref.read(apiProvider).bots(),
);

Color levelColor(BuildContext context, BotLevel level) {
  final c = context.colors;
  return switch (level) {
    BotLevel.ok => c.ok,
    BotLevel.warn => c.warn,
    BotLevel.off => c.muted,
    BotLevel.setup => c.info,
    BotLevel.unknown => c.muted,
  };
}

IconData levelIcon(BotLevel level) => switch (level) {
  BotLevel.ok => Icons.check_circle_rounded,
  BotLevel.warn => Icons.warning_amber_rounded,
  BotLevel.off => Icons.pause_circle_outline_rounded,
  BotLevel.setup => Icons.construction_rounded,
  BotLevel.unknown => Icons.help_outline_rounded,
};

class BotsScreen extends ConsumerWidget {
  const BotsScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(botsProvider);
    await ref.read(botsProvider.future).then((_) {}, onError: (_) {});
  }

  Future<void> _create(BuildContext context, WidgetRef ref) async {
    try {
      final o = await ref.read(botOptionsProvider.future);
      if (!context.mounted) return;
      if (!o.canCreate) {
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Limite de bots do plano'),
            content: Text(o.limitMessage ?? 'Seu plano não permite mais bots.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Fechar'),
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  context.push('/plan');
                },
                child: const Text('Ver planos'),
              ),
            ],
          ),
        );
        return;
      }
      final name = await askText(
        context,
        title: 'Novo bot',
        label: 'Nome do bot',
        confirmLabel: 'Criar',
        helper:
            'Ex.: Ofertas Tech. Depois você configura lojas, canais e o modelo do post.',
      );
      if (name == null || name.trim().isEmpty || !context.mounted) return;
      final r = await ref
          .read(apiProvider)
          .createBot(
            name.length > o.nameMaxLength
                ? name.substring(0, o.nameMaxLength)
                : name,
          );
      ref.invalidate(botsProvider);
      ref.invalidate(botOptionsProvider);
      if (!context.mounted) return;
      showMessage(context, r.message);
      if (r.bot != null) unawaited(context.push('/bots/${r.bot!.id}'));
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  Future<void> _all(BuildContext context, WidgetRef ref, bool pause) async {
    final help = ref.read(botOptionsProvider).value?.help('pause_all');
    if (!await confirm(
      context,
      title: pause ? 'Pausar todos os bots?' : 'Retomar os bots?',
      message:
          help ??
          (pause
              ? 'Todos os bots param de publicar.'
              : 'Os bots que estavam ligados voltam a publicar.'),
      confirmLabel: pause ? 'Pausar todos' : 'Retomar',
    )) {
      return;
    }
    try {
      final api = ref.read(apiProvider);
      final msg = pause ? await api.pauseAll() : await api.resumeAll();
      if (context.mounted) showMessage(context, msg);
      await _refresh(ref);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bots = ref.watch(botsProvider);
    final superuser = ref.watch(sessionProvider).me?.user.isSuperuser ?? false;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bots'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) => switch (v) {
              'pause' => _all(context, ref, true),
              'resume' => _all(context, ref, false),
              _ => openPanel(context, PanelPaths.help, title: 'Guia rápido'),
            },
            itemBuilder: (_) => [
              if (superuser)
                const PopupMenuItem(
                  value: 'pause',
                  child: Text('Pausar todos'),
                ),
              if (superuser)
                const PopupMenuItem(
                  value: 'resume',
                  child: Text('Retomar todos'),
                ),
              const PopupMenuItem(value: 'help', child: Text('Guia rápido')),
            ],
          ),
        ],
      ),
      floatingActionButton: superuser
          ? FloatingActionButton.extended(
              heroTag: 'novo-bot',
              onPressed: () => _create(context, ref),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Novo bot'),
            )
          : null,
      body: AsyncBody<BotsResponse>(
        value: bots,
        onRefresh: () => _refresh(ref),
        isEmpty: (r) => r.items.isEmpty,
        empty: EmptyState(
          icon: Icons.smart_toy_outlined,
          title: 'Você ainda não tem bots',
          message:
              'Toque em "Novo bot" para criar o primeiro. O Guia rápido mostra o passo a passo.',
          action: superuser
              ? FilledButton(
                  onPressed: () => _create(context, ref),
                  child: const Text('Criar meu primeiro bot'),
                )
              : FilledButton(
                  onPressed: () =>
                      openPanel(context, PanelPaths.help, title: 'Guia rápido'),
                  child: const Text('Abrir o Guia rápido'),
                ),
        ),
        builder: (r) => [
          if (!r.offersModuleOnline)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Pill(
                label: 'Robô de ofertas fora do ar',
                color: context.colors.danger,
                icon: Icons.cloud_off_rounded,
              ),
            ),
          for (final b in r.items) ...[
            BotCard(
              bot: b,
              canToggle: superuser,
              onChanged: () => _refresh(ref),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class BotCard extends ConsumerStatefulWidget {
  const BotCard({
    super.key,
    required this.bot,
    required this.canToggle,
    required this.onChanged,
  });

  final Bot bot;
  final bool canToggle;
  final Future<void> Function() onChanged;

  @override
  ConsumerState<BotCard> createState() => _BotCardState();
}

class _BotCardState extends ConsumerState<BotCard> {
  bool _busy = false;

  Future<void> _toggle() async {
    setState(() => _busy = true);
    try {
      final active = await ref.read(apiProvider).toggleBot(widget.bot.id);
      if (mounted) {
        showMessage(context, active ? 'Bot ligado.' : 'Bot desligado.');
      }
      await widget.onChanged();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.bot;
    final level = b.levelEnum;
    final color = levelColor(context, level);
    final muted = context.colors.muted;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/bots/${b.id}'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          b.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        if (b.telegramUsername != null)
                          Text(
                            '@${b.telegramUsername}',
                            style: TextStyle(color: muted, fontSize: 13),
                          ),
                      ],
                    ),
                  ),
                  Tooltip(
                    message: widget.canToggle
                        ? (b.isActive ? 'Desligar' : 'Ligar')
                        : 'Só o administrador principal pode ligar ou desligar',
                    child: _busy
                        ? const Padding(
                            padding: EdgeInsets.all(14),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : Switch(
                            value: b.isActive,
                            onChanged: widget.canToggle
                                ? (_) => _toggle()
                                : null,
                          ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Pill(
                label: b.levelLabel.isEmpty
                    ? (b.isActive ? 'Ligado' : 'Desligado')
                    : b.levelLabel,
                color: color,
                icon: levelIcon(level),
              ),
              if (b.problems.isNotEmpty) ...[
                const SizedBox(height: 10),
                for (final p in b.problems)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4, right: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.error_outline, size: 16, color: color),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(p, style: const TextStyle(fontSize: 13)),
                        ),
                      ],
                    ),
                  ),
              ],
              if (b.setup.required > 0 && b.setup.done < b.setup.required) ...[
                const SizedBox(height: 10),
                Text(
                  'Configuração: ${b.setup.done} de ${b.setup.required} passos',
                  style: TextStyle(color: muted, fontSize: 13),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: UsageBar(value: b.setup.done / b.setup.required),
                ),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 6,
                children: [
                  _Stat(
                    icon: Icons.send_rounded,
                    brand: Brand.telegram,
                    label: '${b.posted24h} em 24h',
                  ),
                  if (b.whatsappTargets > 0)
                    _Stat(
                      icon: Icons.chat_outlined,
                      brand: Brand.whatsapp,
                      label: '${b.whatsapp24h} no WhatsApp',
                    ),
                  _Stat(
                    icon: Icons.schedule_rounded,
                    label: '${b.queued} na fila',
                  ),
                  _Stat(
                    icon: Icons.inbox_outlined,
                    label: '${b.waiting} aguardando',
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                [
                  if (b.stores.isNotEmpty) b.stores.join(', '),
                  '${b.telegramTargets} canal(is) no Telegram',
                  if (b.whatsappTargets > 0)
                    '${b.whatsappTargets} grupo(s) no WhatsApp',
                ].join(' · '),
                style: TextStyle(color: muted, fontSize: 12),
              ),
              if (b.lastPostAt != null)
                Text(
                  'Último post: ${Fmt.ago(b.lastPostAt)}',
                  style: TextStyle(color: muted, fontSize: 12),
                ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () => context.push('/bots/${b.id}'),
                  icon: const Icon(Icons.tune_rounded, size: 18),
                  label: const Text('Configurar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, this.brand});

  final IconData icon;
  final Brand? brand;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      brand != null
          ? BrandIcon(brand!, size: 16)
          : Icon(icon, size: 16, color: context.colors.muted),
      const SizedBox(width: 4),
      Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    ],
  );
}
