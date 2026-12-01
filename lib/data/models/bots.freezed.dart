// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bots.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BotSetupStep {

 String get label; bool get done; bool get optional;
/// Create a copy of BotSetupStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BotSetupStepCopyWith<BotSetupStep> get copyWith => _$BotSetupStepCopyWithImpl<BotSetupStep>(this as BotSetupStep, _$identity);

  /// Serializes this BotSetupStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BotSetupStep&&(identical(other.label, label) || other.label == label)&&(identical(other.done, done) || other.done == done)&&(identical(other.optional, optional) || other.optional == optional));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,done,optional);

@override
String toString() {
  return 'BotSetupStep(label: $label, done: $done, optional: $optional)';
}


}

/// @nodoc
abstract mixin class $BotSetupStepCopyWith<$Res>  {
  factory $BotSetupStepCopyWith(BotSetupStep value, $Res Function(BotSetupStep) _then) = _$BotSetupStepCopyWithImpl;
@useResult
$Res call({
 String label, bool done, bool optional
});




}
/// @nodoc
class _$BotSetupStepCopyWithImpl<$Res>
    implements $BotSetupStepCopyWith<$Res> {
  _$BotSetupStepCopyWithImpl(this._self, this._then);

  final BotSetupStep _self;
  final $Res Function(BotSetupStep) _then;

/// Create a copy of BotSetupStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? done = null,Object? optional = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BotSetupStep].
extension BotSetupStepPatterns on BotSetupStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BotSetupStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BotSetupStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BotSetupStep value)  $default,){
final _that = this;
switch (_that) {
case _BotSetupStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BotSetupStep value)?  $default,){
final _that = this;
switch (_that) {
case _BotSetupStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  bool done,  bool optional)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BotSetupStep() when $default != null:
return $default(_that.label,_that.done,_that.optional);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  bool done,  bool optional)  $default,) {final _that = this;
switch (_that) {
case _BotSetupStep():
return $default(_that.label,_that.done,_that.optional);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  bool done,  bool optional)?  $default,) {final _that = this;
switch (_that) {
case _BotSetupStep() when $default != null:
return $default(_that.label,_that.done,_that.optional);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BotSetupStep implements BotSetupStep {
  const _BotSetupStep({required this.label, this.done = false, this.optional = false});
  factory _BotSetupStep.fromJson(Map<String, dynamic> json) => _$BotSetupStepFromJson(json);

@override final  String label;
@override@JsonKey() final  bool done;
@override@JsonKey() final  bool optional;

/// Create a copy of BotSetupStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BotSetupStepCopyWith<_BotSetupStep> get copyWith => __$BotSetupStepCopyWithImpl<_BotSetupStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BotSetupStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BotSetupStep&&(identical(other.label, label) || other.label == label)&&(identical(other.done, done) || other.done == done)&&(identical(other.optional, optional) || other.optional == optional));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,done,optional);

@override
String toString() {
  return 'BotSetupStep(label: $label, done: $done, optional: $optional)';
}


}

/// @nodoc
abstract mixin class _$BotSetupStepCopyWith<$Res> implements $BotSetupStepCopyWith<$Res> {
  factory _$BotSetupStepCopyWith(_BotSetupStep value, $Res Function(_BotSetupStep) _then) = __$BotSetupStepCopyWithImpl;
@override @useResult
$Res call({
 String label, bool done, bool optional
});




}
/// @nodoc
class __$BotSetupStepCopyWithImpl<$Res>
    implements _$BotSetupStepCopyWith<$Res> {
  __$BotSetupStepCopyWithImpl(this._self, this._then);

  final _BotSetupStep _self;
  final $Res Function(_BotSetupStep) _then;

/// Create a copy of BotSetupStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? done = null,Object? optional = null,}) {
  return _then(_BotSetupStep(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool,optional: null == optional ? _self.optional : optional // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BotSetup {

 int get done; int get required; List<BotSetupStep> get steps;
/// Create a copy of BotSetup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BotSetupCopyWith<BotSetup> get copyWith => _$BotSetupCopyWithImpl<BotSetup>(this as BotSetup, _$identity);

  /// Serializes this BotSetup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BotSetup&&(identical(other.done, done) || other.done == done)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other.steps, steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,done,required,const DeepCollectionEquality().hash(steps));

@override
String toString() {
  return 'BotSetup(done: $done, required: $required, steps: $steps)';
}


}

/// @nodoc
abstract mixin class $BotSetupCopyWith<$Res>  {
  factory $BotSetupCopyWith(BotSetup value, $Res Function(BotSetup) _then) = _$BotSetupCopyWithImpl;
@useResult
$Res call({
 int done, int required, List<BotSetupStep> steps
});




}
/// @nodoc
class _$BotSetupCopyWithImpl<$Res>
    implements $BotSetupCopyWith<$Res> {
  _$BotSetupCopyWithImpl(this._self, this._then);

  final BotSetup _self;
  final $Res Function(BotSetup) _then;

/// Create a copy of BotSetup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? done = null,Object? required = null,Object? steps = null,}) {
  return _then(_self.copyWith(
done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<BotSetupStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [BotSetup].
extension BotSetupPatterns on BotSetup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BotSetup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BotSetup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BotSetup value)  $default,){
final _that = this;
switch (_that) {
case _BotSetup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BotSetup value)?  $default,){
final _that = this;
switch (_that) {
case _BotSetup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int done,  int required,  List<BotSetupStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BotSetup() when $default != null:
return $default(_that.done,_that.required,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int done,  int required,  List<BotSetupStep> steps)  $default,) {final _that = this;
switch (_that) {
case _BotSetup():
return $default(_that.done,_that.required,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int done,  int required,  List<BotSetupStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _BotSetup() when $default != null:
return $default(_that.done,_that.required,_that.steps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BotSetup implements BotSetup {
  const _BotSetup({this.done = 0, this.required = 0, final  List<BotSetupStep> steps = const <BotSetupStep>[]}): _steps = steps;
  factory _BotSetup.fromJson(Map<String, dynamic> json) => _$BotSetupFromJson(json);

@override@JsonKey() final  int done;
@override@JsonKey() final  int required;
 final  List<BotSetupStep> _steps;
@override@JsonKey() List<BotSetupStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of BotSetup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BotSetupCopyWith<_BotSetup> get copyWith => __$BotSetupCopyWithImpl<_BotSetup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BotSetupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BotSetup&&(identical(other.done, done) || other.done == done)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other._steps, _steps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,done,required,const DeepCollectionEquality().hash(_steps));

@override
String toString() {
  return 'BotSetup(done: $done, required: $required, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$BotSetupCopyWith<$Res> implements $BotSetupCopyWith<$Res> {
  factory _$BotSetupCopyWith(_BotSetup value, $Res Function(_BotSetup) _then) = __$BotSetupCopyWithImpl;
@override @useResult
$Res call({
 int done, int required, List<BotSetupStep> steps
});




}
/// @nodoc
class __$BotSetupCopyWithImpl<$Res>
    implements _$BotSetupCopyWith<$Res> {
  __$BotSetupCopyWithImpl(this._self, this._then);

  final _BotSetup _self;
  final $Res Function(_BotSetup) _then;

/// Create a copy of BotSetup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? done = null,Object? required = null,Object? steps = null,}) {
  return _then(_BotSetup(
done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<BotSetupStep>,
  ));
}


}


/// @nodoc
mixin _$Bot {

 int get id; String get name; bool get isActive; String? get telegramUsername; String get level; String get levelLabel; List<String> get problems; List<String> get stores; int get telegramTargets; int get whatsappTargets;@JsonKey(name: 'posted_24h') int get posted24h;@JsonKey(name: 'whatsapp_24h') int get whatsapp24h; int get queued; int get waiting; DateTime? get lastPostAt; DateTime? get nextSearchAt; BotSetup get setup;
/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BotCopyWith<Bot> get copyWith => _$BotCopyWithImpl<Bot>(this as Bot, _$identity);

  /// Serializes this Bot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bot&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.telegramUsername, telegramUsername) || other.telegramUsername == telegramUsername)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&const DeepCollectionEquality().equals(other.problems, problems)&&const DeepCollectionEquality().equals(other.stores, stores)&&(identical(other.telegramTargets, telegramTargets) || other.telegramTargets == telegramTargets)&&(identical(other.whatsappTargets, whatsappTargets) || other.whatsappTargets == whatsappTargets)&&(identical(other.posted24h, posted24h) || other.posted24h == posted24h)&&(identical(other.whatsapp24h, whatsapp24h) || other.whatsapp24h == whatsapp24h)&&(identical(other.queued, queued) || other.queued == queued)&&(identical(other.waiting, waiting) || other.waiting == waiting)&&(identical(other.lastPostAt, lastPostAt) || other.lastPostAt == lastPostAt)&&(identical(other.nextSearchAt, nextSearchAt) || other.nextSearchAt == nextSearchAt)&&(identical(other.setup, setup) || other.setup == setup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isActive,telegramUsername,level,levelLabel,const DeepCollectionEquality().hash(problems),const DeepCollectionEquality().hash(stores),telegramTargets,whatsappTargets,posted24h,whatsapp24h,queued,waiting,lastPostAt,nextSearchAt,setup);

@override
String toString() {
  return 'Bot(id: $id, name: $name, isActive: $isActive, telegramUsername: $telegramUsername, level: $level, levelLabel: $levelLabel, problems: $problems, stores: $stores, telegramTargets: $telegramTargets, whatsappTargets: $whatsappTargets, posted24h: $posted24h, whatsapp24h: $whatsapp24h, queued: $queued, waiting: $waiting, lastPostAt: $lastPostAt, nextSearchAt: $nextSearchAt, setup: $setup)';
}


}

/// @nodoc
abstract mixin class $BotCopyWith<$Res>  {
  factory $BotCopyWith(Bot value, $Res Function(Bot) _then) = _$BotCopyWithImpl;
@useResult
$Res call({
 int id, String name, bool isActive, String? telegramUsername, String level, String levelLabel, List<String> problems, List<String> stores, int telegramTargets, int whatsappTargets,@JsonKey(name: 'posted_24h') int posted24h,@JsonKey(name: 'whatsapp_24h') int whatsapp24h, int queued, int waiting, DateTime? lastPostAt, DateTime? nextSearchAt, BotSetup setup
});


$BotSetupCopyWith<$Res> get setup;

}
/// @nodoc
class _$BotCopyWithImpl<$Res>
    implements $BotCopyWith<$Res> {
  _$BotCopyWithImpl(this._self, this._then);

  final Bot _self;
  final $Res Function(Bot) _then;

/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? isActive = null,Object? telegramUsername = freezed,Object? level = null,Object? levelLabel = null,Object? problems = null,Object? stores = null,Object? telegramTargets = null,Object? whatsappTargets = null,Object? posted24h = null,Object? whatsapp24h = null,Object? queued = null,Object? waiting = null,Object? lastPostAt = freezed,Object? nextSearchAt = freezed,Object? setup = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,telegramUsername: freezed == telegramUsername ? _self.telegramUsername : telegramUsername // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as List<String>,stores: null == stores ? _self.stores : stores // ignore: cast_nullable_to_non_nullable
as List<String>,telegramTargets: null == telegramTargets ? _self.telegramTargets : telegramTargets // ignore: cast_nullable_to_non_nullable
as int,whatsappTargets: null == whatsappTargets ? _self.whatsappTargets : whatsappTargets // ignore: cast_nullable_to_non_nullable
as int,posted24h: null == posted24h ? _self.posted24h : posted24h // ignore: cast_nullable_to_non_nullable
as int,whatsapp24h: null == whatsapp24h ? _self.whatsapp24h : whatsapp24h // ignore: cast_nullable_to_non_nullable
as int,queued: null == queued ? _self.queued : queued // ignore: cast_nullable_to_non_nullable
as int,waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as int,lastPostAt: freezed == lastPostAt ? _self.lastPostAt : lastPostAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextSearchAt: freezed == nextSearchAt ? _self.nextSearchAt : nextSearchAt // ignore: cast_nullable_to_non_nullable
as DateTime?,setup: null == setup ? _self.setup : setup // ignore: cast_nullable_to_non_nullable
as BotSetup,
  ));
}
/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BotSetupCopyWith<$Res> get setup {
  
  return $BotSetupCopyWith<$Res>(_self.setup, (value) {
    return _then(_self.copyWith(setup: value));
  });
}
}


/// Adds pattern-matching-related methods to [Bot].
extension BotPatterns on Bot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bot value)  $default,){
final _that = this;
switch (_that) {
case _Bot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bot value)?  $default,){
final _that = this;
switch (_that) {
case _Bot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  bool isActive,  String? telegramUsername,  String level,  String levelLabel,  List<String> problems,  List<String> stores,  int telegramTargets,  int whatsappTargets, @JsonKey(name: 'posted_24h')  int posted24h, @JsonKey(name: 'whatsapp_24h')  int whatsapp24h,  int queued,  int waiting,  DateTime? lastPostAt,  DateTime? nextSearchAt,  BotSetup setup)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bot() when $default != null:
return $default(_that.id,_that.name,_that.isActive,_that.telegramUsername,_that.level,_that.levelLabel,_that.problems,_that.stores,_that.telegramTargets,_that.whatsappTargets,_that.posted24h,_that.whatsapp24h,_that.queued,_that.waiting,_that.lastPostAt,_that.nextSearchAt,_that.setup);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  bool isActive,  String? telegramUsername,  String level,  String levelLabel,  List<String> problems,  List<String> stores,  int telegramTargets,  int whatsappTargets, @JsonKey(name: 'posted_24h')  int posted24h, @JsonKey(name: 'whatsapp_24h')  int whatsapp24h,  int queued,  int waiting,  DateTime? lastPostAt,  DateTime? nextSearchAt,  BotSetup setup)  $default,) {final _that = this;
switch (_that) {
case _Bot():
return $default(_that.id,_that.name,_that.isActive,_that.telegramUsername,_that.level,_that.levelLabel,_that.problems,_that.stores,_that.telegramTargets,_that.whatsappTargets,_that.posted24h,_that.whatsapp24h,_that.queued,_that.waiting,_that.lastPostAt,_that.nextSearchAt,_that.setup);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  bool isActive,  String? telegramUsername,  String level,  String levelLabel,  List<String> problems,  List<String> stores,  int telegramTargets,  int whatsappTargets, @JsonKey(name: 'posted_24h')  int posted24h, @JsonKey(name: 'whatsapp_24h')  int whatsapp24h,  int queued,  int waiting,  DateTime? lastPostAt,  DateTime? nextSearchAt,  BotSetup setup)?  $default,) {final _that = this;
switch (_that) {
case _Bot() when $default != null:
return $default(_that.id,_that.name,_that.isActive,_that.telegramUsername,_that.level,_that.levelLabel,_that.problems,_that.stores,_that.telegramTargets,_that.whatsappTargets,_that.posted24h,_that.whatsapp24h,_that.queued,_that.waiting,_that.lastPostAt,_that.nextSearchAt,_that.setup);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Bot extends Bot {
  const _Bot({required this.id, required this.name, this.isActive = false, this.telegramUsername, this.level = 'unknown', this.levelLabel = '', final  List<String> problems = const <String>[], final  List<String> stores = const <String>[], this.telegramTargets = 0, this.whatsappTargets = 0, @JsonKey(name: 'posted_24h') this.posted24h = 0, @JsonKey(name: 'whatsapp_24h') this.whatsapp24h = 0, this.queued = 0, this.waiting = 0, this.lastPostAt, this.nextSearchAt, this.setup = const BotSetup()}): _problems = problems,_stores = stores,super._();
  factory _Bot.fromJson(Map<String, dynamic> json) => _$BotFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey() final  bool isActive;
@override final  String? telegramUsername;
@override@JsonKey() final  String level;
@override@JsonKey() final  String levelLabel;
 final  List<String> _problems;
@override@JsonKey() List<String> get problems {
  if (_problems is EqualUnmodifiableListView) return _problems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_problems);
}

 final  List<String> _stores;
@override@JsonKey() List<String> get stores {
  if (_stores is EqualUnmodifiableListView) return _stores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stores);
}

@override@JsonKey() final  int telegramTargets;
@override@JsonKey() final  int whatsappTargets;
@override@JsonKey(name: 'posted_24h') final  int posted24h;
@override@JsonKey(name: 'whatsapp_24h') final  int whatsapp24h;
@override@JsonKey() final  int queued;
@override@JsonKey() final  int waiting;
@override final  DateTime? lastPostAt;
@override final  DateTime? nextSearchAt;
@override@JsonKey() final  BotSetup setup;

/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BotCopyWith<_Bot> get copyWith => __$BotCopyWithImpl<_Bot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bot&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.telegramUsername, telegramUsername) || other.telegramUsername == telegramUsername)&&(identical(other.level, level) || other.level == level)&&(identical(other.levelLabel, levelLabel) || other.levelLabel == levelLabel)&&const DeepCollectionEquality().equals(other._problems, _problems)&&const DeepCollectionEquality().equals(other._stores, _stores)&&(identical(other.telegramTargets, telegramTargets) || other.telegramTargets == telegramTargets)&&(identical(other.whatsappTargets, whatsappTargets) || other.whatsappTargets == whatsappTargets)&&(identical(other.posted24h, posted24h) || other.posted24h == posted24h)&&(identical(other.whatsapp24h, whatsapp24h) || other.whatsapp24h == whatsapp24h)&&(identical(other.queued, queued) || other.queued == queued)&&(identical(other.waiting, waiting) || other.waiting == waiting)&&(identical(other.lastPostAt, lastPostAt) || other.lastPostAt == lastPostAt)&&(identical(other.nextSearchAt, nextSearchAt) || other.nextSearchAt == nextSearchAt)&&(identical(other.setup, setup) || other.setup == setup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isActive,telegramUsername,level,levelLabel,const DeepCollectionEquality().hash(_problems),const DeepCollectionEquality().hash(_stores),telegramTargets,whatsappTargets,posted24h,whatsapp24h,queued,waiting,lastPostAt,nextSearchAt,setup);

@override
String toString() {
  return 'Bot(id: $id, name: $name, isActive: $isActive, telegramUsername: $telegramUsername, level: $level, levelLabel: $levelLabel, problems: $problems, stores: $stores, telegramTargets: $telegramTargets, whatsappTargets: $whatsappTargets, posted24h: $posted24h, whatsapp24h: $whatsapp24h, queued: $queued, waiting: $waiting, lastPostAt: $lastPostAt, nextSearchAt: $nextSearchAt, setup: $setup)';
}


}

/// @nodoc
abstract mixin class _$BotCopyWith<$Res> implements $BotCopyWith<$Res> {
  factory _$BotCopyWith(_Bot value, $Res Function(_Bot) _then) = __$BotCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, bool isActive, String? telegramUsername, String level, String levelLabel, List<String> problems, List<String> stores, int telegramTargets, int whatsappTargets,@JsonKey(name: 'posted_24h') int posted24h,@JsonKey(name: 'whatsapp_24h') int whatsapp24h, int queued, int waiting, DateTime? lastPostAt, DateTime? nextSearchAt, BotSetup setup
});


