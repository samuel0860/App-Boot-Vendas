// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'me.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppUser {

 int get id; String get username; String? get email; bool get isSuperuser; bool get totpEnabled; String? get googleEmail;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);

  /// Serializes this AppUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.totpEnabled, totpEnabled) || other.totpEnabled == totpEnabled)&&(identical(other.googleEmail, googleEmail) || other.googleEmail == googleEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,isSuperuser,totpEnabled,googleEmail);

@override
String toString() {
  return 'AppUser(id: $id, username: $username, email: $email, isSuperuser: $isSuperuser, totpEnabled: $totpEnabled, googleEmail: $googleEmail)';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
 int id, String username, String? email, bool isSuperuser, bool totpEnabled, String? googleEmail
});




}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? isSuperuser = null,Object? totpEnabled = null,Object? googleEmail = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,totpEnabled: null == totpEnabled ? _self.totpEnabled : totpEnabled // ignore: cast_nullable_to_non_nullable
as bool,googleEmail: freezed == googleEmail ? _self.googleEmail : googleEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  bool isSuperuser,  bool totpEnabled,  String? googleEmail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.totpEnabled,_that.googleEmail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  bool isSuperuser,  bool totpEnabled,  String? googleEmail)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.totpEnabled,_that.googleEmail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String? email,  bool isSuperuser,  bool totpEnabled,  String? googleEmail)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.totpEnabled,_that.googleEmail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppUser implements AppUser {
  const _AppUser({required this.id, required this.username, this.email, this.isSuperuser = false, this.totpEnabled = false, this.googleEmail});
  factory _AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);

@override final  int id;
@override final  String username;
@override final  String? email;
@override@JsonKey() final  bool isSuperuser;
@override@JsonKey() final  bool totpEnabled;
@override final  String? googleEmail;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.totpEnabled, totpEnabled) || other.totpEnabled == totpEnabled)&&(identical(other.googleEmail, googleEmail) || other.googleEmail == googleEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,isSuperuser,totpEnabled,googleEmail);

@override
String toString() {
  return 'AppUser(id: $id, username: $username, email: $email, isSuperuser: $isSuperuser, totpEnabled: $totpEnabled, googleEmail: $googleEmail)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String? email, bool isSuperuser, bool totpEnabled, String? googleEmail
});




}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? isSuperuser = null,Object? totpEnabled = null,Object? googleEmail = freezed,}) {
  return _then(_AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,totpEnabled: null == totpEnabled ? _self.totpEnabled : totpEnabled // ignore: cast_nullable_to_non_nullable
as bool,googleEmail: freezed == googleEmail ? _self.googleEmail : googleEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Account {

 int get id; String get name; String get plan; String? get phone; String? get document; DateTime? get deletionRequestedAt;
/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountCopyWith<Account> get copyWith => _$AccountCopyWithImpl<Account>(this as Account, _$identity);

  /// Serializes this Account to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Account&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.document, document) || other.document == document)&&(identical(other.deletionRequestedAt, deletionRequestedAt) || other.deletionRequestedAt == deletionRequestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,plan,phone,document,deletionRequestedAt);

@override
String toString() {
  return 'Account(id: $id, name: $name, plan: $plan, phone: $phone, document: $document, deletionRequestedAt: $deletionRequestedAt)';
}


}

/// @nodoc
abstract mixin class $AccountCopyWith<$Res>  {
  factory $AccountCopyWith(Account value, $Res Function(Account) _then) = _$AccountCopyWithImpl;
@useResult
$Res call({
 int id, String name, String plan, String? phone, String? document, DateTime? deletionRequestedAt
});




}
/// @nodoc
class _$AccountCopyWithImpl<$Res>
    implements $AccountCopyWith<$Res> {
  _$AccountCopyWithImpl(this._self, this._then);

  final Account _self;
  final $Res Function(Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? plan = null,Object? phone = freezed,Object? document = freezed,Object? deletionRequestedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,deletionRequestedAt: freezed == deletionRequestedAt ? _self.deletionRequestedAt : deletionRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Account].
extension AccountPatterns on Account {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Account value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Account value)  $default,){
final _that = this;
switch (_that) {
case _Account():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Account value)?  $default,){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String plan,  String? phone,  String? document,  DateTime? deletionRequestedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.id,_that.name,_that.plan,_that.phone,_that.document,_that.deletionRequestedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String plan,  String? phone,  String? document,  DateTime? deletionRequestedAt)  $default,) {final _that = this;
switch (_that) {
case _Account():
return $default(_that.id,_that.name,_that.plan,_that.phone,_that.document,_that.deletionRequestedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String plan,  String? phone,  String? document,  DateTime? deletionRequestedAt)?  $default,) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.id,_that.name,_that.plan,_that.phone,_that.document,_that.deletionRequestedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Account implements Account {
  const _Account({required this.id, required this.name, required this.plan, this.phone, this.document, this.deletionRequestedAt});
  factory _Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);

@override final  int id;
@override final  String name;
@override final  String plan;
@override final  String? phone;
@override final  String? document;
@override final  DateTime? deletionRequestedAt;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountCopyWith<_Account> get copyWith => __$AccountCopyWithImpl<_Account>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Account&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.document, document) || other.document == document)&&(identical(other.deletionRequestedAt, deletionRequestedAt) || other.deletionRequestedAt == deletionRequestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,plan,phone,document,deletionRequestedAt);

