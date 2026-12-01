// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plans.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlanOption _$PlanOptionFromJson(Map<String, dynamic> json) => _PlanOption(
  key: json['key'] as String,
  name: json['name'] as String,
  price: const MoneyConverter().fromJson(json['price'] as Object),
  tagline: json['tagline'] as String? ?? '',
  features:
      (json['features'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  maxOfferBots: (json['max_offer_bots'] as num?)?.toInt(),
  whatsapp: json['whatsapp'] as bool? ?? false,
  dailyPosts: (json['daily_posts'] as num?)?.toInt(),
  checkoutUrl: json['checkout_url'] as String?,
);

Map<String, dynamic> _$PlanOptionToJson(_PlanOption instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'price': const MoneyConverter().toJson(instance.price),
      'tagline': instance.tagline,
      'features': instance.features,
      'max_offer_bots': instance.maxOfferBots,
      'whatsapp': instance.whatsapp,
      'daily_posts': instance.dailyPosts,
      'checkout_url': instance.checkoutUrl,
    };

_PlansResponse _$PlansResponseFromJson(Map<String, dynamic> json) =>
    _PlansResponse(
      current: json['current'] == null
          ? null
          : PlanUsage.fromJson(json['current'] as Map<String, dynamic>),
      plans:
          (json['plans'] as List<dynamic>?)
              ?.map((e) => PlanOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PlanOption>[],
    );

Map<String, dynamic> _$PlansResponseToJson(_PlansResponse instance) =>
    <String, dynamic>{
      'current': instance.current?.toJson(),
      'plans': instance.plans.map((e) => e.toJson()).toList(),
    };
