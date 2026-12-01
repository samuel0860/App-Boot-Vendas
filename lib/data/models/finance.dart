import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'dashboard.dart';

part 'finance.freezed.dart';
part 'finance.g.dart';

@freezed
abstract class ProductEarning with _$ProductEarning {
  const factory ProductEarning({
    required String name,
    @Default(0) int qty,
    @MoneyConverter() required Decimal commission,
  }) = _ProductEarning;

  factory ProductEarning.fromJson(Map<String, dynamic> json) => _$ProductEarningFromJson(json);
}

@freezed
abstract class PublishedItem with _$PublishedItem {
  const factory PublishedItem({
    required String title,
    String? store,
    @Default(0) int posts,
  }) = _PublishedItem;

  factory PublishedItem.fromJson(Map<String, dynamic> json) => _$PublishedItemFromJson(json);
}

@freezed
abstract class StoreEarning with _$StoreEarning {
  const factory StoreEarning({
    required String name,
    @Default(false) bool connected,
    @MoneyOrNullConverter() Decimal? commission,
    @Default(0) int orders,
  }) = _StoreEarning;

  factory StoreEarning.fromJson(Map<String, dynamic> json) => _$StoreEarningFromJson(json);
}

@freezed
abstract class PlanEarning with _$PlanEarning {
  const factory PlanEarning({
    required String name,
    @MoneyConverter() required Decimal total,
  }) = _PlanEarning;

  factory PlanEarning.fromJson(Map<String, dynamic> json) => _$PlanEarningFromJson(json);
}

@freezed
abstract class Finance with _$Finance {
  const factory Finance({
    required String period,
    required String label,
    DateTime? start,
    DateTime? end,
    @MoneyConverter() required Decimal total,
    @MoneyConverter() required Decimal confirmed,
    @MoneyConverter() required Decimal pending,
    @MoneyConverter() required Decimal cancelled,
    @Default(0) int orders,
    @Default(0) int cancelledOrders,
    @MoneyConverter() required Decimal sales,
    @Default(0) int salesCount,
    @MoneyConverter() required Decimal avgDay,
    @MoneyOrNullConverter() Decimal? forecast,
    String? reportError,
    DateTime? updatedAt,
    @Default(<DailyPoint>[]) List<DailyPoint> daily,
    @Default(<ProductEarning>[]) List<ProductEarning> products,
    @Default(<PublishedItem>[]) List<PublishedItem> published,
    @Default(<StoreEarning>[]) List<StoreEarning> stores,
    @Default(<PlanEarning>[]) List<PlanEarning> plans,
  }) = _Finance;

  factory Finance.fromJson(Map<String, dynamic> json) => _$FinanceFromJson(json);
}
