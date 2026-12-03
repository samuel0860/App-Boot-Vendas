import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_exception.dart';
import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/sales.dart';
import '../../data/repos/sales_repo.dart';
import '../../widgets/cards.dart';
import '../../widgets/states.dart';
import '../auth/signup_fields.dart';
import 'sales_common.dart';

// =========================================================================== conteúdos
final productsProvider = FutureProvider.autoDispose((ref) => ref.read(apiProvider).products());

class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(productsProvider);
    Future<void> refresh() async {
      ref.invalidate(productsProvider);
      await ref.read(productsProvider.future).then((_) {}, onError: (_) {});
    }

    Future<void> open(Product? p) async {
      final saved = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => ProductFormScreen(product: p)));
      if (saved == true) ref.invalidate(productsProvider);
    }

    final canEdit = value.value?.canEdit ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Conteúdos')),
      floatingActionButton: canEdit
          ? FloatingActionButton.extended(onPressed: () => open(null), icon: const Icon(Icons.add), label: const Text('Novo conteúdo'))
          : null,
      body: AsyncBody(
        value: value,
        onRefresh: refresh,
        errorBuilder: (e) => salesErrorBuilder(context, e),
        isEmpty: (r) => r.items.isEmpty,
        empty: const EmptyState(
            icon: Icons.inventory_2_outlined, title: 'Nenhum conteúdo', message: 'Conteúdo é o que o cliente recebe ao comprar: um grupo, um link, um arquivo...'),
        builder: (r) {
          final groups = <String, List<Product>>{};
          for (final p in r.items) {
            (groups[p.category?.name ?? 'Sem categoria'] ??= []).add(p);
          }
          return [
            for (final g in groups.entries) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
                child: Text(g.key, style: Theme.of(context).textTheme.labelLarge),
              ),
              for (final p in g.value)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(p.name, style: TextStyle(fontWeight: FontWeight.w600, color: p.isActive ? null : context.colors.muted)),
                    subtitle: Text([
                      p.contentTypeLabel ?? p.contentType,
                      p.plans.isEmpty ? 'não está em nenhum plano' : 'planos: ${p.plans.map((e) => e.name).join(', ')}',
                    ].join('\n')),
                    isThreeLine: true,
                    trailing: canEdit
                        ? Switch(
                            value: p.isActive,
                            onChanged: (_) async {
                              try {
                                await ref.read(apiProvider).toggleProduct(p.id);
                                ref.invalidate(productsProvider);
                              } catch (e) {
                                if (context.mounted) showError(context, e);
                              }
                            },
                          )
                        : (p.isActive ? null : Pill(label: 'Oculto', color: context.colors.muted)),
                    onTap: canEdit ? () => open(p) : null,
                  ),
                ),
            ],
          ];
        },
      ),
    );
  }
}

class ProductFormScreen extends ConsumerStatefulWidget {
  const ProductFormScreen({super.key, this.product});

  final Product? product;

