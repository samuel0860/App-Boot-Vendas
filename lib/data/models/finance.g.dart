// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductEarning _$ProductEarningFromJson(Map<String, dynamic> json) =>
    _ProductEarning(
      name: json['name'] as String,
      qty: (json['qty'] as num?)?.toInt() ?? 0,
      commission: const MoneyConverter().fromJson(json['commission'] as Object),
    );

Map<String, dynamic> _$ProductEarningToJson(_ProductEarning instance) =>
    <String, dynamic>{
      'name': instance.name,
      'qty': instance.qty,
      'commission': const MoneyConverter().toJson(instance.commission),
    };

_PublishedItem _$PublishedItemFromJson(Map<String, dynamic> json) =>
    _PublishedItem(
      title: json['title'] as String,
      store: json['store'] as String?,
      posts: (json['posts'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PublishedItemToJson(_PublishedItem instance) =>
    <String, dynamic>{
      'title': instance.title,
      'store': instance.store,
      'posts': instance.posts,
    };

_StoreEarning _$StoreEarningFromJson(Map<String, dynamic> json) =>
    _StoreEarning(
      name: json['name'] as String,
      connected: json['connected'] as bool? ?? false,
      commission: const MoneyOrNullConverter().fromJson(json['commission']),
      orders: (json['orders'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$StoreEarningToJson(_StoreEarning instance) =>
    <String, dynamic>{
      'name': instance.name,
      'connected': instance.connected,
      'commission': const MoneyOrNullConverter().toJson(instance.commission),
      'orders': instance.orders,
    };

_PlanEarning _$PlanEarningFromJson(Map<String, dynamic> json) => _PlanEarning(
  name: json['name'] as String,
  total: const MoneyConverter().fromJson(json['total'] as Object),
);

Map<String, dynamic> _$PlanEarningToJson(_PlanEarning instance) =>
    <String, dynamic>{
      'name': instance.name,
      'total': const MoneyConverter().toJson(instance.total),
    };

_Finance _$FinanceFromJson(Map<String, dynamic> json) => _Finance(
  period: json['period'] as String,
  label: json['label'] as String,
  start: json['start'] == null ? null : DateTime.parse(json['start'] as String),
  end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
  total: const MoneyConverter().fromJson(json['total'] as Object),
  confirmed: const MoneyConverter().fromJson(json['confirmed'] as Object),
  pending: const MoneyConverter().fromJson(json['pending'] as Object),
  cancelled: const MoneyConverter().fromJson(json['cancelled'] as Object),
  orders: (json['orders'] as num?)?.toInt() ?? 0,
  cancelledOrders: (json['cancelled_orders'] as num?)?.toInt() ?? 0,
  sales: const MoneyConverter().fromJson(json['sales'] as Object),
  salesCount: (json['sales_count'] as num?)?.toInt() ?? 0,
  avgDay: const MoneyConverter().fromJson(json['avg_day'] as Object),
  forecast: const MoneyOrNullConverter().fromJson(json['forecast']),
  reportError: json['report_error'] as String?,
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  daily:
      (json['daily'] as List<dynamic>?)
          ?.map((e) => DailyPoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <DailyPoint>[],
  products:
      (json['products'] as List<dynamic>?)
          ?.map((e) => ProductEarning.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProductEarning>[],
  published:
      (json['published'] as List<dynamic>?)
          ?.map((e) => PublishedItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PublishedItem>[],
  stores:
      (json['stores'] as List<dynamic>?)
          ?.map((e) => StoreEarning.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StoreEarning>[],
  plans:
      (json['plans'] as List<dynamic>?)
          ?.map((e) => PlanEarning.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PlanEarning>[],
);

Map<String, dynamic> _$FinanceToJson(_Finance instance) => <String, dynamic>{
  'period': instance.period,
  'label': instance.label,
  'start': instance.start?.toIso8601String(),
  'end': instance.end?.toIso8601String(),
  'total': const MoneyConverter().toJson(instance.total),
  'confirmed': const MoneyConverter().toJson(instance.confirmed),
  'pending': const MoneyConverter().toJson(instance.pending),
  'cancelled': const MoneyConverter().toJson(instance.cancelled),
  'orders': instance.orders,
  'cancelled_orders': instance.cancelledOrders,
  'sales': const MoneyConverter().toJson(instance.sales),
  'sales_count': instance.salesCount,
  'avg_day': const MoneyConverter().toJson(instance.avgDay),
  'forecast': const MoneyOrNullConverter().toJson(instance.forecast),
  'report_error': instance.reportError,
  'updated_at': instance.updatedAt?.toIso8601String(),
  'daily': instance.daily.map((e) => e.toJson()).toList(),
  'products': instance.products.map((e) => e.toJson()).toList(),
  'published': instance.published.map((e) => e.toJson()).toList(),
  'stores': instance.stores.map((e) => e.toJson()).toList(),
  'plans': instance.plans.map((e) => e.toJson()).toList(),
};
