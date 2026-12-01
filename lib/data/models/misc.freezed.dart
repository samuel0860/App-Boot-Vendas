// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'misc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Device {

 int get id; String get device; String? get method; bool get current; DateTime? get createdAt; DateTime? get lastUsedAt;
/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceCopyWith<Device> get copyWith => _$DeviceCopyWithImpl<Device>(this as Device, _$identity);

  /// Serializes this Device to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Device&&(identical(other.id, id) || other.id == id)&&(identical(other.device, device) || other.device == device)&&(identical(other.method, method) || other.method == method)&&(identical(other.current, current) || other.current == current)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUsedAt, lastUsedAt) || other.lastUsedAt == lastUsedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,device,method,current,createdAt,lastUsedAt);

@override
String toString() {
  return 'Device(id: $id, device: $device, method: $method, current: $current, createdAt: $createdAt, lastUsedAt: $lastUsedAt)';
}


}

/// @nodoc
abstract mixin class $DeviceCopyWith<$Res>  {
  factory $DeviceCopyWith(Device value, $Res Function(Device) _then) = _$DeviceCopyWithImpl;
@useResult
$Res call({
 int id, String device, String? method, bool current, DateTime? createdAt, DateTime? lastUsedAt
});




}
/// @nodoc
class _$DeviceCopyWithImpl<$Res>
    implements $DeviceCopyWith<$Res> {
  _$DeviceCopyWithImpl(this._self, this._then);

  final Device _self;
  final $Res Function(Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? device = null,Object? method = freezed,Object? current = null,Object? createdAt = freezed,Object? lastUsedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Device].
extension DevicePatterns on Device {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Device value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Device() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Device value)  $default,){
final _that = this;
switch (_that) {
case _Device():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Device value)?  $default,){
final _that = this;
switch (_that) {
case _Device() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String device,  String? method,  bool current,  DateTime? createdAt,  DateTime? lastUsedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Device() when $default != null:
return $default(_that.id,_that.device,_that.method,_that.current,_that.createdAt,_that.lastUsedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String device,  String? method,  bool current,  DateTime? createdAt,  DateTime? lastUsedAt)  $default,) {final _that = this;
switch (_that) {
case _Device():
return $default(_that.id,_that.device,_that.method,_that.current,_that.createdAt,_that.lastUsedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String device,  String? method,  bool current,  DateTime? createdAt,  DateTime? lastUsedAt)?  $default,) {final _that = this;
switch (_that) {
case _Device() when $default != null:
return $default(_that.id,_that.device,_that.method,_that.current,_that.createdAt,_that.lastUsedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Device implements Device {
  const _Device({required this.id, this.device = 'Aplicativo', this.method, this.current = false, this.createdAt, this.lastUsedAt});
  factory _Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);

@override final  int id;
@override@JsonKey() final  String device;
@override final  String? method;
@override@JsonKey() final  bool current;
@override final  DateTime? createdAt;
@override final  DateTime? lastUsedAt;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceCopyWith<_Device> get copyWith => __$DeviceCopyWithImpl<_Device>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Device&&(identical(other.id, id) || other.id == id)&&(identical(other.device, device) || other.device == device)&&(identical(other.method, method) || other.method == method)&&(identical(other.current, current) || other.current == current)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastUsedAt, lastUsedAt) || other.lastUsedAt == lastUsedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,device,method,current,createdAt,lastUsedAt);

@override
String toString() {
  return 'Device(id: $id, device: $device, method: $method, current: $current, createdAt: $createdAt, lastUsedAt: $lastUsedAt)';
}


}

/// @nodoc
abstract mixin class _$DeviceCopyWith<$Res> implements $DeviceCopyWith<$Res> {
  factory _$DeviceCopyWith(_Device value, $Res Function(_Device) _then) = __$DeviceCopyWithImpl;
@override @useResult
$Res call({
 int id, String device, String? method, bool current, DateTime? createdAt, DateTime? lastUsedAt
});




}
/// @nodoc
class __$DeviceCopyWithImpl<$Res>
    implements _$DeviceCopyWith<$Res> {
  __$DeviceCopyWithImpl(this._self, this._then);

  final _Device _self;
  final $Res Function(_Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? device = null,Object? method = freezed,Object? current = null,Object? createdAt = freezed,Object? lastUsedAt = freezed,}) {
  return _then(_Device(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastUsedAt: freezed == lastUsedAt ? _self.lastUsedAt : lastUsedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WebMenuItem {

 String get title; String get icon; String get path;
/// Create a copy of WebMenuItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebMenuItemCopyWith<WebMenuItem> get copyWith => _$WebMenuItemCopyWithImpl<WebMenuItem>(this as WebMenuItem, _$identity);

  /// Serializes this WebMenuItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebMenuItem&&(identical(other.title, title) || other.title == title)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,icon,path);

@override
String toString() {
  return 'WebMenuItem(title: $title, icon: $icon, path: $path)';
}


}

/// @nodoc
abstract mixin class $WebMenuItemCopyWith<$Res>  {
  factory $WebMenuItemCopyWith(WebMenuItem value, $Res Function(WebMenuItem) _then) = _$WebMenuItemCopyWithImpl;
@useResult
$Res call({
 String title, String icon, String path
});




}
/// @nodoc
class _$WebMenuItemCopyWithImpl<$Res>
    implements $WebMenuItemCopyWith<$Res> {
  _$WebMenuItemCopyWithImpl(this._self, this._then);

  final WebMenuItem _self;
  final $Res Function(WebMenuItem) _then;

/// Create a copy of WebMenuItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? icon = null,Object? path = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WebMenuItem].
extension WebMenuItemPatterns on WebMenuItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WebMenuItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WebMenuItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WebMenuItem value)  $default,){
final _that = this;
switch (_that) {
case _WebMenuItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WebMenuItem value)?  $default,){
final _that = this;
switch (_that) {
case _WebMenuItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String icon,  String path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WebMenuItem() when $default != null:
return $default(_that.title,_that.icon,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String icon,  String path)  $default,) {final _that = this;
switch (_that) {
case _WebMenuItem():
return $default(_that.title,_that.icon,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String icon,  String path)?  $default,) {final _that = this;
switch (_that) {
case _WebMenuItem() when $default != null:
return $default(_that.title,_that.icon,_that.path);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WebMenuItem implements WebMenuItem {
  const _WebMenuItem({required this.title, this.icon = 'link', required this.path});
  factory _WebMenuItem.fromJson(Map<String, dynamic> json) => _$WebMenuItemFromJson(json);

@override final  String title;
@override@JsonKey() final  String icon;
@override final  String path;

/// Create a copy of WebMenuItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebMenuItemCopyWith<_WebMenuItem> get copyWith => __$WebMenuItemCopyWithImpl<_WebMenuItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebMenuItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebMenuItem&&(identical(other.title, title) || other.title == title)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,icon,path);

@override
String toString() {
  return 'WebMenuItem(title: $title, icon: $icon, path: $path)';
}


}

/// @nodoc
abstract mixin class _$WebMenuItemCopyWith<$Res> implements $WebMenuItemCopyWith<$Res> {
  factory _$WebMenuItemCopyWith(_WebMenuItem value, $Res Function(_WebMenuItem) _then) = __$WebMenuItemCopyWithImpl;
@override @useResult
$Res call({
 String title, String icon, String path
});




}
/// @nodoc
class __$WebMenuItemCopyWithImpl<$Res>
    implements _$WebMenuItemCopyWith<$Res> {
  __$WebMenuItemCopyWithImpl(this._self, this._then);

  final _WebMenuItem _self;
  final $Res Function(_WebMenuItem) _then;

/// Create a copy of WebMenuItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? icon = null,Object? path = null,}) {
  return _then(_WebMenuItem(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AppConfig {

 String get minVersion; String get latestVersion; Map<String, String?> get storeUrls; String? get maintenanceMessage; Map<String, bool> get features; List<WebMenuItem> get webMenu; String? get webBaseUrl; String? get termsUrl; String? get privacyUrl;
/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppConfigCopyWith<AppConfig> get copyWith => _$AppConfigCopyWithImpl<AppConfig>(this as AppConfig, _$identity);

  /// Serializes this AppConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfig&&(identical(other.minVersion, minVersion) || other.minVersion == minVersion)&&(identical(other.latestVersion, latestVersion) || other.latestVersion == latestVersion)&&const DeepCollectionEquality().equals(other.storeUrls, storeUrls)&&(identical(other.maintenanceMessage, maintenanceMessage) || other.maintenanceMessage == maintenanceMessage)&&const DeepCollectionEquality().equals(other.features, features)&&const DeepCollectionEquality().equals(other.webMenu, webMenu)&&(identical(other.webBaseUrl, webBaseUrl) || other.webBaseUrl == webBaseUrl)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minVersion,latestVersion,const DeepCollectionEquality().hash(storeUrls),maintenanceMessage,const DeepCollectionEquality().hash(features),const DeepCollectionEquality().hash(webMenu),webBaseUrl,termsUrl,privacyUrl);

@override
String toString() {
  return 'AppConfig(minVersion: $minVersion, latestVersion: $latestVersion, storeUrls: $storeUrls, maintenanceMessage: $maintenanceMessage, features: $features, webMenu: $webMenu, webBaseUrl: $webBaseUrl, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class $AppConfigCopyWith<$Res>  {
  factory $AppConfigCopyWith(AppConfig value, $Res Function(AppConfig) _then) = _$AppConfigCopyWithImpl;
@useResult
$Res call({
 String minVersion, String latestVersion, Map<String, String?> storeUrls, String? maintenanceMessage, Map<String, bool> features, List<WebMenuItem> webMenu, String? webBaseUrl, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class _$AppConfigCopyWithImpl<$Res>
    implements $AppConfigCopyWith<$Res> {
  _$AppConfigCopyWithImpl(this._self, this._then);

  final AppConfig _self;
  final $Res Function(AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minVersion = null,Object? latestVersion = null,Object? storeUrls = null,Object? maintenanceMessage = freezed,Object? features = null,Object? webMenu = null,Object? webBaseUrl = freezed,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_self.copyWith(
minVersion: null == minVersion ? _self.minVersion : minVersion // ignore: cast_nullable_to_non_nullable
as String,latestVersion: null == latestVersion ? _self.latestVersion : latestVersion // ignore: cast_nullable_to_non_nullable
as String,storeUrls: null == storeUrls ? _self.storeUrls : storeUrls // ignore: cast_nullable_to_non_nullable
as Map<String, String?>,maintenanceMessage: freezed == maintenanceMessage ? _self.maintenanceMessage : maintenanceMessage // ignore: cast_nullable_to_non_nullable
as String?,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,webMenu: null == webMenu ? _self.webMenu : webMenu // ignore: cast_nullable_to_non_nullable
as List<WebMenuItem>,webBaseUrl: freezed == webBaseUrl ? _self.webBaseUrl : webBaseUrl // ignore: cast_nullable_to_non_nullable
as String?,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppConfig].
extension AppConfigPatterns on AppConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppConfig value)  $default,){
final _that = this;
switch (_that) {
case _AppConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String minVersion,  String latestVersion,  Map<String, String?> storeUrls,  String? maintenanceMessage,  Map<String, bool> features,  List<WebMenuItem> webMenu,  String? webBaseUrl,  String? termsUrl,  String? privacyUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.minVersion,_that.latestVersion,_that.storeUrls,_that.maintenanceMessage,_that.features,_that.webMenu,_that.webBaseUrl,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String minVersion,  String latestVersion,  Map<String, String?> storeUrls,  String? maintenanceMessage,  Map<String, bool> features,  List<WebMenuItem> webMenu,  String? webBaseUrl,  String? termsUrl,  String? privacyUrl)  $default,) {final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that.minVersion,_that.latestVersion,_that.storeUrls,_that.maintenanceMessage,_that.features,_that.webMenu,_that.webBaseUrl,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String minVersion,  String latestVersion,  Map<String, String?> storeUrls,  String? maintenanceMessage,  Map<String, bool> features,  List<WebMenuItem> webMenu,  String? webBaseUrl,  String? termsUrl,  String? privacyUrl)?  $default,) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.minVersion,_that.latestVersion,_that.storeUrls,_that.maintenanceMessage,_that.features,_that.webMenu,_that.webBaseUrl,_that.termsUrl,_that.privacyUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppConfig extends AppConfig {
  const _AppConfig({this.minVersion = '0.0.0', this.latestVersion = '0.0.0', final  Map<String, String?> storeUrls = const <String, String?>{}, this.maintenanceMessage, final  Map<String, bool> features = const <String, bool>{}, final  List<WebMenuItem> webMenu = const <WebMenuItem>[], this.webBaseUrl, this.termsUrl, this.privacyUrl}): _storeUrls = storeUrls,_features = features,_webMenu = webMenu,super._();
  factory _AppConfig.fromJson(Map<String, dynamic> json) => _$AppConfigFromJson(json);

@override@JsonKey() final  String minVersion;
@override@JsonKey() final  String latestVersion;
 final  Map<String, String?> _storeUrls;
@override@JsonKey() Map<String, String?> get storeUrls {
  if (_storeUrls is EqualUnmodifiableMapView) return _storeUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_storeUrls);
}

@override final  String? maintenanceMessage;
 final  Map<String, bool> _features;
@override@JsonKey() Map<String, bool> get features {
  if (_features is EqualUnmodifiableMapView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_features);
}

 final  List<WebMenuItem> _webMenu;
@override@JsonKey() List<WebMenuItem> get webMenu {
  if (_webMenu is EqualUnmodifiableListView) return _webMenu;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_webMenu);
}

@override final  String? webBaseUrl;
@override final  String? termsUrl;
@override final  String? privacyUrl;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppConfigCopyWith<_AppConfig> get copyWith => __$AppConfigCopyWithImpl<_AppConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfig&&(identical(other.minVersion, minVersion) || other.minVersion == minVersion)&&(identical(other.latestVersion, latestVersion) || other.latestVersion == latestVersion)&&const DeepCollectionEquality().equals(other._storeUrls, _storeUrls)&&(identical(other.maintenanceMessage, maintenanceMessage) || other.maintenanceMessage == maintenanceMessage)&&const DeepCollectionEquality().equals(other._features, _features)&&const DeepCollectionEquality().equals(other._webMenu, _webMenu)&&(identical(other.webBaseUrl, webBaseUrl) || other.webBaseUrl == webBaseUrl)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minVersion,latestVersion,const DeepCollectionEquality().hash(_storeUrls),maintenanceMessage,const DeepCollectionEquality().hash(_features),const DeepCollectionEquality().hash(_webMenu),webBaseUrl,termsUrl,privacyUrl);

@override
String toString() {
  return 'AppConfig(minVersion: $minVersion, latestVersion: $latestVersion, storeUrls: $storeUrls, maintenanceMessage: $maintenanceMessage, features: $features, webMenu: $webMenu, webBaseUrl: $webBaseUrl, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class _$AppConfigCopyWith<$Res> implements $AppConfigCopyWith<$Res> {
  factory _$AppConfigCopyWith(_AppConfig value, $Res Function(_AppConfig) _then) = __$AppConfigCopyWithImpl;
@override @useResult
$Res call({
 String minVersion, String latestVersion, Map<String, String?> storeUrls, String? maintenanceMessage, Map<String, bool> features, List<WebMenuItem> webMenu, String? webBaseUrl, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class __$AppConfigCopyWithImpl<$Res>
    implements _$AppConfigCopyWith<$Res> {
  __$AppConfigCopyWithImpl(this._self, this._then);

  final _AppConfig _self;
  final $Res Function(_AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minVersion = null,Object? latestVersion = null,Object? storeUrls = null,Object? maintenanceMessage = freezed,Object? features = null,Object? webMenu = null,Object? webBaseUrl = freezed,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_AppConfig(
minVersion: null == minVersion ? _self.minVersion : minVersion // ignore: cast_nullable_to_non_nullable
as String,latestVersion: null == latestVersion ? _self.latestVersion : latestVersion // ignore: cast_nullable_to_non_nullable
as String,storeUrls: null == storeUrls ? _self._storeUrls : storeUrls // ignore: cast_nullable_to_non_nullable
as Map<String, String?>,maintenanceMessage: freezed == maintenanceMessage ? _self.maintenanceMessage : maintenanceMessage // ignore: cast_nullable_to_non_nullable
as String?,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as Map<String, bool>,webMenu: null == webMenu ? _self._webMenu : webMenu // ignore: cast_nullable_to_non_nullable
as List<WebMenuItem>,webBaseUrl: freezed == webBaseUrl ? _self.webBaseUrl : webBaseUrl // ignore: cast_nullable_to_non_nullable
as String?,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WebSession {

 String get url; DateTime? get expiresAt;
/// Create a copy of WebSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebSessionCopyWith<WebSession> get copyWith => _$WebSessionCopyWithImpl<WebSession>(this as WebSession, _$identity);

  /// Serializes this WebSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebSession&&(identical(other.url, url) || other.url == url)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,expiresAt);

@override
String toString() {
  return 'WebSession(url: $url, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $WebSessionCopyWith<$Res>  {
  factory $WebSessionCopyWith(WebSession value, $Res Function(WebSession) _then) = _$WebSessionCopyWithImpl;
@useResult
$Res call({
 String url, DateTime? expiresAt
});




}
/// @nodoc
class _$WebSessionCopyWithImpl<$Res>
    implements $WebSessionCopyWith<$Res> {
  _$WebSessionCopyWithImpl(this._self, this._then);

  final WebSession _self;
  final $Res Function(WebSession) _then;

/// Create a copy of WebSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? expiresAt = freezed,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WebSession].
extension WebSessionPatterns on WebSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WebSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WebSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WebSession value)  $default,){
final _that = this;
switch (_that) {
case _WebSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WebSession value)?  $default,){
final _that = this;
switch (_that) {
case _WebSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  DateTime? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WebSession() when $default != null:
return $default(_that.url,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  DateTime? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _WebSession():
return $default(_that.url,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  DateTime? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _WebSession() when $default != null:
return $default(_that.url,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WebSession implements WebSession {
  const _WebSession({required this.url, this.expiresAt});
  factory _WebSession.fromJson(Map<String, dynamic> json) => _$WebSessionFromJson(json);

@override final  String url;
@override final  DateTime? expiresAt;

/// Create a copy of WebSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebSessionCopyWith<_WebSession> get copyWith => __$WebSessionCopyWithImpl<_WebSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WebSessionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebSession&&(identical(other.url, url) || other.url == url)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,expiresAt);

@override
String toString() {
  return 'WebSession(url: $url, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$WebSessionCopyWith<$Res> implements $WebSessionCopyWith<$Res> {
  factory _$WebSessionCopyWith(_WebSession value, $Res Function(_WebSession) _then) = __$WebSessionCopyWithImpl;
@override @useResult
$Res call({
 String url, DateTime? expiresAt
});




}
/// @nodoc
class __$WebSessionCopyWithImpl<$Res>
    implements _$WebSessionCopyWith<$Res> {
  __$WebSessionCopyWithImpl(this._self, this._then);

  final _WebSession _self;
  final $Res Function(_WebSession) _then;

/// Create a copy of WebSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? expiresAt = freezed,}) {
  return _then(_WebSession(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