  @override
  ConsumerState<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends ConsumerState<ProductFormScreen> {
  late final Future<ProductForm> _form = ref.read(apiProvider).productForm();
  late final _name = TextEditingController(text: widget.product?.name ?? '');
  late final _description = TextEditingController(text: widget.product?.description ?? '');
  late final _value = TextEditingController(text: widget.product?.contentValue ?? '');
  late final _order = TextEditingController(text: '${widget.product?.sortOrder ?? 0}');
  late String? _type = widget.product?.contentType;
  late int? _category = widget.product?.category?.id;
  late bool _active = widget.product?.isActive ?? true;
  bool _busy = false;
  List<String> _errors = const [];

  @override
  void dispose() {
    for (final c in [_name, _description, _value, _order]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save(ProductForm form) async {
    setState(() {
      _busy = true;
      _errors = const [];
    });
    try {
      await ref.read(apiProvider).saveProduct(widget.product?.id, {
        'name': _name.text.trim(),
        'description': _description.text.trim(),
        'category_id': _category,
        'content_type': _type ?? (form.contentTypes.isNotEmpty ? form.contentTypes.first.value : 'text'),
        'content_value': _value.text.trim(),
        'sort_order': int.tryParse(_order.text.trim()) ?? 0,
        'is_active': _active,
      });
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _errors = e.errors.isEmpty ? [e.message] : e.errors);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Novo conteúdo' : 'Editar conteúdo')),
      body: FutureBuilder<ProductForm>(
        future: _form,
        builder: (context, snap) {
          if (snap.hasError) return ListView(children: [ErrorState(error: snap.error!, onRetry: () async => setState(() {}))]);
          if (!snap.hasData) return const Padding(padding: EdgeInsets.all(16), child: SkeletonList(count: 4, itemHeight: 56));
          final form = snap.data!;
          _type ??= form.defaults['content_type'] as String? ?? (form.contentTypes.isNotEmpty ? form.contentTypes.first.value : null);
          final type = form.contentTypes.where((t) => t.value == _type).firstOrNull;
          final cats = form.categories.where((c) => c.isActive || c.id == _category).toList();
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
            children: [
              ErrorList(errors: _errors),
              TextField(
                controller: _name,
                maxLength: form.limit('name'),
                decoration: const InputDecoration(labelText: 'Nome'),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<int?>(
                initialValue: cats.any((c) => c.id == _category) ? _category : null,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Categoria'),
                items: [
                  const DropdownMenuItem<int?>(value: null, child: Text('Sem categoria')),
                  for (final c in cats) DropdownMenuItem<int?>(value: c.id, child: Text(c.name)),
                ],
                onChanged: (v) => setState(() => _category = v),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: type?.value,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Tipo'),
                items: [for (final t in form.contentTypes) DropdownMenuItem(value: t.value, child: Text(t.label))],
                onChanged: (v) => setState(() => _type = v),
              ),
              if (type?.description != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 6, 4, 0),
                  child: Text(type!.description!, style: TextStyle(color: context.colors.muted, fontSize: 13)),
                ),
              const SizedBox(height: 12),
              TextField(
                controller: _value,
                maxLines: _type == 'text' ? 5 : 1,
                minLines: 1,
                maxLength: form.limit('content_value'),
                decoration: InputDecoration(labelText: 'Conteúdo (privado)', hintText: type?.placeholder),
              ),
              TextField(
                controller: _description,
                maxLines: 3,
                minLines: 1,
                maxLength: form.limit('description'),
                decoration: const InputDecoration(labelText: 'Descrição (opcional)'),
              ),
              TextField(
                controller: _order,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Posição na lista', helperText: 'Menor aparece primeiro.'),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Ativo'),
                value: _active,
                onChanged: (v) => setState(() => _active = v),
              ),
              const SizedBox(height: 8),
              FilledButton(onPressed: _busy ? null : () => _save(form), child: const Text('Salvar')),
            ],
          );
        },
      ),
    );
  }
}

// =========================================================================== planos do bot
final salesPlansProvider = FutureProvider.autoDispose((ref) => ref.read(apiProvider).salesPlans());

class SalesPlansScreen extends ConsumerWidget {
  const SalesPlansScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(salesPlansProvider);
    Future<void> refresh() async {
      ref.invalidate(salesPlansProvider);
      await ref.read(salesPlansProvider.future).then((_) {}, onError: (_) {});
    }

    Future<void> open(SalesPlan? p) async {
      final saved = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => SalesPlanFormScreen(plan: p)));
      if (saved == true) ref.invalidate(salesPlansProvider);
    }

    final canEdit = value.value?.canEdit ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Planos do bot')),
      floatingActionButton: canEdit
          ? FloatingActionButton.extended(onPressed: () => open(null), icon: const Icon(Icons.add), label: const Text('Novo plano'))
          : null,
      body: AsyncBody(
        value: value,
        onRefresh: refresh,
        errorBuilder: (e) => salesErrorBuilder(context, e),
        isEmpty: (r) => r.items.isEmpty,
        empty: const EmptyState(icon: Icons.workspace_premium_outlined, title: 'Nenhum plano', message: 'Crie o que o cliente vai comprar no bot.'),
        builder: (r) => [
          if (r.note != null)
            Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(r.note!, style: TextStyle(color: context.colors.muted, fontSize: 13))),
          for (final p in r.items)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(p.name, style: TextStyle(fontWeight: FontWeight.w700, color: p.isActive ? null : context.colors.muted)),
                subtitle: Text([
                  '${Fmt.money(p.price)} · ${p.accessTypeLabel ?? p.accessType}${p.durationLabel != null ? ' · ${p.durationLabel}' : ''}',
                  '${p.sold} vendido(s) · ${p.products.isEmpty ? 'sem conteúdo' : p.products.map((e) => e.name).join(', ')}',
                ].join('\n')),
                isThreeLine: true,
                trailing: canEdit
                    ? Switch(
                        value: p.isActive,
                        onChanged: (_) async {
                          try {
                            await ref.read(apiProvider).toggleSalesPlan(p.id);
                            ref.invalidate(salesPlansProvider);
                          } catch (e) {
                            if (context.mounted) showError(context, e);
                          }
                        },
                      )
                    : (p.isActive ? null : Pill(label: 'Oculto', color: context.colors.muted)),
                onTap: canEdit ? () => open(p) : null,
              ),
            ),
        ],
      ),
    );
  }
}

