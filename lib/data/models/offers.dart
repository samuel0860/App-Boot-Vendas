import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'offers.freezed.dart';
part 'offers.g.dart';

/// Abas da tela de ofertas. O valor é o `status` da API.
enum OfferStatus {
  waiting('new'),
  queued('queued'),
  posted('posted'),
  failed('failed'),
  discarded('discarded');

  const OfferStatus(this.api);
  final String api;
}

/// Para onde publicar.
enum PostTarget {
  both('both'),
  telegram('telegram'),
  whatsapp('whatsapp');

  const PostTarget(this.api);
  final String api;
}

@freezed
abstract class Offer with _$Offer {
  const factory Offer({
    required int offerId,
    required int botId,
    required String status,
    @Default('') String title,
    @Default('') String store,
    @Default('') String storeName,
    String? imageUrl,
    @MoneyOrNullConverter() Decimal? price,
    @MoneyOrNullConverter() Decimal? originalPrice,
    int? discountPct,
    String? priceNote,
    String? productUrl,
    String? affiliateUrl,
    String? headline,
    String? coupon,
    bool? freeShipping,
    @JsonKey(fromJson: stringOrNull) String? rating,
    int? sold,
    DateTime? queuedAt,
    DateTime? postedAt,
    String? error,
    String? whatsappStatus,
  }) = _Offer;

  factory Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);
}

@freezed
abstract class OffersPage with _$OffersPage {
  const factory OffersPage({
    int? botId,
    @Default('new') String status,
    @Default(1) int page,
    @Default(0) int pages,
    @Default(0) int total,
    @Default(<Offer>[]) List<Offer> items,
  }) = _OffersPage;

  factory OffersPage.fromJson(Map<String, dynamic> json) => _$OffersPageFromJson(json);
}

/// Resposta do "Postar pelo link".
@freezed
abstract class ImportResult with _$ImportResult {
  const factory ImportResult({
    required int offerId,
    int? botId,
    @Default(false) bool queued,
    @Default('') String caption,
    String? imageUrl,
    String? link,
    int? discountPct,
  }) = _ImportResult;

  factory ImportResult.fromJson(Map<String, dynamic> json) => _$ImportResultFromJson(json);
}
