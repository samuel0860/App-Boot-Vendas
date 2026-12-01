import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'me.dart';

part 'plans.freezed.dart';
part 'plans.g.dart';

@freezed
abstract class PlanOption with _$PlanOption {
  const factory PlanOption({
    required String key,
    required String name,
    @MoneyConverter() required Decimal price,
    @Default('') String tagline,
    @Default(<String>[]) List<String> features,
    int? maxOfferBots,
    @Default(false) bool whatsapp,
    int? dailyPosts,
    String? checkoutUrl,
  }) = _PlanOption;

  factory PlanOption.fromJson(Map<String, dynamic> json) => _$PlanOptionFromJson(json);
}

@freezed
abstract class PlansResponse with _$PlansResponse {
  const factory PlansResponse({
    PlanUsage? current,
    @Default(<PlanOption>[]) List<PlanOption> plans,
  }) = _PlansResponse;

  factory PlansResponse.fromJson(Map<String, dynamic> json) => _$PlansResponseFromJson(json);
}
