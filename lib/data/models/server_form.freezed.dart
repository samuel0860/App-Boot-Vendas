// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_form.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FieldOption {

@JsonKey(fromJson: stringOrNull) String? get value; String get label; String? get description;
/// Create a copy of FieldOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldOptionCopyWith<FieldOption> get copyWith => _$FieldOptionCopyWithImpl<FieldOption>(this as FieldOption, _$identity);

  /// Serializes this FieldOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldOption&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,label,description);

@override
String toString() {
  return 'FieldOption(value: $value, label: $label, description: $description)';
}


}

/// @nodoc
abstract mixin class $FieldOptionCopyWith<$Res>  {
  factory $FieldOptionCopyWith(FieldOption value, $Res Function(FieldOption) _then) = _$FieldOptionCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: stringOrNull) String? value, String label, String? description
});




}
/// @nodoc
class _$FieldOptionCopyWithImpl<$Res>
    implements $FieldOptionCopyWith<$Res> {
  _$FieldOptionCopyWithImpl(this._self, this._then);

  final FieldOption _self;
  final $Res Function(FieldOption) _then;

/// Create a copy of FieldOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? label = null,Object? description = freezed,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FieldOption].
extension FieldOptionPatterns on FieldOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldOption value)  $default,){
final _that = this;
switch (_that) {
case _FieldOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldOption value)?  $default,){
final _that = this;
switch (_that) {
case _FieldOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrNull)  String? value,  String label,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldOption() when $default != null:
return $default(_that.value,_that.label,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: stringOrNull)  String? value,  String label,  String? description)  $default,) {final _that = this;
switch (_that) {
case _FieldOption():
return $default(_that.value,_that.label,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: stringOrNull)  String? value,  String label,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _FieldOption() when $default != null:
return $default(_that.value,_that.label,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FieldOption implements FieldOption {
  const _FieldOption({@JsonKey(fromJson: stringOrNull) this.value, this.label = '', this.description});
  factory _FieldOption.fromJson(Map<String, dynamic> json) => _$FieldOptionFromJson(json);

@override@JsonKey(fromJson: stringOrNull) final  String? value;
@override@JsonKey() final  String label;
@override final  String? description;

/// Create a copy of FieldOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldOptionCopyWith<_FieldOption> get copyWith => __$FieldOptionCopyWithImpl<_FieldOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FieldOptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldOption&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,label,description);

@override
String toString() {
  return 'FieldOption(value: $value, label: $label, description: $description)';
}


}

/// @nodoc
abstract mixin class _$FieldOptionCopyWith<$Res> implements $FieldOptionCopyWith<$Res> {
  factory _$FieldOptionCopyWith(_FieldOption value, $Res Function(_FieldOption) _then) = __$FieldOptionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: stringOrNull) String? value, String label, String? description
});




}
/// @nodoc
class __$FieldOptionCopyWithImpl<$Res>
    implements _$FieldOptionCopyWith<$Res> {
  __$FieldOptionCopyWithImpl(this._self, this._then);

  final _FieldOption _self;
  final $Res Function(_FieldOption) _then;

/// Create a copy of FieldOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? label = null,Object? description = freezed,}) {
  return _then(_FieldOption(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ServerField {

 String get key; String get label;/// text, secret, url, number, select, bool, textarea...
 String get type; int? get maxLength; String? get keyboard; String? get placeholder; String? get hint;@JsonKey(fromJson: _anyValue) Object? get value; bool get saved; String? get mask; bool get required; List<FieldOption> get options;
/// Create a copy of ServerField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerFieldCopyWith<ServerField> get copyWith => _$ServerFieldCopyWithImpl<ServerField>(this as ServerField, _$identity);

  /// Serializes this ServerField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerField&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength)&&(identical(other.keyboard, keyboard) || other.keyboard == keyboard)&&(identical(other.placeholder, placeholder) || other.placeholder == placeholder)&&(identical(other.hint, hint) || other.hint == hint)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.mask, mask) || other.mask == mask)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other.options, options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,type,maxLength,keyboard,placeholder,hint,const DeepCollectionEquality().hash(value),saved,mask,required,const DeepCollectionEquality().hash(options));

@override
String toString() {
  return 'ServerField(key: $key, label: $label, type: $type, maxLength: $maxLength, keyboard: $keyboard, placeholder: $placeholder, hint: $hint, value: $value, saved: $saved, mask: $mask, required: $required, options: $options)';
}


}

/// @nodoc
abstract mixin class $ServerFieldCopyWith<$Res>  {
  factory $ServerFieldCopyWith(ServerField value, $Res Function(ServerField) _then) = _$ServerFieldCopyWithImpl;
@useResult
$Res call({
 String key, String label, String type, int? maxLength, String? keyboard, String? placeholder, String? hint,@JsonKey(fromJson: _anyValue) Object? value, bool saved, String? mask, bool required, List<FieldOption> options
});




}
/// @nodoc
class _$ServerFieldCopyWithImpl<$Res>
    implements $ServerFieldCopyWith<$Res> {
  _$ServerFieldCopyWithImpl(this._self, this._then);

  final ServerField _self;
  final $Res Function(ServerField) _then;

/// Create a copy of ServerField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? type = null,Object? maxLength = freezed,Object? keyboard = freezed,Object? placeholder = freezed,Object? hint = freezed,Object? value = freezed,Object? saved = null,Object? mask = freezed,Object? required = null,Object? options = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,keyboard: freezed == keyboard ? _self.keyboard : keyboard // ignore: cast_nullable_to_non_nullable
as String?,placeholder: freezed == placeholder ? _self.placeholder : placeholder // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value ,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,mask: freezed == mask ? _self.mask : mask // ignore: cast_nullable_to_non_nullable
as String?,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<FieldOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerField].
extension ServerFieldPatterns on ServerField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerField() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerField value)  $default,){
final _that = this;
switch (_that) {
case _ServerField():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerField value)?  $default,){
final _that = this;
switch (_that) {
case _ServerField() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String type,  int? maxLength,  String? keyboard,  String? placeholder,  String? hint, @JsonKey(fromJson: _anyValue)  Object? value,  bool saved,  String? mask,  bool required,  List<FieldOption> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerField() when $default != null:
return $default(_that.key,_that.label,_that.type,_that.maxLength,_that.keyboard,_that.placeholder,_that.hint,_that.value,_that.saved,_that.mask,_that.required,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String type,  int? maxLength,  String? keyboard,  String? placeholder,  String? hint, @JsonKey(fromJson: _anyValue)  Object? value,  bool saved,  String? mask,  bool required,  List<FieldOption> options)  $default,) {final _that = this;
switch (_that) {
case _ServerField():
return $default(_that.key,_that.label,_that.type,_that.maxLength,_that.keyboard,_that.placeholder,_that.hint,_that.value,_that.saved,_that.mask,_that.required,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String type,  int? maxLength,  String? keyboard,  String? placeholder,  String? hint, @JsonKey(fromJson: _anyValue)  Object? value,  bool saved,  String? mask,  bool required,  List<FieldOption> options)?  $default,) {final _that = this;
switch (_that) {
case _ServerField() when $default != null:
return $default(_that.key,_that.label,_that.type,_that.maxLength,_that.keyboard,_that.placeholder,_that.hint,_that.value,_that.saved,_that.mask,_that.required,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerField extends ServerField {
  const _ServerField({required this.key, this.label = '', this.type = 'text', this.maxLength, this.keyboard, this.placeholder, this.hint, @JsonKey(fromJson: _anyValue) this.value, this.saved = false, this.mask, this.required = false, final  List<FieldOption> options = const <FieldOption>[]}): _options = options,super._();
  factory _ServerField.fromJson(Map<String, dynamic> json) => _$ServerFieldFromJson(json);

@override final  String key;
@override@JsonKey() final  String label;
/// text, secret, url, number, select, bool, textarea...
@override@JsonKey() final  String type;
@override final  int? maxLength;
@override final  String? keyboard;
@override final  String? placeholder;
@override final  String? hint;
@override@JsonKey(fromJson: _anyValue) final  Object? value;
@override@JsonKey() final  bool saved;
@override final  String? mask;
@override@JsonKey() final  bool required;
 final  List<FieldOption> _options;
@override@JsonKey() List<FieldOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of ServerField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerFieldCopyWith<_ServerField> get copyWith => __$ServerFieldCopyWithImpl<_ServerField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerFieldToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerField&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength)&&(identical(other.keyboard, keyboard) || other.keyboard == keyboard)&&(identical(other.placeholder, placeholder) || other.placeholder == placeholder)&&(identical(other.hint, hint) || other.hint == hint)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.mask, mask) || other.mask == mask)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other._options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,type,maxLength,keyboard,placeholder,hint,const DeepCollectionEquality().hash(value),saved,mask,required,const DeepCollectionEquality().hash(_options));

@override
String toString() {
  return 'ServerField(key: $key, label: $label, type: $type, maxLength: $maxLength, keyboard: $keyboard, placeholder: $placeholder, hint: $hint, value: $value, saved: $saved, mask: $mask, required: $required, options: $options)';
}


}

/// @nodoc
abstract mixin class _$ServerFieldCopyWith<$Res> implements $ServerFieldCopyWith<$Res> {
  factory _$ServerFieldCopyWith(_ServerField value, $Res Function(_ServerField) _then) = __$ServerFieldCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String type, int? maxLength, String? keyboard, String? placeholder, String? hint,@JsonKey(fromJson: _anyValue) Object? value, bool saved, String? mask, bool required, List<FieldOption> options
});




}
/// @nodoc
class __$ServerFieldCopyWithImpl<$Res>
    implements _$ServerFieldCopyWith<$Res> {
  __$ServerFieldCopyWithImpl(this._self, this._then);

  final _ServerField _self;
  final $Res Function(_ServerField) _then;

/// Create a copy of ServerField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? type = null,Object? maxLength = freezed,Object? keyboard = freezed,Object? placeholder = freezed,Object? hint = freezed,Object? value = freezed,Object? saved = null,Object? mask = freezed,Object? required = null,Object? options = null,}) {
  return _then(_ServerField(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,keyboard: freezed == keyboard ? _self.keyboard : keyboard // ignore: cast_nullable_to_non_nullable
as String?,placeholder: freezed == placeholder ? _self.placeholder : placeholder // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value ,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,mask: freezed == mask ? _self.mask : mask // ignore: cast_nullable_to_non_nullable
as String?,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<FieldOption>,
  ));
}


}

// dart format on