class SalesPlanFormScreen extends ConsumerStatefulWidget {
  const SalesPlanFormScreen({super.key, this.plan});

  final SalesPlan? plan;

  @override
  ConsumerState<SalesPlanFormScreen> createState() => _SalesPlanFormScreenState();
}

class _SalesPlanFormScreenState extends ConsumerState<SalesPlanFormScreen> {
  late final Future<SalesPlanForm> _form = ref.read(apiProvider).salesPlanForm();
  late final _name = TextEditingController(text: widget.plan?.name ?? '');
  late final _description = TextEditingController(text: widget.plan?.description ?? '');
  late final _price = TextEditingController(text: widget.plan == null ? '' : widget.plan!.price.toStringAsFixed(2).replaceAll('.', ','));
  late final _days = TextEditingController(text: widget.plan?.durationDays?.toString() ?? '');
  late final _order = TextEditingController(text: '${widget.plan?.sortOrder ?? 0}');
  late String? _access = widget.plan?.accessType;
  late final Set<int> _products = {...?widget.plan?.products.map((p) => p.id)};
  late bool _active = widget.plan?.isActive ?? true;
  bool _busy = false;
  List<String> _errors = const [];

  @override
  void dispose() {
    for (final c in [_name, _description, _price, _days, _order]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _errors = const [];
    });
    try {
      await ref.read(apiProvider).saveSalesPlan(widget.plan?.id, {
        'name': _name.text.trim(),
        'description': _description.text.trim(),
        'price': _price.text.trim(),
        'access_type': _access ?? 'one_time',
        'duration_days': int.tryParse(_days.text.trim()),
        'sort_order': int.tryParse(_order.text.trim()) ?? 0,
        'is_active': _active,
        'product_ids': _products.toList(),
      });
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _errors = e.errors.isEmpty ? [e.message] : e.errors);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.plan == null ? 'Novo plano' : 'Editar plano')),
      body: FutureBuilder<SalesPlanForm>(
        future: _form,
        builder: (context, snap) {
          if (snap.hasError) return ListView(children: [ErrorState(error: snap.error!, onRetry: () async => setState(() {}))]);
          if (!snap.hasData) return const Padding(padding: EdgeInsets.all(16), child: SkeletonList(count: 4, itemHeight: 56));
          final form = snap.data!;
          _access ??= form.defaults['access_type'] as String? ?? (form.accessTypes.isNotEmpty ? form.accessTypes.first.value : 'one_time');
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
            children: [
              ErrorList(errors: _errors),
              TextField(controller: _name, decoration: const InputDecoration(labelText: 'Nome')),
              const SizedBox(height: 12),
              TextField(
                controller: _price,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Preço', prefixText: r'R$ ', hintText: '14,90'),
              ),
              const SizedBox(height: 12),
              for (final t in form.accessTypes)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  onTap: () => setState(() => _access = t.value),
                  leading: Icon(_access == t.value ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                      color: _access == t.value ? Theme.of(context).colorScheme.primary : null),
                  title: Text(t.label),
                  subtitle: t.description == null ? null : Text(t.description!),
                ),
              TextField(
                controller: _days,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: 'Duração (dias)',
                  helperText: _access == 'subscription' ? 'Obrigatório na assinatura.' : 'Vazio = acesso vitalício.',
                ),
              ),
              const SizedBox(height: 12),
              TextField(controller: _description, maxLines: 3, minLines: 1, decoration: const InputDecoration(labelText: 'Descrição (opcional)')),
              const SizedBox(height: 12),
              TextField(
                controller: _order,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Posição na lista'),
              ),
              const SizedBox(height: 16),
              Text('Conteúdos incluídos', style: Theme.of(context).textTheme.titleSmall),
              if (form.products.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text('Crie um conteúdo primeiro.', style: TextStyle(color: context.colors.muted)),
                ),
              for (final p in form.products)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _products.contains(p.id),
                  title: Text(p.name),
                  subtitle: Text([p.category ?? 'Sem categoria', if (!p.isActive) 'oculto'].join(' · ')),
                  onChanged: (v) => setState(() => v == true ? _products.add(p.id) : _products.remove(p.id)),
                ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Mostrar no bot'),
                value: _active,
                onChanged: (v) => setState(() => _active = v),
              ),
              const SizedBox(height: 8),
              FilledButton(onPressed: _busy ? null : _save, child: const Text('Salvar')),
            ],
          );
        },
      ),
    );
  }
}

