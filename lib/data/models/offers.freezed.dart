// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Offer {

 int get offerId; int get botId; String get status; String get title; String get store; String get storeName; String? get imageUrl;@MoneyOrNullConverter() Decimal? get price;@MoneyOrNullConverter() Decimal? get originalPrice; int? get discountPct; String? get priceNote; String? get productUrl; String? get affiliateUrl; String? get headline; String? get coupon; bool? get freeShipping;@JsonKey(fromJson: stringOrNull) String? get rating; int? get sold; DateTime? get queuedAt; DateTime? get postedAt; String? get error; String? get whatsappStatus;
/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferCopyWith<Offer> get copyWith => _$OfferCopyWithImpl<Offer>(this as Offer, _$identity);

  /// Serializes this Offer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Offer&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.status, status) || other.status == status)&&(identical(other.title, title) || other.title == title)&&(identical(other.store, store) || other.store == store)&&(identical(other.storeName, storeName) || other.storeName == storeName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.price, price) || other.price == price)&&(identical(other.originalPrice, originalPrice) || other.originalPrice == originalPrice)&&(identical(other.discountPct, discountPct) || other.discountPct == discountPct)&&(identical(other.priceNote, priceNote) || other.priceNote == priceNote)&&(identical(other.productUrl, productUrl) || other.productUrl == productUrl)&&(identical(other.affiliateUrl, affiliateUrl) || other.affiliateUrl == affiliateUrl)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.coupon, coupon) || other.coupon == coupon)&&(identical(other.freeShipping, freeShipping) || other.freeShipping == freeShipping)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.sold, sold) || other.sold == sold)&&(identical(other.queuedAt, queuedAt) || other.queuedAt == queuedAt)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.error, error) || other.error == error)&&(identical(other.whatsappStatus, whatsappStatus) || other.whatsappStatus == whatsappStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,offerId,botId,status,title,store,storeName,imageUrl,price,originalPrice,discountPct,priceNote,productUrl,affiliateUrl,headline,coupon,freeShipping,rating,sold,queuedAt,postedAt,error,whatsappStatus]);

@override
String toString() {
  return 'Offer(offerId: $offerId, botId: $botId, status: $status, title: $title, store: $store, storeName: $storeName, imageUrl: $imageUrl, price: $price, originalPrice: $originalPrice, discountPct: $discountPct, priceNote: $priceNote, productUrl: $productUrl, affiliateUrl: $affiliateUrl, headline: $headline, coupon: $coupon, freeShipping: $freeShipping, rating: $rating, sold: $sold, queuedAt: $queuedAt, postedAt: $postedAt, error: $error, whatsappStatus: $whatsappStatus)';
}


}