@override $BotSetupCopyWith<$Res> get setup;

}
/// @nodoc
class __$BotCopyWithImpl<$Res>
    implements _$BotCopyWith<$Res> {
  __$BotCopyWithImpl(this._self, this._then);

  final _Bot _self;
  final $Res Function(_Bot) _then;

/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? isActive = null,Object? telegramUsername = freezed,Object? level = null,Object? levelLabel = null,Object? problems = null,Object? stores = null,Object? telegramTargets = null,Object? whatsappTargets = null,Object? posted24h = null,Object? whatsapp24h = null,Object? queued = null,Object? waiting = null,Object? lastPostAt = freezed,Object? nextSearchAt = freezed,Object? setup = null,}) {
  return _then(_Bot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,telegramUsername: freezed == telegramUsername ? _self.telegramUsername : telegramUsername // ignore: cast_nullable_to_non_nullable
as String?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,levelLabel: null == levelLabel ? _self.levelLabel : levelLabel // ignore: cast_nullable_to_non_nullable
as String,problems: null == problems ? _self._problems : problems // ignore: cast_nullable_to_non_nullable
as List<String>,stores: null == stores ? _self._stores : stores // ignore: cast_nullable_to_non_nullable
as List<String>,telegramTargets: null == telegramTargets ? _self.telegramTargets : telegramTargets // ignore: cast_nullable_to_non_nullable
as int,whatsappTargets: null == whatsappTargets ? _self.whatsappTargets : whatsappTargets // ignore: cast_nullable_to_non_nullable
as int,posted24h: null == posted24h ? _self.posted24h : posted24h // ignore: cast_nullable_to_non_nullable
as int,whatsapp24h: null == whatsapp24h ? _self.whatsapp24h : whatsapp24h // ignore: cast_nullable_to_non_nullable
as int,queued: null == queued ? _self.queued : queued // ignore: cast_nullable_to_non_nullable
as int,waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as int,lastPostAt: freezed == lastPostAt ? _self.lastPostAt : lastPostAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextSearchAt: freezed == nextSearchAt ? _self.nextSearchAt : nextSearchAt // ignore: cast_nullable_to_non_nullable
as DateTime?,setup: null == setup ? _self.setup : setup // ignore: cast_nullable_to_non_nullable
as BotSetup,
  ));
}

