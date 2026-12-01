// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plans.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlanOption {

 String get key; String get name;@MoneyConverter() Decimal get price; String get tagline; List<String> get features; int? get maxOfferBots; bool get whatsapp; int? get dailyPosts; String? get checkoutUrl;
/// Create a copy of PlanOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanOptionCopyWith<PlanOption> get copyWith => _$PlanOptionCopyWithImpl<PlanOption>(this as PlanOption, _$identity);

  /// Serializes this PlanOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanOption&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&const DeepCollectionEquality().equals(other.features, features)&&(identical(other.maxOfferBots, maxOfferBots) || other.maxOfferBots == maxOfferBots)&&(identical(other.whatsapp, whatsapp) || other.whatsapp == whatsapp)&&(identical(other.dailyPosts, dailyPosts) || other.dailyPosts == dailyPosts)&&(identical(other.checkoutUrl, checkoutUrl) || other.checkoutUrl == checkoutUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,price,tagline,const DeepCollectionEquality().hash(features),maxOfferBots,whatsapp,dailyPosts,checkoutUrl);

@override
String toString() {
  return 'PlanOption(key: $key, name: $name, price: $price, tagline: $tagline, features: $features, maxOfferBots: $maxOfferBots, whatsapp: $whatsapp, dailyPosts: $dailyPosts, checkoutUrl: $checkoutUrl)';
}


}

