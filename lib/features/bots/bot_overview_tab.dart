import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/bots.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';
import 'bot_models.dart';
import 'bot_screen.dart';
import 'bots_screen.dart';

Color flowColor(BuildContext context, String status) => switch (status) {
      'ok' => context.colors.ok,
      'warn' => context.colors.warn,
      'lock' => context.colors.info,
      _ => context.colors.muted,
    };

IconData flowIcon(String name) => switch (name) {
      'repeat' => Icons.repeat_rounded,
      'store' || 'stores' => Icons.storefront_outlined,
      'filter' || 'filters' => Icons.filter_alt_outlined,
      'clock' || 'schedule' => Icons.schedule_rounded,
      'template' || 'edit' || 'message' => Icons.edit_note_rounded,
      'telegram' || 'send' => Icons.send_rounded,
      'whatsapp' || 'chat' => Icons.chat_outlined,
      'lock' => Icons.lock_outline_rounded,
      _ => Icons.circle_outlined,
    };

/// Visão geral: situação, o que falta, fluxo, números e ações rápidas.
class BotOverviewTab extends ConsumerStatefulWidget {
  const BotOverviewTab({super.key, required this.botId, required this.tabs, required this.onRefresh});

  final int botId;
  final TabController tabs;
  final Future<void> Function() onRefresh;

  @override
  ConsumerState<BotOverviewTab> createState() => _BotOverviewTabState();
}

class _BotOverviewTabState extends ConsumerState<BotOverviewTab> {
  bool _busy = false;