@override
String toString() {
  return 'Account(id: $id, name: $name, plan: $plan, phone: $phone, document: $document, deletionRequestedAt: $deletionRequestedAt)';
}


}

/// @nodoc
abstract mixin class _$AccountCopyWith<$Res> implements $AccountCopyWith<$Res> {
  factory _$AccountCopyWith(_Account value, $Res Function(_Account) _then) = __$AccountCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String plan, String? phone, String? document, DateTime? deletionRequestedAt
});




}
/// @nodoc
class __$AccountCopyWithImpl<$Res>
    implements _$AccountCopyWith<$Res> {
  __$AccountCopyWithImpl(this._self, this._then);

  final _Account _self;
  final $Res Function(_Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? plan = null,Object? phone = freezed,Object? document = freezed,Object? deletionRequestedAt = freezed,}) {
  return _then(_Account(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,deletionRequestedAt: freezed == deletionRequestedAt ? _self.deletionRequestedAt : deletionRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SignupInfo {

 List<String> get missing; String? get termsVersion; DateTime? get termsAcceptedAt; String? get termsUrl; String? get privacyUrl;
/// Create a copy of SignupInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupInfoCopyWith<SignupInfo> get copyWith => _$SignupInfoCopyWithImpl<SignupInfo>(this as SignupInfo, _$identity);

  /// Serializes this SignupInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupInfo&&const DeepCollectionEquality().equals(other.missing, missing)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(missing),termsVersion,termsAcceptedAt,termsUrl,privacyUrl);

@override
String toString() {
  return 'SignupInfo(missing: $missing, termsVersion: $termsVersion, termsAcceptedAt: $termsAcceptedAt, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class $SignupInfoCopyWith<$Res>  {
  factory $SignupInfoCopyWith(SignupInfo value, $Res Function(SignupInfo) _then) = _$SignupInfoCopyWithImpl;
@useResult
$Res call({
 List<String> missing, String? termsVersion, DateTime? termsAcceptedAt, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class _$SignupInfoCopyWithImpl<$Res>
    implements $SignupInfoCopyWith<$Res> {
  _$SignupInfoCopyWithImpl(this._self, this._then);

  final SignupInfo _self;
  final $Res Function(SignupInfo) _then;

/// Create a copy of SignupInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? missing = null,Object? termsVersion = freezed,Object? termsAcceptedAt = freezed,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_self.copyWith(
missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,termsVersion: freezed == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as String?,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignupInfo].
extension SignupInfoPatterns on SignupInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignupInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignupInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignupInfo value)  $default,){
final _that = this;
switch (_that) {
case _SignupInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignupInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SignupInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> missing,  String? termsVersion,  DateTime? termsAcceptedAt,  String? termsUrl,  String? privacyUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignupInfo() when $default != null:
return $default(_that.missing,_that.termsVersion,_that.termsAcceptedAt,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> missing,  String? termsVersion,  DateTime? termsAcceptedAt,  String? termsUrl,  String? privacyUrl)  $default,) {final _that = this;
switch (_that) {
case _SignupInfo():
return $default(_that.missing,_that.termsVersion,_that.termsAcceptedAt,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> missing,  String? termsVersion,  DateTime? termsAcceptedAt,  String? termsUrl,  String? privacyUrl)?  $default,) {final _that = this;
switch (_that) {
case _SignupInfo() when $default != null:
return $default(_that.missing,_that.termsVersion,_that.termsAcceptedAt,_that.termsUrl,_that.privacyUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignupInfo extends SignupInfo {
  const _SignupInfo({final  List<String> missing = const <String>[], this.termsVersion, this.termsAcceptedAt, this.termsUrl, this.privacyUrl}): _missing = missing,super._();
  factory _SignupInfo.fromJson(Map<String, dynamic> json) => _$SignupInfoFromJson(json);

 final  List<String> _missing;
@override@JsonKey() List<String> get missing {
  if (_missing is EqualUnmodifiableListView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missing);
}

@override final  String? termsVersion;
@override final  DateTime? termsAcceptedAt;
@override final  String? termsUrl;
@override final  String? privacyUrl;

/// Create a copy of SignupInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupInfoCopyWith<_SignupInfo> get copyWith => __$SignupInfoCopyWithImpl<_SignupInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignupInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupInfo&&const DeepCollectionEquality().equals(other._missing, _missing)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_missing),termsVersion,termsAcceptedAt,termsUrl,privacyUrl);

@override
String toString() {
  return 'SignupInfo(missing: $missing, termsVersion: $termsVersion, termsAcceptedAt: $termsAcceptedAt, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class _$SignupInfoCopyWith<$Res> implements $SignupInfoCopyWith<$Res> {
  factory _$SignupInfoCopyWith(_SignupInfo value, $Res Function(_SignupInfo) _then) = __$SignupInfoCopyWithImpl;
@override @useResult
$Res call({
 List<String> missing, String? termsVersion, DateTime? termsAcceptedAt, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class __$SignupInfoCopyWithImpl<$Res>
    implements _$SignupInfoCopyWith<$Res> {
  __$SignupInfoCopyWithImpl(this._self, this._then);

  final _SignupInfo _self;
  final $Res Function(_SignupInfo) _then;

/// Create a copy of SignupInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? missing = null,Object? termsVersion = freezed,Object? termsAcceptedAt = freezed,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_SignupInfo(
missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,termsVersion: freezed == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as String?,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlanUsage {

 String get key; String get name;@MoneyConverter() Decimal get price; int? get maxOfferBots; bool get whatsapp; int? get dailyPosts; int get postsToday; int? get postsLeft; bool get limitReached; DateTime? get paidUntil;
/// Create a copy of PlanUsage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanUsageCopyWith<PlanUsage> get copyWith => _$PlanUsageCopyWithImpl<PlanUsage>(this as PlanUsage, _$identity);

  /// Serializes this PlanUsage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanUsage&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.maxOfferBots, maxOfferBots) || other.maxOfferBots == maxOfferBots)&&(identical(other.whatsapp, whatsapp) || other.whatsapp == whatsapp)&&(identical(other.dailyPosts, dailyPosts) || other.dailyPosts == dailyPosts)&&(identical(other.postsToday, postsToday) || other.postsToday == postsToday)&&(identical(other.postsLeft, postsLeft) || other.postsLeft == postsLeft)&&(identical(other.limitReached, limitReached) || other.limitReached == limitReached)&&(identical(other.paidUntil, paidUntil) || other.paidUntil == paidUntil));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,price,maxOfferBots,whatsapp,dailyPosts,postsToday,postsLeft,limitReached,paidUntil);

@override
String toString() {
  return 'PlanUsage(key: $key, name: $name, price: $price, maxOfferBots: $maxOfferBots, whatsapp: $whatsapp, dailyPosts: $dailyPosts, postsToday: $postsToday, postsLeft: $postsLeft, limitReached: $limitReached, paidUntil: $paidUntil)';
}


}

/// @nodoc
abstract mixin class $PlanUsageCopyWith<$Res>  {
  factory $PlanUsageCopyWith(PlanUsage value, $Res Function(PlanUsage) _then) = _$PlanUsageCopyWithImpl;
@useResult
$Res call({
 String key, String name,@MoneyConverter() Decimal price, int? maxOfferBots, bool whatsapp, int? dailyPosts, int postsToday, int? postsLeft, bool limitReached, DateTime? paidUntil
});




}
/// @nodoc
class _$PlanUsageCopyWithImpl<$Res>
    implements $PlanUsageCopyWith<$Res> {
  _$PlanUsageCopyWithImpl(this._self, this._then);

  final PlanUsage _self;
  final $Res Function(PlanUsage) _then;

/// Create a copy of PlanUsage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = null,Object? price = null,Object? maxOfferBots = freezed,Object? whatsapp = null,Object? dailyPosts = freezed,Object? postsToday = null,Object? postsLeft = freezed,Object? limitReached = null,Object? paidUntil = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,maxOfferBots: freezed == maxOfferBots ? _self.maxOfferBots : maxOfferBots // ignore: cast_nullable_to_non_nullable
as int?,whatsapp: null == whatsapp ? _self.whatsapp : whatsapp // ignore: cast_nullable_to_non_nullable
as bool,dailyPosts: freezed == dailyPosts ? _self.dailyPosts : dailyPosts // ignore: cast_nullable_to_non_nullable
as int?,postsToday: null == postsToday ? _self.postsToday : postsToday // ignore: cast_nullable_to_non_nullable
as int,postsLeft: freezed == postsLeft ? _self.postsLeft : postsLeft // ignore: cast_nullable_to_non_nullable
as int?,limitReached: null == limitReached ? _self.limitReached : limitReached // ignore: cast_nullable_to_non_nullable
as bool,paidUntil: freezed == paidUntil ? _self.paidUntil : paidUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanUsage].
extension PlanUsagePatterns on PlanUsage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanUsage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanUsage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanUsage value)  $default,){
final _that = this;
switch (_that) {
case _PlanUsage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanUsage value)?  $default,){
final _that = this;
switch (_that) {
case _PlanUsage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String name, @MoneyConverter()  Decimal price,  int? maxOfferBots,  bool whatsapp,  int? dailyPosts,  int postsToday,  int? postsLeft,  bool limitReached,  DateTime? paidUntil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanUsage() when $default != null:
return $default(_that.key,_that.name,_that.price,_that.maxOfferBots,_that.whatsapp,_that.dailyPosts,_that.postsToday,_that.postsLeft,_that.limitReached,_that.paidUntil);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String name, @MoneyConverter()  Decimal price,  int? maxOfferBots,  bool whatsapp,  int? dailyPosts,  int postsToday,  int? postsLeft,  bool limitReached,  DateTime? paidUntil)  $default,) {final _that = this;
switch (_that) {
case _PlanUsage():
return $default(_that.key,_that.name,_that.price,_that.maxOfferBots,_that.whatsapp,_that.dailyPosts,_that.postsToday,_that.postsLeft,_that.limitReached,_that.paidUntil);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String name, @MoneyConverter()  Decimal price,  int? maxOfferBots,  bool whatsapp,  int? dailyPosts,  int postsToday,  int? postsLeft,  bool limitReached,  DateTime? paidUntil)?  $default,) {final _that = this;
switch (_that) {
case _PlanUsage() when $default != null:
return $default(_that.key,_that.name,_that.price,_that.maxOfferBots,_that.whatsapp,_that.dailyPosts,_that.postsToday,_that.postsLeft,_that.limitReached,_that.paidUntil);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanUsage extends PlanUsage {
  const _PlanUsage({required this.key, required this.name, @MoneyConverter() required this.price, this.maxOfferBots, this.whatsapp = false, this.dailyPosts, this.postsToday = 0, this.postsLeft, this.limitReached = false, this.paidUntil}): super._();
  factory _PlanUsage.fromJson(Map<String, dynamic> json) => _$PlanUsageFromJson(json);

@override final  String key;
@override final  String name;
@override@MoneyConverter() final  Decimal price;
@override final  int? maxOfferBots;
@override@JsonKey() final  bool whatsapp;
@override final  int? dailyPosts;
@override@JsonKey() final  int postsToday;
@override final  int? postsLeft;
@override@JsonKey() final  bool limitReached;
@override final  DateTime? paidUntil;

/// Create a copy of PlanUsage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanUsageCopyWith<_PlanUsage> get copyWith => __$PlanUsageCopyWithImpl<_PlanUsage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanUsageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanUsage&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.maxOfferBots, maxOfferBots) || other.maxOfferBots == maxOfferBots)&&(identical(other.whatsapp, whatsapp) || other.whatsapp == whatsapp)&&(identical(other.dailyPosts, dailyPosts) || other.dailyPosts == dailyPosts)&&(identical(other.postsToday, postsToday) || other.postsToday == postsToday)&&(identical(other.postsLeft, postsLeft) || other.postsLeft == postsLeft)&&(identical(other.limitReached, limitReached) || other.limitReached == limitReached)&&(identical(other.paidUntil, paidUntil) || other.paidUntil == paidUntil));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,price,maxOfferBots,whatsapp,dailyPosts,postsToday,postsLeft,limitReached,paidUntil);

@override
String toString() {
  return 'PlanUsage(key: $key, name: $name, price: $price, maxOfferBots: $maxOfferBots, whatsapp: $whatsapp, dailyPosts: $dailyPosts, postsToday: $postsToday, postsLeft: $postsLeft, limitReached: $limitReached, paidUntil: $paidUntil)';
}


}

/// @nodoc
abstract mixin class _$PlanUsageCopyWith<$Res> implements $PlanUsageCopyWith<$Res> {
  factory _$PlanUsageCopyWith(_PlanUsage value, $Res Function(_PlanUsage) _then) = __$PlanUsageCopyWithImpl;
@override @useResult
$Res call({
 String key, String name,@MoneyConverter() Decimal price, int? maxOfferBots, bool whatsapp, int? dailyPosts, int postsToday, int? postsLeft, bool limitReached, DateTime? paidUntil
});




}
/// @nodoc
class __$PlanUsageCopyWithImpl<$Res>
    implements _$PlanUsageCopyWith<$Res> {
  __$PlanUsageCopyWithImpl(this._self, this._then);

  final _PlanUsage _self;
  final $Res Function(_PlanUsage) _then;

/// Create a copy of PlanUsage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = null,Object? price = null,Object? maxOfferBots = freezed,Object? whatsapp = null,Object? dailyPosts = freezed,Object? postsToday = null,Object? postsLeft = freezed,Object? limitReached = null,Object? paidUntil = freezed,}) {
  return _then(_PlanUsage(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,maxOfferBots: freezed == maxOfferBots ? _self.maxOfferBots : maxOfferBots // ignore: cast_nullable_to_non_nullable
as int?,whatsapp: null == whatsapp ? _self.whatsapp : whatsapp // ignore: cast_nullable_to_non_nullable
as bool,dailyPosts: freezed == dailyPosts ? _self.dailyPosts : dailyPosts // ignore: cast_nullable_to_non_nullable
as int?,postsToday: null == postsToday ? _self.postsToday : postsToday // ignore: cast_nullable_to_non_nullable
as int,postsLeft: freezed == postsLeft ? _self.postsLeft : postsLeft // ignore: cast_nullable_to_non_nullable
as int?,limitReached: null == limitReached ? _self.limitReached : limitReached // ignore: cast_nullable_to_non_nullable
as bool,paidUntil: freezed == paidUntil ? _self.paidUntil : paidUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$Me {

 AppUser get user; Account? get account; SignupInfo get signup; PlanUsage? get plan; String get appName;
/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeCopyWith<Me> get copyWith => _$MeCopyWithImpl<Me>(this as Me, _$identity);

  /// Serializes this Me to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Me&&(identical(other.user, user) || other.user == user)&&(identical(other.account, account) || other.account == account)&&(identical(other.signup, signup) || other.signup == signup)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.appName, appName) || other.appName == appName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,account,signup,plan,appName);

@override
String toString() {
  return 'Me(user: $user, account: $account, signup: $signup, plan: $plan, appName: $appName)';
}


}

/// @nodoc
abstract mixin class $MeCopyWith<$Res>  {
  factory $MeCopyWith(Me value, $Res Function(Me) _then) = _$MeCopyWithImpl;
@useResult
$Res call({
 AppUser user, Account? account, SignupInfo signup, PlanUsage? plan, String appName
});


$AppUserCopyWith<$Res> get user;$AccountCopyWith<$Res>? get account;$SignupInfoCopyWith<$Res> get signup;$PlanUsageCopyWith<$Res>? get plan;

}
/// @nodoc
class _$MeCopyWithImpl<$Res>
    implements $MeCopyWith<$Res> {
  _$MeCopyWithImpl(this._self, this._then);

  final Me _self;
  final $Res Function(Me) _then;

/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? account = freezed,Object? signup = null,Object? plan = freezed,Object? appName = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account?,signup: null == signup ? _self.signup : signup // ignore: cast_nullable_to_non_nullable
as SignupInfo,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanUsage?,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res> get user {
  
  return $AppUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $AccountCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupInfoCopyWith<$Res> get signup {
  
  return $SignupInfoCopyWith<$Res>(_self.signup, (value) {
    return _then(_self.copyWith(signup: value));
  });
}/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanUsageCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $PlanUsageCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// Adds pattern-matching-related methods to [Me].
extension MePatterns on Me {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Me value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Me() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Me value)  $default,){
final _that = this;
switch (_that) {
case _Me():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Me value)?  $default,){
final _that = this;
switch (_that) {
case _Me() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppUser user,  Account? account,  SignupInfo signup,  PlanUsage? plan,  String appName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Me() when $default != null:
return $default(_that.user,_that.account,_that.signup,_that.plan,_that.appName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppUser user,  Account? account,  SignupInfo signup,  PlanUsage? plan,  String appName)  $default,) {final _that = this;
switch (_that) {
case _Me():
return $default(_that.user,_that.account,_that.signup,_that.plan,_that.appName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppUser user,  Account? account,  SignupInfo signup,  PlanUsage? plan,  String appName)?  $default,) {final _that = this;
switch (_that) {
case _Me() when $default != null:
return $default(_that.user,_that.account,_that.signup,_that.plan,_that.appName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Me implements Me {
  const _Me({required this.user, this.account, this.signup = const SignupInfo(), this.plan, this.appName = 'Achadinho Pro'});
  factory _Me.fromJson(Map<String, dynamic> json) => _$MeFromJson(json);

@override final  AppUser user;
@override final  Account? account;
@override@JsonKey() final  SignupInfo signup;
@override final  PlanUsage? plan;
@override@JsonKey() final  String appName;

/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeCopyWith<_Me> get copyWith => __$MeCopyWithImpl<_Me>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Me&&(identical(other.user, user) || other.user == user)&&(identical(other.account, account) || other.account == account)&&(identical(other.signup, signup) || other.signup == signup)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.appName, appName) || other.appName == appName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,account,signup,plan,appName);

@override
String toString() {
  return 'Me(user: $user, account: $account, signup: $signup, plan: $plan, appName: $appName)';
}


}

/// @nodoc
abstract mixin class _$MeCopyWith<$Res> implements $MeCopyWith<$Res> {
  factory _$MeCopyWith(_Me value, $Res Function(_Me) _then) = __$MeCopyWithImpl;
@override @useResult
$Res call({
 AppUser user, Account? account, SignupInfo signup, PlanUsage? plan, String appName
});


@override $AppUserCopyWith<$Res> get user;@override $AccountCopyWith<$Res>? get account;@override $SignupInfoCopyWith<$Res> get signup;@override $PlanUsageCopyWith<$Res>? get plan;

}
/// @nodoc
class __$MeCopyWithImpl<$Res>
    implements _$MeCopyWith<$Res> {
  __$MeCopyWithImpl(this._self, this._then);

  final _Me _self;
  final $Res Function(_Me) _then;

/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? account = freezed,Object? signup = null,Object? plan = freezed,Object? appName = null,}) {
  return _then(_Me(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account?,signup: null == signup ? _self.signup : signup // ignore: cast_nullable_to_non_nullable
as SignupInfo,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanUsage?,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res> get user {
  
  return $AppUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $AccountCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupInfoCopyWith<$Res> get signup {
  
  return $SignupInfoCopyWith<$Res>(_self.signup, (value) {
    return _then(_self.copyWith(signup: value));
  });
}/// Create a copy of Me
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanUsageCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $PlanUsageCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// @nodoc
mixin _$AuthResponse {

 String get token; String get tokenType; DateTime? get expiresAt; AppUser get user; Account? get account; SignupInfo get signup; PlanUsage? get plan; String get appName;
/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthResponseCopyWith<AuthResponse> get copyWith => _$AuthResponseCopyWithImpl<AuthResponse>(this as AuthResponse, _$identity);

  /// Serializes this AuthResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthResponse&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.user, user) || other.user == user)&&(identical(other.account, account) || other.account == account)&&(identical(other.signup, signup) || other.signup == signup)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.appName, appName) || other.appName == appName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,tokenType,expiresAt,user,account,signup,plan,appName);



}

/// @nodoc
abstract mixin class $AuthResponseCopyWith<$Res>  {
  factory $AuthResponseCopyWith(AuthResponse value, $Res Function(AuthResponse) _then) = _$AuthResponseCopyWithImpl;
@useResult
$Res call({
 String token, String tokenType, DateTime? expiresAt, AppUser user, Account? account, SignupInfo signup, PlanUsage? plan, String appName
});


$AppUserCopyWith<$Res> get user;$AccountCopyWith<$Res>? get account;$SignupInfoCopyWith<$Res> get signup;$PlanUsageCopyWith<$Res>? get plan;

}
/// @nodoc
class _$AuthResponseCopyWithImpl<$Res>
    implements $AuthResponseCopyWith<$Res> {
  _$AuthResponseCopyWithImpl(this._self, this._then);

  final AuthResponse _self;
  final $Res Function(AuthResponse) _then;

/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? tokenType = null,Object? expiresAt = freezed,Object? user = null,Object? account = freezed,Object? signup = null,Object? plan = freezed,Object? appName = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account?,signup: null == signup ? _self.signup : signup // ignore: cast_nullable_to_non_nullable
as SignupInfo,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanUsage?,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res> get user {
  
  return $AppUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $AccountCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupInfoCopyWith<$Res> get signup {
  
  return $SignupInfoCopyWith<$Res>(_self.signup, (value) {
    return _then(_self.copyWith(signup: value));
  });
}/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanUsageCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $PlanUsageCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthResponse].
extension AuthResponsePatterns on AuthResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthResponse value)  $default,){
final _that = this;
switch (_that) {
case _AuthResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  String tokenType,  DateTime? expiresAt,  AppUser user,  Account? account,  SignupInfo signup,  PlanUsage? plan,  String appName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
return $default(_that.token,_that.tokenType,_that.expiresAt,_that.user,_that.account,_that.signup,_that.plan,_that.appName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  String tokenType,  DateTime? expiresAt,  AppUser user,  Account? account,  SignupInfo signup,  PlanUsage? plan,  String appName)  $default,) {final _that = this;
switch (_that) {
case _AuthResponse():
return $default(_that.token,_that.tokenType,_that.expiresAt,_that.user,_that.account,_that.signup,_that.plan,_that.appName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  String tokenType,  DateTime? expiresAt,  AppUser user,  Account? account,  SignupInfo signup,  PlanUsage? plan,  String appName)?  $default,) {final _that = this;
switch (_that) {
case _AuthResponse() when $default != null:
return $default(_that.token,_that.tokenType,_that.expiresAt,_that.user,_that.account,_that.signup,_that.plan,_that.appName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthResponse extends AuthResponse {
  const _AuthResponse({required this.token, this.tokenType = 'Bearer', this.expiresAt, required this.user, this.account, this.signup = const SignupInfo(), this.plan, this.appName = 'Achadinho Pro'}): super._();
  factory _AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);

@override final  String token;
@override@JsonKey() final  String tokenType;
@override final  DateTime? expiresAt;
@override final  AppUser user;
@override final  Account? account;
@override@JsonKey() final  SignupInfo signup;
@override final  PlanUsage? plan;
@override@JsonKey() final  String appName;

/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthResponseCopyWith<_AuthResponse> get copyWith => __$AuthResponseCopyWithImpl<_AuthResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthResponse&&(identical(other.token, token) || other.token == token)&&(identical(other.tokenType, tokenType) || other.tokenType == tokenType)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.user, user) || other.user == user)&&(identical(other.account, account) || other.account == account)&&(identical(other.signup, signup) || other.signup == signup)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.appName, appName) || other.appName == appName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,tokenType,expiresAt,user,account,signup,plan,appName);



}

/// @nodoc
abstract mixin class _$AuthResponseCopyWith<$Res> implements $AuthResponseCopyWith<$Res> {
  factory _$AuthResponseCopyWith(_AuthResponse value, $Res Function(_AuthResponse) _then) = __$AuthResponseCopyWithImpl;
@override @useResult
$Res call({
 String token, String tokenType, DateTime? expiresAt, AppUser user, Account? account, SignupInfo signup, PlanUsage? plan, String appName
});


@override $AppUserCopyWith<$Res> get user;@override $AccountCopyWith<$Res>? get account;@override $SignupInfoCopyWith<$Res> get signup;@override $PlanUsageCopyWith<$Res>? get plan;

}
/// @nodoc
class __$AuthResponseCopyWithImpl<$Res>
    implements _$AuthResponseCopyWith<$Res> {
  __$AuthResponseCopyWithImpl(this._self, this._then);

  final _AuthResponse _self;
  final $Res Function(_AuthResponse) _then;

/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? tokenType = null,Object? expiresAt = freezed,Object? user = null,Object? account = freezed,Object? signup = null,Object? plan = freezed,Object? appName = null,}) {
  return _then(_AuthResponse(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,tokenType: null == tokenType ? _self.tokenType : tokenType // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account?,signup: null == signup ? _self.signup : signup // ignore: cast_nullable_to_non_nullable
as SignupInfo,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanUsage?,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res> get user {
  
  return $AppUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $AccountCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupInfoCopyWith<$Res> get signup {
  
  return $SignupInfoCopyWith<$Res>(_self.signup, (value) {
    return _then(_self.copyWith(signup: value));
  });
}/// Create a copy of AuthResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlanUsageCopyWith<$Res>? get plan {
    if (_self.plan == null) {
    return null;
  }

  return $PlanUsageCopyWith<$Res>(_self.plan!, (value) {
    return _then(_self.copyWith(plan: value));
  });
}
}

// dart format on