/// @nodoc
abstract mixin class $OfferCopyWith<$Res>  {
  factory $OfferCopyWith(Offer value, $Res Function(Offer) _then) = _$OfferCopyWithImpl;
@useResult
$Res call({
 int offerId, int botId, String status, String title, String store, String storeName, String? imageUrl,@MoneyOrNullConverter() Decimal? price,@MoneyOrNullConverter() Decimal? originalPrice, int? discountPct, String? priceNote, String? productUrl, String? affiliateUrl, String? headline, String? coupon, bool? freeShipping,@JsonKey(fromJson: stringOrNull) String? rating, int? sold, DateTime? queuedAt, DateTime? postedAt, String? error, String? whatsappStatus
});




}
/// @nodoc
class _$OfferCopyWithImpl<$Res>
    implements $OfferCopyWith<$Res> {
  _$OfferCopyWithImpl(this._self, this._then);

  final Offer _self;
  final $Res Function(Offer) _then;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offerId = null,Object? botId = null,Object? status = null,Object? title = null,Object? store = null,Object? storeName = null,Object? imageUrl = freezed,Object? price = freezed,Object? originalPrice = freezed,Object? discountPct = freezed,Object? priceNote = freezed,Object? productUrl = freezed,Object? affiliateUrl = freezed,Object? headline = freezed,Object? coupon = freezed,Object? freeShipping = freezed,Object? rating = freezed,Object? sold = freezed,Object? queuedAt = freezed,Object? postedAt = freezed,Object? error = freezed,Object? whatsappStatus = freezed,}) {
  return _then(_self.copyWith(
offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as int,botId: null == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,store: null == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String,storeName: null == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal?,originalPrice: freezed == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,discountPct: freezed == discountPct ? _self.discountPct : discountPct // ignore: cast_nullable_to_non_nullable
as int?,priceNote: freezed == priceNote ? _self.priceNote : priceNote // ignore: cast_nullable_to_non_nullable
as String?,productUrl: freezed == productUrl ? _self.productUrl : productUrl // ignore: cast_nullable_to_non_nullable
as String?,affiliateUrl: freezed == affiliateUrl ? _self.affiliateUrl : affiliateUrl // ignore: cast_nullable_to_non_nullable
as String?,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,coupon: freezed == coupon ? _self.coupon : coupon // ignore: cast_nullable_to_non_nullable
as String?,freeShipping: freezed == freeShipping ? _self.freeShipping : freeShipping // ignore: cast_nullable_to_non_nullable
as bool?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as String?,sold: freezed == sold ? _self.sold : sold // ignore: cast_nullable_to_non_nullable
as int?,queuedAt: freezed == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,whatsappStatus: freezed == whatsappStatus ? _self.whatsappStatus : whatsappStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Offer].
extension OfferPatterns on Offer {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Offer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Offer value)  $default,){
final _that = this;
switch (_that) {
case _Offer():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Offer value)?  $default,){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int offerId,  int botId,  String status,  String title,  String store,  String storeName,  String? imageUrl, @MoneyOrNullConverter()  Decimal? price, @MoneyOrNullConverter()  Decimal? originalPrice,  int? discountPct,  String? priceNote,  String? productUrl,  String? affiliateUrl,  String? headline,  String? coupon,  bool? freeShipping, @JsonKey(fromJson: stringOrNull)  String? rating,  int? sold,  DateTime? queuedAt,  DateTime? postedAt,  String? error,  String? whatsappStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.offerId,_that.botId,_that.status,_that.title,_that.store,_that.storeName,_that.imageUrl,_that.price,_that.originalPrice,_that.discountPct,_that.priceNote,_that.productUrl,_that.affiliateUrl,_that.headline,_that.coupon,_that.freeShipping,_that.rating,_that.sold,_that.queuedAt,_that.postedAt,_that.error,_that.whatsappStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int offerId,  int botId,  String status,  String title,  String store,  String storeName,  String? imageUrl, @MoneyOrNullConverter()  Decimal? price, @MoneyOrNullConverter()  Decimal? originalPrice,  int? discountPct,  String? priceNote,  String? productUrl,  String? affiliateUrl,  String? headline,  String? coupon,  bool? freeShipping, @JsonKey(fromJson: stringOrNull)  String? rating,  int? sold,  DateTime? queuedAt,  DateTime? postedAt,  String? error,  String? whatsappStatus)  $default,) {final _that = this;
switch (_that) {
case _Offer():
return $default(_that.offerId,_that.botId,_that.status,_that.title,_that.store,_that.storeName,_that.imageUrl,_that.price,_that.originalPrice,_that.discountPct,_that.priceNote,_that.productUrl,_that.affiliateUrl,_that.headline,_that.coupon,_that.freeShipping,_that.rating,_that.sold,_that.queuedAt,_that.postedAt,_that.error,_that.whatsappStatus);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int offerId,  int botId,  String status,  String title,  String store,  String storeName,  String? imageUrl, @MoneyOrNullConverter()  Decimal? price, @MoneyOrNullConverter()  Decimal? originalPrice,  int? discountPct,  String? priceNote,  String? productUrl,  String? affiliateUrl,  String? headline,  String? coupon,  bool? freeShipping, @JsonKey(fromJson: stringOrNull)  String? rating,  int? sold,  DateTime? queuedAt,  DateTime? postedAt,  String? error,  String? whatsappStatus)?  $default,) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.offerId,_that.botId,_that.status,_that.title,_that.store,_that.storeName,_that.imageUrl,_that.price,_that.originalPrice,_that.discountPct,_that.priceNote,_that.productUrl,_that.affiliateUrl,_that.headline,_that.coupon,_that.freeShipping,_that.rating,_that.sold,_that.queuedAt,_that.postedAt,_that.error,_that.whatsappStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Offer implements Offer {
  const _Offer({required this.offerId, required this.botId, required this.status, this.title = '', this.store = '', this.storeName = '', this.imageUrl, @MoneyOrNullConverter() this.price, @MoneyOrNullConverter() this.originalPrice, this.discountPct, this.priceNote, this.productUrl, this.affiliateUrl, this.headline, this.coupon, this.freeShipping, @JsonKey(fromJson: stringOrNull) this.rating, this.sold, this.queuedAt, this.postedAt, this.error, this.whatsappStatus});
  factory _Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);