// =========================================================================== categorias
final categoriesProvider = FutureProvider.autoDispose((ref) => ref.read(apiProvider).categories());

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  Future<void> _edit(BuildContext context, WidgetRef ref, Category? c) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _CategorySheet(category: c),
    );
    if (saved == true) ref.invalidate(categoriesProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(categoriesProvider);
    final canEdit = value.value?.canEdit ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Categorias')),
      floatingActionButton: canEdit
          ? FloatingActionButton.extended(onPressed: () => _edit(context, ref, null), icon: const Icon(Icons.add), label: const Text('Nova categoria'))
          : null,
      body: AsyncBody(
        value: value,
        onRefresh: () async {
          ref.invalidate(categoriesProvider);
          await ref.read(categoriesProvider.future).then((_) {}, onError: (_) {});
        },
        errorBuilder: (e) => salesErrorBuilder(context, e),
        isEmpty: (r) => r.items.isEmpty,
        empty: const EmptyState(icon: Icons.folder_outlined, title: 'Nenhuma categoria', message: 'Categorias organizam os conteúdos no bot.'),
        builder: (r) => [
          for (final c in r.items)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(c.name, style: TextStyle(fontWeight: FontWeight.w600, color: c.isActive ? null : context.colors.muted)),
                subtitle: Text('${c.productsCount} conteúdo(s)${c.description != null && c.description!.isNotEmpty ? '\n${c.description}' : ''}'),
                trailing: canEdit
                    ? Switch(
                        value: c.isActive,
                        onChanged: (_) async {
                          try {
                            await ref.read(apiProvider).toggleCategory(c.id);
                            ref.invalidate(categoriesProvider);
                          } catch (e) {
                            if (context.mounted) showError(context, e);
                          }
                        },
                      )
                    : null,
                onTap: canEdit ? () => _edit(context, ref, c) : null,
              ),
            ),
        ],
      ),
    );
  }
}

class _CategorySheet extends ConsumerStatefulWidget {
  const _CategorySheet({this.category});

  final Category? category;

  @override
  ConsumerState<_CategorySheet> createState() => _CategorySheetState();
}

class _CategorySheetState extends ConsumerState<_CategorySheet> {
  late final _name = TextEditingController(text: widget.category?.name ?? '');
  late final _description = TextEditingController(text: widget.category?.description ?? '');
  late final _order = TextEditingController(text: '${widget.category?.sortOrder ?? 0}');
  List<String> _errors = const [];
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _order.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      await ref.read(apiProvider).saveCategory(widget.category?.id, {
        'name': _name.text.trim(),
        'description': _description.text.trim(),
        'sort_order': int.tryParse(_order.text.trim()) ?? 0,
      });
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _errors = e.errors.isEmpty ? [e.message] : e.errors);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(widget.category == null ? 'Nova categoria' : 'Editar categoria', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ErrorList(errors: _errors),
            TextField(controller: _name, decoration: const InputDecoration(labelText: 'Nome')),
            const SizedBox(height: 12),
            TextField(controller: _description, decoration: const InputDecoration(labelText: 'Descrição (opcional)')),
            const SizedBox(height: 12),
            TextField(
              controller: _order,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(labelText: 'Posição'),
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _busy ? null : _save, child: const Text('Salvar')),
          ]),
        ),
      );
}

// =========================================================================== cupons
final couponsProvider = FutureProvider.autoDispose((ref) => ref.read(apiProvider).coupons());

