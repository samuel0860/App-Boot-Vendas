import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_exception.dart';
import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/bots.dart';
import '../../data/models/offers.dart';
import '../../data/repos/bots_repo.dart';
import '../../widgets/brand.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';
import '../bots/bot_screen.dart';
import '../bots/bots_screen.dart';

/// Bot escolhido na tela de ofertas (null = o primeiro, como na API).
class SelectedBot extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? id) => state = id;
}

final selectedBotProvider = NotifierProvider<SelectedBot, int?>(
  SelectedBot.new,
);

typedef OffersKey = ({int? botId, OfferStatus status});

class OffersState {
  const OffersState({
    required this.items,
    required this.page,
    required this.pages,
    required this.total,
    this.loadingMore = false,
  });

  final List<Offer> items;
  final int page;
  final int pages;
  final int total;
  final bool loadingMore;

  bool get hasMore => page < pages;

  OffersState copyWith({
    List<Offer>? items,
    int? page,
    int? pages,
    int? total,
    bool? loadingMore,
  }) => OffersState(
    items: items ?? this.items,
    page: page ?? this.page,
    pages: pages ?? this.pages,
    total: total ?? this.total,
    loadingMore: loadingMore ?? this.loadingMore,
  );
}

/// Lista paginada (20 por página) de uma aba.
class OffersNotifier extends AsyncNotifier<OffersState> {
  OffersNotifier(this.key);

  final OffersKey key;

  @override
  Future<OffersState> build() async {
    final p = await ref
        .read(apiProvider)
        .offers(botId: key.botId, status: key.status);
    return OffersState(
      items: p.items,
      page: p.page,
      pages: p.pages,
      total: p.total,
    );
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final p = await ref
          .read(apiProvider)
          .offers(botId: key.botId, status: key.status, page: current.page + 1);
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...p.items],
          page: p.page,
          pages: p.pages,
          total: p.total,
          loadingMore: false,
        ),
      );
    } catch (_) {
      state = AsyncData(current.copyWith(loadingMore: false));
    }
  }

  /// Troca uma oferta (depois de editar).
  void replace(Offer offer) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        items: [
          for (final o in current.items) o.offerId == offer.offerId ? offer : o,
        ],
      ),
    );
  }

  /// Tira da lista na hora (depois de publicar ou descartar).
  void remove(int offerId) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        items: current.items.where((o) => o.offerId != offerId).toList(),
        total: current.total - 1,
      ),
    );
  }
}

final offersProvider = AsyncNotifierProvider.autoDispose
    .family<OffersNotifier, OffersState, OffersKey>(OffersNotifier.new);

const _tabs = [
  (
    OfferStatus.waiting,
    'Aguardando',
    'Nenhuma oferta aguardando',
    'O bot busca ofertas sozinho. Você também pode postar pelo link.',
  ),
  (
    OfferStatus.queued,
    'Na fila',
    'A fila está vazia',
    'Quando você publicar uma oferta, ela entra aqui até sair no canal.',
  ),
  (
    OfferStatus.posted,
    'Publicadas',
    'Nada publicado ainda',
    'As ofertas publicadas no Telegram e no WhatsApp aparecem aqui.',
  ),
  (
    OfferStatus.failed,
    'Falhas',
    'Nenhuma falha',
    'Ótimo! Se algum post der erro, ele aparece aqui para tentar de novo.',
  ),
  (
    OfferStatus.discarded,
    'Descartadas',
    'Nada descartado',
    'As ofertas que você descartar aparecem aqui e podem voltar para Aguardando.',
  ),
];

class OffersScreen extends ConsumerWidget {
  const OffersScreen({super.key, this.allowImport = true});

  final bool allowImport;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bots = ref.watch(botsProvider).value?.items ?? const <Bot>[];
    final selected = ref.watch(selectedBotProvider);
    final botId = selected ?? (bots.isNotEmpty ? bots.first.id : null);
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Ofertas'),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(bots.length > 1 ? 104 : 48),
            child: Column(
              children: [
                if (bots.length > 1)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: DropdownButtonFormField<int>(
                      initialValue: botId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        isDense: true,
                        prefixIcon: Icon(Icons.smart_toy_outlined),
                        contentPadding: EdgeInsets.symmetric(vertical: 8),
                      ),
                      items: [
                        for (final b in bots)
                          DropdownMenuItem(
                            value: b.id,
                            child: Text(
                              b.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) =>
                          ref.read(selectedBotProvider.notifier).select(v),
                    ),
                  ),
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  tabs: [for (final t in _tabs) Tab(text: t.$2)],
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: allowImport
            ? FloatingActionButton.extended(
                onPressed: () => context.push('/offers/import'),
                icon: const Icon(Icons.add_link_rounded),
                label: const Text('Postar pelo link'),
              )
            : null,
        body: TabBarView(
          children: [
            for (final t in _tabs)
              OffersList(
                key: ValueKey('${t.$1}-$botId'),
                offersKey: (botId: botId, status: t.$1),
                emptyTitle: t.$3,
                emptyText: t.$4,
              ),
          ],
        ),
      ),
    );
  }
}