@override final  int offerId;
@override final  int botId;
@override final  String status;
@override@JsonKey() final  String title;
@override@JsonKey() final  String store;
@override@JsonKey() final  String storeName;
@override final  String? imageUrl;
@override@MoneyOrNullConverter() final  Decimal? price;
@override@MoneyOrNullConverter() final  Decimal? originalPrice;
@override final  int? discountPct;
@override final  String? priceNote;
@override final  String? productUrl;
@override final  String? affiliateUrl;
@override final  String? headline;
@override final  String? coupon;
@override final  bool? freeShipping;
@override@JsonKey(fromJson: stringOrNull) final  String? rating;
@override final  int? sold;
@override final  DateTime? queuedAt;
@override final  DateTime? postedAt;
@override final  String? error;
@override final  String? whatsappStatus;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferCopyWith<_Offer> get copyWith => __$OfferCopyWithImpl<_Offer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Offer&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.status, status) || other.status == status)&&(identical(other.title, title) || other.title == title)&&(identical(other.store, store) || other.store == store)&&(identical(other.storeName, storeName) || other.storeName == storeName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.price, price) || other.price == price)&&(identical(other.originalPrice, originalPrice) || other.originalPrice == originalPrice)&&(identical(other.discountPct, discountPct) || other.discountPct == discountPct)&&(identical(other.priceNote, priceNote) || other.priceNote == priceNote)&&(identical(other.productUrl, productUrl) || other.productUrl == productUrl)&&(identical(other.affiliateUrl, affiliateUrl) || other.affiliateUrl == affiliateUrl)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.coupon, coupon) || other.coupon == coupon)&&(identical(other.freeShipping, freeShipping) || other.freeShipping == freeShipping)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.sold, sold) || other.sold == sold)&&(identical(other.queuedAt, queuedAt) || other.queuedAt == queuedAt)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.error, error) || other.error == error)&&(identical(other.whatsappStatus, whatsappStatus) || other.whatsappStatus == whatsappStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,offerId,botId,status,title,store,storeName,imageUrl,price,originalPrice,discountPct,priceNote,productUrl,affiliateUrl,headline,coupon,freeShipping,rating,sold,queuedAt,postedAt,error,whatsappStatus]);

@override
String toString() {
  return 'Offer(offerId: $offerId, botId: $botId, status: $status, title: $title, store: $store, storeName: $storeName, imageUrl: $imageUrl, price: $price, originalPrice: $originalPrice, discountPct: $discountPct, priceNote: $priceNote, productUrl: $productUrl, affiliateUrl: $affiliateUrl, headline: $headline, coupon: $coupon, freeShipping: $freeShipping, rating: $rating, sold: $sold, queuedAt: $queuedAt, postedAt: $postedAt, error: $error, whatsappStatus: $whatsappStatus)';
}


}

