import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'dashboard.freezed.dart';
part 'dashboard.g.dart';

/// Um dia do gráfico de ganhos.
@freezed
abstract class DailyPoint with _$DailyPoint {
  const factory DailyPoint({
    required DateTime day,
    @MoneyConverter() required Decimal shopee,
    @MoneyConverter() required Decimal sales,
    @MoneyConverter() required Decimal total,
  }) = _DailyPoint;

  factory DailyPoint.fromJson(Map<String, dynamic> json) => _$DailyPointFromJson(json);
}

@freezed
abstract class Dashboard with _$Dashboard {
  const factory Dashboard({
    @Default(false) bool shopeeConnected,
    @MoneyOrNullConverter() Decimal? commissionToday,
    int? ordersToday,
    @JsonKey(name: 'earned_30d') @MoneyConverter() required Decimal earned30d,
    @JsonKey(name: 'posts_24h') @Default(0) int posts24h,
    @JsonKey(name: 'whatsapp_24h') @Default(0) int whatsapp24h,
    @Default(0) int botsActive,
    @Default(0) int botsTotal,
    @Default(true) bool offersModuleOnline,
    @Default(0) int offersWaiting,
    @Default(0) int attention,
    @JsonKey(name: 'sales_30d') @MoneyOrNullConverter() Decimal? sales30d,
    @Default(0) int clients,
    @Default(<DailyPoint>[]) List<DailyPoint> daily,
  }) = _Dashboard;

  factory Dashboard.fromJson(Map<String, dynamic> json) => _$DashboardFromJson(json);
}
