import 'package:decimal/decimal.dart';

import 'converters.dart';

// Estatísticas e histórico: só leitura, formatos aninhados → classes simples.

List<Map<String, dynamic>> _list(Object? v) =>
    v is List ? v.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList() : const [];

Map<String, dynamic>? _map(Object? v) => v is Map ? Map<String, dynamic>.from(v) : null;

int _int(Object? v) => v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? 0;

Decimal _money(Object? v) => v == null ? Decimal.zero : parseMoney(v);

DateTime? _date(Object? v) => v is String ? DateTime.tryParse(v) : null;

class LabelCount {
  const LabelCount(this.label, this.count, this.pct, {this.key});
  final String? key;
  final String label;
  final int count;
  final double pct;

  factory LabelCount.fromJson(Map<String, dynamic> j) =>
      LabelCount('${j['label'] ?? j['key'] ?? ''}', _int(j['count']), (j['pct'] as num?)?.toDouble() ?? 0, key: j['key'] as String?);
}

class StatsDay {
  const StatsDay(this.day, this.total, this.byStore);
  final DateTime day;
  final int total;
  final Map<String, int> byStore;

  factory StatsDay.fromJson(Map<String, dynamic> j) => StatsDay(
        DateTime.parse(j['day'] as String),
        _int(j['total']),
        (_map(j['by_store']) ?? const {}).map((k, v) => MapEntry(k, _int(v))),
      );
}

class TopOffer {
  const TopOffer({required this.title, this.price, this.storeName, this.discountPct, this.imageUrl, this.productUrl});
  final String title;
  final Decimal? price;
  final String? storeName;
  final int? discountPct;
  final String? imageUrl;
  final String? productUrl;

  factory TopOffer.fromJson(Map<String, dynamic> j) => TopOffer(
        title: '${j['title'] ?? ''}',
        price: j['price'] == null ? null : parseMoney(j['price'] as Object),
        storeName: (j['store_name'] ?? j['store']) as String?,
        discountPct: j['discount_pct'] == null ? null : _int(j['discount_pct']),
        imageUrl: j['image_url'] as String?,
        productUrl: j['product_url'] as String?,
      );
}

class ShopeeBlock {
  const ShopeeBlock({
    required this.orders,
    required this.commission,
    required this.cancelled,
    required this.byStatus,
    required this.products,
    required this.groups,
  });
  final int orders;
  final Decimal commission;
  final int cancelled;
  final List<LabelCount> byStatus;
  final List<({String name, int qty, Decimal commission})> products;
  final List<({String bot, String channel, String hour, int orders, Decimal commission})> groups;

  factory ShopeeBlock.fromJson(Map<String, dynamic> j) => ShopeeBlock(
        orders: _int(j['orders']),
        commission: _money(j['commission']),
        cancelled: _int(j['cancelled']),
        byStatus: _list(j['by_status']).map(LabelCount.fromJson).toList(),
        products: [
          for (final p in _list(j['products'])) (name: '${p['name'] ?? ''}', qty: _int(p['qty']), commission: _money(p['commission'])),
        ],
        groups: [
          for (final g in _list(j['groups']))
            (
              bot: '${g['bot'] ?? '—'}',
              channel: '${g['channel'] ?? '—'}',
              hour: '${g['hour'] ?? '—'}',
              orders: _int(g['orders']),
              commission: _money(g['commission']),
            ),
        ],
      );
}

class ShopeeStats {
  const ShopeeStats({required this.available, this.error, this.updatedAt, this.today, this.period});
  final bool available;
  final String? error;
  final DateTime? updatedAt;
  final ShopeeBlock? today;
  final ShopeeBlock? period;

  factory ShopeeStats.fromJson(Map<String, dynamic> j) => ShopeeStats(
        available: j['available'] == true,
        error: j['error'] as String?,
        updatedAt: _date(j['updated_at']),
        today: _map(j['today']) == null ? null : ShopeeBlock.fromJson(_map(j['today'])!),
        period: _map(j['period']) == null ? null : ShopeeBlock.fromJson(_map(j['period'])!),
      );
}