/// @nodoc
abstract mixin class _$OfferCopyWith<$Res> implements $OfferCopyWith<$Res> {
  factory _$OfferCopyWith(_Offer value, $Res Function(_Offer) _then) = __$OfferCopyWithImpl;
@override @useResult
$Res call({
 int offerId, int botId, String status, String title, String store, String storeName, String? imageUrl,@MoneyOrNullConverter() Decimal? price,@MoneyOrNullConverter() Decimal? originalPrice, int? discountPct, String? priceNote, String? productUrl, String? affiliateUrl, String? headline, String? coupon, bool? freeShipping,@JsonKey(fromJson: stringOrNull) String? rating, int? sold, DateTime? queuedAt, DateTime? postedAt, String? error, String? whatsappStatus
});




}
/// @nodoc
class __$OfferCopyWithImpl<$Res>
    implements _$OfferCopyWith<$Res> {
  __$OfferCopyWithImpl(this._self, this._then);

  final _Offer _self;
  final $Res Function(_Offer) _then;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offerId = null,Object? botId = null,Object? status = null,Object? title = null,Object? store = null,Object? storeName = null,Object? imageUrl = freezed,Object? price = freezed,Object? originalPrice = freezed,Object? discountPct = freezed,Object? priceNote = freezed,Object? productUrl = freezed,Object? affiliateUrl = freezed,Object? headline = freezed,Object? coupon = freezed,Object? freeShipping = freezed,Object? rating = freezed,Object? sold = freezed,Object? queuedAt = freezed,Object? postedAt = freezed,Object? error = freezed,Object? whatsappStatus = freezed,}) {
  return _then(_Offer(
offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as int,botId: null == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,store: null == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String,storeName: null == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal?,originalPrice: freezed == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,discountPct: freezed == discountPct ? _self.discountPct : discountPct // ignore: cast_nullable_to_non_nullable
as int?,priceNote: freezed == priceNote ? _self.priceNote : priceNote // ignore: cast_nullable_to_non_nullable
as String?,productUrl: freezed == productUrl ? _self.productUrl : productUrl // ignore: cast_nullable_to_non_nullable
as String?,affiliateUrl: freezed == affiliateUrl ? _self.affiliateUrl : affiliateUrl // ignore: cast_nullable_to_non_nullable
as String?,headline: freezed == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String?,coupon: freezed == coupon ? _self.coupon : coupon // ignore: cast_nullable_to_non_nullable
as String?,freeShipping: freezed == freeShipping ? _self.freeShipping : freeShipping // ignore: cast_nullable_to_non_nullable
as bool?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as String?,sold: freezed == sold ? _self.sold : sold // ignore: cast_nullable_to_non_nullable
as int?,queuedAt: freezed == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,whatsappStatus: freezed == whatsappStatus ? _self.whatsappStatus : whatsappStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OffersPage {

 int? get botId; String get status; int get page; int get pages; int get total; List<Offer> get items;
/// Create a copy of OffersPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OffersPageCopyWith<OffersPage> get copyWith => _$OffersPageCopyWithImpl<OffersPage>(this as OffersPage, _$identity);

  /// Serializes this OffersPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OffersPage&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.status, status) || other.status == status)&&(identical(other.page, page) || other.page == page)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,botId,status,page,pages,total,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'OffersPage(botId: $botId, status: $status, page: $page, pages: $pages, total: $total, items: $items)';
}


}

/// @nodoc
abstract mixin class $OffersPageCopyWith<$Res>  {
  factory $OffersPageCopyWith(OffersPage value, $Res Function(OffersPage) _then) = _$OffersPageCopyWithImpl;
@useResult
$Res call({
 int? botId, String status, int page, int pages, int total, List<Offer> items
});




}
/// @nodoc
class _$OffersPageCopyWithImpl<$Res>
    implements $OffersPageCopyWith<$Res> {
  _$OffersPageCopyWithImpl(this._self, this._then);

  final OffersPage _self;
  final $Res Function(OffersPage) _then;

/// Create a copy of OffersPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? botId = freezed,Object? status = null,Object? page = null,Object? pages = null,Object? total = null,Object? items = null,}) {
  return _then(_self.copyWith(
botId: freezed == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Offer>,
  ));
}

}


/// Adds pattern-matching-related methods to [OffersPage].
extension OffersPagePatterns on OffersPage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OffersPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OffersPage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OffersPage value)  $default,){
final _that = this;
switch (_that) {
case _OffersPage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OffersPage value)?  $default,){
final _that = this;
switch (_that) {
case _OffersPage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? botId,  String status,  int page,  int pages,  int total,  List<Offer> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OffersPage() when $default != null:
return $default(_that.botId,_that.status,_that.page,_that.pages,_that.total,_that.items);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? botId,  String status,  int page,  int pages,  int total,  List<Offer> items)  $default,) {final _that = this;
switch (_that) {
case _OffersPage():
return $default(_that.botId,_that.status,_that.page,_that.pages,_that.total,_that.items);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? botId,  String status,  int page,  int pages,  int total,  List<Offer> items)?  $default,) {final _that = this;
switch (_that) {
case _OffersPage() when $default != null:
return $default(_that.botId,_that.status,_that.page,_that.pages,_that.total,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OffersPage implements OffersPage {
  const _OffersPage({this.botId, this.status = 'new', this.page = 1, this.pages = 0, this.total = 0, final  List<Offer> items = const <Offer>[]}): _items = items;
  factory _OffersPage.fromJson(Map<String, dynamic> json) => _$OffersPageFromJson(json);

@override final  int? botId;
@override@JsonKey() final  String status;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pages;
@override@JsonKey() final  int total;
 final  List<Offer> _items;
@override@JsonKey() List<Offer> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OffersPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OffersPageCopyWith<_OffersPage> get copyWith => __$OffersPageCopyWithImpl<_OffersPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OffersPageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OffersPage&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.status, status) || other.status == status)&&(identical(other.page, page) || other.page == page)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,botId,status,page,pages,total,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'OffersPage(botId: $botId, status: $status, page: $page, pages: $pages, total: $total, items: $items)';
}


}

