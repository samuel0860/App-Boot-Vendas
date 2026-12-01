// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductEarning {

 String get name; int get qty;@MoneyConverter() Decimal get commission;
/// Create a copy of ProductEarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductEarningCopyWith<ProductEarning> get copyWith => _$ProductEarningCopyWithImpl<ProductEarning>(this as ProductEarning, _$identity);

  /// Serializes this ProductEarning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductEarning&&(identical(other.name, name) || other.name == name)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.commission, commission) || other.commission == commission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,qty,commission);

@override
String toString() {
  return 'ProductEarning(name: $name, qty: $qty, commission: $commission)';
}


}

/// @nodoc
abstract mixin class $ProductEarningCopyWith<$Res>  {
  factory $ProductEarningCopyWith(ProductEarning value, $Res Function(ProductEarning) _then) = _$ProductEarningCopyWithImpl;
@useResult
$Res call({
 String name, int qty,@MoneyConverter() Decimal commission
});




}
/// @nodoc
class _$ProductEarningCopyWithImpl<$Res>
    implements $ProductEarningCopyWith<$Res> {
  _$ProductEarningCopyWithImpl(this._self, this._then);

  final ProductEarning _self;
  final $Res Function(ProductEarning) _then;

/// Create a copy of ProductEarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? qty = null,Object? commission = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductEarning].
extension ProductEarningPatterns on ProductEarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductEarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductEarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductEarning value)  $default,){
final _that = this;
switch (_that) {
case _ProductEarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductEarning value)?  $default,){
final _that = this;
switch (_that) {
case _ProductEarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int qty, @MoneyConverter()  Decimal commission)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductEarning() when $default != null:
return $default(_that.name,_that.qty,_that.commission);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int qty, @MoneyConverter()  Decimal commission)  $default,) {final _that = this;
switch (_that) {
case _ProductEarning():
return $default(_that.name,_that.qty,_that.commission);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int qty, @MoneyConverter()  Decimal commission)?  $default,) {final _that = this;
switch (_that) {
case _ProductEarning() when $default != null:
return $default(_that.name,_that.qty,_that.commission);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductEarning implements ProductEarning {
  const _ProductEarning({required this.name, this.qty = 0, @MoneyConverter() required this.commission});
  factory _ProductEarning.fromJson(Map<String, dynamic> json) => _$ProductEarningFromJson(json);

@override final  String name;
@override@JsonKey() final  int qty;
@override@MoneyConverter() final  Decimal commission;

/// Create a copy of ProductEarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductEarningCopyWith<_ProductEarning> get copyWith => __$ProductEarningCopyWithImpl<_ProductEarning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductEarningToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductEarning&&(identical(other.name, name) || other.name == name)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.commission, commission) || other.commission == commission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,qty,commission);

@override
String toString() {
  return 'ProductEarning(name: $name, qty: $qty, commission: $commission)';
}


}

/// @nodoc
abstract mixin class _$ProductEarningCopyWith<$Res> implements $ProductEarningCopyWith<$Res> {
  factory _$ProductEarningCopyWith(_ProductEarning value, $Res Function(_ProductEarning) _then) = __$ProductEarningCopyWithImpl;
@override @useResult
$Res call({
 String name, int qty,@MoneyConverter() Decimal commission
});




}
/// @nodoc
class __$ProductEarningCopyWithImpl<$Res>
    implements _$ProductEarningCopyWith<$Res> {
  __$ProductEarningCopyWithImpl(this._self, this._then);

  final _ProductEarning _self;
  final $Res Function(_ProductEarning) _then;

/// Create a copy of ProductEarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? qty = null,Object? commission = null,}) {
  return _then(_ProductEarning(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}


/// @nodoc
mixin _$PublishedItem {

 String get title; String? get store; int get posts;
/// Create a copy of PublishedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublishedItemCopyWith<PublishedItem> get copyWith => _$PublishedItemCopyWithImpl<PublishedItem>(this as PublishedItem, _$identity);

  /// Serializes this PublishedItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublishedItem&&(identical(other.title, title) || other.title == title)&&(identical(other.store, store) || other.store == store)&&(identical(other.posts, posts) || other.posts == posts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,store,posts);

@override
String toString() {
  return 'PublishedItem(title: $title, store: $store, posts: $posts)';
}


}

/// @nodoc
abstract mixin class $PublishedItemCopyWith<$Res>  {
  factory $PublishedItemCopyWith(PublishedItem value, $Res Function(PublishedItem) _then) = _$PublishedItemCopyWithImpl;
@useResult
$Res call({
 String title, String? store, int posts
});




}
/// @nodoc
class _$PublishedItemCopyWithImpl<$Res>
    implements $PublishedItemCopyWith<$Res> {
  _$PublishedItemCopyWithImpl(this._self, this._then);

  final PublishedItem _self;
  final $Res Function(PublishedItem) _then;

/// Create a copy of PublishedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? store = freezed,Object? posts = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,posts: null == posts ? _self.posts : posts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PublishedItem].
extension PublishedItemPatterns on PublishedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublishedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublishedItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublishedItem value)  $default,){
final _that = this;
switch (_that) {
case _PublishedItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublishedItem value)?  $default,){
final _that = this;
switch (_that) {
case _PublishedItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? store,  int posts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublishedItem() when $default != null:
return $default(_that.title,_that.store,_that.posts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? store,  int posts)  $default,) {final _that = this;
switch (_that) {
case _PublishedItem():
return $default(_that.title,_that.store,_that.posts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? store,  int posts)?  $default,) {final _that = this;
switch (_that) {
case _PublishedItem() when $default != null:
return $default(_that.title,_that.store,_that.posts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PublishedItem implements PublishedItem {
  const _PublishedItem({required this.title, this.store, this.posts = 0});
  factory _PublishedItem.fromJson(Map<String, dynamic> json) => _$PublishedItemFromJson(json);

@override final  String title;
@override final  String? store;
@override@JsonKey() final  int posts;

/// Create a copy of PublishedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishedItemCopyWith<_PublishedItem> get copyWith => __$PublishedItemCopyWithImpl<_PublishedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PublishedItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishedItem&&(identical(other.title, title) || other.title == title)&&(identical(other.store, store) || other.store == store)&&(identical(other.posts, posts) || other.posts == posts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,store,posts);

@override
String toString() {
  return 'PublishedItem(title: $title, store: $store, posts: $posts)';
}


}

/// @nodoc
abstract mixin class _$PublishedItemCopyWith<$Res> implements $PublishedItemCopyWith<$Res> {
  factory _$PublishedItemCopyWith(_PublishedItem value, $Res Function(_PublishedItem) _then) = __$PublishedItemCopyWithImpl;
@override @useResult
$Res call({
 String title, String? store, int posts
});




}
/// @nodoc
class __$PublishedItemCopyWithImpl<$Res>
    implements _$PublishedItemCopyWith<$Res> {
  __$PublishedItemCopyWithImpl(this._self, this._then);

  final _PublishedItem _self;
  final $Res Function(_PublishedItem) _then;

/// Create a copy of PublishedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? store = freezed,Object? posts = null,}) {
  return _then(_PublishedItem(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as String?,posts: null == posts ? _self.posts : posts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StoreEarning {

 String get name; bool get connected;@MoneyOrNullConverter() Decimal? get commission; int get orders;
/// Create a copy of StoreEarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreEarningCopyWith<StoreEarning> get copyWith => _$StoreEarningCopyWithImpl<StoreEarning>(this as StoreEarning, _$identity);

  /// Serializes this StoreEarning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreEarning&&(identical(other.name, name) || other.name == name)&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.orders, orders) || other.orders == orders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,connected,commission,orders);

@override
String toString() {
  return 'StoreEarning(name: $name, connected: $connected, commission: $commission, orders: $orders)';
}


}

/// @nodoc
abstract mixin class $StoreEarningCopyWith<$Res>  {
  factory $StoreEarningCopyWith(StoreEarning value, $Res Function(StoreEarning) _then) = _$StoreEarningCopyWithImpl;
@useResult
$Res call({
 String name, bool connected,@MoneyOrNullConverter() Decimal? commission, int orders
});




}
/// @nodoc
class _$StoreEarningCopyWithImpl<$Res>
    implements $StoreEarningCopyWith<$Res> {
  _$StoreEarningCopyWithImpl(this._self, this._then);

  final StoreEarning _self;
  final $Res Function(StoreEarning) _then;

/// Create a copy of StoreEarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? connected = null,Object? commission = freezed,Object? orders = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,commission: freezed == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as Decimal?,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreEarning].
extension StoreEarningPatterns on StoreEarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreEarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreEarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreEarning value)  $default,){
final _that = this;
switch (_that) {
case _StoreEarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreEarning value)?  $default,){
final _that = this;
switch (_that) {
case _StoreEarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  bool connected, @MoneyOrNullConverter()  Decimal? commission,  int orders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreEarning() when $default != null:
return $default(_that.name,_that.connected,_that.commission,_that.orders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  bool connected, @MoneyOrNullConverter()  Decimal? commission,  int orders)  $default,) {final _that = this;
switch (_that) {
case _StoreEarning():
return $default(_that.name,_that.connected,_that.commission,_that.orders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  bool connected, @MoneyOrNullConverter()  Decimal? commission,  int orders)?  $default,) {final _that = this;
switch (_that) {
case _StoreEarning() when $default != null:
return $default(_that.name,_that.connected,_that.commission,_that.orders);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreEarning implements StoreEarning {
  const _StoreEarning({required this.name, this.connected = false, @MoneyOrNullConverter() this.commission, this.orders = 0});
  factory _StoreEarning.fromJson(Map<String, dynamic> json) => _$StoreEarningFromJson(json);

@override final  String name;
@override@JsonKey() final  bool connected;
@override@MoneyOrNullConverter() final  Decimal? commission;
@override@JsonKey() final  int orders;

/// Create a copy of StoreEarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreEarningCopyWith<_StoreEarning> get copyWith => __$StoreEarningCopyWithImpl<_StoreEarning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreEarningToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreEarning&&(identical(other.name, name) || other.name == name)&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.orders, orders) || other.orders == orders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,connected,commission,orders);

@override
String toString() {
  return 'StoreEarning(name: $name, connected: $connected, commission: $commission, orders: $orders)';
}


}

/// @nodoc
abstract mixin class _$StoreEarningCopyWith<$Res> implements $StoreEarningCopyWith<$Res> {
  factory _$StoreEarningCopyWith(_StoreEarning value, $Res Function(_StoreEarning) _then) = __$StoreEarningCopyWithImpl;
@override @useResult
$Res call({
 String name, bool connected,@MoneyOrNullConverter() Decimal? commission, int orders
});




}
/// @nodoc
class __$StoreEarningCopyWithImpl<$Res>
    implements _$StoreEarningCopyWith<$Res> {
  __$StoreEarningCopyWithImpl(this._self, this._then);

  final _StoreEarning _self;
  final $Res Function(_StoreEarning) _then;

/// Create a copy of StoreEarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? connected = null,Object? commission = freezed,Object? orders = null,}) {
  return _then(_StoreEarning(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,commission: freezed == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as Decimal?,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PlanEarning {

 String get name;@MoneyConverter() Decimal get total;
/// Create a copy of PlanEarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanEarningCopyWith<PlanEarning> get copyWith => _$PlanEarningCopyWithImpl<PlanEarning>(this as PlanEarning, _$identity);

  /// Serializes this PlanEarning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanEarning&&(identical(other.name, name) || other.name == name)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,total);

@override
String toString() {
  return 'PlanEarning(name: $name, total: $total)';
}


}

/// @nodoc
abstract mixin class $PlanEarningCopyWith<$Res>  {
  factory $PlanEarningCopyWith(PlanEarning value, $Res Function(PlanEarning) _then) = _$PlanEarningCopyWithImpl;
@useResult
$Res call({
 String name,@MoneyConverter() Decimal total
});




}
/// @nodoc
class _$PlanEarningCopyWithImpl<$Res>
    implements $PlanEarningCopyWith<$Res> {
  _$PlanEarningCopyWithImpl(this._self, this._then);

  final PlanEarning _self;
  final $Res Function(PlanEarning) _then;

/// Create a copy of PlanEarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? total = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanEarning].
extension PlanEarningPatterns on PlanEarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanEarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanEarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanEarning value)  $default,){
final _that = this;
switch (_that) {
case _PlanEarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanEarning value)?  $default,){
final _that = this;
switch (_that) {
case _PlanEarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @MoneyConverter()  Decimal total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanEarning() when $default != null:
return $default(_that.name,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @MoneyConverter()  Decimal total)  $default,) {final _that = this;
switch (_that) {
case _PlanEarning():
return $default(_that.name,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @MoneyConverter()  Decimal total)?  $default,) {final _that = this;
switch (_that) {
case _PlanEarning() when $default != null:
return $default(_that.name,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanEarning implements PlanEarning {
  const _PlanEarning({required this.name, @MoneyConverter() required this.total});
  factory _PlanEarning.fromJson(Map<String, dynamic> json) => _$PlanEarningFromJson(json);

@override final  String name;
@override@MoneyConverter() final  Decimal total;

/// Create a copy of PlanEarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanEarningCopyWith<_PlanEarning> get copyWith => __$PlanEarningCopyWithImpl<_PlanEarning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanEarningToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanEarning&&(identical(other.name, name) || other.name == name)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,total);

@override
String toString() {
  return 'PlanEarning(name: $name, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PlanEarningCopyWith<$Res> implements $PlanEarningCopyWith<$Res> {
  factory _$PlanEarningCopyWith(_PlanEarning value, $Res Function(_PlanEarning) _then) = __$PlanEarningCopyWithImpl;
@override @useResult
$Res call({
 String name,@MoneyConverter() Decimal total
});




}
/// @nodoc
class __$PlanEarningCopyWithImpl<$Res>
    implements _$PlanEarningCopyWith<$Res> {
  __$PlanEarningCopyWithImpl(this._self, this._then);

  final _PlanEarning _self;
  final $Res Function(_PlanEarning) _then;

/// Create a copy of PlanEarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? total = null,}) {
  return _then(_PlanEarning(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}


/// @nodoc
mixin _$Finance {

 String get period; String get label; DateTime? get start; DateTime? get end;@MoneyConverter() Decimal get total;@MoneyConverter() Decimal get confirmed;@MoneyConverter() Decimal get pending;@MoneyConverter() Decimal get cancelled; int get orders; int get cancelledOrders;@MoneyConverter() Decimal get sales; int get salesCount;@MoneyConverter() Decimal get avgDay;@MoneyOrNullConverter() Decimal? get forecast; String? get reportError; DateTime? get updatedAt; List<DailyPoint> get daily; List<ProductEarning> get products; List<PublishedItem> get published; List<StoreEarning> get stores; List<PlanEarning> get plans;
/// Create a copy of Finance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceCopyWith<Finance> get copyWith => _$FinanceCopyWithImpl<Finance>(this as Finance, _$identity);

  /// Serializes this Finance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Finance&&(identical(other.period, period) || other.period == period)&&(identical(other.label, label) || other.label == label)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.total, total) || other.total == total)&&(identical(other.confirmed, confirmed) || other.confirmed == confirmed)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.orders, orders) || other.orders == orders)&&(identical(other.cancelledOrders, cancelledOrders) || other.cancelledOrders == cancelledOrders)&&(identical(other.sales, sales) || other.sales == sales)&&(identical(other.salesCount, salesCount) || other.salesCount == salesCount)&&(identical(other.avgDay, avgDay) || other.avgDay == avgDay)&&(identical(other.forecast, forecast) || other.forecast == forecast)&&(identical(other.reportError, reportError) || other.reportError == reportError)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.daily, daily)&&const DeepCollectionEquality().equals(other.products, products)&&const DeepCollectionEquality().equals(other.published, published)&&const DeepCollectionEquality().equals(other.stores, stores)&&const DeepCollectionEquality().equals(other.plans, plans));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,period,label,start,end,total,confirmed,pending,cancelled,orders,cancelledOrders,sales,salesCount,avgDay,forecast,reportError,updatedAt,const DeepCollectionEquality().hash(daily),const DeepCollectionEquality().hash(products),const DeepCollectionEquality().hash(published),const DeepCollectionEquality().hash(stores),const DeepCollectionEquality().hash(plans)]);

@override
String toString() {
  return 'Finance(period: $period, label: $label, start: $start, end: $end, total: $total, confirmed: $confirmed, pending: $pending, cancelled: $cancelled, orders: $orders, cancelledOrders: $cancelledOrders, sales: $sales, salesCount: $salesCount, avgDay: $avgDay, forecast: $forecast, reportError: $reportError, updatedAt: $updatedAt, daily: $daily, products: $products, published: $published, stores: $stores, plans: $plans)';
}


}

/// @nodoc
abstract mixin class $FinanceCopyWith<$Res>  {
  factory $FinanceCopyWith(Finance value, $Res Function(Finance) _then) = _$FinanceCopyWithImpl;
@useResult
$Res call({
 String period, String label, DateTime? start, DateTime? end,@MoneyConverter() Decimal total,@MoneyConverter() Decimal confirmed,@MoneyConverter() Decimal pending,@MoneyConverter() Decimal cancelled, int orders, int cancelledOrders,@MoneyConverter() Decimal sales, int salesCount,@MoneyConverter() Decimal avgDay,@MoneyOrNullConverter() Decimal? forecast, String? reportError, DateTime? updatedAt, List<DailyPoint> daily, List<ProductEarning> products, List<PublishedItem> published, List<StoreEarning> stores, List<PlanEarning> plans
});




}
/// @nodoc
class _$FinanceCopyWithImpl<$Res>
    implements $FinanceCopyWith<$Res> {
  _$FinanceCopyWithImpl(this._self, this._then);

  final Finance _self;
  final $Res Function(Finance) _then;

/// Create a copy of Finance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? label = null,Object? start = freezed,Object? end = freezed,Object? total = null,Object? confirmed = null,Object? pending = null,Object? cancelled = null,Object? orders = null,Object? cancelledOrders = null,Object? sales = null,Object? salesCount = null,Object? avgDay = null,Object? forecast = freezed,Object? reportError = freezed,Object? updatedAt = freezed,Object? daily = null,Object? products = null,Object? published = null,Object? stores = null,Object? plans = null,}) {
  return _then(_self.copyWith(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal,confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as Decimal,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Decimal,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as Decimal,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as int,cancelledOrders: null == cancelledOrders ? _self.cancelledOrders : cancelledOrders // ignore: cast_nullable_to_non_nullable
as int,sales: null == sales ? _self.sales : sales // ignore: cast_nullable_to_non_nullable
as Decimal,salesCount: null == salesCount ? _self.salesCount : salesCount // ignore: cast_nullable_to_non_nullable
as int,avgDay: null == avgDay ? _self.avgDay : avgDay // ignore: cast_nullable_to_non_nullable
as Decimal,forecast: freezed == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as Decimal?,reportError: freezed == reportError ? _self.reportError : reportError // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyPoint>,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductEarning>,published: null == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as List<PublishedItem>,stores: null == stores ? _self.stores : stores // ignore: cast_nullable_to_non_nullable
as List<StoreEarning>,plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as List<PlanEarning>,
  ));
}

}


/// Adds pattern-matching-related methods to [Finance].
extension FinancePatterns on Finance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Finance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Finance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Finance value)  $default,){
final _that = this;
switch (_that) {
case _Finance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Finance value)?  $default,){
final _that = this;
switch (_that) {
case _Finance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String period,  String label,  DateTime? start,  DateTime? end, @MoneyConverter()  Decimal total, @MoneyConverter()  Decimal confirmed, @MoneyConverter()  Decimal pending, @MoneyConverter()  Decimal cancelled,  int orders,  int cancelledOrders, @MoneyConverter()  Decimal sales,  int salesCount, @MoneyConverter()  Decimal avgDay, @MoneyOrNullConverter()  Decimal? forecast,  String? reportError,  DateTime? updatedAt,  List<DailyPoint> daily,  List<ProductEarning> products,  List<PublishedItem> published,  List<StoreEarning> stores,  List<PlanEarning> plans)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Finance() when $default != null:
return $default(_that.period,_that.label,_that.start,_that.end,_that.total,_that.confirmed,_that.pending,_that.cancelled,_that.orders,_that.cancelledOrders,_that.sales,_that.salesCount,_that.avgDay,_that.forecast,_that.reportError,_that.updatedAt,_that.daily,_that.products,_that.published,_that.stores,_that.plans);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String period,  String label,  DateTime? start,  DateTime? end, @MoneyConverter()  Decimal total, @MoneyConverter()  Decimal confirmed, @MoneyConverter()  Decimal pending, @MoneyConverter()  Decimal cancelled,  int orders,  int cancelledOrders, @MoneyConverter()  Decimal sales,  int salesCount, @MoneyConverter()  Decimal avgDay, @MoneyOrNullConverter()  Decimal? forecast,  String? reportError,  DateTime? updatedAt,  List<DailyPoint> daily,  List<ProductEarning> products,  List<PublishedItem> published,  List<StoreEarning> stores,  List<PlanEarning> plans)  $default,) {final _that = this;
switch (_that) {
case _Finance():
return $default(_that.period,_that.label,_that.start,_that.end,_that.total,_that.confirmed,_that.pending,_that.cancelled,_that.orders,_that.cancelledOrders,_that.sales,_that.salesCount,_that.avgDay,_that.forecast,_that.reportError,_that.updatedAt,_that.daily,_that.products,_that.published,_that.stores,_that.plans);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String period,  String label,  DateTime? start,  DateTime? end, @MoneyConverter()  Decimal total, @MoneyConverter()  Decimal confirmed, @MoneyConverter()  Decimal pending, @MoneyConverter()  Decimal cancelled,  int orders,  int cancelledOrders, @MoneyConverter()  Decimal sales,  int salesCount, @MoneyConverter()  Decimal avgDay, @MoneyOrNullConverter()  Decimal? forecast,  String? reportError,  DateTime? updatedAt,  List<DailyPoint> daily,  List<ProductEarning> products,  List<PublishedItem> published,  List<StoreEarning> stores,  List<PlanEarning> plans)?  $default,) {final _that = this;
switch (_that) {
case _Finance() when $default != null:
return $default(_that.period,_that.label,_that.start,_that.end,_that.total,_that.confirmed,_that.pending,_that.cancelled,_that.orders,_that.cancelledOrders,_that.sales,_that.salesCount,_that.avgDay,_that.forecast,_that.reportError,_that.updatedAt,_that.daily,_that.products,_that.published,_that.stores,_that.plans);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Finance implements Finance {
  const _Finance({required this.period, required this.label, this.start, this.end, @MoneyConverter() required this.total, @MoneyConverter() required this.confirmed, @MoneyConverter() required this.pending, @MoneyConverter() required this.cancelled, this.orders = 0, this.cancelledOrders = 0, @MoneyConverter() required this.sales, this.salesCount = 0, @MoneyConverter() required this.avgDay, @MoneyOrNullConverter() this.forecast, this.reportError, this.updatedAt, final  List<DailyPoint> daily = const <DailyPoint>[], final  List<ProductEarning> products = const <ProductEarning>[], final  List<PublishedItem> published = const <PublishedItem>[], final  List<StoreEarning> stores = const <StoreEarning>[], final  List<PlanEarning> plans = const <PlanEarning>[]}): _daily = daily,_products = products,_published = published,_stores = stores,_plans = plans;
  factory _Finance.fromJson(Map<String, dynamic> json) => _$FinanceFromJson(json);

@override final  String period;
@override final  String label;
@override final  DateTime? start;
@override final  DateTime? end;
@override@MoneyConverter() final  Decimal total;
@override@MoneyConverter() final  Decimal confirmed;
@override@MoneyConverter() final  Decimal pending;
@override@MoneyConverter() final  Decimal cancelled;
@override@JsonKey() final  int orders;
@override@JsonKey() final  int cancelledOrders;
@override@MoneyConverter() final  Decimal sales;
@override@JsonKey() final  int salesCount;
@override@MoneyConverter() final  Decimal avgDay;
@override@MoneyOrNullConverter() final  Decimal? forecast;
@override final  String? reportError;
@override final  DateTime? updatedAt;
 final  List<DailyPoint> _daily;
@override@JsonKey() List<DailyPoint> get daily {
  if (_daily is EqualUnmodifiableListView) return _daily;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daily);
}

 final  List<ProductEarning> _products;
@override@JsonKey() List<ProductEarning> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  List<PublishedItem> _published;
@override@JsonKey() List<PublishedItem> get published {
  if (_published is EqualUnmodifiableListView) return _published;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_published);
}

 final  List<StoreEarning> _stores;
@override@JsonKey() List<StoreEarning> get stores {
  if (_stores is EqualUnmodifiableListView) return _stores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stores);
}

 final  List<PlanEarning> _plans;
@override@JsonKey() List<PlanEarning> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}


/// Create a copy of Finance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceCopyWith<_Finance> get copyWith => __$FinanceCopyWithImpl<_Finance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Finance&&(identical(other.period, period) || other.period == period)&&(identical(other.label, label) || other.label == label)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.total, total) || other.total == total)&&(identical(other.confirmed, confirmed) || other.confirmed == confirmed)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.orders, orders) || other.orders == orders)&&(identical(other.cancelledOrders, cancelledOrders) || other.cancelledOrders == cancelledOrders)&&(identical(other.sales, sales) || other.sales == sales)&&(identical(other.salesCount, salesCount) || other.salesCount == salesCount)&&(identical(other.avgDay, avgDay) || other.avgDay == avgDay)&&(identical(other.forecast, forecast) || other.forecast == forecast)&&(identical(other.reportError, reportError) || other.reportError == reportError)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._daily, _daily)&&const DeepCollectionEquality().equals(other._products, _products)&&const DeepCollectionEquality().equals(other._published, _published)&&const DeepCollectionEquality().equals(other._stores, _stores)&&const DeepCollectionEquality().equals(other._plans, _plans));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,period,label,start,end,total,confirmed,pending,cancelled,orders,cancelledOrders,sales,salesCount,avgDay,forecast,reportError,updatedAt,const DeepCollectionEquality().hash(_daily),const DeepCollectionEquality().hash(_products),const DeepCollectionEquality().hash(_published),const DeepCollectionEquality().hash(_stores),const DeepCollectionEquality().hash(_plans)]);

@override
String toString() {
  return 'Finance(period: $period, label: $label, start: $start, end: $end, total: $total, confirmed: $confirmed, pending: $pending, cancelled: $cancelled, orders: $orders, cancelledOrders: $cancelledOrders, sales: $sales, salesCount: $salesCount, avgDay: $avgDay, forecast: $forecast, reportError: $reportError, updatedAt: $updatedAt, daily: $daily, products: $products, published: $published, stores: $stores, plans: $plans)';
}


}

/// @nodoc
abstract mixin class _$FinanceCopyWith<$Res> implements $FinanceCopyWith<$Res> {
  factory _$FinanceCopyWith(_Finance value, $Res Function(_Finance) _then) = __$FinanceCopyWithImpl;
@override @useResult
$Res call({
 String period, String label, DateTime? start, DateTime? end,@MoneyConverter() Decimal total,@MoneyConverter() Decimal confirmed,@MoneyConverter() Decimal pending,@MoneyConverter() Decimal cancelled, int orders, int cancelledOrders,@MoneyConverter() Decimal sales, int salesCount,@MoneyConverter() Decimal avgDay,@MoneyOrNullConverter() Decimal? forecast, String? reportError, DateTime? updatedAt, List<DailyPoint> daily, List<ProductEarning> products, List<PublishedItem> published, List<StoreEarning> stores, List<PlanEarning> plans
});




}
/// @nodoc
class __$FinanceCopyWithImpl<$Res>
    implements _$FinanceCopyWith<$Res> {
  __$FinanceCopyWithImpl(this._self, this._then);

  final _Finance _self;
  final $Res Function(_Finance) _then;

/// Create a copy of Finance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? label = null,Object? start = freezed,Object? end = freezed,Object? total = null,Object? confirmed = null,Object? pending = null,Object? cancelled = null,Object? orders = null,Object? cancelledOrders = null,Object? sales = null,Object? salesCount = null,Object? avgDay = null,Object? forecast = freezed,Object? reportError = freezed,Object? updatedAt = freezed,Object? daily = null,Object? products = null,Object? published = null,Object? stores = null,Object? plans = null,}) {
  return _then(_Finance(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal,confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as Decimal,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Decimal,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as Decimal,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as int,cancelledOrders: null == cancelledOrders ? _self.cancelledOrders : cancelledOrders // ignore: cast_nullable_to_non_nullable
as int,sales: null == sales ? _self.sales : sales // ignore: cast_nullable_to_non_nullable
as Decimal,salesCount: null == salesCount ? _self.salesCount : salesCount // ignore: cast_nullable_to_non_nullable
as int,avgDay: null == avgDay ? _self.avgDay : avgDay // ignore: cast_nullable_to_non_nullable
as Decimal,forecast: freezed == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as Decimal?,reportError: freezed == reportError ? _self.reportError : reportError // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,daily: null == daily ? _self._daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyPoint>,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductEarning>,published: null == published ? _self._published : published // ignore: cast_nullable_to_non_nullable
as List<PublishedItem>,stores: null == stores ? _self._stores : stores // ignore: cast_nullable_to_non_nullable
as List<StoreEarning>,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<PlanEarning>,
  ));
}


}

// dart format on
