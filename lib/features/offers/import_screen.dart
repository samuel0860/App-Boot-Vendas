import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_exception.dart';
import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/offers.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';
import '../bots/bots_screen.dart';
import 'offers_screen.dart';

/// Postar pelo link: colar o link, ver a prévia e publicar.
class ImportOfferScreen extends ConsumerStatefulWidget {
  const ImportOfferScreen({super.key});

  @override
  ConsumerState<ImportOfferScreen> createState() => _ImportOfferScreenState();
}

class _ImportOfferScreenState extends ConsumerState<ImportOfferScreen> {
  final _link = TextEditingController();
  final _headline = TextEditingController();
  final _coupon = TextEditingController();
  int? _botId;
  bool _busy = false;
  ImportResult? _preview;

  @override
  void dispose() {
    _link.dispose();
    _headline.dispose();
    _coupon.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text != null && text.isNotEmpty) setState(() => _link.text = text);
  }

  Future<void> _loadPreview(int botId) async {
    if (_link.text.trim().isEmpty) {
      showMessage(context, 'Cole o link do produto.');
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _preview = null;
    });
    try {
      final r = await ref.read(apiProvider).importOffer(
            botId: botId, link: _link.text, headline: _headline.text, coupon: _coupon.text, target: 'prepare');
      if (mounted) setState(() => _preview = r);
    } on ApiException catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _publish(int botId) async {
    final preview = _preview;
    if (preview == null) return;
    final target = await pickTarget(context);
    if (target == null) return;
    setState(() => _busy = true);
    try {
      await ref.read(apiProvider).queueOffer(botId: botId, offerId: preview.offerId, target: target);
      ref.invalidate(offersProvider);
      if (!mounted) return;
      showMessage(context, 'Pronto! A oferta entrou na frente da fila.');
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bots = ref.watch(botsProvider);
    final c = context.colors;
    return Scaffold(
      appBar: AppBar(title: const Text('Postar pelo link')),
      body: bots.when(
        loading: () => const Padding(padding: EdgeInsets.all(16), child: SkeletonList(count: 3, itemHeight: 56)),
        error: (e, _) => ErrorState(error: e, onRetry: () async => ref.invalidate(botsProvider)),
        data: (r) {
          if (r.items.isEmpty) {
            return const EmptyState(
                icon: Icons.smart_toy_outlined, title: 'Crie um bot primeiro', message: 'Você precisa de um bot para publicar ofertas.');
          }
          final botId = _botId ?? ref.read(selectedBotProvider) ?? r.items.first.id;
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
            children: [
              Text('Cole o link de um produto da Shopee, do Mercado Livre ou da Amazon. '
                  'O app busca a foto, o preço e o título e monta o post com o seu link de afiliado.',
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              const SizedBox(height: 16),
              if (r.items.length > 1) ...[
                DropdownButtonFormField<int>(
                  initialValue: botId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Bot', prefixIcon: Icon(Icons.smart_toy_outlined)),
                  items: [for (final b in r.items) DropdownMenuItem(value: b.id, child: Text(b.name))],
                  onChanged: (v) => setState(() {
                    _botId = v;
                    _preview = null;
                  }),
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _link,
                keyboardType: TextInputType.url,
                decoration: InputDecoration(
                  labelText: 'Link do produto',
                  hintText: 'https://...',
                  prefixIcon: const Icon(Icons.link_rounded),
                  suffixIcon: IconButton(tooltip: 'Colar', icon: const Icon(Icons.content_paste_rounded), onPressed: _paste),
                ),
                onChanged: (_) => setState(() => _preview = null),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _headline,
                maxLength: 120,
                decoration: const InputDecoration(labelText: 'Chamada (opcional)', hintText: 'Ex.: Menor preço do ano!'),
              ),
              TextField(
                controller: _coupon,
                maxLength: 40,
                decoration: const InputDecoration(labelText: 'Cupom (opcional)'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _loadPreview(botId),
                icon: const Icon(Icons.visibility_outlined),
                label: const Text('Ver prévia'),
              ),
              if (_busy && _preview == null) ...[
                const SizedBox(height: 16),
                const Skeleton(height: 220, radius: 14),
              ],
              if (_preview != null) ...[
                const SizedBox(height: 16),
                SectionCard(
                  title: 'Prévia do post',
                  trailing: (_preview!.discountPct ?? 0) > 0 ? Pill(label: '-${_preview!.discountPct}%', color: c.ok) : null,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    if (_preview!.imageUrl != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: CachedNetworkImage(imageUrl: _preview!.imageUrl!, fit: BoxFit.cover),
                        ),
                      ),
                    const SizedBox(height: 12),
                    SelectableText(Fmt.telegramHtmlToText(_preview!.caption)),
                  ]),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _busy ? null : () => _publish(botId),
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('Publicar agora'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _busy
                      ? null
                      : () {
                          ref.invalidate(offersProvider);
                          showMessage(context, 'A oferta ficou em Aguardando.');
                          Navigator.of(context).pop();
                        },
                  child: const Text('Deixar em Aguardando'),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
