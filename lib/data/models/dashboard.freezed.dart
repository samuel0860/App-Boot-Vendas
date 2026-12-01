// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyPoint {

 DateTime get day;@MoneyConverter() Decimal get shopee;@MoneyConverter() Decimal get sales;@MoneyConverter() Decimal get total;
/// Create a copy of DailyPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyPointCopyWith<DailyPoint> get copyWith => _$DailyPointCopyWithImpl<DailyPoint>(this as DailyPoint, _$identity);

  /// Serializes this DailyPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyPoint&&(identical(other.day, day) || other.day == day)&&(identical(other.shopee, shopee) || other.shopee == shopee)&&(identical(other.sales, sales) || other.sales == sales)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,shopee,sales,total);

@override
String toString() {
  return 'DailyPoint(day: $day, shopee: $shopee, sales: $sales, total: $total)';
}


}

/// @nodoc
abstract mixin class $DailyPointCopyWith<$Res>  {
  factory $DailyPointCopyWith(DailyPoint value, $Res Function(DailyPoint) _then) = _$DailyPointCopyWithImpl;
@useResult
$Res call({
 DateTime day,@MoneyConverter() Decimal shopee,@MoneyConverter() Decimal sales,@MoneyConverter() Decimal total
});




}
/// @nodoc
class _$DailyPointCopyWithImpl<$Res>
    implements $DailyPointCopyWith<$Res> {
  _$DailyPointCopyWithImpl(this._self, this._then);

  final DailyPoint _self;
  final $Res Function(DailyPoint) _then;

/// Create a copy of DailyPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? shopee = null,Object? sales = null,Object? total = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,shopee: null == shopee ? _self.shopee : shopee // ignore: cast_nullable_to_non_nullable
as Decimal,sales: null == sales ? _self.sales : sales // ignore: cast_nullable_to_non_nullable
as Decimal,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyPoint].
extension DailyPointPatterns on DailyPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyPoint value)  $default,){
final _that = this;
switch (_that) {
case _DailyPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyPoint value)?  $default,){
final _that = this;
switch (_that) {
case _DailyPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day, @MoneyConverter()  Decimal shopee, @MoneyConverter()  Decimal sales, @MoneyConverter()  Decimal total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyPoint() when $default != null:
return $default(_that.day,_that.shopee,_that.sales,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day, @MoneyConverter()  Decimal shopee, @MoneyConverter()  Decimal sales, @MoneyConverter()  Decimal total)  $default,) {final _that = this;
switch (_that) {
case _DailyPoint():
return $default(_that.day,_that.shopee,_that.sales,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day, @MoneyConverter()  Decimal shopee, @MoneyConverter()  Decimal sales, @MoneyConverter()  Decimal total)?  $default,) {final _that = this;
switch (_that) {
case _DailyPoint() when $default != null:
return $default(_that.day,_that.shopee,_that.sales,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyPoint implements DailyPoint {
  const _DailyPoint({required this.day, @MoneyConverter() required this.shopee, @MoneyConverter() required this.sales, @MoneyConverter() required this.total});
  factory _DailyPoint.fromJson(Map<String, dynamic> json) => _$DailyPointFromJson(json);

@override final  DateTime day;
@override@MoneyConverter() final  Decimal shopee;
@override@MoneyConverter() final  Decimal sales;
@override@MoneyConverter() final  Decimal total;

/// Create a copy of DailyPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyPointCopyWith<_DailyPoint> get copyWith => __$DailyPointCopyWithImpl<_DailyPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyPointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyPoint&&(identical(other.day, day) || other.day == day)&&(identical(other.shopee, shopee) || other.shopee == shopee)&&(identical(other.sales, sales) || other.sales == sales)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,shopee,sales,total);

@override
String toString() {
  return 'DailyPoint(day: $day, shopee: $shopee, sales: $sales, total: $total)';
}


}

/// @nodoc
abstract mixin class _$DailyPointCopyWith<$Res> implements $DailyPointCopyWith<$Res> {
  factory _$DailyPointCopyWith(_DailyPoint value, $Res Function(_DailyPoint) _then) = __$DailyPointCopyWithImpl;
@override @useResult
$Res call({
 DateTime day,@MoneyConverter() Decimal shopee,@MoneyConverter() Decimal sales,@MoneyConverter() Decimal total
});




}
/// @nodoc
class __$DailyPointCopyWithImpl<$Res>
    implements _$DailyPointCopyWith<$Res> {
  __$DailyPointCopyWithImpl(this._self, this._then);

  final _DailyPoint _self;
  final $Res Function(_DailyPoint) _then;

/// Create a copy of DailyPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? shopee = null,Object? sales = null,Object? total = null,}) {
  return _then(_DailyPoint(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,shopee: null == shopee ? _self.shopee : shopee // ignore: cast_nullable_to_non_nullable
as Decimal,sales: null == sales ? _self.sales : sales // ignore: cast_nullable_to_non_nullable
as Decimal,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}


/// @nodoc
mixin _$Dashboard {

 bool get shopeeConnected;@MoneyOrNullConverter() Decimal? get commissionToday; int? get ordersToday;@JsonKey(name: 'earned_30d')@MoneyConverter() Decimal get earned30d;@JsonKey(name: 'posts_24h') int get posts24h;@JsonKey(name: 'whatsapp_24h') int get whatsapp24h; int get botsActive; int get botsTotal; bool get offersModuleOnline; int get offersWaiting; int get attention;@JsonKey(name: 'sales_30d')@MoneyOrNullConverter() Decimal? get sales30d; int get clients; List<DailyPoint> get daily;
/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardCopyWith<Dashboard> get copyWith => _$DashboardCopyWithImpl<Dashboard>(this as Dashboard, _$identity);

  /// Serializes this Dashboard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Dashboard&&(identical(other.shopeeConnected, shopeeConnected) || other.shopeeConnected == shopeeConnected)&&(identical(other.commissionToday, commissionToday) || other.commissionToday == commissionToday)&&(identical(other.ordersToday, ordersToday) || other.ordersToday == ordersToday)&&(identical(other.earned30d, earned30d) || other.earned30d == earned30d)&&(identical(other.posts24h, posts24h) || other.posts24h == posts24h)&&(identical(other.whatsapp24h, whatsapp24h) || other.whatsapp24h == whatsapp24h)&&(identical(other.botsActive, botsActive) || other.botsActive == botsActive)&&(identical(other.botsTotal, botsTotal) || other.botsTotal == botsTotal)&&(identical(other.offersModuleOnline, offersModuleOnline) || other.offersModuleOnline == offersModuleOnline)&&(identical(other.offersWaiting, offersWaiting) || other.offersWaiting == offersWaiting)&&(identical(other.attention, attention) || other.attention == attention)&&(identical(other.sales30d, sales30d) || other.sales30d == sales30d)&&(identical(other.clients, clients) || other.clients == clients)&&const DeepCollectionEquality().equals(other.daily, daily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shopeeConnected,commissionToday,ordersToday,earned30d,posts24h,whatsapp24h,botsActive,botsTotal,offersModuleOnline,offersWaiting,attention,sales30d,clients,const DeepCollectionEquality().hash(daily));

@override
String toString() {
  return 'Dashboard(shopeeConnected: $shopeeConnected, commissionToday: $commissionToday, ordersToday: $ordersToday, earned30d: $earned30d, posts24h: $posts24h, whatsapp24h: $whatsapp24h, botsActive: $botsActive, botsTotal: $botsTotal, offersModuleOnline: $offersModuleOnline, offersWaiting: $offersWaiting, attention: $attention, sales30d: $sales30d, clients: $clients, daily: $daily)';
}


}

/// @nodoc
abstract mixin class $DashboardCopyWith<$Res>  {
  factory $DashboardCopyWith(Dashboard value, $Res Function(Dashboard) _then) = _$DashboardCopyWithImpl;
@useResult
$Res call({
 bool shopeeConnected,@MoneyOrNullConverter() Decimal? commissionToday, int? ordersToday,@JsonKey(name: 'earned_30d')@MoneyConverter() Decimal earned30d,@JsonKey(name: 'posts_24h') int posts24h,@JsonKey(name: 'whatsapp_24h') int whatsapp24h, int botsActive, int botsTotal, bool offersModuleOnline, int offersWaiting, int attention,@JsonKey(name: 'sales_30d')@MoneyOrNullConverter() Decimal? sales30d, int clients, List<DailyPoint> daily
});




}
/// @nodoc
class _$DashboardCopyWithImpl<$Res>
    implements $DashboardCopyWith<$Res> {
  _$DashboardCopyWithImpl(this._self, this._then);

  final Dashboard _self;
  final $Res Function(Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shopeeConnected = null,Object? commissionToday = freezed,Object? ordersToday = freezed,Object? earned30d = null,Object? posts24h = null,Object? whatsapp24h = null,Object? botsActive = null,Object? botsTotal = null,Object? offersModuleOnline = null,Object? offersWaiting = null,Object? attention = null,Object? sales30d = freezed,Object? clients = null,Object? daily = null,}) {
  return _then(_self.copyWith(
shopeeConnected: null == shopeeConnected ? _self.shopeeConnected : shopeeConnected // ignore: cast_nullable_to_non_nullable
as bool,commissionToday: freezed == commissionToday ? _self.commissionToday : commissionToday // ignore: cast_nullable_to_non_nullable
as Decimal?,ordersToday: freezed == ordersToday ? _self.ordersToday : ordersToday // ignore: cast_nullable_to_non_nullable
as int?,earned30d: null == earned30d ? _self.earned30d : earned30d // ignore: cast_nullable_to_non_nullable
as Decimal,posts24h: null == posts24h ? _self.posts24h : posts24h // ignore: cast_nullable_to_non_nullable
as int,whatsapp24h: null == whatsapp24h ? _self.whatsapp24h : whatsapp24h // ignore: cast_nullable_to_non_nullable
as int,botsActive: null == botsActive ? _self.botsActive : botsActive // ignore: cast_nullable_to_non_nullable
as int,botsTotal: null == botsTotal ? _self.botsTotal : botsTotal // ignore: cast_nullable_to_non_nullable
as int,offersModuleOnline: null == offersModuleOnline ? _self.offersModuleOnline : offersModuleOnline // ignore: cast_nullable_to_non_nullable
as bool,offersWaiting: null == offersWaiting ? _self.offersWaiting : offersWaiting // ignore: cast_nullable_to_non_nullable
as int,attention: null == attention ? _self.attention : attention // ignore: cast_nullable_to_non_nullable
as int,sales30d: freezed == sales30d ? _self.sales30d : sales30d // ignore: cast_nullable_to_non_nullable
as Decimal?,clients: null == clients ? _self.clients : clients // ignore: cast_nullable_to_non_nullable
as int,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyPoint>,
  ));
}

}


/// Adds pattern-matching-related methods to [Dashboard].
extension DashboardPatterns on Dashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Dashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Dashboard value)  $default,){
final _that = this;
switch (_that) {
case _Dashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Dashboard value)?  $default,){
final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool shopeeConnected, @MoneyOrNullConverter()  Decimal? commissionToday,  int? ordersToday, @JsonKey(name: 'earned_30d')@MoneyConverter()  Decimal earned30d, @JsonKey(name: 'posts_24h')  int posts24h, @JsonKey(name: 'whatsapp_24h')  int whatsapp24h,  int botsActive,  int botsTotal,  bool offersModuleOnline,  int offersWaiting,  int attention, @JsonKey(name: 'sales_30d')@MoneyOrNullConverter()  Decimal? sales30d,  int clients,  List<DailyPoint> daily)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.shopeeConnected,_that.commissionToday,_that.ordersToday,_that.earned30d,_that.posts24h,_that.whatsapp24h,_that.botsActive,_that.botsTotal,_that.offersModuleOnline,_that.offersWaiting,_that.attention,_that.sales30d,_that.clients,_that.daily);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool shopeeConnected, @MoneyOrNullConverter()  Decimal? commissionToday,  int? ordersToday, @JsonKey(name: 'earned_30d')@MoneyConverter()  Decimal earned30d, @JsonKey(name: 'posts_24h')  int posts24h, @JsonKey(name: 'whatsapp_24h')  int whatsapp24h,  int botsActive,  int botsTotal,  bool offersModuleOnline,  int offersWaiting,  int attention, @JsonKey(name: 'sales_30d')@MoneyOrNullConverter()  Decimal? sales30d,  int clients,  List<DailyPoint> daily)  $default,) {final _that = this;
switch (_that) {
case _Dashboard():
return $default(_that.shopeeConnected,_that.commissionToday,_that.ordersToday,_that.earned30d,_that.posts24h,_that.whatsapp24h,_that.botsActive,_that.botsTotal,_that.offersModuleOnline,_that.offersWaiting,_that.attention,_that.sales30d,_that.clients,_that.daily);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool shopeeConnected, @MoneyOrNullConverter()  Decimal? commissionToday,  int? ordersToday, @JsonKey(name: 'earned_30d')@MoneyConverter()  Decimal earned30d, @JsonKey(name: 'posts_24h')  int posts24h, @JsonKey(name: 'whatsapp_24h')  int whatsapp24h,  int botsActive,  int botsTotal,  bool offersModuleOnline,  int offersWaiting,  int attention, @JsonKey(name: 'sales_30d')@MoneyOrNullConverter()  Decimal? sales30d,  int clients,  List<DailyPoint> daily)?  $default,) {final _that = this;
switch (_that) {
case _Dashboard() when $default != null:
return $default(_that.shopeeConnected,_that.commissionToday,_that.ordersToday,_that.earned30d,_that.posts24h,_that.whatsapp24h,_that.botsActive,_that.botsTotal,_that.offersModuleOnline,_that.offersWaiting,_that.attention,_that.sales30d,_that.clients,_that.daily);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Dashboard implements Dashboard {
  const _Dashboard({this.shopeeConnected = false, @MoneyOrNullConverter() this.commissionToday, this.ordersToday, @JsonKey(name: 'earned_30d')@MoneyConverter() required this.earned30d, @JsonKey(name: 'posts_24h') this.posts24h = 0, @JsonKey(name: 'whatsapp_24h') this.whatsapp24h = 0, this.botsActive = 0, this.botsTotal = 0, this.offersModuleOnline = true, this.offersWaiting = 0, this.attention = 0, @JsonKey(name: 'sales_30d')@MoneyOrNullConverter() this.sales30d, this.clients = 0, final  List<DailyPoint> daily = const <DailyPoint>[]}): _daily = daily;
  factory _Dashboard.fromJson(Map<String, dynamic> json) => _$DashboardFromJson(json);

@override@JsonKey() final  bool shopeeConnected;
@override@MoneyOrNullConverter() final  Decimal? commissionToday;
@override final  int? ordersToday;
@override@JsonKey(name: 'earned_30d')@MoneyConverter() final  Decimal earned30d;
@override@JsonKey(name: 'posts_24h') final  int posts24h;
@override@JsonKey(name: 'whatsapp_24h') final  int whatsapp24h;
@override@JsonKey() final  int botsActive;
@override@JsonKey() final  int botsTotal;
@override@JsonKey() final  bool offersModuleOnline;
@override@JsonKey() final  int offersWaiting;
@override@JsonKey() final  int attention;
@override@JsonKey(name: 'sales_30d')@MoneyOrNullConverter() final  Decimal? sales30d;
@override@JsonKey() final  int clients;
 final  List<DailyPoint> _daily;
@override@JsonKey() List<DailyPoint> get daily {
  if (_daily is EqualUnmodifiableListView) return _daily;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daily);
}


/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardCopyWith<_Dashboard> get copyWith => __$DashboardCopyWithImpl<_Dashboard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Dashboard&&(identical(other.shopeeConnected, shopeeConnected) || other.shopeeConnected == shopeeConnected)&&(identical(other.commissionToday, commissionToday) || other.commissionToday == commissionToday)&&(identical(other.ordersToday, ordersToday) || other.ordersToday == ordersToday)&&(identical(other.earned30d, earned30d) || other.earned30d == earned30d)&&(identical(other.posts24h, posts24h) || other.posts24h == posts24h)&&(identical(other.whatsapp24h, whatsapp24h) || other.whatsapp24h == whatsapp24h)&&(identical(other.botsActive, botsActive) || other.botsActive == botsActive)&&(identical(other.botsTotal, botsTotal) || other.botsTotal == botsTotal)&&(identical(other.offersModuleOnline, offersModuleOnline) || other.offersModuleOnline == offersModuleOnline)&&(identical(other.offersWaiting, offersWaiting) || other.offersWaiting == offersWaiting)&&(identical(other.attention, attention) || other.attention == attention)&&(identical(other.sales30d, sales30d) || other.sales30d == sales30d)&&(identical(other.clients, clients) || other.clients == clients)&&const DeepCollectionEquality().equals(other._daily, _daily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shopeeConnected,commissionToday,ordersToday,earned30d,posts24h,whatsapp24h,botsActive,botsTotal,offersModuleOnline,offersWaiting,attention,sales30d,clients,const DeepCollectionEquality().hash(_daily));

@override
String toString() {
  return 'Dashboard(shopeeConnected: $shopeeConnected, commissionToday: $commissionToday, ordersToday: $ordersToday, earned30d: $earned30d, posts24h: $posts24h, whatsapp24h: $whatsapp24h, botsActive: $botsActive, botsTotal: $botsTotal, offersModuleOnline: $offersModuleOnline, offersWaiting: $offersWaiting, attention: $attention, sales30d: $sales30d, clients: $clients, daily: $daily)';
}


}

/// @nodoc
abstract mixin class _$DashboardCopyWith<$Res> implements $DashboardCopyWith<$Res> {
  factory _$DashboardCopyWith(_Dashboard value, $Res Function(_Dashboard) _then) = __$DashboardCopyWithImpl;
@override @useResult
$Res call({
 bool shopeeConnected,@MoneyOrNullConverter() Decimal? commissionToday, int? ordersToday,@JsonKey(name: 'earned_30d')@MoneyConverter() Decimal earned30d,@JsonKey(name: 'posts_24h') int posts24h,@JsonKey(name: 'whatsapp_24h') int whatsapp24h, int botsActive, int botsTotal, bool offersModuleOnline, int offersWaiting, int attention,@JsonKey(name: 'sales_30d')@MoneyOrNullConverter() Decimal? sales30d, int clients, List<DailyPoint> daily
});




}
/// @nodoc
class __$DashboardCopyWithImpl<$Res>
    implements _$DashboardCopyWith<$Res> {
  __$DashboardCopyWithImpl(this._self, this._then);

  final _Dashboard _self;
  final $Res Function(_Dashboard) _then;

/// Create a copy of Dashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shopeeConnected = null,Object? commissionToday = freezed,Object? ordersToday = freezed,Object? earned30d = null,Object? posts24h = null,Object? whatsapp24h = null,Object? botsActive = null,Object? botsTotal = null,Object? offersModuleOnline = null,Object? offersWaiting = null,Object? attention = null,Object? sales30d = freezed,Object? clients = null,Object? daily = null,}) {
  return _then(_Dashboard(
shopeeConnected: null == shopeeConnected ? _self.shopeeConnected : shopeeConnected // ignore: cast_nullable_to_non_nullable
as bool,commissionToday: freezed == commissionToday ? _self.commissionToday : commissionToday // ignore: cast_nullable_to_non_nullable
as Decimal?,ordersToday: freezed == ordersToday ? _self.ordersToday : ordersToday // ignore: cast_nullable_to_non_nullable
as int?,earned30d: null == earned30d ? _self.earned30d : earned30d // ignore: cast_nullable_to_non_nullable
as Decimal,posts24h: null == posts24h ? _self.posts24h : posts24h // ignore: cast_nullable_to_non_nullable
as int,whatsapp24h: null == whatsapp24h ? _self.whatsapp24h : whatsapp24h // ignore: cast_nullable_to_non_nullable
as int,botsActive: null == botsActive ? _self.botsActive : botsActive // ignore: cast_nullable_to_non_nullable
as int,botsTotal: null == botsTotal ? _self.botsTotal : botsTotal // ignore: cast_nullable_to_non_nullable
as int,offersModuleOnline: null == offersModuleOnline ? _self.offersModuleOnline : offersModuleOnline // ignore: cast_nullable_to_non_nullable
as bool,offersWaiting: null == offersWaiting ? _self.offersWaiting : offersWaiting // ignore: cast_nullable_to_non_nullable
as int,attention: null == attention ? _self.attention : attention // ignore: cast_nullable_to_non_nullable
as int,sales30d: freezed == sales30d ? _self.sales30d : sales30d // ignore: cast_nullable_to_non_nullable
as Decimal?,clients: null == clients ? _self.clients : clients // ignore: cast_nullable_to_non_nullable
as int,daily: null == daily ? _self._daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyPoint>,
  ));
}


}

// dart format on