/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BotSetupCopyWith<$Res> get setup {
  
  return $BotSetupCopyWith<$Res>(_self.setup, (value) {
    return _then(_self.copyWith(setup: value));
  });
}
}


/// @nodoc
mixin _$BotsResponse {

 bool get offersModuleOnline; List<Bot> get items;
/// Create a copy of BotsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BotsResponseCopyWith<BotsResponse> get copyWith => _$BotsResponseCopyWithImpl<BotsResponse>(this as BotsResponse, _$identity);

  /// Serializes this BotsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BotsResponse&&(identical(other.offersModuleOnline, offersModuleOnline) || other.offersModuleOnline == offersModuleOnline)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,offersModuleOnline,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'BotsResponse(offersModuleOnline: $offersModuleOnline, items: $items)';
}


}

/// @nodoc
abstract mixin class $BotsResponseCopyWith<$Res>  {
  factory $BotsResponseCopyWith(BotsResponse value, $Res Function(BotsResponse) _then) = _$BotsResponseCopyWithImpl;
@useResult
$Res call({
 bool offersModuleOnline, List<Bot> items
});




}
/// @nodoc
class _$BotsResponseCopyWithImpl<$Res>
    implements $BotsResponseCopyWith<$Res> {
  _$BotsResponseCopyWithImpl(this._self, this._then);

  final BotsResponse _self;
  final $Res Function(BotsResponse) _then;

/// Create a copy of BotsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offersModuleOnline = null,Object? items = null,}) {
  return _then(_self.copyWith(
offersModuleOnline: null == offersModuleOnline ? _self.offersModuleOnline : offersModuleOnline // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Bot>,
  ));
}

}


