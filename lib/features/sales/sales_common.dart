import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_exception.dart';
import '../../core/theme.dart';
import '../../data/models/sales.dart';
import '../../widgets/states.dart';

/// Cor do `status_tone` / `tone` vindo da API.
Color toneColor(BuildContext context, String tone) {
  final c = context.colors;
  return switch (tone) {
    'ok' || 'green' => c.ok,
    'warn' || 'amber' => c.warn,
    'danger' || 'coral' || 'red' => c.danger,
    'indigo' || 'info' => Theme.of(context).colorScheme.primary,
    _ => c.muted,
  };
}

/// 403 plan_required: o plano não tem bot de vendas → aviso com "Ver planos" (sem link de compra).
Widget? salesErrorBuilder(BuildContext context, Object error) {
  if (error is ApiException && error.code == 'plan_required') {
    return EmptyState(
      icon: Icons.workspace_premium_outlined,
      title: 'Disponível em outro plano',
      message: error.message,
      action: FilledButton(onPressed: () => context.push('/plan'), child: const Text('Ver planos')),
    );
  }
  return null;
}

void copyText(BuildContext context, String text, [String done = 'Copiado.']) {
  Clipboard.setData(ClipboardData(text: text));
  showMessage(context, done);
}

/// Lista paginada (50 por página) com filtro de situação vindo da API.
class PagedList<T> extends StatefulWidget {
  const PagedList({
    super.key,
    required this.load,
    required this.itemBuilder,
    required this.emptyIcon,
    required this.emptyTitle,
    this.emptyText,
    this.initialStatus,
    this.allLabel = 'Todos',
    this.header,
    this.showAll = true,
  });

  final Future<Paged<T>> Function(String? status, int page) load;
  final Widget Function(BuildContext context, T item, VoidCallback reload) itemBuilder;
  final IconData emptyIcon;
  final String emptyTitle;
  final String? emptyText;
  final String? initialStatus;
  final String allLabel;
  final bool showAll;
  final Widget Function(Paged<T> page)? header;

  @override
  State<PagedList<T>> createState() => PagedListState<T>();
}

class PagedListState<T> extends State<PagedList<T>> {
  late String? _status = widget.initialStatus;
  final _items = <T>[];
  Paged<T>? _last;
  bool _loading = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    reload();
  }

  Future<void> reload() => _load(reset: true);

  Future<void> _load({bool reset = false}) async {
    if (_loading) return;
    if (!reset && (_last == null || _last!.page >= _last!.pages)) return;
    setState(() {
      _loading = true;
      if (reset) _error = null;
    });
    try {
      final p = await widget.load(_status, reset ? 1 : _last!.page + 1);
      if (!mounted) return;
      setState(() {
        if (reset) _items.clear();
        _items.addAll(p.items);
        _last = p;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<T>> value = _error != null && _items.isEmpty
        ? AsyncError(_error!, StackTrace.empty)
        : (_last == null ? const AsyncLoading() : AsyncData(List.of(_items)));
    final statuses = _last?.statuses ?? const <Choice>[];
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.pixels > n.metrics.maxScrollExtent - 300) _load();
        return false;
      },
      child: AsyncBody<List<T>>(
        value: value,
        onRefresh: reload,
        errorBuilder: (e) => salesErrorBuilder(context, e),
        builder: (items) => [
          if (statuses.isNotEmpty)
            SizedBox(
              height: 44,
              child: ListView(scrollDirection: Axis.horizontal, children: [
                if (widget.showAll)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(widget.allLabel),
                      selected: _status == null || _status!.isEmpty,
                      onSelected: (_) {
                        _status = null;
                        reload();
                      },
                    ),
                  ),
                for (final s in statuses)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(s.label),
                      selected: _status == s.value,
                      onSelected: (_) {
                        _status = s.value;
                        reload();
                      },
                    ),
                  ),
              ]),
            ),
          if (_last != null && widget.header != null) widget.header!(_last!),
          if (_last != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(_last!.total == 1 ? '1 registro' : '${_last!.total} registros',
                  style: TextStyle(color: context.colors.muted, fontSize: 13)),
            ),
          if (items.isEmpty) EmptyState(icon: widget.emptyIcon, title: widget.emptyTitle, message: widget.emptyText),
          for (final item in items) widget.itemBuilder(context, item, reload),
          if (_loading && items.isNotEmpty) const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator())),
        ],
      ),
    );
  }
}
