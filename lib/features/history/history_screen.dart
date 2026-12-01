import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';
import '../../data/models/stats.dart';
import '../../data/repos/stores_repo.dart';
import '../../widgets/states.dart';

/// Histórico (auditoria) da conta, com filtro e paginação.
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  String? _action;
  final _items = <HistoryEntry>[];
  List<({String value, String label})> _actions = const [];
  int _page = 0;
  int _pages = 1;
  bool _loading = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  Future<void> _load({bool reset = false}) async {
    if (_loading || (!reset && _page >= _pages)) return;
    setState(() {
      _loading = true;
      if (reset) {
        _error = null;
      }
    });
    try {
      final p = await ref.read(apiProvider).history(action: _action, page: reset ? 1 : _page + 1);
      setState(() {
        if (reset) _items.clear();
        _items.addAll(p.items);
        _page = p.page;
        _pages = p.pages;
        if (p.actions.isNotEmpty) _actions = p.actions;
      });
    } catch (e) {
      setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.muted;
    final AsyncValue<List<HistoryEntry>> value = _error != null && _items.isEmpty
        ? AsyncError(_error!, StackTrace.empty)
        : (_items.isEmpty && _loading ? const AsyncLoading() : AsyncData(List.of(_items)));
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico')),
      body: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.pixels > n.metrics.maxScrollExtent - 300) _load();
          return false;
        },
        child: AsyncBody<List<HistoryEntry>>(
          value: value,
          onRefresh: () => _load(reset: true),
          isEmpty: (l) => l.isEmpty,
          empty: const EmptyState(icon: Icons.history_rounded, title: 'Nada registrado', message: 'As ações feitas na conta aparecem aqui.'),
          builder: (items) => [
            if (_actions.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: DropdownButtonFormField<String?>(
                  initialValue: _action,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Filtrar', isDense: true),
                  items: [
                    const DropdownMenuItem<String?>(value: null, child: Text('Todas as ações')),
                    for (final a in _actions) DropdownMenuItem<String?>(value: a.value, child: Text(a.label, overflow: TextOverflow.ellipsis)),
                  ],
                  onChanged: (v) {
                    _action = v;
                    _load(reset: true);
                  },
                ),
              ),
            for (final h in items)
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ExpansionTile(
                  shape: const Border(),
                  title: Text(h.action, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text([Fmt.dateTime(h.createdAt), if (h.who != null) h.who!].join(' · '), style: TextStyle(color: muted, fontSize: 12)),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (h.orderId != null) Text('Pedido #${h.orderId}'),
                    if (h.ip != null) Text('IP: ${h.ip}', style: TextStyle(color: muted, fontSize: 12)),
                    for (final e in h.details.entries) Text('${e.key}: ${e.value}', style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            if (_loading && items.isNotEmpty) const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator())),
          ],
        ),
      ),
    );
  }
}