/// Adds pattern-matching-related methods to [BotsResponse].
extension BotsResponsePatterns on BotsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BotsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BotsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BotsResponse value)  $default,){
final _that = this;
switch (_that) {
case _BotsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BotsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BotsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool offersModuleOnline,  List<Bot> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BotsResponse() when $default != null:
return $default(_that.offersModuleOnline,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool offersModuleOnline,  List<Bot> items)  $default,) {final _that = this;
switch (_that) {
case _BotsResponse():
return $default(_that.offersModuleOnline,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool offersModuleOnline,  List<Bot> items)?  $default,) {final _that = this;
switch (_that) {
case _BotsResponse() when $default != null:
return $default(_that.offersModuleOnline,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BotsResponse implements BotsResponse {
  const _BotsResponse({this.offersModuleOnline = true, final  List<Bot> items = const <Bot>[]}): _items = items;
  factory _BotsResponse.fromJson(Map<String, dynamic> json) => _$BotsResponseFromJson(json);

@override@JsonKey() final  bool offersModuleOnline;
 final  List<Bot> _items;
@override@JsonKey() List<Bot> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of BotsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BotsResponseCopyWith<_BotsResponse> get copyWith => __$BotsResponseCopyWithImpl<_BotsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BotsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BotsResponse&&(identical(other.offersModuleOnline, offersModuleOnline) || other.offersModuleOnline == offersModuleOnline)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,offersModuleOnline,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'BotsResponse(offersModuleOnline: $offersModuleOnline, items: $items)';
}


}

/// @nodoc
abstract mixin class _$BotsResponseCopyWith<$Res> implements $BotsResponseCopyWith<$Res> {
  factory _$BotsResponseCopyWith(_BotsResponse value, $Res Function(_BotsResponse) _then) = __$BotsResponseCopyWithImpl;
@override @useResult
$Res call({
 bool offersModuleOnline, List<Bot> items
});




}
/// @nodoc
class __$BotsResponseCopyWithImpl<$Res>
    implements _$BotsResponseCopyWith<$Res> {
  __$BotsResponseCopyWithImpl(this._self, this._then);

  final _BotsResponse _self;
  final $Res Function(_BotsResponse) _then;

/// Create a copy of BotsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offersModuleOnline = null,Object? items = null,}) {
  return _then(_BotsResponse(
offersModuleOnline: null == offersModuleOnline ? _self.offersModuleOnline : offersModuleOnline // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Bot>,
  ));
}


}

// dart format on