class CouponsScreen extends ConsumerWidget {
  const CouponsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(couponsProvider);
    final canEdit = value.value?.canEdit ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Cupons')),
      floatingActionButton: canEdit
          ? FloatingActionButton.extended(
              onPressed: () async {
                final saved = await showModalBottomSheet<bool>(
                    context: context, isScrollControlled: true, showDragHandle: true, builder: (_) => const _CouponSheet());
                if (saved == true) ref.invalidate(couponsProvider);
              },
              icon: const Icon(Icons.add),
              label: const Text('Novo cupom'),
            )
          : null,
      body: AsyncBody(
        value: value,
        onRefresh: () async {
          ref.invalidate(couponsProvider);
          await ref.read(couponsProvider.future).then((_) {}, onError: (_) {});
        },
        errorBuilder: (e) => salesErrorBuilder(context, e),
        isEmpty: (r) => r.items.isEmpty,
        empty: const EmptyState(icon: Icons.confirmation_number_outlined, title: 'Nenhum cupom', message: 'Crie cupons de desconto e divulgue o link.'),
        builder: (r) => [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text('Um cupom não é editado: desative e crie outro.', style: TextStyle(color: context.colors.muted, fontSize: 13)),
          ),
          for (final c in r.items)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(
                      child: Text('${c.code} · ${c.percentOff}%',
                          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.isActive ? null : context.colors.muted)),
                    ),
                    if (canEdit)
                      Switch(
                        value: c.isActive,
                        onChanged: (_) async {
                          try {
                            final msg = await ref.read(apiProvider).toggleCoupon(c.id);
                            if (context.mounted) showMessage(context, msg);
                            ref.invalidate(couponsProvider);
                          } catch (e) {
                            if (context.mounted) showError(context, e);
                          }
                        },
                      ),
                  ]),
                  Text([
                    c.plan?.name ?? 'Todos os planos',
                    '${c.uses}${c.maxUses != null ? '/${c.maxUses}' : ''} uso(s)',
                    Fmt.money(c.revenue),
                    c.validUntil != null ? 'até ${Fmt.date(c.validUntil)}' : 'sem prazo',
                  ].join(' · '), style: TextStyle(color: context.colors.muted, fontSize: 13)),
                  if (c.link != null)
                    Row(children: [
                      Expanded(child: Text(c.link!, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12))),
                      IconButton(tooltip: 'Copiar link', icon: const Icon(Icons.copy_rounded, size: 20), onPressed: () => copyText(context, c.link!, 'Link copiado.')),
                    ]),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}

class _CouponSheet extends ConsumerStatefulWidget {
  const _CouponSheet();

  @override
  ConsumerState<_CouponSheet> createState() => _CouponSheetState();
}

class _CouponSheetState extends ConsumerState<_CouponSheet> {
  late final Future<CouponForm> _form = ref.read(apiProvider).couponForm();
  final _code = TextEditingController();
  final _percent = TextEditingController(text: '10');
  final _maxUses = TextEditingController();
  int? _plan;
  DateTime? _until;
  List<String> _errors = const [];
  bool _busy = false;

  @override
  void dispose() {
    _code.dispose();
    _percent.dispose();
    _maxUses.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      final d = _until;
      final msg = await ref.read(apiProvider).createCoupon({
        'code': _code.text.trim().toUpperCase(),
        'percent_off': int.tryParse(_percent.text.trim()) ?? 0,
        'plan_id': _plan,
        'max_uses': int.tryParse(_maxUses.text.trim()),
        'valid_until': d == null ? null : '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}',
      });
      if (mounted) {
        showMessage(context, msg);
        Navigator.pop(context, true);
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _errors = e.errors.isEmpty ? [e.message] : e.errors);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
        child: FutureBuilder<CouponForm>(
          future: _form,
          builder: (context, snap) {
            if (snap.hasError) return ErrorState(error: snap.error!, onRetry: () async => setState(() {}));
            if (!snap.hasData) return const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()));
            final f = snap.data!;
            return SingleChildScrollView(
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Novo cupom', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                ErrorList(errors: _errors),
                TextField(
                  controller: _code,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(labelText: 'Código', hintText: 'PROMO10', helperText: '3 a 32 letras, números, - ou _'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _percent,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(labelText: 'Desconto (%)', helperText: 'De ${f.percentMin}% a ${f.percentMax}%.'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int?>(
                  initialValue: _plan,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Vale para'),
                  items: [
                    const DropdownMenuItem<int?>(value: null, child: Text('Todos os planos')),
                    for (final p in f.plans)
                      DropdownMenuItem<int?>(value: p.id, child: Text('${p.name}${p.price != null ? ' (${Fmt.money(p.price)})' : ''}')),
                  ],
                  onChanged: (v) => setState(() => _plan = v),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _maxUses,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(labelText: 'Limite de usos (opcional)', helperText: 'Vazio = ilimitado.'),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.event_outlined),
                  title: Text(_until == null ? 'Sem prazo' : 'Vale até ${Fmt.day(_until!)}/${_until!.year}'),
                  trailing: _until == null ? null : IconButton(tooltip: 'Remover a data', icon: const Icon(Icons.clear), onPressed: () => setState(() => _until = null)),
                  onTap: () async {
                    final now = DateTime.now();
                    final d = await showDatePicker(context: context, firstDate: now, lastDate: DateTime(now.year + 3), initialDate: _until ?? now);
                    if (d != null) setState(() => _until = d);
                  },
                ),
                const SizedBox(height: 16),
                FilledButton(onPressed: _busy ? null : _save, child: const Text('Criar cupom')),
              ]),
            );
          },
        ),
      );
}
