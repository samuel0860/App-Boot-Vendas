// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stores.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoreActions {

 bool get save; bool get test; bool get connect; bool get disconnect;
/// Create a copy of StoreActions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreActionsCopyWith<StoreActions> get copyWith => _$StoreActionsCopyWithImpl<StoreActions>(this as StoreActions, _$identity);

  /// Serializes this StoreActions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreActions&&(identical(other.save, save) || other.save == save)&&(identical(other.test, test) || other.test == test)&&(identical(other.connect, connect) || other.connect == connect)&&(identical(other.disconnect, disconnect) || other.disconnect == disconnect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,save,test,connect,disconnect);

@override
String toString() {
  return 'StoreActions(save: $save, test: $test, connect: $connect, disconnect: $disconnect)';
}


}

/// @nodoc
abstract mixin class $StoreActionsCopyWith<$Res>  {
  factory $StoreActionsCopyWith(StoreActions value, $Res Function(StoreActions) _then) = _$StoreActionsCopyWithImpl;
@useResult
$Res call({
 bool save, bool test, bool connect, bool disconnect
});




}
/// @nodoc
class _$StoreActionsCopyWithImpl<$Res>
    implements $StoreActionsCopyWith<$Res> {
  _$StoreActionsCopyWithImpl(this._self, this._then);

  final StoreActions _self;
  final $Res Function(StoreActions) _then;

/// Create a copy of StoreActions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? save = null,Object? test = null,Object? connect = null,Object? disconnect = null,}) {
  return _then(_self.copyWith(
save: null == save ? _self.save : save // ignore: cast_nullable_to_non_nullable
as bool,test: null == test ? _self.test : test // ignore: cast_nullable_to_non_nullable
as bool,connect: null == connect ? _self.connect : connect // ignore: cast_nullable_to_non_nullable
as bool,disconnect: null == disconnect ? _self.disconnect : disconnect // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreActions].
extension StoreActionsPatterns on StoreActions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreActions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreActions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreActions value)  $default,){
final _that = this;
switch (_that) {
case _StoreActions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreActions value)?  $default,){
final _that = this;
switch (_that) {
case _StoreActions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool save,  bool test,  bool connect,  bool disconnect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreActions() when $default != null:
return $default(_that.save,_that.test,_that.connect,_that.disconnect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool save,  bool test,  bool connect,  bool disconnect)  $default,) {final _that = this;
switch (_that) {
case _StoreActions():
return $default(_that.save,_that.test,_that.connect,_that.disconnect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool save,  bool test,  bool connect,  bool disconnect)?  $default,) {final _that = this;
switch (_that) {
case _StoreActions() when $default != null:
return $default(_that.save,_that.test,_that.connect,_that.disconnect);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreActions implements StoreActions {
  const _StoreActions({this.save = false, this.test = false, this.connect = false, this.disconnect = false});
  factory _StoreActions.fromJson(Map<String, dynamic> json) => _$StoreActionsFromJson(json);

@override@JsonKey() final  bool save;
@override@JsonKey() final  bool test;
@override@JsonKey() final  bool connect;
@override@JsonKey() final  bool disconnect;

/// Create a copy of StoreActions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreActionsCopyWith<_StoreActions> get copyWith => __$StoreActionsCopyWithImpl<_StoreActions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreActionsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreActions&&(identical(other.save, save) || other.save == save)&&(identical(other.test, test) || other.test == test)&&(identical(other.connect, connect) || other.connect == connect)&&(identical(other.disconnect, disconnect) || other.disconnect == disconnect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,save,test,connect,disconnect);

@override
String toString() {
  return 'StoreActions(save: $save, test: $test, connect: $connect, disconnect: $disconnect)';
}


}

/// @nodoc
abstract mixin class _$StoreActionsCopyWith<$Res> implements $StoreActionsCopyWith<$Res> {
  factory _$StoreActionsCopyWith(_StoreActions value, $Res Function(_StoreActions) _then) = __$StoreActionsCopyWithImpl;
@override @useResult
$Res call({
 bool save, bool test, bool connect, bool disconnect
});




}
/// @nodoc
class __$StoreActionsCopyWithImpl<$Res>
    implements _$StoreActionsCopyWith<$Res> {
  __$StoreActionsCopyWithImpl(this._self, this._then);

  final _StoreActions _self;
  final $Res Function(_StoreActions) _then;

/// Create a copy of StoreActions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? save = null,Object? test = null,Object? connect = null,Object? disconnect = null,}) {
  return _then(_StoreActions(
save: null == save ? _self.save : save // ignore: cast_nullable_to_non_nullable
as bool,test: null == test ? _self.test : test // ignore: cast_nullable_to_non_nullable
as bool,connect: null == connect ? _self.connect : connect // ignore: cast_nullable_to_non_nullable
as bool,disconnect: null == disconnect ? _self.disconnect : disconnect // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$StoreOAuth {

 bool get connected; String? get accountName; bool get ready; String? get redirectUri; List<String> get steps;
/// Create a copy of StoreOAuth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreOAuthCopyWith<StoreOAuth> get copyWith => _$StoreOAuthCopyWithImpl<StoreOAuth>(this as StoreOAuth, _$identity);

  /// Serializes this StoreOAuth to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreOAuth&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.ready, ready) || other.ready == ready)&&(identical(other.redirectUri, redirectUri) || other.redirectUri == redirectUri)&&const DeepCollectionEquality().equals(other.steps, steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,connected,accountName,ready,redirectUri,const DeepCollectionEquality().hash(steps));

@override
String toString() {
  return 'StoreOAuth(connected: $connected, accountName: $accountName, ready: $ready, redirectUri: $redirectUri, steps: $steps)';
}


}

/// @nodoc
abstract mixin class $StoreOAuthCopyWith<$Res>  {
  factory $StoreOAuthCopyWith(StoreOAuth value, $Res Function(StoreOAuth) _then) = _$StoreOAuthCopyWithImpl;
@useResult
$Res call({
 bool connected, String? accountName, bool ready, String? redirectUri, List<String> steps
});




}
/// @nodoc
class _$StoreOAuthCopyWithImpl<$Res>
    implements $StoreOAuthCopyWith<$Res> {
  _$StoreOAuthCopyWithImpl(this._self, this._then);

  final StoreOAuth _self;
  final $Res Function(StoreOAuth) _then;

/// Create a copy of StoreOAuth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? connected = null,Object? accountName = freezed,Object? ready = null,Object? redirectUri = freezed,Object? steps = null,}) {
  return _then(_self.copyWith(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,accountName: freezed == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String?,ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,redirectUri: freezed == redirectUri ? _self.redirectUri : redirectUri // ignore: cast_nullable_to_non_nullable
as String?,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreOAuth].
extension StoreOAuthPatterns on StoreOAuth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreOAuth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreOAuth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreOAuth value)  $default,){
final _that = this;
switch (_that) {
case _StoreOAuth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreOAuth value)?  $default,){
final _that = this;
switch (_that) {
case _StoreOAuth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool connected,  String? accountName,  bool ready,  String? redirectUri,  List<String> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreOAuth() when $default != null:
return $default(_that.connected,_that.accountName,_that.ready,_that.redirectUri,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool connected,  String? accountName,  bool ready,  String? redirectUri,  List<String> steps)  $default,) {final _that = this;
switch (_that) {
case _StoreOAuth():
return $default(_that.connected,_that.accountName,_that.ready,_that.redirectUri,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool connected,  String? accountName,  bool ready,  String? redirectUri,  List<String> steps)?  $default,) {final _that = this;
switch (_that) {
case _StoreOAuth() when $default != null:
return $default(_that.connected,_that.accountName,_that.ready,_that.redirectUri,_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreOAuth implements StoreOAuth {
  const _StoreOAuth({this.connected = false, this.accountName, this.ready = false, this.redirectUri, final  List<String> steps = const <String>[]}): _steps = steps;
  factory _StoreOAuth.fromJson(Map<String, dynamic> json) => _$StoreOAuthFromJson(json);

@override@JsonKey() final  bool connected;
@override final  String? accountName;
@override@JsonKey() final  bool ready;
@override final  String? redirectUri;
 final  List<String> _steps;
@override@JsonKey() List<String> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of StoreOAuth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreOAuthCopyWith<_StoreOAuth> get copyWith => __$StoreOAuthCopyWithImpl<_StoreOAuth>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreOAuthToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreOAuth&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.ready, ready) || other.ready == ready)&&(identical(other.redirectUri, redirectUri) || other.redirectUri == redirectUri)&&const DeepCollectionEquality().equals(other._steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,connected,accountName,ready,redirectUri,const DeepCollectionEquality().hash(_steps));

@override
String toString() {
  return 'StoreOAuth(connected: $connected, accountName: $accountName, ready: $ready, redirectUri: $redirectUri, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$StoreOAuthCopyWith<$Res> implements $StoreOAuthCopyWith<$Res> {
  factory _$StoreOAuthCopyWith(_StoreOAuth value, $Res Function(_StoreOAuth) _then) = __$StoreOAuthCopyWithImpl;
@override @useResult
$Res call({
 bool connected, String? accountName, bool ready, String? redirectUri, List<String> steps
});




}
/// @nodoc
class __$StoreOAuthCopyWithImpl<$Res>
    implements _$StoreOAuthCopyWith<$Res> {
  __$StoreOAuthCopyWithImpl(this._self, this._then);

  final _StoreOAuth _self;
  final $Res Function(_StoreOAuth) _then;

/// Create a copy of StoreOAuth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connected = null,Object? accountName = freezed,Object? ready = null,Object? redirectUri = freezed,Object? steps = null,}) {
  return _then(_StoreOAuth(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,accountName: freezed == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String?,ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,redirectUri: freezed == redirectUri ? _self.redirectUri : redirectUri // ignore: cast_nullable_to_non_nullable
as String?,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$StoreItem {

 String get key; String get name; String get icon;/// configured, not_configured, app_saved, connected
 String get status; String get statusLabel; bool get configured; String? get description; String? get helpUrl; List<String> get notes; List<ServerField> get fields; StoreActions get actions; StoreOAuth? get oauth;
/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreItemCopyWith<StoreItem> get copyWith => _$StoreItemCopyWithImpl<StoreItem>(this as StoreItem, _$identity);

  /// Serializes this StoreItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreItem&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.description, description) || other.description == description)&&(identical(other.helpUrl, helpUrl) || other.helpUrl == helpUrl)&&const DeepCollectionEquality().equals(other.notes, notes)&&const DeepCollectionEquality().equals(other.fields, fields)&&(identical(other.actions, actions) || other.actions == actions)&&(identical(other.oauth, oauth) || other.oauth == oauth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,icon,status,statusLabel,configured,description,helpUrl,const DeepCollectionEquality().hash(notes),const DeepCollectionEquality().hash(fields),actions,oauth);

@override
String toString() {
  return 'StoreItem(key: $key, name: $name, icon: $icon, status: $status, statusLabel: $statusLabel, configured: $configured, description: $description, helpUrl: $helpUrl, notes: $notes, fields: $fields, actions: $actions, oauth: $oauth)';
}


}

/// @nodoc
abstract mixin class $StoreItemCopyWith<$Res>  {
  factory $StoreItemCopyWith(StoreItem value, $Res Function(StoreItem) _then) = _$StoreItemCopyWithImpl;
@useResult
$Res call({
 String key, String name, String icon, String status, String statusLabel, bool configured, String? description, String? helpUrl, List<String> notes, List<ServerField> fields, StoreActions actions, StoreOAuth? oauth
});


$StoreActionsCopyWith<$Res> get actions;$StoreOAuthCopyWith<$Res>? get oauth;

}
/// @nodoc
class _$StoreItemCopyWithImpl<$Res>
    implements $StoreItemCopyWith<$Res> {
  _$StoreItemCopyWithImpl(this._self, this._then);

  final StoreItem _self;
  final $Res Function(StoreItem) _then;

/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = null,Object? icon = null,Object? status = null,Object? statusLabel = null,Object? configured = null,Object? description = freezed,Object? helpUrl = freezed,Object? notes = null,Object? fields = null,Object? actions = null,Object? oauth = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,helpUrl: freezed == helpUrl ? _self.helpUrl : helpUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<ServerField>,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as StoreActions,oauth: freezed == oauth ? _self.oauth : oauth // ignore: cast_nullable_to_non_nullable
as StoreOAuth?,
  ));
}
/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreActionsCopyWith<$Res> get actions {
  
  return $StoreActionsCopyWith<$Res>(_self.actions, (value) {
    return _then(_self.copyWith(actions: value));
  });
}/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreOAuthCopyWith<$Res>? get oauth {
    if (_self.oauth == null) {
    return null;
  }

  return $StoreOAuthCopyWith<$Res>(_self.oauth!, (value) {
    return _then(_self.copyWith(oauth: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoreItem].
extension StoreItemPatterns on StoreItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreItem value)  $default,){
final _that = this;
switch (_that) {
case _StoreItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreItem value)?  $default,){
final _that = this;
switch (_that) {
case _StoreItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String name,  String icon,  String status,  String statusLabel,  bool configured,  String? description,  String? helpUrl,  List<String> notes,  List<ServerField> fields,  StoreActions actions,  StoreOAuth? oauth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreItem() when $default != null:
return $default(_that.key,_that.name,_that.icon,_that.status,_that.statusLabel,_that.configured,_that.description,_that.helpUrl,_that.notes,_that.fields,_that.actions,_that.oauth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String name,  String icon,  String status,  String statusLabel,  bool configured,  String? description,  String? helpUrl,  List<String> notes,  List<ServerField> fields,  StoreActions actions,  StoreOAuth? oauth)  $default,) {final _that = this;
switch (_that) {
case _StoreItem():
return $default(_that.key,_that.name,_that.icon,_that.status,_that.statusLabel,_that.configured,_that.description,_that.helpUrl,_that.notes,_that.fields,_that.actions,_that.oauth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String name,  String icon,  String status,  String statusLabel,  bool configured,  String? description,  String? helpUrl,  List<String> notes,  List<ServerField> fields,  StoreActions actions,  StoreOAuth? oauth)?  $default,) {final _that = this;
switch (_that) {
case _StoreItem() when $default != null:
return $default(_that.key,_that.name,_that.icon,_that.status,_that.statusLabel,_that.configured,_that.description,_that.helpUrl,_that.notes,_that.fields,_that.actions,_that.oauth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreItem implements StoreItem {
  const _StoreItem({required this.key, required this.name, this.icon = 'key', this.status = 'not_configured', this.statusLabel = '', this.configured = false, this.description, this.helpUrl, final  List<String> notes = const <String>[], final  List<ServerField> fields = const <ServerField>[], this.actions = const StoreActions(), this.oauth}): _notes = notes,_fields = fields;
  factory _StoreItem.fromJson(Map<String, dynamic> json) => _$StoreItemFromJson(json);

@override final  String key;
@override final  String name;
@override@JsonKey() final  String icon;
/// configured, not_configured, app_saved, connected
@override@JsonKey() final  String status;
@override@JsonKey() final  String statusLabel;
@override@JsonKey() final  bool configured;
@override final  String? description;
@override final  String? helpUrl;
 final  List<String> _notes;
@override@JsonKey() List<String> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

 final  List<ServerField> _fields;
@override@JsonKey() List<ServerField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

@override@JsonKey() final  StoreActions actions;
@override final  StoreOAuth? oauth;

/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreItemCopyWith<_StoreItem> get copyWith => __$StoreItemCopyWithImpl<_StoreItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreItem&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.configured, configured) || other.configured == configured)&&(identical(other.description, description) || other.description == description)&&(identical(other.helpUrl, helpUrl) || other.helpUrl == helpUrl)&&const DeepCollectionEquality().equals(other._notes, _notes)&&const DeepCollectionEquality().equals(other._fields, _fields)&&(identical(other.actions, actions) || other.actions == actions)&&(identical(other.oauth, oauth) || other.oauth == oauth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,icon,status,statusLabel,configured,description,helpUrl,const DeepCollectionEquality().hash(_notes),const DeepCollectionEquality().hash(_fields),actions,oauth);

@override
String toString() {
  return 'StoreItem(key: $key, name: $name, icon: $icon, status: $status, statusLabel: $statusLabel, configured: $configured, description: $description, helpUrl: $helpUrl, notes: $notes, fields: $fields, actions: $actions, oauth: $oauth)';
}


}

/// @nodoc
abstract mixin class _$StoreItemCopyWith<$Res> implements $StoreItemCopyWith<$Res> {
  factory _$StoreItemCopyWith(_StoreItem value, $Res Function(_StoreItem) _then) = __$StoreItemCopyWithImpl;
@override @useResult
$Res call({
 String key, String name, String icon, String status, String statusLabel, bool configured, String? description, String? helpUrl, List<String> notes, List<ServerField> fields, StoreActions actions, StoreOAuth? oauth
});


@override $StoreActionsCopyWith<$Res> get actions;@override $StoreOAuthCopyWith<$Res>? get oauth;

}
/// @nodoc
class __$StoreItemCopyWithImpl<$Res>
    implements _$StoreItemCopyWith<$Res> {
  __$StoreItemCopyWithImpl(this._self, this._then);

  final _StoreItem _self;
  final $Res Function(_StoreItem) _then;

/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = null,Object? icon = null,Object? status = null,Object? statusLabel = null,Object? configured = null,Object? description = freezed,Object? helpUrl = freezed,Object? notes = null,Object? fields = null,Object? actions = null,Object? oauth = freezed,}) {
  return _then(_StoreItem(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,helpUrl: freezed == helpUrl ? _self.helpUrl : helpUrl // ignore: cast_nullable_to_non_nullable
as String?,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<ServerField>,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as StoreActions,oauth: freezed == oauth ? _self.oauth : oauth // ignore: cast_nullable_to_non_nullable
as StoreOAuth?,
  ));
}

/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreActionsCopyWith<$Res> get actions {
  
  return $StoreActionsCopyWith<$Res>(_self.actions, (value) {
    return _then(_self.copyWith(actions: value));
  });
}/// Create a copy of StoreItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoreOAuthCopyWith<$Res>? get oauth {
    if (_self.oauth == null) {
    return null;
  }

  return $StoreOAuthCopyWith<$Res>(_self.oauth!, (value) {
    return _then(_self.copyWith(oauth: value));
  });
}
}


/// @nodoc
mixin _$StoresResponse {

 bool get canEdit; bool get offersModuleOnline; String? get secretsNote; List<StoreItem> get items;
/// Create a copy of StoresResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoresResponseCopyWith<StoresResponse> get copyWith => _$StoresResponseCopyWithImpl<StoresResponse>(this as StoresResponse, _$identity);

  /// Serializes this StoresResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoresResponse&&(identical(other.canEdit, canEdit) || other.canEdit == canEdit)&&(identical(other.offersModuleOnline, offersModuleOnline) || other.offersModuleOnline == offersModuleOnline)&&(identical(other.secretsNote, secretsNote) || other.secretsNote == secretsNote)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,canEdit,offersModuleOnline,secretsNote,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'StoresResponse(canEdit: $canEdit, offersModuleOnline: $offersModuleOnline, secretsNote: $secretsNote, items: $items)';
}


}

/// @nodoc
abstract mixin class $StoresResponseCopyWith<$Res>  {
  factory $StoresResponseCopyWith(StoresResponse value, $Res Function(StoresResponse) _then) = _$StoresResponseCopyWithImpl;
@useResult
$Res call({
 bool canEdit, bool offersModuleOnline, String? secretsNote, List<StoreItem> items
});




}
/// @nodoc
class _$StoresResponseCopyWithImpl<$Res>
    implements $StoresResponseCopyWith<$Res> {
  _$StoresResponseCopyWithImpl(this._self, this._then);

  final StoresResponse _self;
  final $Res Function(StoresResponse) _then;

/// Create a copy of StoresResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? canEdit = null,Object? offersModuleOnline = null,Object? secretsNote = freezed,Object? items = null,}) {
  return _then(_self.copyWith(
canEdit: null == canEdit ? _self.canEdit : canEdit // ignore: cast_nullable_to_non_nullable
as bool,offersModuleOnline: null == offersModuleOnline ? _self.offersModuleOnline : offersModuleOnline // ignore: cast_nullable_to_non_nullable
as bool,secretsNote: freezed == secretsNote ? _self.secretsNote : secretsNote // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StoreItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoresResponse].
extension StoresResponsePatterns on StoresResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoresResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoresResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoresResponse value)  $default,){
final _that = this;
switch (_that) {
case _StoresResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoresResponse value)?  $default,){
final _that = this;
switch (_that) {
case _StoresResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool canEdit,  bool offersModuleOnline,  String? secretsNote,  List<StoreItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoresResponse() when $default != null:
return $default(_that.canEdit,_that.offersModuleOnline,_that.secretsNote,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool canEdit,  bool offersModuleOnline,  String? secretsNote,  List<StoreItem> items)  $default,) {final _that = this;
switch (_that) {
case _StoresResponse():
return $default(_that.canEdit,_that.offersModuleOnline,_that.secretsNote,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool canEdit,  bool offersModuleOnline,  String? secretsNote,  List<StoreItem> items)?  $default,) {final _that = this;
switch (_that) {
case _StoresResponse() when $default != null:
return $default(_that.canEdit,_that.offersModuleOnline,_that.secretsNote,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoresResponse implements StoresResponse {
  const _StoresResponse({this.canEdit = false, this.offersModuleOnline = true, this.secretsNote, final  List<StoreItem> items = const <StoreItem>[]}): _items = items;
  factory _StoresResponse.fromJson(Map<String, dynamic> json) => _$StoresResponseFromJson(json);

@override@JsonKey() final  bool canEdit;
@override@JsonKey() final  bool offersModuleOnline;
@override final  String? secretsNote;
 final  List<StoreItem> _items;
@override@JsonKey() List<StoreItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of StoresResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoresResponseCopyWith<_StoresResponse> get copyWith => __$StoresResponseCopyWithImpl<_StoresResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoresResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoresResponse&&(identical(other.canEdit, canEdit) || other.canEdit == canEdit)&&(identical(other.offersModuleOnline, offersModuleOnline) || other.offersModuleOnline == offersModuleOnline)&&(identical(other.secretsNote, secretsNote) || other.secretsNote == secretsNote)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,canEdit,offersModuleOnline,secretsNote,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'StoresResponse(canEdit: $canEdit, offersModuleOnline: $offersModuleOnline, secretsNote: $secretsNote, items: $items)';
}


}

/// @nodoc
abstract mixin class _$StoresResponseCopyWith<$Res> implements $StoresResponseCopyWith<$Res> {
  factory _$StoresResponseCopyWith(_StoresResponse value, $Res Function(_StoresResponse) _then) = __$StoresResponseCopyWithImpl;
@override @useResult
$Res call({
 bool canEdit, bool offersModuleOnline, String? secretsNote, List<StoreItem> items
});




}
/// @nodoc
class __$StoresResponseCopyWithImpl<$Res>
    implements _$StoresResponseCopyWith<$Res> {
  __$StoresResponseCopyWithImpl(this._self, this._then);

  final _StoresResponse _self;
  final $Res Function(_StoresResponse) _then;

/// Create a copy of StoresResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? canEdit = null,Object? offersModuleOnline = null,Object? secretsNote = freezed,Object? items = null,}) {
  return _then(_StoresResponse(
canEdit: null == canEdit ? _self.canEdit : canEdit // ignore: cast_nullable_to_non_nullable
as bool,offersModuleOnline: null == offersModuleOnline ? _self.offersModuleOnline : offersModuleOnline // ignore: cast_nullable_to_non_nullable
as bool,secretsNote: freezed == secretsNote ? _self.secretsNote : secretsNote // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StoreItem>,
  ));
}


}


/// @nodoc
mixin _$TestStep {

 String get step; bool get ok; String? get detail;
/// Create a copy of TestStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestStepCopyWith<TestStep> get copyWith => _$TestStepCopyWithImpl<TestStep>(this as TestStep, _$identity);

  /// Serializes this TestStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestStep&&(identical(other.step, step) || other.step == step)&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,ok,detail);

@override
String toString() {
  return 'TestStep(step: $step, ok: $ok, detail: $detail)';
}


}

/// @nodoc
abstract mixin class $TestStepCopyWith<$Res>  {
  factory $TestStepCopyWith(TestStep value, $Res Function(TestStep) _then) = _$TestStepCopyWithImpl;
@useResult
$Res call({
 String step, bool ok, String? detail
});




}
/// @nodoc
class _$TestStepCopyWithImpl<$Res>
    implements $TestStepCopyWith<$Res> {
  _$TestStepCopyWithImpl(this._self, this._then);

  final TestStep _self;
  final $Res Function(TestStep) _then;

/// Create a copy of TestStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? ok = null,Object? detail = freezed,}) {
  return _then(_self.copyWith(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as String,ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TestStep].
extension TestStepPatterns on TestStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestStep value)  $default,){
final _that = this;
switch (_that) {
case _TestStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestStep value)?  $default,){
final _that = this;
switch (_that) {
case _TestStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String step,  bool ok,  String? detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestStep() when $default != null:
return $default(_that.step,_that.ok,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String step,  bool ok,  String? detail)  $default,) {final _that = this;
switch (_that) {
case _TestStep():
return $default(_that.step,_that.ok,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String step,  bool ok,  String? detail)?  $default,) {final _that = this;
switch (_that) {
case _TestStep() when $default != null:
return $default(_that.step,_that.ok,_that.detail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestStep implements TestStep {
  const _TestStep({this.step = '', this.ok = false, this.detail});
  factory _TestStep.fromJson(Map<String, dynamic> json) => _$TestStepFromJson(json);

@override@JsonKey() final  String step;
@override@JsonKey() final  bool ok;
@override final  String? detail;

/// Create a copy of TestStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestStepCopyWith<_TestStep> get copyWith => __$TestStepCopyWithImpl<_TestStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestStep&&(identical(other.step, step) || other.step == step)&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.detail, detail) || other.detail == detail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,ok,detail);

@override
String toString() {
  return 'TestStep(step: $step, ok: $ok, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$TestStepCopyWith<$Res> implements $TestStepCopyWith<$Res> {
  factory _$TestStepCopyWith(_TestStep value, $Res Function(_TestStep) _then) = __$TestStepCopyWithImpl;
@override @useResult
$Res call({
 String step, bool ok, String? detail
});




}
/// @nodoc
class __$TestStepCopyWithImpl<$Res>
    implements _$TestStepCopyWith<$Res> {
  __$TestStepCopyWithImpl(this._self, this._then);

  final _TestStep _self;
  final $Res Function(_TestStep) _then;

/// Create a copy of TestStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? ok = null,Object? detail = freezed,}) {
  return _then(_TestStep(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as String,ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StoreTestResult {

 bool get ok; List<TestStep> get results;
/// Create a copy of StoreTestResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreTestResultCopyWith<StoreTestResult> get copyWith => _$StoreTestResultCopyWithImpl<StoreTestResult>(this as StoreTestResult, _$identity);

  /// Serializes this StoreTestResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreTestResult&&(identical(other.ok, ok) || other.ok == ok)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ok,const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'StoreTestResult(ok: $ok, results: $results)';
}


}

/// @nodoc
abstract mixin class $StoreTestResultCopyWith<$Res>  {
  factory $StoreTestResultCopyWith(StoreTestResult value, $Res Function(StoreTestResult) _then) = _$StoreTestResultCopyWithImpl;
@useResult
$Res call({
 bool ok, List<TestStep> results
});




}
/// @nodoc
class _$StoreTestResultCopyWithImpl<$Res>
    implements $StoreTestResultCopyWith<$Res> {
  _$StoreTestResultCopyWithImpl(this._self, this._then);

  final StoreTestResult _self;
  final $Res Function(StoreTestResult) _then;

/// Create a copy of StoreTestResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ok = null,Object? results = null,}) {
  return _then(_self.copyWith(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<TestStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreTestResult].
extension StoreTestResultPatterns on StoreTestResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreTestResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreTestResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreTestResult value)  $default,){
final _that = this;
switch (_that) {
case _StoreTestResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreTestResult value)?  $default,){
final _that = this;
switch (_that) {
case _StoreTestResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ok,  List<TestStep> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreTestResult() when $default != null:
return $default(_that.ok,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ok,  List<TestStep> results)  $default,) {final _that = this;
switch (_that) {
case _StoreTestResult():
return $default(_that.ok,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ok,  List<TestStep> results)?  $default,) {final _that = this;
switch (_that) {
case _StoreTestResult() when $default != null:
return $default(_that.ok,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreTestResult implements StoreTestResult {
  const _StoreTestResult({this.ok = false, final  List<TestStep> results = const <TestStep>[]}): _results = results;
  factory _StoreTestResult.fromJson(Map<String, dynamic> json) => _$StoreTestResultFromJson(json);

@override@JsonKey() final  bool ok;
 final  List<TestStep> _results;
@override@JsonKey() List<TestStep> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of StoreTestResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreTestResultCopyWith<_StoreTestResult> get copyWith => __$StoreTestResultCopyWithImpl<_StoreTestResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreTestResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreTestResult&&(identical(other.ok, ok) || other.ok == ok)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ok,const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'StoreTestResult(ok: $ok, results: $results)';
}


}

/// @nodoc
abstract mixin class _$StoreTestResultCopyWith<$Res> implements $StoreTestResultCopyWith<$Res> {
  factory _$StoreTestResultCopyWith(_StoreTestResult value, $Res Function(_StoreTestResult) _then) = __$StoreTestResultCopyWithImpl;
@override @useResult
$Res call({
 bool ok, List<TestStep> results
});




}
/// @nodoc
class __$StoreTestResultCopyWithImpl<$Res>
    implements _$StoreTestResultCopyWith<$Res> {
  __$StoreTestResultCopyWithImpl(this._self, this._then);

  final _StoreTestResult _self;
  final $Res Function(_StoreTestResult) _then;

/// Create a copy of StoreTestResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ok = null,Object? results = null,}) {
  return _then(_StoreTestResult(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<TestStep>,
  ));
}


}

// dart format on