class OffersList extends ConsumerWidget {
  const OffersList({
    super.key,
    required this.offersKey,
    required this.emptyTitle,
    required this.emptyText,
  });

  final OffersKey offersKey;
  final String emptyTitle;
  final String emptyText;

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(offersProvider(offersKey));
    await ref
        .read(offersProvider(offersKey).future)
        .then((_) {}, onError: (_) {});
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(offersProvider(offersKey));
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.pixels > n.metrics.maxScrollExtent - 400) {
          ref.read(offersProvider(offersKey).notifier).loadMore();
        }
        return false;
      },
      child: AsyncBody<OffersState>(
        value: value,
        onRefresh: () => _refresh(ref),
        skeleton: const SkeletonList(count: 5, itemHeight: 120),
        isEmpty: (s) => s.items.isEmpty,
        empty: EmptyState(
          icon: Icons.local_offer_outlined,
          title: emptyTitle,
          message: emptyText,
        ),
        builder: (s) => [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              s.total == 1 ? '1 oferta' : '${Fmt.integer(s.total)} ofertas',
              style: TextStyle(color: context.colors.muted, fontSize: 13),
            ),
          ),
          for (final o in s.items) ...[
            OfferCard(offer: o, offersKey: offersKey),
            const SizedBox(height: 12),
          ],
          if (s.loadingMore)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}

class OfferCard extends ConsumerStatefulWidget {
  const OfferCard({super.key, required this.offer, required this.offersKey});

  final Offer offer;
  final OffersKey offersKey;

  @override
  ConsumerState<OfferCard> createState() => _OfferCardState();
}

class _OfferCardState extends ConsumerState<OfferCard> {
  bool _busy = false;

  Future<void> _publish() async {
    final target = await pickTarget(context);
    if (target == null) return;
    await _act(
      () => ref
          .read(apiProvider)
          .queueOffer(
            botId: widget.offer.botId,
            offerId: widget.offer.offerId,
            target: target,
          ),
      'Oferta na fila de publicação.',
    );
  }

  Future<void> _discard() => _act(
    () => ref
        .read(apiProvider)
        .discardOffer(botId: widget.offer.botId, offerId: widget.offer.offerId),
    'Oferta descartada.',
  );

  Future<void> _restore() async {
    setState(() => _busy = true);
    try {
      final (msg, _) = await ref
          .read(apiProvider)
          .restoreOffer(widget.offer.botId, widget.offer.offerId);
      ref
          .read(offersProvider(widget.offersKey).notifier)
          .remove(widget.offer.offerId);
      ref.invalidate(
        offersProvider((
          botId: widget.offersKey.botId,
          status: OfferStatus.waiting,
        )),
      );
      if (mounted) showMessage(context, msg);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _edit() async {
    final updated = await showModalBottomSheet<Offer>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => EditOfferSheet(offer: widget.offer),
    );
    if (updated != null) {
      ref.read(offersProvider(widget.offersKey).notifier).replace(updated);
    }
  }

  Future<void> _act(Future<void> Function() call, String done) async {
    setState(() => _busy = true);
    try {
      await call();
      ref
          .read(offersProvider(widget.offersKey).notifier)
          .remove(widget.offer.offerId);
      if (mounted) showMessage(context, done);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.offer;
    final c = context.colors;
    final status = widget.offersKey.status;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: o.productUrl == null
            ? null
            : () => openExternal(o.affiliateUrl ?? o.productUrl!),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      width: 84,
                      height: 84,
                      child: o.imageUrl == null
                          ? ColoredBox(
                              color: c.surface2,
                              child: Icon(Icons.image_outlined, color: c.muted),
                            )
                          : CachedNetworkImage(
                              imageUrl: o.imageUrl!,
                              fit: BoxFit.cover,
                              placeholder: (_, _) =>
                                  ColoredBox(color: c.surface2),
                              errorWidget: (_, _, _) => ColoredBox(
                                color: c.surface2,
                                child: Icon(
                                  Icons.broken_image_outlined,
                                  color: c.muted,
                                ),
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          o.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          children: [
                            Text(
                              Fmt.money(o.price),
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                                color: c.money,
                              ),
                            ),
                            if (o.originalPrice != null &&
                                o.originalPrice != o.price)
                              Text(
                                Fmt.money(o.originalPrice),
                                style: TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: c.muted,
                                  fontSize: 13,
                                ),
                              ),
                            if ((o.discountPct ?? 0) > 0)
                              Pill(label: '-${o.discountPct}%', color: c.ok),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          [
                            o.storeName,
                            if (o.freeShipping == true) 'Frete grátis',
                            if (o.coupon != null && o.coupon!.isNotEmpty)
                              'Cupom ${o.coupon}',
                          ].join(' · '),
                          style: TextStyle(color: c.muted, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (o.priceNote != null && o.priceNote!.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  o.priceNote!,
                  style: TextStyle(color: c.muted, fontSize: 12),
                ),
              ],
              if (status == OfferStatus.posted && o.postedAt != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Publicada em ${Fmt.dateTime(o.postedAt)}',
                  style: TextStyle(color: c.muted, fontSize: 12),
                ),
              ],
              if (status == OfferStatus.queued && o.queuedAt != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Na fila desde ${Fmt.dateTime(o.queuedAt)}',
                  style: TextStyle(color: c.muted, fontSize: 12),
                ),
              ],
              if (status == OfferStatus.failed && o.error != null) ...[
                const SizedBox(height: 8),
                Text(o.error!, style: TextStyle(color: c.danger, fontSize: 13)),
              ],
              if (status == OfferStatus.waiting ||
                  status == OfferStatus.failed ||
                  status == OfferStatus.discarded)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _busy ? null : _edit,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Editar chamada, cupom e link'),
                  ),
                ),
              if (status == OfferStatus.discarded)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _busy ? null : _restore,
                    icon: const Icon(Icons.restore_rounded),
                    label: const Text('Restaurar'),
                  ),
                ),
              if (status == OfferStatus.waiting ||
                  status == OfferStatus.failed) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _busy ? null : _discard,
                        child: const Text('Descartar'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: _busy ? null : _publish,
                        child: Text(
                          status == OfferStatus.failed
                              ? 'Tentar de novo'
                              : 'Publicar',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Pergunta onde publicar: Telegram e WhatsApp, só Telegram ou só WhatsApp.
Future<PostTarget?> pickTarget(BuildContext context) =>
    showModalBottomSheet<PostTarget>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                'Onde publicar?',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.all_inclusive_rounded),
              title: const Text('Telegram e WhatsApp'),
              onTap: () => Navigator.pop(ctx, PostTarget.both),
            ),
            ListTile(
              leading: const BrandIcon(Brand.telegram, size: 24),
              title: const Text('Só no Telegram'),
              onTap: () => Navigator.pop(ctx, PostTarget.telegram),
            ),
            ListTile(
              leading: const BrandIcon(Brand.whatsapp, size: 24),
              title: const Text('Só no WhatsApp'),
              onTap: () => Navigator.pop(ctx, PostTarget.whatsapp),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );

