// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccountUser {

 int get id; String get username; String? get email; bool get isSuperuser; String? get role; DateTime? get lastLoginAt;
/// Create a copy of AccountUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountUserCopyWith<AccountUser> get copyWith => _$AccountUserCopyWithImpl<AccountUser>(this as AccountUser, _$identity);

  /// Serializes this AccountUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.role, role) || other.role == role)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,isSuperuser,role,lastLoginAt);

@override
String toString() {
  return 'AccountUser(id: $id, username: $username, email: $email, isSuperuser: $isSuperuser, role: $role, lastLoginAt: $lastLoginAt)';
}


}

/// @nodoc
abstract mixin class $AccountUserCopyWith<$Res>  {
  factory $AccountUserCopyWith(AccountUser value, $Res Function(AccountUser) _then) = _$AccountUserCopyWithImpl;
@useResult
$Res call({
 int id, String username, String? email, bool isSuperuser, String? role, DateTime? lastLoginAt
});




}
/// @nodoc
class _$AccountUserCopyWithImpl<$Res>
    implements $AccountUserCopyWith<$Res> {
  _$AccountUserCopyWithImpl(this._self, this._then);

  final AccountUser _self;
  final $Res Function(AccountUser) _then;

/// Create a copy of AccountUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? isSuperuser = null,Object? role = freezed,Object? lastLoginAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountUser].
extension AccountUserPatterns on AccountUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountUser value)  $default,){
final _that = this;
switch (_that) {
case _AccountUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountUser value)?  $default,){
final _that = this;
switch (_that) {
case _AccountUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  bool isSuperuser,  String? role,  DateTime? lastLoginAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountUser() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.role,_that.lastLoginAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  bool isSuperuser,  String? role,  DateTime? lastLoginAt)  $default,) {final _that = this;
switch (_that) {
case _AccountUser():
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.role,_that.lastLoginAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String? email,  bool isSuperuser,  String? role,  DateTime? lastLoginAt)?  $default,) {final _that = this;
switch (_that) {
case _AccountUser() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.role,_that.lastLoginAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountUser implements AccountUser {
  const _AccountUser({required this.id, this.username = '', this.email, this.isSuperuser = false, this.role, this.lastLoginAt});
  factory _AccountUser.fromJson(Map<String, dynamic> json) => _$AccountUserFromJson(json);

@override final  int id;
@override@JsonKey() final  String username;
@override final  String? email;
@override@JsonKey() final  bool isSuperuser;
@override final  String? role;
@override final  DateTime? lastLoginAt;

/// Create a copy of AccountUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountUserCopyWith<_AccountUser> get copyWith => __$AccountUserCopyWithImpl<_AccountUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.role, role) || other.role == role)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,isSuperuser,role,lastLoginAt);

@override
String toString() {
  return 'AccountUser(id: $id, username: $username, email: $email, isSuperuser: $isSuperuser, role: $role, lastLoginAt: $lastLoginAt)';
}


}

/// @nodoc
abstract mixin class _$AccountUserCopyWith<$Res> implements $AccountUserCopyWith<$Res> {
  factory _$AccountUserCopyWith(_AccountUser value, $Res Function(_AccountUser) _then) = __$AccountUserCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String? email, bool isSuperuser, String? role, DateTime? lastLoginAt
});




}
/// @nodoc
class __$AccountUserCopyWithImpl<$Res>
    implements _$AccountUserCopyWith<$Res> {
  __$AccountUserCopyWithImpl(this._self, this._then);

  final _AccountUser _self;
  final $Res Function(_AccountUser) _then;

/// Create a copy of AccountUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? isSuperuser = null,Object? role = freezed,Object? lastLoginAt = freezed,}) {
  return _then(_AccountUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$AccountData {

 String? get name; String? get email; String? get phone; String? get documentKind; String? get document; String? get termsVersion; DateTime? get termsAcceptedAt; bool get canEdit; String? get termsUrl; String? get privacyUrl;
/// Create a copy of AccountData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountDataCopyWith<AccountData> get copyWith => _$AccountDataCopyWithImpl<AccountData>(this as AccountData, _$identity);

  /// Serializes this AccountData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountData&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.documentKind, documentKind) || other.documentKind == documentKind)&&(identical(other.document, document) || other.document == document)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.canEdit, canEdit) || other.canEdit == canEdit)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,phone,documentKind,document,termsVersion,termsAcceptedAt,canEdit,termsUrl,privacyUrl);

@override
String toString() {
  return 'AccountData(name: $name, email: $email, phone: $phone, documentKind: $documentKind, document: $document, termsVersion: $termsVersion, termsAcceptedAt: $termsAcceptedAt, canEdit: $canEdit, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class $AccountDataCopyWith<$Res>  {
  factory $AccountDataCopyWith(AccountData value, $Res Function(AccountData) _then) = _$AccountDataCopyWithImpl;
@useResult
$Res call({
 String? name, String? email, String? phone, String? documentKind, String? document, String? termsVersion, DateTime? termsAcceptedAt, bool canEdit, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class _$AccountDataCopyWithImpl<$Res>
    implements $AccountDataCopyWith<$Res> {
  _$AccountDataCopyWithImpl(this._self, this._then);

  final AccountData _self;
  final $Res Function(AccountData) _then;

/// Create a copy of AccountData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? email = freezed,Object? phone = freezed,Object? documentKind = freezed,Object? document = freezed,Object? termsVersion = freezed,Object? termsAcceptedAt = freezed,Object? canEdit = null,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,documentKind: freezed == documentKind ? _self.documentKind : documentKind // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,termsVersion: freezed == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as String?,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,canEdit: null == canEdit ? _self.canEdit : canEdit // ignore: cast_nullable_to_non_nullable
as bool,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountData].
extension AccountDataPatterns on AccountData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountData value)  $default,){
final _that = this;
switch (_that) {
case _AccountData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountData value)?  $default,){
final _that = this;
switch (_that) {
case _AccountData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? email,  String? phone,  String? documentKind,  String? document,  String? termsVersion,  DateTime? termsAcceptedAt,  bool canEdit,  String? termsUrl,  String? privacyUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountData() when $default != null:
return $default(_that.name,_that.email,_that.phone,_that.documentKind,_that.document,_that.termsVersion,_that.termsAcceptedAt,_that.canEdit,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? email,  String? phone,  String? documentKind,  String? document,  String? termsVersion,  DateTime? termsAcceptedAt,  bool canEdit,  String? termsUrl,  String? privacyUrl)  $default,) {final _that = this;
switch (_that) {
case _AccountData():
return $default(_that.name,_that.email,_that.phone,_that.documentKind,_that.document,_that.termsVersion,_that.termsAcceptedAt,_that.canEdit,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? email,  String? phone,  String? documentKind,  String? document,  String? termsVersion,  DateTime? termsAcceptedAt,  bool canEdit,  String? termsUrl,  String? privacyUrl)?  $default,) {final _that = this;
switch (_that) {
case _AccountData() when $default != null:
return $default(_that.name,_that.email,_that.phone,_that.documentKind,_that.document,_that.termsVersion,_that.termsAcceptedAt,_that.canEdit,_that.termsUrl,_that.privacyUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountData implements AccountData {
  const _AccountData({this.name, this.email, this.phone, this.documentKind, this.document, this.termsVersion, this.termsAcceptedAt, this.canEdit = false, this.termsUrl, this.privacyUrl});
  factory _AccountData.fromJson(Map<String, dynamic> json) => _$AccountDataFromJson(json);

@override final  String? name;
@override final  String? email;
@override final  String? phone;
@override final  String? documentKind;
@override final  String? document;
@override final  String? termsVersion;
@override final  DateTime? termsAcceptedAt;
@override@JsonKey() final  bool canEdit;
@override final  String? termsUrl;
@override final  String? privacyUrl;

/// Create a copy of AccountData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountDataCopyWith<_AccountData> get copyWith => __$AccountDataCopyWithImpl<_AccountData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountData&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.documentKind, documentKind) || other.documentKind == documentKind)&&(identical(other.document, document) || other.document == document)&&(identical(other.termsVersion, termsVersion) || other.termsVersion == termsVersion)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.canEdit, canEdit) || other.canEdit == canEdit)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,phone,documentKind,document,termsVersion,termsAcceptedAt,canEdit,termsUrl,privacyUrl);

@override
String toString() {
  return 'AccountData(name: $name, email: $email, phone: $phone, documentKind: $documentKind, document: $document, termsVersion: $termsVersion, termsAcceptedAt: $termsAcceptedAt, canEdit: $canEdit, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class _$AccountDataCopyWith<$Res> implements $AccountDataCopyWith<$Res> {
  factory _$AccountDataCopyWith(_AccountData value, $Res Function(_AccountData) _then) = __$AccountDataCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? email, String? phone, String? documentKind, String? document, String? termsVersion, DateTime? termsAcceptedAt, bool canEdit, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class __$AccountDataCopyWithImpl<$Res>
    implements _$AccountDataCopyWith<$Res> {
  __$AccountDataCopyWithImpl(this._self, this._then);

  final _AccountData _self;
  final $Res Function(_AccountData) _then;

/// Create a copy of AccountData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? email = freezed,Object? phone = freezed,Object? documentKind = freezed,Object? document = freezed,Object? termsVersion = freezed,Object? termsAcceptedAt = freezed,Object? canEdit = null,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_AccountData(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,documentKind: freezed == documentKind ? _self.documentKind : documentKind // ignore: cast_nullable_to_non_nullable
as String?,document: freezed == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String?,termsVersion: freezed == termsVersion ? _self.termsVersion : termsVersion // ignore: cast_nullable_to_non_nullable
as String?,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,canEdit: null == canEdit ? _self.canEdit : canEdit // ignore: cast_nullable_to_non_nullable
as bool,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DeletionInfo {

 DateTime? get requestedAt; bool get canRequest;
/// Create a copy of DeletionInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeletionInfoCopyWith<DeletionInfo> get copyWith => _$DeletionInfoCopyWithImpl<DeletionInfo>(this as DeletionInfo, _$identity);

  /// Serializes this DeletionInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletionInfo&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.canRequest, canRequest) || other.canRequest == canRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestedAt,canRequest);

@override
String toString() {
  return 'DeletionInfo(requestedAt: $requestedAt, canRequest: $canRequest)';
}


}

/// @nodoc
abstract mixin class $DeletionInfoCopyWith<$Res>  {
  factory $DeletionInfoCopyWith(DeletionInfo value, $Res Function(DeletionInfo) _then) = _$DeletionInfoCopyWithImpl;
@useResult
$Res call({
 DateTime? requestedAt, bool canRequest
});




}
/// @nodoc
class _$DeletionInfoCopyWithImpl<$Res>
    implements $DeletionInfoCopyWith<$Res> {
  _$DeletionInfoCopyWithImpl(this._self, this._then);

  final DeletionInfo _self;
  final $Res Function(DeletionInfo) _then;

/// Create a copy of DeletionInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestedAt = freezed,Object? canRequest = null,}) {
  return _then(_self.copyWith(
requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,canRequest: null == canRequest ? _self.canRequest : canRequest // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DeletionInfo].
extension DeletionInfoPatterns on DeletionInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeletionInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeletionInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeletionInfo value)  $default,){
final _that = this;
switch (_that) {
case _DeletionInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeletionInfo value)?  $default,){
final _that = this;
switch (_that) {
case _DeletionInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? requestedAt,  bool canRequest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeletionInfo() when $default != null:
return $default(_that.requestedAt,_that.canRequest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? requestedAt,  bool canRequest)  $default,) {final _that = this;
switch (_that) {
case _DeletionInfo():
return $default(_that.requestedAt,_that.canRequest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? requestedAt,  bool canRequest)?  $default,) {final _that = this;
switch (_that) {
case _DeletionInfo() when $default != null:
return $default(_that.requestedAt,_that.canRequest);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeletionInfo implements DeletionInfo {
  const _DeletionInfo({this.requestedAt, this.canRequest = false});
  factory _DeletionInfo.fromJson(Map<String, dynamic> json) => _$DeletionInfoFromJson(json);

@override final  DateTime? requestedAt;
@override@JsonKey() final  bool canRequest;

/// Create a copy of DeletionInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeletionInfoCopyWith<_DeletionInfo> get copyWith => __$DeletionInfoCopyWithImpl<_DeletionInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeletionInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletionInfo&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.canRequest, canRequest) || other.canRequest == canRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,requestedAt,canRequest);

@override
String toString() {
  return 'DeletionInfo(requestedAt: $requestedAt, canRequest: $canRequest)';
}


}

/// @nodoc
abstract mixin class _$DeletionInfoCopyWith<$Res> implements $DeletionInfoCopyWith<$Res> {
  factory _$DeletionInfoCopyWith(_DeletionInfo value, $Res Function(_DeletionInfo) _then) = __$DeletionInfoCopyWithImpl;
@override @useResult
$Res call({
 DateTime? requestedAt, bool canRequest
});




}
/// @nodoc
class __$DeletionInfoCopyWithImpl<$Res>
    implements _$DeletionInfoCopyWith<$Res> {
  __$DeletionInfoCopyWithImpl(this._self, this._then);

  final _DeletionInfo _self;
  final $Res Function(_DeletionInfo) _then;

/// Create a copy of DeletionInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestedAt = freezed,Object? canRequest = null,}) {
  return _then(_DeletionInfo(
requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,canRequest: null == canRequest ? _self.canRequest : canRequest // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TwoFactorInfo {

 bool get enabled; bool get recommended;
/// Create a copy of TwoFactorInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TwoFactorInfoCopyWith<TwoFactorInfo> get copyWith => _$TwoFactorInfoCopyWithImpl<TwoFactorInfo>(this as TwoFactorInfo, _$identity);

  /// Serializes this TwoFactorInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoFactorInfo&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.recommended, recommended) || other.recommended == recommended));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,recommended);

@override
String toString() {
  return 'TwoFactorInfo(enabled: $enabled, recommended: $recommended)';
}


}

/// @nodoc
abstract mixin class $TwoFactorInfoCopyWith<$Res>  {
  factory $TwoFactorInfoCopyWith(TwoFactorInfo value, $Res Function(TwoFactorInfo) _then) = _$TwoFactorInfoCopyWithImpl;
@useResult
$Res call({
 bool enabled, bool recommended
});




}
/// @nodoc
class _$TwoFactorInfoCopyWithImpl<$Res>
    implements $TwoFactorInfoCopyWith<$Res> {
  _$TwoFactorInfoCopyWithImpl(this._self, this._then);

  final TwoFactorInfo _self;
  final $Res Function(TwoFactorInfo) _then;

/// Create a copy of TwoFactorInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? recommended = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,recommended: null == recommended ? _self.recommended : recommended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TwoFactorInfo].
extension TwoFactorInfoPatterns on TwoFactorInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TwoFactorInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TwoFactorInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TwoFactorInfo value)  $default,){
final _that = this;
switch (_that) {
case _TwoFactorInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TwoFactorInfo value)?  $default,){
final _that = this;
switch (_that) {
case _TwoFactorInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  bool recommended)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TwoFactorInfo() when $default != null:
return $default(_that.enabled,_that.recommended);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  bool recommended)  $default,) {final _that = this;
switch (_that) {
case _TwoFactorInfo():
return $default(_that.enabled,_that.recommended);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  bool recommended)?  $default,) {final _that = this;
switch (_that) {
case _TwoFactorInfo() when $default != null:
return $default(_that.enabled,_that.recommended);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TwoFactorInfo implements TwoFactorInfo {
  const _TwoFactorInfo({this.enabled = false, this.recommended = false});
  factory _TwoFactorInfo.fromJson(Map<String, dynamic> json) => _$TwoFactorInfoFromJson(json);

@override@JsonKey() final  bool enabled;
@override@JsonKey() final  bool recommended;

/// Create a copy of TwoFactorInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TwoFactorInfoCopyWith<_TwoFactorInfo> get copyWith => __$TwoFactorInfoCopyWithImpl<_TwoFactorInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TwoFactorInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TwoFactorInfo&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.recommended, recommended) || other.recommended == recommended));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,recommended);

@override
String toString() {
  return 'TwoFactorInfo(enabled: $enabled, recommended: $recommended)';
}


}

/// @nodoc
abstract mixin class _$TwoFactorInfoCopyWith<$Res> implements $TwoFactorInfoCopyWith<$Res> {
  factory _$TwoFactorInfoCopyWith(_TwoFactorInfo value, $Res Function(_TwoFactorInfo) _then) = __$TwoFactorInfoCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, bool recommended
});




}
/// @nodoc
class __$TwoFactorInfoCopyWithImpl<$Res>
    implements _$TwoFactorInfoCopyWith<$Res> {
  __$TwoFactorInfoCopyWithImpl(this._self, this._then);

  final _TwoFactorInfo _self;
  final $Res Function(_TwoFactorInfo) _then;

/// Create a copy of TwoFactorInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? recommended = null,}) {
  return _then(_TwoFactorInfo(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,recommended: null == recommended ? _self.recommended : recommended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$LinkedLogin {

 bool get available; bool get linked; String? get email;
/// Create a copy of LinkedLogin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkedLoginCopyWith<LinkedLogin> get copyWith => _$LinkedLoginCopyWithImpl<LinkedLogin>(this as LinkedLogin, _$identity);

  /// Serializes this LinkedLogin to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkedLogin&&(identical(other.available, available) || other.available == available)&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,available,linked,email);

@override
String toString() {
  return 'LinkedLogin(available: $available, linked: $linked, email: $email)';
}


}

/// @nodoc
abstract mixin class $LinkedLoginCopyWith<$Res>  {
  factory $LinkedLoginCopyWith(LinkedLogin value, $Res Function(LinkedLogin) _then) = _$LinkedLoginCopyWithImpl;
@useResult
$Res call({
 bool available, bool linked, String? email
});




}
/// @nodoc
class _$LinkedLoginCopyWithImpl<$Res>
    implements $LinkedLoginCopyWith<$Res> {
  _$LinkedLoginCopyWithImpl(this._self, this._then);

  final LinkedLogin _self;
  final $Res Function(LinkedLogin) _then;

/// Create a copy of LinkedLogin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? available = null,Object? linked = null,Object? email = freezed,}) {
  return _then(_self.copyWith(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LinkedLogin].
extension LinkedLoginPatterns on LinkedLogin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinkedLogin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinkedLogin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinkedLogin value)  $default,){
final _that = this;
switch (_that) {
case _LinkedLogin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinkedLogin value)?  $default,){
final _that = this;
switch (_that) {
case _LinkedLogin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool available,  bool linked,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinkedLogin() when $default != null:
return $default(_that.available,_that.linked,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool available,  bool linked,  String? email)  $default,) {final _that = this;
switch (_that) {
case _LinkedLogin():
return $default(_that.available,_that.linked,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool available,  bool linked,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _LinkedLogin() when $default != null:
return $default(_that.available,_that.linked,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LinkedLogin implements LinkedLogin {
  const _LinkedLogin({this.available = false, this.linked = false, this.email});
  factory _LinkedLogin.fromJson(Map<String, dynamic> json) => _$LinkedLoginFromJson(json);

@override@JsonKey() final  bool available;
@override@JsonKey() final  bool linked;
@override final  String? email;

/// Create a copy of LinkedLogin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkedLoginCopyWith<_LinkedLogin> get copyWith => __$LinkedLoginCopyWithImpl<_LinkedLogin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LinkedLoginToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkedLogin&&(identical(other.available, available) || other.available == available)&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,available,linked,email);

@override
String toString() {
  return 'LinkedLogin(available: $available, linked: $linked, email: $email)';
}


}

/// @nodoc
abstract mixin class _$LinkedLoginCopyWith<$Res> implements $LinkedLoginCopyWith<$Res> {
  factory _$LinkedLoginCopyWith(_LinkedLogin value, $Res Function(_LinkedLogin) _then) = __$LinkedLoginCopyWithImpl;
@override @useResult
$Res call({
 bool available, bool linked, String? email
});




}
/// @nodoc
class __$LinkedLoginCopyWithImpl<$Res>
    implements _$LinkedLoginCopyWith<$Res> {
  __$LinkedLoginCopyWithImpl(this._self, this._then);

  final _LinkedLogin _self;
  final $Res Function(_LinkedLogin) _then;

/// Create a copy of LinkedLogin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? available = null,Object? linked = null,Object? email = freezed,}) {
  return _then(_LinkedLogin(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TelegramLinkCode {

 String get code; DateTime? get expiresAt; String get command;
/// Create a copy of TelegramLinkCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TelegramLinkCodeCopyWith<TelegramLinkCode> get copyWith => _$TelegramLinkCodeCopyWithImpl<TelegramLinkCode>(this as TelegramLinkCode, _$identity);

  /// Serializes this TelegramLinkCode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TelegramLinkCode&&(identical(other.code, code) || other.code == code)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.command, command) || other.command == command));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,expiresAt,command);

@override
String toString() {
  return 'TelegramLinkCode(code: $code, expiresAt: $expiresAt, command: $command)';
}


}

/// @nodoc
abstract mixin class $TelegramLinkCodeCopyWith<$Res>  {
  factory $TelegramLinkCodeCopyWith(TelegramLinkCode value, $Res Function(TelegramLinkCode) _then) = _$TelegramLinkCodeCopyWithImpl;
@useResult
$Res call({
 String code, DateTime? expiresAt, String command
});




}
/// @nodoc
class _$TelegramLinkCodeCopyWithImpl<$Res>
    implements $TelegramLinkCodeCopyWith<$Res> {
  _$TelegramLinkCodeCopyWithImpl(this._self, this._then);

  final TelegramLinkCode _self;
  final $Res Function(TelegramLinkCode) _then;

/// Create a copy of TelegramLinkCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? expiresAt = freezed,Object? command = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,command: null == command ? _self.command : command // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TelegramLinkCode].
extension TelegramLinkCodePatterns on TelegramLinkCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TelegramLinkCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TelegramLinkCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TelegramLinkCode value)  $default,){
final _that = this;
switch (_that) {
case _TelegramLinkCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TelegramLinkCode value)?  $default,){
final _that = this;
switch (_that) {
case _TelegramLinkCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  DateTime? expiresAt,  String command)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TelegramLinkCode() when $default != null:
return $default(_that.code,_that.expiresAt,_that.command);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  DateTime? expiresAt,  String command)  $default,) {final _that = this;
switch (_that) {
case _TelegramLinkCode():
return $default(_that.code,_that.expiresAt,_that.command);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  DateTime? expiresAt,  String command)?  $default,) {final _that = this;
switch (_that) {
case _TelegramLinkCode() when $default != null:
return $default(_that.code,_that.expiresAt,_that.command);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TelegramLinkCode implements TelegramLinkCode {
  const _TelegramLinkCode({required this.code, this.expiresAt, this.command = ''});
  factory _TelegramLinkCode.fromJson(Map<String, dynamic> json) => _$TelegramLinkCodeFromJson(json);

@override final  String code;
@override final  DateTime? expiresAt;
@override@JsonKey() final  String command;

/// Create a copy of TelegramLinkCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TelegramLinkCodeCopyWith<_TelegramLinkCode> get copyWith => __$TelegramLinkCodeCopyWithImpl<_TelegramLinkCode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TelegramLinkCodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TelegramLinkCode&&(identical(other.code, code) || other.code == code)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.command, command) || other.command == command));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,expiresAt,command);

@override
String toString() {
  return 'TelegramLinkCode(code: $code, expiresAt: $expiresAt, command: $command)';
}


}

/// @nodoc
abstract mixin class _$TelegramLinkCodeCopyWith<$Res> implements $TelegramLinkCodeCopyWith<$Res> {
  factory _$TelegramLinkCodeCopyWith(_TelegramLinkCode value, $Res Function(_TelegramLinkCode) _then) = __$TelegramLinkCodeCopyWithImpl;
@override @useResult
$Res call({
 String code, DateTime? expiresAt, String command
});




}
/// @nodoc
class __$TelegramLinkCodeCopyWithImpl<$Res>
    implements _$TelegramLinkCodeCopyWith<$Res> {
  __$TelegramLinkCodeCopyWithImpl(this._self, this._then);

  final _TelegramLinkCode _self;
  final $Res Function(_TelegramLinkCode) _then;

/// Create a copy of TelegramLinkCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? expiresAt = freezed,Object? command = null,}) {
  return _then(_TelegramLinkCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,command: null == command ? _self.command : command // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TelegramInfo {

 List<int> get linkedIds; List<int> get envIds; bool get canUnlink; String? get botUsername; TelegramLinkCode? get linkCode;
/// Create a copy of TelegramInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TelegramInfoCopyWith<TelegramInfo> get copyWith => _$TelegramInfoCopyWithImpl<TelegramInfo>(this as TelegramInfo, _$identity);

  /// Serializes this TelegramInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TelegramInfo&&const DeepCollectionEquality().equals(other.linkedIds, linkedIds)&&const DeepCollectionEquality().equals(other.envIds, envIds)&&(identical(other.canUnlink, canUnlink) || other.canUnlink == canUnlink)&&(identical(other.botUsername, botUsername) || other.botUsername == botUsername)&&(identical(other.linkCode, linkCode) || other.linkCode == linkCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(linkedIds),const DeepCollectionEquality().hash(envIds),canUnlink,botUsername,linkCode);

@override
String toString() {
  return 'TelegramInfo(linkedIds: $linkedIds, envIds: $envIds, canUnlink: $canUnlink, botUsername: $botUsername, linkCode: $linkCode)';
}


}

/// @nodoc
abstract mixin class $TelegramInfoCopyWith<$Res>  {
  factory $TelegramInfoCopyWith(TelegramInfo value, $Res Function(TelegramInfo) _then) = _$TelegramInfoCopyWithImpl;
@useResult
$Res call({
 List<int> linkedIds, List<int> envIds, bool canUnlink, String? botUsername, TelegramLinkCode? linkCode
});


$TelegramLinkCodeCopyWith<$Res>? get linkCode;

}
/// @nodoc
class _$TelegramInfoCopyWithImpl<$Res>
    implements $TelegramInfoCopyWith<$Res> {
  _$TelegramInfoCopyWithImpl(this._self, this._then);

  final TelegramInfo _self;
  final $Res Function(TelegramInfo) _then;

/// Create a copy of TelegramInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? linkedIds = null,Object? envIds = null,Object? canUnlink = null,Object? botUsername = freezed,Object? linkCode = freezed,}) {
  return _then(_self.copyWith(
linkedIds: null == linkedIds ? _self.linkedIds : linkedIds // ignore: cast_nullable_to_non_nullable
as List<int>,envIds: null == envIds ? _self.envIds : envIds // ignore: cast_nullable_to_non_nullable
as List<int>,canUnlink: null == canUnlink ? _self.canUnlink : canUnlink // ignore: cast_nullable_to_non_nullable
as bool,botUsername: freezed == botUsername ? _self.botUsername : botUsername // ignore: cast_nullable_to_non_nullable
as String?,linkCode: freezed == linkCode ? _self.linkCode : linkCode // ignore: cast_nullable_to_non_nullable
as TelegramLinkCode?,
  ));
}
/// Create a copy of TelegramInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TelegramLinkCodeCopyWith<$Res>? get linkCode {
    if (_self.linkCode == null) {
    return null;
  }

  return $TelegramLinkCodeCopyWith<$Res>(_self.linkCode!, (value) {
    return _then(_self.copyWith(linkCode: value));
  });
}
}


/// Adds pattern-matching-related methods to [TelegramInfo].
extension TelegramInfoPatterns on TelegramInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TelegramInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TelegramInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TelegramInfo value)  $default,){
final _that = this;
switch (_that) {
case _TelegramInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TelegramInfo value)?  $default,){
final _that = this;
switch (_that) {
case _TelegramInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> linkedIds,  List<int> envIds,  bool canUnlink,  String? botUsername,  TelegramLinkCode? linkCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TelegramInfo() when $default != null:
return $default(_that.linkedIds,_that.envIds,_that.canUnlink,_that.botUsername,_that.linkCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> linkedIds,  List<int> envIds,  bool canUnlink,  String? botUsername,  TelegramLinkCode? linkCode)  $default,) {final _that = this;
switch (_that) {
case _TelegramInfo():
return $default(_that.linkedIds,_that.envIds,_that.canUnlink,_that.botUsername,_that.linkCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> linkedIds,  List<int> envIds,  bool canUnlink,  String? botUsername,  TelegramLinkCode? linkCode)?  $default,) {final _that = this;
switch (_that) {
case _TelegramInfo() when $default != null:
return $default(_that.linkedIds,_that.envIds,_that.canUnlink,_that.botUsername,_that.linkCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TelegramInfo implements TelegramInfo {
  const _TelegramInfo({final  List<int> linkedIds = const <int>[], final  List<int> envIds = const <int>[], this.canUnlink = false, this.botUsername, this.linkCode}): _linkedIds = linkedIds,_envIds = envIds;
  factory _TelegramInfo.fromJson(Map<String, dynamic> json) => _$TelegramInfoFromJson(json);

 final  List<int> _linkedIds;
@override@JsonKey() List<int> get linkedIds {
  if (_linkedIds is EqualUnmodifiableListView) return _linkedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_linkedIds);
}

 final  List<int> _envIds;
@override@JsonKey() List<int> get envIds {
  if (_envIds is EqualUnmodifiableListView) return _envIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_envIds);
}

@override@JsonKey() final  bool canUnlink;
@override final  String? botUsername;
@override final  TelegramLinkCode? linkCode;

/// Create a copy of TelegramInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TelegramInfoCopyWith<_TelegramInfo> get copyWith => __$TelegramInfoCopyWithImpl<_TelegramInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TelegramInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TelegramInfo&&const DeepCollectionEquality().equals(other._linkedIds, _linkedIds)&&const DeepCollectionEquality().equals(other._envIds, _envIds)&&(identical(other.canUnlink, canUnlink) || other.canUnlink == canUnlink)&&(identical(other.botUsername, botUsername) || other.botUsername == botUsername)&&(identical(other.linkCode, linkCode) || other.linkCode == linkCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_linkedIds),const DeepCollectionEquality().hash(_envIds),canUnlink,botUsername,linkCode);

@override
String toString() {
  return 'TelegramInfo(linkedIds: $linkedIds, envIds: $envIds, canUnlink: $canUnlink, botUsername: $botUsername, linkCode: $linkCode)';
}


}

/// @nodoc
abstract mixin class _$TelegramInfoCopyWith<$Res> implements $TelegramInfoCopyWith<$Res> {
  factory _$TelegramInfoCopyWith(_TelegramInfo value, $Res Function(_TelegramInfo) _then) = __$TelegramInfoCopyWithImpl;
@override @useResult
$Res call({
 List<int> linkedIds, List<int> envIds, bool canUnlink, String? botUsername, TelegramLinkCode? linkCode
});


@override $TelegramLinkCodeCopyWith<$Res>? get linkCode;

}
/// @nodoc
class __$TelegramInfoCopyWithImpl<$Res>
    implements _$TelegramInfoCopyWith<$Res> {
  __$TelegramInfoCopyWithImpl(this._self, this._then);

  final _TelegramInfo _self;
  final $Res Function(_TelegramInfo) _then;

/// Create a copy of TelegramInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? linkedIds = null,Object? envIds = null,Object? canUnlink = null,Object? botUsername = freezed,Object? linkCode = freezed,}) {
  return _then(_TelegramInfo(
linkedIds: null == linkedIds ? _self._linkedIds : linkedIds // ignore: cast_nullable_to_non_nullable
as List<int>,envIds: null == envIds ? _self._envIds : envIds // ignore: cast_nullable_to_non_nullable
as List<int>,canUnlink: null == canUnlink ? _self.canUnlink : canUnlink // ignore: cast_nullable_to_non_nullable
as bool,botUsername: freezed == botUsername ? _self.botUsername : botUsername // ignore: cast_nullable_to_non_nullable
as String?,linkCode: freezed == linkCode ? _self.linkCode : linkCode // ignore: cast_nullable_to_non_nullable
as TelegramLinkCode?,
  ));
}

/// Create a copy of TelegramInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TelegramLinkCodeCopyWith<$Res>? get linkCode {
    if (_self.linkCode == null) {
    return null;
  }

  return $TelegramLinkCodeCopyWith<$Res>(_self.linkCode!, (value) {
    return _then(_self.copyWith(linkCode: value));
  });
}
}


/// @nodoc
mixin _$AlertsInfo {

 bool get enabled; int? get dailySummaryHour;
/// Create a copy of AlertsInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertsInfoCopyWith<AlertsInfo> get copyWith => _$AlertsInfoCopyWithImpl<AlertsInfo>(this as AlertsInfo, _$identity);

  /// Serializes this AlertsInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertsInfo&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.dailySummaryHour, dailySummaryHour) || other.dailySummaryHour == dailySummaryHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,dailySummaryHour);

@override
String toString() {
  return 'AlertsInfo(enabled: $enabled, dailySummaryHour: $dailySummaryHour)';
}


}

/// @nodoc
abstract mixin class $AlertsInfoCopyWith<$Res>  {
  factory $AlertsInfoCopyWith(AlertsInfo value, $Res Function(AlertsInfo) _then) = _$AlertsInfoCopyWithImpl;
@useResult
$Res call({
 bool enabled, int? dailySummaryHour
});




}
/// @nodoc
class _$AlertsInfoCopyWithImpl<$Res>
    implements $AlertsInfoCopyWith<$Res> {
  _$AlertsInfoCopyWithImpl(this._self, this._then);

  final AlertsInfo _self;
  final $Res Function(AlertsInfo) _then;

/// Create a copy of AlertsInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? dailySummaryHour = freezed,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,dailySummaryHour: freezed == dailySummaryHour ? _self.dailySummaryHour : dailySummaryHour // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertsInfo].
extension AlertsInfoPatterns on AlertsInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertsInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertsInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertsInfo value)  $default,){
final _that = this;
switch (_that) {
case _AlertsInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertsInfo value)?  $default,){
final _that = this;
switch (_that) {
case _AlertsInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  int? dailySummaryHour)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertsInfo() when $default != null:
return $default(_that.enabled,_that.dailySummaryHour);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  int? dailySummaryHour)  $default,) {final _that = this;
switch (_that) {
case _AlertsInfo():
return $default(_that.enabled,_that.dailySummaryHour);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  int? dailySummaryHour)?  $default,) {final _that = this;
switch (_that) {
case _AlertsInfo() when $default != null:
return $default(_that.enabled,_that.dailySummaryHour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertsInfo implements AlertsInfo {
  const _AlertsInfo({this.enabled = false, this.dailySummaryHour});
  factory _AlertsInfo.fromJson(Map<String, dynamic> json) => _$AlertsInfoFromJson(json);

@override@JsonKey() final  bool enabled;
@override final  int? dailySummaryHour;

/// Create a copy of AlertsInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertsInfoCopyWith<_AlertsInfo> get copyWith => __$AlertsInfoCopyWithImpl<_AlertsInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertsInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertsInfo&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.dailySummaryHour, dailySummaryHour) || other.dailySummaryHour == dailySummaryHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,dailySummaryHour);

@override
String toString() {
  return 'AlertsInfo(enabled: $enabled, dailySummaryHour: $dailySummaryHour)';
}


}

/// @nodoc
abstract mixin class _$AlertsInfoCopyWith<$Res> implements $AlertsInfoCopyWith<$Res> {
  factory _$AlertsInfoCopyWith(_AlertsInfo value, $Res Function(_AlertsInfo) _then) = __$AlertsInfoCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, int? dailySummaryHour
});




}
/// @nodoc
class __$AlertsInfoCopyWithImpl<$Res>
    implements _$AlertsInfoCopyWith<$Res> {
  __$AlertsInfoCopyWithImpl(this._self, this._then);

  final _AlertsInfo _self;
  final $Res Function(_AlertsInfo) _then;

/// Create a copy of AlertsInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? dailySummaryHour = freezed,}) {
  return _then(_AlertsInfo(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,dailySummaryHour: freezed == dailySummaryHour ? _self.dailySummaryHour : dailySummaryHour // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$AccountSettings {

 AccountUser get user; AccountData get data; DeletionInfo get deletion; TwoFactorInfo get twoFactor; LinkedLogin get google; LinkedLogin get apple; TelegramInfo get telegram; AlertsInfo? get alerts;
/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountSettingsCopyWith<AccountSettings> get copyWith => _$AccountSettingsCopyWithImpl<AccountSettings>(this as AccountSettings, _$identity);

  /// Serializes this AccountSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSettings&&(identical(other.user, user) || other.user == user)&&(identical(other.data, data) || other.data == data)&&(identical(other.deletion, deletion) || other.deletion == deletion)&&(identical(other.twoFactor, twoFactor) || other.twoFactor == twoFactor)&&(identical(other.google, google) || other.google == google)&&(identical(other.apple, apple) || other.apple == apple)&&(identical(other.telegram, telegram) || other.telegram == telegram)&&(identical(other.alerts, alerts) || other.alerts == alerts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,data,deletion,twoFactor,google,apple,telegram,alerts);

@override
String toString() {
  return 'AccountSettings(user: $user, data: $data, deletion: $deletion, twoFactor: $twoFactor, google: $google, apple: $apple, telegram: $telegram, alerts: $alerts)';
}


}

/// @nodoc
abstract mixin class $AccountSettingsCopyWith<$Res>  {
  factory $AccountSettingsCopyWith(AccountSettings value, $Res Function(AccountSettings) _then) = _$AccountSettingsCopyWithImpl;
@useResult
$Res call({
 AccountUser user, AccountData data, DeletionInfo deletion, TwoFactorInfo twoFactor, LinkedLogin google, LinkedLogin apple, TelegramInfo telegram, AlertsInfo? alerts
});


$AccountUserCopyWith<$Res> get user;$AccountDataCopyWith<$Res> get data;$DeletionInfoCopyWith<$Res> get deletion;$TwoFactorInfoCopyWith<$Res> get twoFactor;$LinkedLoginCopyWith<$Res> get google;$LinkedLoginCopyWith<$Res> get apple;$TelegramInfoCopyWith<$Res> get telegram;$AlertsInfoCopyWith<$Res>? get alerts;

}
/// @nodoc
class _$AccountSettingsCopyWithImpl<$Res>
    implements $AccountSettingsCopyWith<$Res> {
  _$AccountSettingsCopyWithImpl(this._self, this._then);

  final AccountSettings _self;
  final $Res Function(AccountSettings) _then;

/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? data = null,Object? deletion = null,Object? twoFactor = null,Object? google = null,Object? apple = null,Object? telegram = null,Object? alerts = freezed,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AccountUser,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AccountData,deletion: null == deletion ? _self.deletion : deletion // ignore: cast_nullable_to_non_nullable
as DeletionInfo,twoFactor: null == twoFactor ? _self.twoFactor : twoFactor // ignore: cast_nullable_to_non_nullable
as TwoFactorInfo,google: null == google ? _self.google : google // ignore: cast_nullable_to_non_nullable
as LinkedLogin,apple: null == apple ? _self.apple : apple // ignore: cast_nullable_to_non_nullable
as LinkedLogin,telegram: null == telegram ? _self.telegram : telegram // ignore: cast_nullable_to_non_nullable
as TelegramInfo,alerts: freezed == alerts ? _self.alerts : alerts // ignore: cast_nullable_to_non_nullable
as AlertsInfo?,
  ));
}
/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountUserCopyWith<$Res> get user {
  
  return $AccountUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountDataCopyWith<$Res> get data {
  
  return $AccountDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeletionInfoCopyWith<$Res> get deletion {
  
  return $DeletionInfoCopyWith<$Res>(_self.deletion, (value) {
    return _then(_self.copyWith(deletion: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TwoFactorInfoCopyWith<$Res> get twoFactor {
  
  return $TwoFactorInfoCopyWith<$Res>(_self.twoFactor, (value) {
    return _then(_self.copyWith(twoFactor: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedLoginCopyWith<$Res> get google {
  
  return $LinkedLoginCopyWith<$Res>(_self.google, (value) {
    return _then(_self.copyWith(google: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedLoginCopyWith<$Res> get apple {
  
  return $LinkedLoginCopyWith<$Res>(_self.apple, (value) {
    return _then(_self.copyWith(apple: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TelegramInfoCopyWith<$Res> get telegram {
  
  return $TelegramInfoCopyWith<$Res>(_self.telegram, (value) {
    return _then(_self.copyWith(telegram: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertsInfoCopyWith<$Res>? get alerts {
    if (_self.alerts == null) {
    return null;
  }

  return $AlertsInfoCopyWith<$Res>(_self.alerts!, (value) {
    return _then(_self.copyWith(alerts: value));
  });
}
}


/// Adds pattern-matching-related methods to [AccountSettings].
extension AccountSettingsPatterns on AccountSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountSettings value)  $default,){
final _that = this;
switch (_that) {
case _AccountSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AccountSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AccountUser user,  AccountData data,  DeletionInfo deletion,  TwoFactorInfo twoFactor,  LinkedLogin google,  LinkedLogin apple,  TelegramInfo telegram,  AlertsInfo? alerts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountSettings() when $default != null:
return $default(_that.user,_that.data,_that.deletion,_that.twoFactor,_that.google,_that.apple,_that.telegram,_that.alerts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AccountUser user,  AccountData data,  DeletionInfo deletion,  TwoFactorInfo twoFactor,  LinkedLogin google,  LinkedLogin apple,  TelegramInfo telegram,  AlertsInfo? alerts)  $default,) {final _that = this;
switch (_that) {
case _AccountSettings():
return $default(_that.user,_that.data,_that.deletion,_that.twoFactor,_that.google,_that.apple,_that.telegram,_that.alerts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AccountUser user,  AccountData data,  DeletionInfo deletion,  TwoFactorInfo twoFactor,  LinkedLogin google,  LinkedLogin apple,  TelegramInfo telegram,  AlertsInfo? alerts)?  $default,) {final _that = this;
switch (_that) {
case _AccountSettings() when $default != null:
return $default(_that.user,_that.data,_that.deletion,_that.twoFactor,_that.google,_that.apple,_that.telegram,_that.alerts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccountSettings implements AccountSettings {
  const _AccountSettings({required this.user, this.data = const AccountData(), this.deletion = const DeletionInfo(), this.twoFactor = const TwoFactorInfo(), this.google = const LinkedLogin(), this.apple = const LinkedLogin(), this.telegram = const TelegramInfo(), this.alerts});
  factory _AccountSettings.fromJson(Map<String, dynamic> json) => _$AccountSettingsFromJson(json);

@override final  AccountUser user;
@override@JsonKey() final  AccountData data;
@override@JsonKey() final  DeletionInfo deletion;
@override@JsonKey() final  TwoFactorInfo twoFactor;
@override@JsonKey() final  LinkedLogin google;
@override@JsonKey() final  LinkedLogin apple;
@override@JsonKey() final  TelegramInfo telegram;
@override final  AlertsInfo? alerts;

/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountSettingsCopyWith<_AccountSettings> get copyWith => __$AccountSettingsCopyWithImpl<_AccountSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountSettings&&(identical(other.user, user) || other.user == user)&&(identical(other.data, data) || other.data == data)&&(identical(other.deletion, deletion) || other.deletion == deletion)&&(identical(other.twoFactor, twoFactor) || other.twoFactor == twoFactor)&&(identical(other.google, google) || other.google == google)&&(identical(other.apple, apple) || other.apple == apple)&&(identical(other.telegram, telegram) || other.telegram == telegram)&&(identical(other.alerts, alerts) || other.alerts == alerts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,data,deletion,twoFactor,google,apple,telegram,alerts);

@override
String toString() {
  return 'AccountSettings(user: $user, data: $data, deletion: $deletion, twoFactor: $twoFactor, google: $google, apple: $apple, telegram: $telegram, alerts: $alerts)';
}


}

/// @nodoc
abstract mixin class _$AccountSettingsCopyWith<$Res> implements $AccountSettingsCopyWith<$Res> {
  factory _$AccountSettingsCopyWith(_AccountSettings value, $Res Function(_AccountSettings) _then) = __$AccountSettingsCopyWithImpl;
@override @useResult
$Res call({
 AccountUser user, AccountData data, DeletionInfo deletion, TwoFactorInfo twoFactor, LinkedLogin google, LinkedLogin apple, TelegramInfo telegram, AlertsInfo? alerts
});


@override $AccountUserCopyWith<$Res> get user;@override $AccountDataCopyWith<$Res> get data;@override $DeletionInfoCopyWith<$Res> get deletion;@override $TwoFactorInfoCopyWith<$Res> get twoFactor;@override $LinkedLoginCopyWith<$Res> get google;@override $LinkedLoginCopyWith<$Res> get apple;@override $TelegramInfoCopyWith<$Res> get telegram;@override $AlertsInfoCopyWith<$Res>? get alerts;

}
/// @nodoc
class __$AccountSettingsCopyWithImpl<$Res>
    implements _$AccountSettingsCopyWith<$Res> {
  __$AccountSettingsCopyWithImpl(this._self, this._then);

  final _AccountSettings _self;
  final $Res Function(_AccountSettings) _then;

/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? data = null,Object? deletion = null,Object? twoFactor = null,Object? google = null,Object? apple = null,Object? telegram = null,Object? alerts = freezed,}) {
  return _then(_AccountSettings(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AccountUser,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AccountData,deletion: null == deletion ? _self.deletion : deletion // ignore: cast_nullable_to_non_nullable
as DeletionInfo,twoFactor: null == twoFactor ? _self.twoFactor : twoFactor // ignore: cast_nullable_to_non_nullable
as TwoFactorInfo,google: null == google ? _self.google : google // ignore: cast_nullable_to_non_nullable
as LinkedLogin,apple: null == apple ? _self.apple : apple // ignore: cast_nullable_to_non_nullable
as LinkedLogin,telegram: null == telegram ? _self.telegram : telegram // ignore: cast_nullable_to_non_nullable
as TelegramInfo,alerts: freezed == alerts ? _self.alerts : alerts // ignore: cast_nullable_to_non_nullable
as AlertsInfo?,
  ));
}

/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountUserCopyWith<$Res> get user {
  
  return $AccountUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountDataCopyWith<$Res> get data {
  
  return $AccountDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeletionInfoCopyWith<$Res> get deletion {
  
  return $DeletionInfoCopyWith<$Res>(_self.deletion, (value) {
    return _then(_self.copyWith(deletion: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TwoFactorInfoCopyWith<$Res> get twoFactor {
  
  return $TwoFactorInfoCopyWith<$Res>(_self.twoFactor, (value) {
    return _then(_self.copyWith(twoFactor: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedLoginCopyWith<$Res> get google {
  
  return $LinkedLoginCopyWith<$Res>(_self.google, (value) {
    return _then(_self.copyWith(google: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkedLoginCopyWith<$Res> get apple {
  
  return $LinkedLoginCopyWith<$Res>(_self.apple, (value) {
    return _then(_self.copyWith(apple: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TelegramInfoCopyWith<$Res> get telegram {
  
  return $TelegramInfoCopyWith<$Res>(_self.telegram, (value) {
    return _then(_self.copyWith(telegram: value));
  });
}/// Create a copy of AccountSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertsInfoCopyWith<$Res>? get alerts {
    if (_self.alerts == null) {
    return null;
  }

  return $AlertsInfoCopyWith<$Res>(_self.alerts!, (value) {
    return _then(_self.copyWith(alerts: value));
  });
}
}


/// @nodoc
mixin _$TwoFactorSetup {

 String get secret; String? get secretFormatted; String get otpauthUri; String get setupToken; DateTime? get expiresAt;
/// Create a copy of TwoFactorSetup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TwoFactorSetupCopyWith<TwoFactorSetup> get copyWith => _$TwoFactorSetupCopyWithImpl<TwoFactorSetup>(this as TwoFactorSetup, _$identity);

  /// Serializes this TwoFactorSetup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TwoFactorSetup&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.secretFormatted, secretFormatted) || other.secretFormatted == secretFormatted)&&(identical(other.otpauthUri, otpauthUri) || other.otpauthUri == otpauthUri)&&(identical(other.setupToken, setupToken) || other.setupToken == setupToken)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,secret,secretFormatted,otpauthUri,setupToken,expiresAt);



}

/// @nodoc
abstract mixin class $TwoFactorSetupCopyWith<$Res>  {
  factory $TwoFactorSetupCopyWith(TwoFactorSetup value, $Res Function(TwoFactorSetup) _then) = _$TwoFactorSetupCopyWithImpl;
@useResult
$Res call({
 String secret, String? secretFormatted, String otpauthUri, String setupToken, DateTime? expiresAt
});




}
/// @nodoc
class _$TwoFactorSetupCopyWithImpl<$Res>
    implements $TwoFactorSetupCopyWith<$Res> {
  _$TwoFactorSetupCopyWithImpl(this._self, this._then);

  final TwoFactorSetup _self;
  final $Res Function(TwoFactorSetup) _then;

/// Create a copy of TwoFactorSetup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = null,Object? secretFormatted = freezed,Object? otpauthUri = null,Object? setupToken = null,Object? expiresAt = freezed,}) {
  return _then(_self.copyWith(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,secretFormatted: freezed == secretFormatted ? _self.secretFormatted : secretFormatted // ignore: cast_nullable_to_non_nullable
as String?,otpauthUri: null == otpauthUri ? _self.otpauthUri : otpauthUri // ignore: cast_nullable_to_non_nullable
as String,setupToken: null == setupToken ? _self.setupToken : setupToken // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TwoFactorSetup].
extension TwoFactorSetupPatterns on TwoFactorSetup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TwoFactorSetup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TwoFactorSetup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TwoFactorSetup value)  $default,){
final _that = this;
switch (_that) {
case _TwoFactorSetup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TwoFactorSetup value)?  $default,){
final _that = this;
switch (_that) {
case _TwoFactorSetup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String secret,  String? secretFormatted,  String otpauthUri,  String setupToken,  DateTime? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TwoFactorSetup() when $default != null:
return $default(_that.secret,_that.secretFormatted,_that.otpauthUri,_that.setupToken,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String secret,  String? secretFormatted,  String otpauthUri,  String setupToken,  DateTime? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _TwoFactorSetup():
return $default(_that.secret,_that.secretFormatted,_that.otpauthUri,_that.setupToken,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String secret,  String? secretFormatted,  String otpauthUri,  String setupToken,  DateTime? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _TwoFactorSetup() when $default != null:
return $default(_that.secret,_that.secretFormatted,_that.otpauthUri,_that.setupToken,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TwoFactorSetup implements TwoFactorSetup {
  const _TwoFactorSetup({required this.secret, this.secretFormatted, required this.otpauthUri, required this.setupToken, this.expiresAt});
  factory _TwoFactorSetup.fromJson(Map<String, dynamic> json) => _$TwoFactorSetupFromJson(json);

@override final  String secret;
@override final  String? secretFormatted;
@override final  String otpauthUri;
@override final  String setupToken;
@override final  DateTime? expiresAt;

/// Create a copy of TwoFactorSetup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TwoFactorSetupCopyWith<_TwoFactorSetup> get copyWith => __$TwoFactorSetupCopyWithImpl<_TwoFactorSetup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TwoFactorSetupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TwoFactorSetup&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.secretFormatted, secretFormatted) || other.secretFormatted == secretFormatted)&&(identical(other.otpauthUri, otpauthUri) || other.otpauthUri == otpauthUri)&&(identical(other.setupToken, setupToken) || other.setupToken == setupToken)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,secret,secretFormatted,otpauthUri,setupToken,expiresAt);



}

/// @nodoc
abstract mixin class _$TwoFactorSetupCopyWith<$Res> implements $TwoFactorSetupCopyWith<$Res> {
  factory _$TwoFactorSetupCopyWith(_TwoFactorSetup value, $Res Function(_TwoFactorSetup) _then) = __$TwoFactorSetupCopyWithImpl;
@override @useResult
$Res call({
 String secret, String? secretFormatted, String otpauthUri, String setupToken, DateTime? expiresAt
});




}
/// @nodoc
class __$TwoFactorSetupCopyWithImpl<$Res>
    implements _$TwoFactorSetupCopyWith<$Res> {
  __$TwoFactorSetupCopyWithImpl(this._self, this._then);

  final _TwoFactorSetup _self;
  final $Res Function(_TwoFactorSetup) _then;

/// Create a copy of TwoFactorSetup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = null,Object? secretFormatted = freezed,Object? otpauthUri = null,Object? setupToken = null,Object? expiresAt = freezed,}) {
  return _then(_TwoFactorSetup(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,secretFormatted: freezed == secretFormatted ? _self.secretFormatted : secretFormatted // ignore: cast_nullable_to_non_nullable
as String?,otpauthUri: null == otpauthUri ? _self.otpauthUri : otpauthUri // ignore: cast_nullable_to_non_nullable
as String,setupToken: null == setupToken ? _self.setupToken : setupToken // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$RoleOption {

 String get key; String get label; String? get description;
/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleOptionCopyWith<RoleOption> get copyWith => _$RoleOptionCopyWithImpl<RoleOption>(this as RoleOption, _$identity);

  /// Serializes this RoleOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoleOption&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,description);

@override
String toString() {
  return 'RoleOption(key: $key, label: $label, description: $description)';
}


}

/// @nodoc
abstract mixin class $RoleOptionCopyWith<$Res>  {
  factory $RoleOptionCopyWith(RoleOption value, $Res Function(RoleOption) _then) = _$RoleOptionCopyWithImpl;
@useResult
$Res call({
 String key, String label, String? description
});




}
/// @nodoc
class _$RoleOptionCopyWithImpl<$Res>
    implements $RoleOptionCopyWith<$Res> {
  _$RoleOptionCopyWithImpl(this._self, this._then);

  final RoleOption _self;
  final $Res Function(RoleOption) _then;

/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? description = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RoleOption].
extension RoleOptionPatterns on RoleOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoleOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoleOption value)  $default,){
final _that = this;
switch (_that) {
case _RoleOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoleOption value)?  $default,){
final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
return $default(_that.key,_that.label,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String? description)  $default,) {final _that = this;
switch (_that) {
case _RoleOption():
return $default(_that.key,_that.label,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _RoleOption() when $default != null:
return $default(_that.key,_that.label,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoleOption implements RoleOption {
  const _RoleOption({required this.key, this.label = '', this.description});
  factory _RoleOption.fromJson(Map<String, dynamic> json) => _$RoleOptionFromJson(json);

@override final  String key;
@override@JsonKey() final  String label;
@override final  String? description;

/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoleOptionCopyWith<_RoleOption> get copyWith => __$RoleOptionCopyWithImpl<_RoleOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoleOptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoleOption&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,description);

@override
String toString() {
  return 'RoleOption(key: $key, label: $label, description: $description)';
}


}

/// @nodoc
abstract mixin class _$RoleOptionCopyWith<$Res> implements $RoleOptionCopyWith<$Res> {
  factory _$RoleOptionCopyWith(_RoleOption value, $Res Function(_RoleOption) _then) = __$RoleOptionCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String? description
});




}
/// @nodoc
class __$RoleOptionCopyWithImpl<$Res>
    implements _$RoleOptionCopyWith<$Res> {
  __$RoleOptionCopyWithImpl(this._self, this._then);

  final _RoleOption _self;
  final $Res Function(_RoleOption) _then;

/// Create a copy of RoleOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? description = freezed,}) {
  return _then(_RoleOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AdminAccess {

 int get id; String get username; String? get email; bool get isSuperuser; String? get role; String? get roleLabel; bool get isActive; DateTime? get lastLoginAt; DateTime? get createdAt; bool get isMe; bool get canToggle;
/// Create a copy of AdminAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminAccessCopyWith<AdminAccess> get copyWith => _$AdminAccessCopyWithImpl<AdminAccess>(this as AdminAccess, _$identity);

  /// Serializes this AdminAccess to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccess&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.role, role) || other.role == role)&&(identical(other.roleLabel, roleLabel) || other.roleLabel == roleLabel)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMe, isMe) || other.isMe == isMe)&&(identical(other.canToggle, canToggle) || other.canToggle == canToggle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,isSuperuser,role,roleLabel,isActive,lastLoginAt,createdAt,isMe,canToggle);

@override
String toString() {
  return 'AdminAccess(id: $id, username: $username, email: $email, isSuperuser: $isSuperuser, role: $role, roleLabel: $roleLabel, isActive: $isActive, lastLoginAt: $lastLoginAt, createdAt: $createdAt, isMe: $isMe, canToggle: $canToggle)';
}


}

/// @nodoc
abstract mixin class $AdminAccessCopyWith<$Res>  {
  factory $AdminAccessCopyWith(AdminAccess value, $Res Function(AdminAccess) _then) = _$AdminAccessCopyWithImpl;
@useResult
$Res call({
 int id, String username, String? email, bool isSuperuser, String? role, String? roleLabel, bool isActive, DateTime? lastLoginAt, DateTime? createdAt, bool isMe, bool canToggle
});




}
/// @nodoc
class _$AdminAccessCopyWithImpl<$Res>
    implements $AdminAccessCopyWith<$Res> {
  _$AdminAccessCopyWithImpl(this._self, this._then);

  final AdminAccess _self;
  final $Res Function(AdminAccess) _then;

/// Create a copy of AdminAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? isSuperuser = null,Object? role = freezed,Object? roleLabel = freezed,Object? isActive = null,Object? lastLoginAt = freezed,Object? createdAt = freezed,Object? isMe = null,Object? canToggle = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,roleLabel: freezed == roleLabel ? _self.roleLabel : roleLabel // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,canToggle: null == canToggle ? _self.canToggle : canToggle // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminAccess].
extension AdminAccessPatterns on AdminAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminAccess value)  $default,){
final _that = this;
switch (_that) {
case _AdminAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminAccess value)?  $default,){
final _that = this;
switch (_that) {
case _AdminAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  bool isSuperuser,  String? role,  String? roleLabel,  bool isActive,  DateTime? lastLoginAt,  DateTime? createdAt,  bool isMe,  bool canToggle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminAccess() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.role,_that.roleLabel,_that.isActive,_that.lastLoginAt,_that.createdAt,_that.isMe,_that.canToggle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  bool isSuperuser,  String? role,  String? roleLabel,  bool isActive,  DateTime? lastLoginAt,  DateTime? createdAt,  bool isMe,  bool canToggle)  $default,) {final _that = this;
switch (_that) {
case _AdminAccess():
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.role,_that.roleLabel,_that.isActive,_that.lastLoginAt,_that.createdAt,_that.isMe,_that.canToggle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String? email,  bool isSuperuser,  String? role,  String? roleLabel,  bool isActive,  DateTime? lastLoginAt,  DateTime? createdAt,  bool isMe,  bool canToggle)?  $default,) {final _that = this;
switch (_that) {
case _AdminAccess() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.isSuperuser,_that.role,_that.roleLabel,_that.isActive,_that.lastLoginAt,_that.createdAt,_that.isMe,_that.canToggle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminAccess implements AdminAccess {
  const _AdminAccess({required this.id, this.username = '', this.email, this.isSuperuser = false, this.role, this.roleLabel, this.isActive = true, this.lastLoginAt, this.createdAt, this.isMe = false, this.canToggle = false});
  factory _AdminAccess.fromJson(Map<String, dynamic> json) => _$AdminAccessFromJson(json);

@override final  int id;
@override@JsonKey() final  String username;
@override final  String? email;
@override@JsonKey() final  bool isSuperuser;
@override final  String? role;
@override final  String? roleLabel;
@override@JsonKey() final  bool isActive;
@override final  DateTime? lastLoginAt;
@override final  DateTime? createdAt;
@override@JsonKey() final  bool isMe;
@override@JsonKey() final  bool canToggle;

/// Create a copy of AdminAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminAccessCopyWith<_AdminAccess> get copyWith => __$AdminAccessCopyWithImpl<_AdminAccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminAccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminAccess&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.isSuperuser, isSuperuser) || other.isSuperuser == isSuperuser)&&(identical(other.role, role) || other.role == role)&&(identical(other.roleLabel, roleLabel) || other.roleLabel == roleLabel)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMe, isMe) || other.isMe == isMe)&&(identical(other.canToggle, canToggle) || other.canToggle == canToggle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,email,isSuperuser,role,roleLabel,isActive,lastLoginAt,createdAt,isMe,canToggle);

@override
String toString() {
  return 'AdminAccess(id: $id, username: $username, email: $email, isSuperuser: $isSuperuser, role: $role, roleLabel: $roleLabel, isActive: $isActive, lastLoginAt: $lastLoginAt, createdAt: $createdAt, isMe: $isMe, canToggle: $canToggle)';
}


}

/// @nodoc
abstract mixin class _$AdminAccessCopyWith<$Res> implements $AdminAccessCopyWith<$Res> {
  factory _$AdminAccessCopyWith(_AdminAccess value, $Res Function(_AdminAccess) _then) = __$AdminAccessCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String? email, bool isSuperuser, String? role, String? roleLabel, bool isActive, DateTime? lastLoginAt, DateTime? createdAt, bool isMe, bool canToggle
});




}
/// @nodoc
class __$AdminAccessCopyWithImpl<$Res>
    implements _$AdminAccessCopyWith<$Res> {
  __$AdminAccessCopyWithImpl(this._self, this._then);

  final _AdminAccess _self;
  final $Res Function(_AdminAccess) _then;

/// Create a copy of AdminAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? isSuperuser = null,Object? role = freezed,Object? roleLabel = freezed,Object? isActive = null,Object? lastLoginAt = freezed,Object? createdAt = freezed,Object? isMe = null,Object? canToggle = null,}) {
  return _then(_AdminAccess(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isSuperuser: null == isSuperuser ? _self.isSuperuser : isSuperuser // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,roleLabel: freezed == roleLabel ? _self.roleLabel : roleLabel // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isMe: null == isMe ? _self.isMe : isMe // ignore: cast_nullable_to_non_nullable
as bool,canToggle: null == canToggle ? _self.canToggle : canToggle // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AdminsResponse {

 List<AdminAccess> get items; List<RoleOption> get roles; String? get passwordRule; String? get usernameRule;
/// Create a copy of AdminsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminsResponseCopyWith<AdminsResponse> get copyWith => _$AdminsResponseCopyWithImpl<AdminsResponse>(this as AdminsResponse, _$identity);

  /// Serializes this AdminsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminsResponse&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.passwordRule, passwordRule) || other.passwordRule == passwordRule)&&(identical(other.usernameRule, usernameRule) || other.usernameRule == usernameRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(roles),passwordRule,usernameRule);

@override
String toString() {
  return 'AdminsResponse(items: $items, roles: $roles, passwordRule: $passwordRule, usernameRule: $usernameRule)';
}


}

/// @nodoc
abstract mixin class $AdminsResponseCopyWith<$Res>  {
  factory $AdminsResponseCopyWith(AdminsResponse value, $Res Function(AdminsResponse) _then) = _$AdminsResponseCopyWithImpl;
@useResult
$Res call({
 List<AdminAccess> items, List<RoleOption> roles, String? passwordRule, String? usernameRule
});




}
/// @nodoc
class _$AdminsResponseCopyWithImpl<$Res>
    implements $AdminsResponseCopyWith<$Res> {
  _$AdminsResponseCopyWithImpl(this._self, this._then);

  final AdminsResponse _self;
  final $Res Function(AdminsResponse) _then;

/// Create a copy of AdminsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? roles = null,Object? passwordRule = freezed,Object? usernameRule = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AdminAccess>,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<RoleOption>,passwordRule: freezed == passwordRule ? _self.passwordRule : passwordRule // ignore: cast_nullable_to_non_nullable
as String?,usernameRule: freezed == usernameRule ? _self.usernameRule : usernameRule // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminsResponse].
extension AdminsResponsePatterns on AdminsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminsResponse value)  $default,){
final _that = this;
switch (_that) {
case _AdminsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AdminsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AdminAccess> items,  List<RoleOption> roles,  String? passwordRule,  String? usernameRule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminsResponse() when $default != null:
return $default(_that.items,_that.roles,_that.passwordRule,_that.usernameRule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AdminAccess> items,  List<RoleOption> roles,  String? passwordRule,  String? usernameRule)  $default,) {final _that = this;
switch (_that) {
case _AdminsResponse():
return $default(_that.items,_that.roles,_that.passwordRule,_that.usernameRule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AdminAccess> items,  List<RoleOption> roles,  String? passwordRule,  String? usernameRule)?  $default,) {final _that = this;
switch (_that) {
case _AdminsResponse() when $default != null:
return $default(_that.items,_that.roles,_that.passwordRule,_that.usernameRule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminsResponse implements AdminsResponse {
  const _AdminsResponse({final  List<AdminAccess> items = const <AdminAccess>[], final  List<RoleOption> roles = const <RoleOption>[], this.passwordRule, this.usernameRule}): _items = items,_roles = roles;
  factory _AdminsResponse.fromJson(Map<String, dynamic> json) => _$AdminsResponseFromJson(json);

 final  List<AdminAccess> _items;
@override@JsonKey() List<AdminAccess> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<RoleOption> _roles;
@override@JsonKey() List<RoleOption> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override final  String? passwordRule;
@override final  String? usernameRule;

/// Create a copy of AdminsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminsResponseCopyWith<_AdminsResponse> get copyWith => __$AdminsResponseCopyWithImpl<_AdminsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminsResponse&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.passwordRule, passwordRule) || other.passwordRule == passwordRule)&&(identical(other.usernameRule, usernameRule) || other.usernameRule == usernameRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_roles),passwordRule,usernameRule);

@override
String toString() {
  return 'AdminsResponse(items: $items, roles: $roles, passwordRule: $passwordRule, usernameRule: $usernameRule)';
}


}

/// @nodoc
abstract mixin class _$AdminsResponseCopyWith<$Res> implements $AdminsResponseCopyWith<$Res> {
  factory _$AdminsResponseCopyWith(_AdminsResponse value, $Res Function(_AdminsResponse) _then) = __$AdminsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<AdminAccess> items, List<RoleOption> roles, String? passwordRule, String? usernameRule
});




}
/// @nodoc
class __$AdminsResponseCopyWithImpl<$Res>
    implements _$AdminsResponseCopyWith<$Res> {
  __$AdminsResponseCopyWithImpl(this._self, this._then);

  final _AdminsResponse _self;
  final $Res Function(_AdminsResponse) _then;

/// Create a copy of AdminsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? roles = null,Object? passwordRule = freezed,Object? usernameRule = freezed,}) {
  return _then(_AdminsResponse(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AdminAccess>,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<RoleOption>,passwordRule: freezed == passwordRule ? _self.passwordRule : passwordRule // ignore: cast_nullable_to_non_nullable
as String?,usernameRule: freezed == usernameRule ? _self.usernameRule : usernameRule // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