/// @nodoc
abstract mixin class $PlanOptionCopyWith<$Res>  {
  factory $PlanOptionCopyWith(PlanOption value, $Res Function(PlanOption) _then) = _$PlanOptionCopyWithImpl;
@useResult
$Res call({
 String key, String name,@MoneyConverter() Decimal price, String tagline, List<String> features, int? maxOfferBots, bool whatsapp, int? dailyPosts, String? checkoutUrl
});




}
/// @nodoc
class _$PlanOptionCopyWithImpl<$Res>
    implements $PlanOptionCopyWith<$Res> {
  _$PlanOptionCopyWithImpl(this._self, this._then);

  final PlanOption _self;
  final $Res Function(PlanOption) _then;

/// Create a copy of PlanOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = null,Object? price = null,Object? tagline = null,Object? features = null,Object? maxOfferBots = freezed,Object? whatsapp = null,Object? dailyPosts = freezed,Object? checkoutUrl = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,tagline: null == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as List<String>,maxOfferBots: freezed == maxOfferBots ? _self.maxOfferBots : maxOfferBots // ignore: cast_nullable_to_non_nullable
as int?,whatsapp: null == whatsapp ? _self.whatsapp : whatsapp // ignore: cast_nullable_to_non_nullable
as bool,dailyPosts: freezed == dailyPosts ? _self.dailyPosts : dailyPosts // ignore: cast_nullable_to_non_nullable
as int?,checkoutUrl: freezed == checkoutUrl ? _self.checkoutUrl : checkoutUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanOption].
extension PlanOptionPatterns on PlanOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanOption value)  $default,){
final _that = this;
switch (_that) {
case _PlanOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanOption value)?  $default,){
final _that = this;
switch (_that) {
case _PlanOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String name, @MoneyConverter()  Decimal price,  String tagline,  List<String> features,  int? maxOfferBots,  bool whatsapp,  int? dailyPosts,  String? checkoutUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanOption() when $default != null:
return $default(_that.key,_that.name,_that.price,_that.tagline,_that.features,_that.maxOfferBots,_that.whatsapp,_that.dailyPosts,_that.checkoutUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String name, @MoneyConverter()  Decimal price,  String tagline,  List<String> features,  int? maxOfferBots,  bool whatsapp,  int? dailyPosts,  String? checkoutUrl)  $default,) {final _that = this;
switch (_that) {
case _PlanOption():
return $default(_that.key,_that.name,_that.price,_that.tagline,_that.features,_that.maxOfferBots,_that.whatsapp,_that.dailyPosts,_that.checkoutUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String name, @MoneyConverter()  Decimal price,  String tagline,  List<String> features,  int? maxOfferBots,  bool whatsapp,  int? dailyPosts,  String? checkoutUrl)?  $default,) {final _that = this;
switch (_that) {
case _PlanOption() when $default != null:
return $default(_that.key,_that.name,_that.price,_that.tagline,_that.features,_that.maxOfferBots,_that.whatsapp,_that.dailyPosts,_that.checkoutUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanOption implements PlanOption {
  const _PlanOption({required this.key, required this.name, @MoneyConverter() required this.price, this.tagline = '', final  List<String> features = const <String>[], this.maxOfferBots, this.whatsapp = false, this.dailyPosts, this.checkoutUrl}): _features = features;
  factory _PlanOption.fromJson(Map<String, dynamic> json) => _$PlanOptionFromJson(json);

@override final  String key;
@override final  String name;
@override@MoneyConverter() final  Decimal price;
@override@JsonKey() final  String tagline;
 final  List<String> _features;
@override@JsonKey() List<String> get features {
  if (_features is EqualUnmodifiableListView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_features);
}

@override final  int? maxOfferBots;
@override@JsonKey() final  bool whatsapp;
@override final  int? dailyPosts;
@override final  String? checkoutUrl;

/// Create a copy of PlanOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanOptionCopyWith<_PlanOption> get copyWith => __$PlanOptionCopyWithImpl<_PlanOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanOptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanOption&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&const DeepCollectionEquality().equals(other._features, _features)&&(identical(other.maxOfferBots, maxOfferBots) || other.maxOfferBots == maxOfferBots)&&(identical(other.whatsapp, whatsapp) || other.whatsapp == whatsapp)&&(identical(other.dailyPosts, dailyPosts) || other.dailyPosts == dailyPosts)&&(identical(other.checkoutUrl, checkoutUrl) || other.checkoutUrl == checkoutUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,price,tagline,const DeepCollectionEquality().hash(_features),maxOfferBots,whatsapp,dailyPosts,checkoutUrl);

@override
String toString() {
  return 'PlanOption(key: $key, name: $name, price: $price, tagline: $tagline, features: $features, maxOfferBots: $maxOfferBots, whatsapp: $whatsapp, dailyPosts: $dailyPosts, checkoutUrl: $checkoutUrl)';
}


}

/// @nodoc
abstract mixin class _$PlanOptionCopyWith<$Res> implements $PlanOptionCopyWith<$Res> {
  factory _$PlanOptionCopyWith(_PlanOption value, $Res Function(_PlanOption) _then) = __$PlanOptionCopyWithImpl;
@override @useResult
$Res call({
 String key, String name,@MoneyConverter() Decimal price, String tagline, List<String> features, int? maxOfferBots, bool whatsapp, int? dailyPosts, String? checkoutUrl
});




}
/// @nodoc
class __$PlanOptionCopyWithImpl<$Res>
    implements _$PlanOptionCopyWith<$Res> {
  __$PlanOptionCopyWithImpl(this._self, this._then);

  final _PlanOption _self;
  final $Res Function(_PlanOption) _then;

/// Create a copy of PlanOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = null,Object? price = null,Object? tagline = null,Object? features = null,Object? maxOfferBots = freezed,Object? whatsapp = null,Object? dailyPosts = freezed,Object? checkoutUrl = freezed,}) {
  return _then(_PlanOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,tagline: null == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as List<String>,maxOfferBots: freezed == maxOfferBots ? _self.maxOfferBots : maxOfferBots // ignore: cast_nullable_to_non_nullable
as int?,whatsapp: null == whatsapp ? _self.whatsapp : whatsapp // ignore: cast_nullable_to_non_nullable
as bool,dailyPosts: freezed == dailyPosts ? _self.dailyPosts : dailyPosts // ignore: cast_nullable_to_non_nullable
as int?,checkoutUrl: freezed == checkoutUrl ? _self.checkoutUrl : checkoutUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlansResponse {

 PlanUsage? get current; List<PlanOption> get plans;
/// Create a copy of PlansResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlansResponseCopyWith<PlansResponse> get copyWith => _$PlansResponseCopyWithImpl<PlansResponse>(this as PlansResponse, _$identity);

  /// Serializes this PlansResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlansResponse&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other.plans, plans));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,const DeepCollectionEquality().hash(plans));

@override
String toString() {
  return 'PlansResponse(current: $current, plans: $plans)';
}


}

/// @nodoc
abstract mixin class $PlansResponseCopyWith<$Res>  {
  factory $PlansResponseCopyWith(PlansResponse value, $Res Function(PlansResponse) _then) = _$PlansResponseCopyWithImpl;
@useResult
$Res call({
 PlanUsage? current, List<PlanOption> plans
});


$PlanUsageCopyWith<$Res>? get current;

}
/// @nodoc
class _$PlansResponseCopyWithImpl<$Res>
    implements $PlansResponseCopyWith<$Res> {
  _$PlansResponseCopyWithImpl(this._self, this._then);

  final PlansResponse _self;
  final $Res Function(PlansResponse) _then;

/// Create a copy of PlansResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = freezed,Object? plans = null,}) {
  return _then(_self.copyWith(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as PlanUsage?,plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as List<PlanOption>,
  ));
}
/// Create a copy of PlansResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanUsageCopyWith<$Res>? get current {
    if (_self.current == null) {
    return null;
  }

  return $PlanUsageCopyWith<$Res>(_self.current!, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlansResponse].
extension PlansResponsePatterns on PlansResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlansResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlansResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlansResponse value)  $default,){
final _that = this;
switch (_that) {
case _PlansResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlansResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PlansResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlanUsage? current,  List<PlanOption> plans)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlansResponse() when $default != null:
return $default(_that.current,_that.plans);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlanUsage? current,  List<PlanOption> plans)  $default,) {final _that = this;
switch (_that) {
case _PlansResponse():
return $default(_that.current,_that.plans);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlanUsage? current,  List<PlanOption> plans)?  $default,) {final _that = this;
switch (_that) {
case _PlansResponse() when $default != null:
return $default(_that.current,_that.plans);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlansResponse implements PlansResponse {
  const _PlansResponse({this.current, final  List<PlanOption> plans = const <PlanOption>[]}): _plans = plans;
  factory _PlansResponse.fromJson(Map<String, dynamic> json) => _$PlansResponseFromJson(json);

@override final  PlanUsage? current;
 final  List<PlanOption> _plans;
@override@JsonKey() List<PlanOption> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}


/// Create a copy of PlansResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlansResponseCopyWith<_PlansResponse> get copyWith => __$PlansResponseCopyWithImpl<_PlansResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlansResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlansResponse&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other._plans, _plans));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,const DeepCollectionEquality().hash(_plans));

@override
String toString() {
  return 'PlansResponse(current: $current, plans: $plans)';
}


}

/// @nodoc
abstract mixin class _$PlansResponseCopyWith<$Res> implements $PlansResponseCopyWith<$Res> {
  factory _$PlansResponseCopyWith(_PlansResponse value, $Res Function(_PlansResponse) _then) = __$PlansResponseCopyWithImpl;
@override @useResult
$Res call({
 PlanUsage? current, List<PlanOption> plans
});


@override $PlanUsageCopyWith<$Res>? get current;

}
/// @nodoc
class __$PlansResponseCopyWithImpl<$Res>
    implements _$PlansResponseCopyWith<$Res> {
  __$PlansResponseCopyWithImpl(this._self, this._then);

  final _PlansResponse _self;
  final $Res Function(_PlansResponse) _then;

/// Create a copy of PlansResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = freezed,Object? plans = null,}) {
  return _then(_PlansResponse(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as PlanUsage?,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<PlanOption>,
  ));
}

/// Create a copy of PlansResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanUsageCopyWith<$Res>? get current {
    if (_self.current == null) {
    return null;
  }

  return $PlanUsageCopyWith<$Res>(_self.current!, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}

// dart format on