/// Editar a oferta antes de publicar: chamada, cupom e link de afiliado.
class EditOfferSheet extends ConsumerStatefulWidget {
  const EditOfferSheet({super.key, required this.offer});

  final Offer offer;

  @override
  ConsumerState<EditOfferSheet> createState() => _EditOfferSheetState();
}

class _EditOfferSheetState extends ConsumerState<EditOfferSheet> {
  late final _headline = TextEditingController(
    text: widget.offer.headline ?? '',
  );
  late final _coupon = TextEditingController(text: widget.offer.coupon ?? '');
  late final _link = TextEditingController(
    text: widget.offer.affiliateUrl ?? '',
  );
  bool _busy = false;
  Map<String, String> _errors = const {};
  bool? _needsAffiliate;

  @override
  void dispose() {
    _headline.dispose();
    _coupon.dispose();
    _link.dispose();
    super.dispose();
  }

  String? _diff(TextEditingController c, String? orig) =>
      c.text.trim() == (orig ?? '').trim() ? null : c.text.trim();

  Future<void> _save() async {
    final o = widget.offer;
    setState(() => _busy = true);
    try {
      final (msg, data) = await ref
          .read(apiProvider)
          .editOffer(
            o.botId,
            o.offerId,
            headline: _diff(_headline, o.headline),
            coupon: _diff(_coupon, o.coupon),
            affiliateUrl: _diff(_link, o.affiliateUrl),
          );
      if (!mounted) return;
      _needsAffiliate = data['needs_affiliate_link'] == true;
      showMessage(context, msg);
      Navigator.pop(context, data.isEmpty ? null : Offer.fromJson(data));
    } on ApiException catch (e) {
      if (mounted) {
        setState(() => _errors = e.fieldErrors);
        showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.offer;
    final fields =
        ref.watch(botOptionsProvider).value?.offerFields ??
        const <String, dynamic>{};
    int? max(String k) => (fields[k] as num?)?.toInt();
    final needs =
        _needsAffiliate ??
        (o.store == 'mercadolivre' &&
            (o.affiliateUrl == null || o.affiliateUrl!.isEmpty));
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Editar oferta',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              o.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: context.colors.muted),
            ),
            if (needs) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: context.colors.warnSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Esta oferta precisa do seu link de afiliado do Mercado Livre (meli.la) para pagar comissão.',
                ),
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _headline,
              maxLength: max('headline_max_length'),
              decoration: InputDecoration(
                labelText: 'Chamada',
                helperText: 'Vazio = automática.',
                errorText: _errors['headline'],
              ),
            ),
            TextField(
              controller: _coupon,
              maxLength: max('coupon_max_length'),
              decoration: InputDecoration(
                labelText: 'Cupom',
                errorText: _errors['coupon'],
              ),
            ),
            TextField(
              controller: _link,
              keyboardType: TextInputType.url,
              maxLength: max('affiliate_url_max_length'),
              decoration: InputDecoration(
                labelText: 'Link de afiliado',
                hintText: 'https://...',
                errorText: _errors['affiliate_url'],
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _busy ? null : _save,
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