/// @nodoc
abstract mixin class _$OffersPageCopyWith<$Res> implements $OffersPageCopyWith<$Res> {
  factory _$OffersPageCopyWith(_OffersPage value, $Res Function(_OffersPage) _then) = __$OffersPageCopyWithImpl;
@override @useResult
$Res call({
 int? botId, String status, int page, int pages, int total, List<Offer> items
});




}
/// @nodoc
class __$OffersPageCopyWithImpl<$Res>
    implements _$OffersPageCopyWith<$Res> {
  __$OffersPageCopyWithImpl(this._self, this._then);

  final _OffersPage _self;
  final $Res Function(_OffersPage) _then;

/// Create a copy of OffersPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? botId = freezed,Object? status = null,Object? page = null,Object? pages = null,Object? total = null,Object? items = null,}) {
  return _then(_OffersPage(
botId: freezed == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Offer>,
  ));
}


}


/// @nodoc
mixin _$ImportResult {

 int get offerId; int? get botId; bool get queued; String get caption; String? get imageUrl; String? get link; int? get discountPct;
/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportResultCopyWith<ImportResult> get copyWith => _$ImportResultCopyWithImpl<ImportResult>(this as ImportResult, _$identity);

  /// Serializes this ImportResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportResult&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.queued, queued) || other.queued == queued)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.link, link) || other.link == link)&&(identical(other.discountPct, discountPct) || other.discountPct == discountPct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,offerId,botId,queued,caption,imageUrl,link,discountPct);

@override
String toString() {
  return 'ImportResult(offerId: $offerId, botId: $botId, queued: $queued, caption: $caption, imageUrl: $imageUrl, link: $link, discountPct: $discountPct)';
}


}