  Future<void> _toggle() async {
    setState(() => _busy = true);
    try {
      final active = await ref.read(apiProvider).toggleBot(widget.botId);
      if (mounted) showMessage(context, active ? 'Bot ligado.' : 'Bot desligado.');
      ref.invalidate(botsProvider);
      await ref.read(botDetailProvider(widget.botId).notifier).reload();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _test() async {
    setState(() => _busy = true);
    try {
      final r = await ref.read(apiProvider).testBot(widget.botId);
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(r.ok ? 'Lojas funcionando' : 'Encontramos um problema'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              for (final s in r.results)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(s.ok ? Icons.check_circle_rounded : Icons.cancel_rounded, color: s.ok ? ctx.colors.ok : ctx.colors.danger),
                  title: Text(s.step),
                  subtitle: s.detail == null ? null : Text(s.detail!),
                ),
              if (r.results.isEmpty) const Text('Nenhuma loja ligada neste bot.'),
            ]),
          ),
          actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Fechar'))],
        ),
      );
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _run(String? help) async {
    setState(() => _busy = true);
    if (help != null) showMessage(context, help);
    try {
      final r = await ref.read(apiProvider).runBot(widget.botId);
      if (!mounted) return;
      final c = context.colors;
      final color = switch (r.kind) { 'error' => c.danger, 'warn' => c.warn, _ => c.ok };
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: Icon(r.kind == 'ok' ? Icons.check_circle_rounded : Icons.info_outline_rounded, color: color),
          title: Text(r.message.isEmpty ? 'Busca concluída' : r.message),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (r.summary != null) Text(r.summary!),
              for (final e in r.errors) Padding(padding: const EdgeInsets.only(top: 6), child: Text('• $e', style: TextStyle(color: c.danger))),
            ]),
          ),
          actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Fechar'))],
        ),
      );
      ref.invalidate(botsProvider);
      await ref.read(botDetailProvider(widget.botId).notifier).reload();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bot = ref.watch(botDetailProvider(widget.botId)).value;
    final options = ref.watch(botOptionsProvider).value;
    if (bot == null || options == null) return const SizedBox.shrink();
    final c = context.colors;
    final level = botLevelFrom(bot.level);
    final color = levelColor(context, level);
    final pending = bot.checklist.where((i) => !i.done).toList();
    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(bot.statusLabel, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                      if (bot.statusHint != null && bot.statusHint!.isNotEmpty)
                        Text(bot.statusHint!, style: TextStyle(color: c.muted, fontSize: 13)),
                    ]),
                  ),
                  if (_busy)
                    const Padding(padding: EdgeInsets.all(12), child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)))
                  else
                    Switch(value: bot.isActive, onChanged: bot.canEdit ? (_) => _toggle() : null),
                ]),
                const SizedBox(height: 8),
                Pill(label: bot.levelLabel, color: color, icon: levelIcon(level)),
                if (bot.pausedByAll) ...[
                  const SizedBox(height: 8),
                  Pill(label: 'Pausado por "Pausar todos"', color: c.warn, icon: Icons.pause_circle_outline),
                ],
                for (final p in bot.problems)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(Icons.error_outline, size: 16, color: color),
                      const SizedBox(width: 6),
                      Expanded(child: Text(p, style: const TextStyle(fontSize: 13))),
                    ]),
                  ),
                const SizedBox(height: 10),
                if (bot.lastPostAt != null) Text('Último post: ${Fmt.ago(bot.lastPostAt)}', style: TextStyle(color: c.muted, fontSize: 12)),
                if (bot.nextSearchAt != null && bot.isActive)
                  Text('Próxima busca: ${Fmt.dateTime(bot.nextSearchAt)}', style: TextStyle(color: c.muted, fontSize: 12)),
                if (bot.lastSearch != null && bot.lastSearch!['summary'] != null)
                  Text('Última busca: ${bot.lastSearch!['summary']}', style: TextStyle(color: c.muted, fontSize: 12)),
              ]),
            ),
          ),
          if (bot.canEdit) ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : _test,
                  icon: const Icon(Icons.fact_check_outlined, size: 18),
                  label: const Text('Testar lojas'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _busy ? null : () => _run(options.help('run')),
                  icon: const Icon(Icons.travel_explore_rounded, size: 18),
                  label: const Text('Buscar agora'),
                ),
              ),
            ]),
          ],
          if (pending.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionCard(
              title: 'O que falta',
              child: Column(children: [
                for (final i in bot.checklist)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: Icon(i.done ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
                        color: i.done ? c.ok : (i.optional ? c.muted : c.warn)),
                    title: Text(i.optional && !i.label.toLowerCase().contains('opcional') ? '${i.label} (opcional)' : i.label),
                    trailing: i.done ? null : const Icon(Icons.chevron_right_rounded),
                    onTap: i.done ? null : () => openBotSection(context, widget.tabs, i.section),
                  ),
              ]),
            ),
          ],
          const SizedBox(height: 12),
          SectionCard(
            title: 'Como este bot funciona',
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (options.help('how_it_works') != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(options.help('how_it_works')!, style: TextStyle(color: c.muted, fontSize: 13)),
                ),
              for (final b in bot.flowChain) _FlowTile(block: b, onTap: () => openBotSection(context, widget.tabs, b.section)),
              if (bot.flowOutputs.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text('Publica em', style: TextStyle(color: c.muted, fontSize: 12)),
                ),
              for (final b in bot.flowOutputs) _FlowTile(block: b, onTap: () => openBotSection(context, widget.tabs, b.section)),
            ]),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Números',
            child: Wrap(spacing: 16, runSpacing: 8, children: [
              _Num(label: 'Posts em 24h', value: bot.stat('posted_24h')),
              _Num(label: 'WhatsApp em 24h', value: bot.stat('whatsapp_24h')),
              _Num(label: 'Na fila', value: bot.stat('queued')),
              _Num(label: 'Aguardando', value: bot.stat('waiting')),
              _Num(label: 'Publicadas', value: bot.stat('posted')),
              _Num(label: 'Descartadas', value: bot.stat('discarded')),
              _Num(label: 'Falhas', value: bot.stat('failed')),
              if (bot.stat('whatsapp_pending') > 0) _Num(label: 'Fila do WhatsApp', value: bot.stat('whatsapp_pending')),
            ]),
          ),
        ],
      ),
    );
  }
}

class _FlowTile extends StatelessWidget {
  const _FlowTile({required this.block, required this.onTap});

  final FlowBlock block;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = flowColor(context, block.status);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: block.section == null ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CircleAvatar(radius: 16, backgroundColor: color.withValues(alpha: .14), child: Icon(flowIcon(block.icon), size: 18, color: color)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text([block.title, if (block.subtitle != null && block.subtitle!.isNotEmpty) block.subtitle!].join(' · '),
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              for (final l in block.lines) Text(l, style: TextStyle(color: context.colors.muted, fontSize: 13)),
              if (block.hint != null) Text(block.hint!, style: TextStyle(color: color, fontSize: 12)),
            ]),
          ),
          if (block.section != null) Icon(Icons.chevron_right_rounded, color: context.colors.muted),
        ]),
      ),
    );
  }
}

class _Num extends StatelessWidget {
  const _Num({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 130,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(Fmt.integer(value), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
          Text(label, style: TextStyle(color: context.colors.muted, fontSize: 12)),
        ]),
      );
}
