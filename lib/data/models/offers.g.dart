// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offers.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Offer _$OfferFromJson(Map<String, dynamic> json) => _Offer(
  offerId: (json['offer_id'] as num).toInt(),
  botId: (json['bot_id'] as num).toInt(),
  status: json['status'] as String,
  title: json['title'] as String? ?? '',
  store: json['store'] as String? ?? '',
  storeName: json['store_name'] as String? ?? '',
  imageUrl: json['image_url'] as String?,
  price: const MoneyOrNullConverter().fromJson(json['price']),
  originalPrice: const MoneyOrNullConverter().fromJson(json['original_price']),
  discountPct: (json['discount_pct'] as num?)?.toInt(),
  priceNote: json['price_note'] as String?,
  productUrl: json['product_url'] as String?,
  affiliateUrl: json['affiliate_url'] as String?,
  headline: json['headline'] as String?,
  coupon: json['coupon'] as String?,
  freeShipping: json['free_shipping'] as bool?,
  rating: stringOrNull(json['rating']),
  sold: (json['sold'] as num?)?.toInt(),
  queuedAt: json['queued_at'] == null
      ? null
      : DateTime.parse(json['queued_at'] as String),
  postedAt: json['posted_at'] == null
      ? null
      : DateTime.parse(json['posted_at'] as String),
  error: json['error'] as String?,
  whatsappStatus: json['whatsapp_status'] as String?,
);

Map<String, dynamic> _$OfferToJson(_Offer instance) => <String, dynamic>{
  'offer_id': instance.offerId,
  'bot_id': instance.botId,
  'status': instance.status,
  'title': instance.title,
  'store': instance.store,
  'store_name': instance.storeName,
  'image_url': instance.imageUrl,
  'price': const MoneyOrNullConverter().toJson(instance.price),
  'original_price': const MoneyOrNullConverter().toJson(instance.originalPrice),
  'discount_pct': instance.discountPct,
  'price_note': instance.priceNote,
  'product_url': instance.productUrl,
  'affiliate_url': instance.affiliateUrl,
  'headline': instance.headline,
  'coupon': instance.coupon,
  'free_shipping': instance.freeShipping,
  'rating': instance.rating,
  'sold': instance.sold,
  'queued_at': instance.queuedAt?.toIso8601String(),
  'posted_at': instance.postedAt?.toIso8601String(),
  'error': instance.error,
  'whatsapp_status': instance.whatsappStatus,
};

_OffersPage _$OffersPageFromJson(Map<String, dynamic> json) => _OffersPage(
  botId: (json['bot_id'] as num?)?.toInt(),
  status: json['status'] as String? ?? 'new',
  page: (json['page'] as num?)?.toInt() ?? 1,
  pages: (json['pages'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => Offer.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Offer>[],
);

Map<String, dynamic> _$OffersPageToJson(_OffersPage instance) =>
    <String, dynamic>{
      'bot_id': instance.botId,
      'status': instance.status,
      'page': instance.page,
      'pages': instance.pages,
      'total': instance.total,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_ImportResult _$ImportResultFromJson(Map<String, dynamic> json) =>
    _ImportResult(
      offerId: (json['offer_id'] as num).toInt(),
      botId: (json['bot_id'] as num?)?.toInt(),
      queued: json['queued'] as bool? ?? false,
      caption: json['caption'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      link: json['link'] as String?,
      discountPct: (json['discount_pct'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ImportResultToJson(_ImportResult instance) =>
    <String, dynamic>{
      'offer_id': instance.offerId,
      'bot_id': instance.botId,
      'queued': instance.queued,
      'caption': instance.caption,
      'image_url': instance.imageUrl,
      'link': instance.link,
      'discount_pct': instance.discountPct,
    };