/// @nodoc
abstract mixin class $ImportResultCopyWith<$Res>  {
  factory $ImportResultCopyWith(ImportResult value, $Res Function(ImportResult) _then) = _$ImportResultCopyWithImpl;
@useResult
$Res call({
 int offerId, int? botId, bool queued, String caption, String? imageUrl, String? link, int? discountPct
});




}
/// @nodoc
class _$ImportResultCopyWithImpl<$Res>
    implements $ImportResultCopyWith<$Res> {
  _$ImportResultCopyWithImpl(this._self, this._then);

  final ImportResult _self;
  final $Res Function(ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offerId = null,Object? botId = freezed,Object? queued = null,Object? caption = null,Object? imageUrl = freezed,Object? link = freezed,Object? discountPct = freezed,}) {
  return _then(_self.copyWith(
offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as int,botId: freezed == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as int?,queued: null == queued ? _self.queued : queued // ignore: cast_nullable_to_non_nullable
as bool,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,discountPct: freezed == discountPct ? _self.discountPct : discountPct // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportResult].
extension ImportResultPatterns on ImportResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportResult value)  $default,){
final _that = this;
switch (_that) {
case _ImportResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportResult value)?  $default,){
final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int offerId,  int? botId,  bool queued,  String caption,  String? imageUrl,  String? link,  int? discountPct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.offerId,_that.botId,_that.queued,_that.caption,_that.imageUrl,_that.link,_that.discountPct);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int offerId,  int? botId,  bool queued,  String caption,  String? imageUrl,  String? link,  int? discountPct)  $default,) {final _that = this;
switch (_that) {
case _ImportResult():
return $default(_that.offerId,_that.botId,_that.queued,_that.caption,_that.imageUrl,_that.link,_that.discountPct);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int offerId,  int? botId,  bool queued,  String caption,  String? imageUrl,  String? link,  int? discountPct)?  $default,) {final _that = this;
switch (_that) {
case _ImportResult() when $default != null:
return $default(_that.offerId,_that.botId,_that.queued,_that.caption,_that.imageUrl,_that.link,_that.discountPct);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportResult implements ImportResult {
  const _ImportResult({required this.offerId, this.botId, this.queued = false, this.caption = '', this.imageUrl, this.link, this.discountPct});
  factory _ImportResult.fromJson(Map<String, dynamic> json) => _$ImportResultFromJson(json);

@override final  int offerId;
@override final  int? botId;
@override@JsonKey() final  bool queued;
@override@JsonKey() final  String caption;
@override final  String? imageUrl;
@override final  String? link;
@override final  int? discountPct;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportResultCopyWith<_ImportResult> get copyWith => __$ImportResultCopyWithImpl<_ImportResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportResult&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.queued, queued) || other.queued == queued)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.link, link) || other.link == link)&&(identical(other.discountPct, discountPct) || other.discountPct == discountPct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,offerId,botId,queued,caption,imageUrl,link,discountPct);

@override
String toString() {
  return 'ImportResult(offerId: $offerId, botId: $botId, queued: $queued, caption: $caption, imageUrl: $imageUrl, link: $link, discountPct: $discountPct)';
}


}

/// @nodoc
abstract mixin class _$ImportResultCopyWith<$Res> implements $ImportResultCopyWith<$Res> {
  factory _$ImportResultCopyWith(_ImportResult value, $Res Function(_ImportResult) _then) = __$ImportResultCopyWithImpl;
@override @useResult
$Res call({
 int offerId, int? botId, bool queued, String caption, String? imageUrl, String? link, int? discountPct
});




}
/// @nodoc
class __$ImportResultCopyWithImpl<$Res>
    implements _$ImportResultCopyWith<$Res> {
  __$ImportResultCopyWithImpl(this._self, this._then);

  final _ImportResult _self;
  final $Res Function(_ImportResult) _then;

/// Create a copy of ImportResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offerId = null,Object? botId = freezed,Object? queued = null,Object? caption = null,Object? imageUrl = freezed,Object? link = freezed,Object? discountPct = freezed,}) {
  return _then(_ImportResult(
offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as int,botId: freezed == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as int?,queued: null == queued ? _self.queued : queued // ignore: cast_nullable_to_non_nullable
as bool,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,discountPct: freezed == discountPct ? _self.discountPct : discountPct // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
