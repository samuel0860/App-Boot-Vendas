// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailyPoint _$DailyPointFromJson(Map<String, dynamic> json) => _DailyPoint(
  day: DateTime.parse(json['day'] as String),
  shopee: const MoneyConverter().fromJson(json['shopee'] as Object),
  sales: const MoneyConverter().fromJson(json['sales'] as Object),
  total: const MoneyConverter().fromJson(json['total'] as Object),
);

Map<String, dynamic> _$DailyPointToJson(_DailyPoint instance) =>
    <String, dynamic>{
      'day': instance.day.toIso8601String(),
      'shopee': const MoneyConverter().toJson(instance.shopee),
      'sales': const MoneyConverter().toJson(instance.sales),
      'total': const MoneyConverter().toJson(instance.total),
    };

_Dashboard _$DashboardFromJson(Map<String, dynamic> json) => _Dashboard(
  shopeeConnected: json['shopee_connected'] as bool? ?? false,
  commissionToday: const MoneyOrNullConverter().fromJson(
    json['commission_today'],
  ),
  ordersToday: (json['orders_today'] as num?)?.toInt(),
  earned30d: const MoneyConverter().fromJson(json['earned_30d'] as Object),
  posts24h: (json['posts_24h'] as num?)?.toInt() ?? 0,
  whatsapp24h: (json['whatsapp_24h'] as num?)?.toInt() ?? 0,
  botsActive: (json['bots_active'] as num?)?.toInt() ?? 0,
  botsTotal: (json['bots_total'] as num?)?.toInt() ?? 0,
  offersModuleOnline: json['offers_module_online'] as bool? ?? true,
  offersWaiting: (json['offers_waiting'] as num?)?.toInt() ?? 0,
  attention: (json['attention'] as num?)?.toInt() ?? 0,
  sales30d: const MoneyOrNullConverter().fromJson(json['sales_30d']),
  clients: (json['clients'] as num?)?.toInt() ?? 0,
  daily:
      (json['daily'] as List<dynamic>?)
          ?.map((e) => DailyPoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <DailyPoint>[],
);

Map<String, dynamic> _$DashboardToJson(_Dashboard instance) =>
    <String, dynamic>{
      'shopee_connected': instance.shopeeConnected,
      'commission_today': const MoneyOrNullConverter().toJson(
        instance.commissionToday,
      ),
      'orders_today': instance.ordersToday,
      'earned_30d': const MoneyConverter().toJson(instance.earned30d),
      'posts_24h': instance.posts24h,
      'whatsapp_24h': instance.whatsapp24h,
      'bots_active': instance.botsActive,
      'bots_total': instance.botsTotal,
      'offers_module_online': instance.offersModuleOnline,
      'offers_waiting': instance.offersWaiting,
      'attention': instance.attention,
      'sales_30d': const MoneyOrNullConverter().toJson(instance.sales30d),
      'clients': instance.clients,
      'daily': instance.daily.map((e) => e.toJson()).toList(),
    };
