import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/states.dart';
import 'bot_general_tab.dart';
import 'bot_models.dart';
import 'bot_overview_tab.dart';
import 'bot_search_tab.dart';
import 'bot_telegram_tab.dart';
import 'bot_template_tab.dart';
import 'bot_whatsapp_tab.dart';
import 'bots_screen.dart';

final botOptionsProvider = FutureProvider.autoDispose<BotOptions>((ref) => ref.read(apiProvider).botOptions());

/// Detalhe do bot. As ações trocam o valor pelo `bot` que a API devolve.
class BotDetailNotifier extends AsyncNotifier<BotDetail> {
  BotDetailNotifier(this.botId);

  final int botId;

  @override
  Future<BotDetail> build() => ref.read(apiProvider).bot(botId);

  void set(BotDetail bot) => state = AsyncData(bot);

  Future<void> reload() async {
    try {
      state = AsyncData(await ref.read(apiProvider).bot(botId));
    } catch (e, st) {
      if (!state.hasValue) state = AsyncError(e, st);
      rethrow;
    }
  }
}

final botDetailProvider =
    AsyncNotifierProvider.autoDispose.family<BotDetailNotifier, BotDetail, int>(BotDetailNotifier.new);

/// Aba de cada `section` que a API manda (checklist, fluxo).
const botTabs = ['overview', 'search', 'template', 'telegram', 'whatsapp', 'general'];

int tabForSection(String? section) => switch (section) {
      'search' || 'stores' || 'filters' || 'schedule' => 1,
      'template' => 2,
      'telegram' => 3,
      'whatsapp' => 4,
      'general' => 5,
      _ => 0,
    };

/// Abre o lugar certo para uma `section`: aba do bot, Lojas e APIs ou Meu plano.
void openBotSection(BuildContext context, TabController tabs, String? section) {
  if (section == 'store_accounts') {
    context.push('/stores');
  } else if (section == 'plans') {
    context.push('/plan');
  } else {
    tabs.animateTo(tabForSection(section));
  }
}

/// Executa uma ação que devolve `{message, bot}` e atualiza a tela.
Future<bool> runBotChange(BuildContext context, WidgetRef ref, int botId, Future<BotChange> Function() call) async {
  try {
    final r = await call();
    if (r.bot != null) ref.read(botDetailProvider(botId).notifier).set(r.bot!);
    ref.invalidate(botsProvider);
    if (context.mounted && r.message.isNotEmpty) showMessage(context, r.message);
    return true;
  } catch (e) {
    if (context.mounted) showError(context, e);
    return false;
  }
}

class BotScreen extends ConsumerStatefulWidget {
  const BotScreen({super.key, required this.botId, this.initialSection});

  final int botId;
  final String? initialSection;

  @override
  ConsumerState<BotScreen> createState() => _BotScreenState();
}

class _BotScreenState extends ConsumerState<BotScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabs =
      TabController(length: botTabs.length, vsync: this, initialIndex: tabForSection(widget.initialSection));

  @override
  void didUpdateWidget(BotScreen old) {
    super.didUpdateWidget(old);
    // mesmo bot aberto de novo por outro link (?section=...)
    if (old.initialSection != widget.initialSection) _tabs.animateTo(tabForSection(widget.initialSection));
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(botDetailProvider(widget.botId));
    final options = ref.watch(botOptionsProvider);
    Future<void> refresh() async {
      ref.invalidate(botOptionsProvider);
      await ref.read(botDetailProvider(widget.botId).notifier).reload().catchError((_) {});
    }

    final both = switch ((detail, options)) {
      (AsyncData(value: final d), AsyncData(value: final o)) => AsyncValue<(BotDetail, BotOptions)>.data((d, o)),
      (AsyncError(:final error, :final stackTrace), _) || (_, AsyncError(:final error, :final stackTrace)) =>
        AsyncValue<(BotDetail, BotOptions)>.error(error, stackTrace),
      _ => const AsyncValue<(BotDetail, BotOptions)>.loading(),
    };
    final bot = detail.value;
    return Scaffold(
      appBar: AppBar(
        title: Text(bot?.name ?? 'Bot'),
        bottom: TabBar(
          controller: _tabs,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: 'Visão geral'),
            Tab(text: 'Busca e filtros'),
            Tab(text: 'Modelo do post'),
            Tab(text: 'Telegram'),
            Tab(text: 'WhatsApp'),
            Tab(text: 'Geral'),
          ],
        ),
      ),
      body: both.hasValue
          ? TabBarView(controller: _tabs, children: [
              BotOverviewTab(botId: widget.botId, tabs: _tabs, onRefresh: refresh),
              BotSearchTab(botId: widget.botId),
              BotTemplateTab(botId: widget.botId),
              BotTelegramTab(botId: widget.botId, onRefresh: refresh),
              BotWhatsappTab(botId: widget.botId, tabs: _tabs),
              BotGeneralTab(botId: widget.botId),
            ])
          : AsyncBody<(BotDetail, BotOptions)>(value: both, onRefresh: refresh, builder: (_) => const []),
    );
  }
}