/// GET /stats
class OfferStats {
  const OfferStats({
    required this.days,
    required this.periods,
    required this.bots,
    required this.telegram,
    required this.whatsapp,
    required this.avgDiscount,
    required this.suspicious,
    required this.daily,
    required this.byStore,
    required this.types,
    required this.byBot,
    required this.top,
    this.botId,
    this.shopee,
  });

  final int? botId;
  final int days;
  final List<int> periods;
  final List<({int id, String name})> bots;
  final int telegram;
  final int whatsapp;
  final int avgDiscount;
  final int suspicious;
  final List<StatsDay> daily;
  final List<LabelCount> byStore;
  final List<LabelCount> types;
  final List<LabelCount>? byBot;
  final List<TopOffer> top;
  final ShopeeStats? shopee;

  factory OfferStats.fromJson(Map<String, dynamic> j) {
    final totals = _map(j['totals']) ?? const {};
    return OfferStats(
      botId: j['bot_id'] == null ? null : _int(j['bot_id']),
      days: _int(j['days']),
      periods: (j['periods'] as List? ?? const [7, 30, 90]).map(_int).toList(),
      bots: [for (final b in _list(j['bots'])) (id: _int(b['id']), name: '${b['name'] ?? ''}')],
      telegram: _int(totals['telegram']),
      whatsapp: _int(totals['whatsapp']),
      avgDiscount: _int(totals['avg_discount']),
      suspicious: _int(totals['suspicious']),
      daily: _list(j['daily']).map(StatsDay.fromJson).toList(),
      byStore: _list(j['by_store']).map(LabelCount.fromJson).toList(),
      types: _list(j['types']).map(LabelCount.fromJson).toList(),
      byBot: j['by_bot'] == null ? null : _list(j['by_bot']).map(LabelCount.fromJson).toList(),
      top: _list(j['top']).map(TopOffer.fromJson).toList(),
      shopee: _map(j['shopee']) == null ? null : ShopeeStats.fromJson(_map(j['shopee'])!),
    );
  }
}

/// Um registro do histórico (GET /history).
class HistoryEntry {
  const HistoryEntry({required this.id, this.createdAt, required this.action, this.who, this.orderId, this.ip, this.details = const {}});
  final int id;
  final DateTime? createdAt;
  final String action;
  final String? who;
  final int? orderId;
  final String? ip;
  final Map<String, dynamic> details;

  factory HistoryEntry.fromJson(Map<String, dynamic> j) {
    final user = _map(j['user']);
    final admin = _map(j['admin']);
    return HistoryEntry(
      id: _int(j['id']),
      createdAt: _date(j['created_at']),
      action: '${j['action'] ?? ''}',
      who: admin?['username'] as String? ?? user?['name'] as String? ?? user?['display_name'] as String?,
      orderId: j['order_id'] == null ? null : _int(j['order_id']),
      ip: j['ip_address'] as String?,
      details: _map(j['details']) ?? const {},
    );
  }
}

class HistoryPage {
  const HistoryPage({required this.page, required this.pages, required this.total, required this.actions, required this.items});
  final int page;
  final int pages;
  final int total;

  /// Opções do filtro: (valor, rótulo).
  final List<({String value, String label})> actions;
  final List<HistoryEntry> items;

  factory HistoryPage.fromJson(Map<String, dynamic> j) => HistoryPage(
        page: _int(j['page']),
        pages: _int(j['pages']),
        total: _int(j['total']),
        actions: [
          for (final a in (j['actions'] as List? ?? const []))
            if (a is Map)
              (value: '${a['value'] ?? a['key'] ?? a['action'] ?? ''}', label: '${a['label'] ?? a['value'] ?? a['key'] ?? ''}')
            else
              (value: '$a', label: '$a'),
        ],
        items: _list(j['items']).map(HistoryEntry.fromJson).toList(),
      );
}
