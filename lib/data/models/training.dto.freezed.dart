// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training.dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrainingDto {

 String get id; int get hour; int get minute; List<int> get weekdays; int get wordCount; DateTime get createdAt; Language get language; WordClass? get wordClass;
/// Create a copy of TrainingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingDtoCopyWith<TrainingDto> get copyWith => _$TrainingDtoCopyWithImpl<TrainingDto>(this as TrainingDto, _$identity);

  /// Serializes this TrainingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrainingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.hour, _this.hour) || other.hour == _this.hour)&&(identical(other.minute, _this.minute) || other.minute == _this.minute)&&const DeepCollectionEquality().equals(other.weekdays, _this.weekdays)&&(identical(other.wordCount, _this.wordCount) || other.wordCount == _this.wordCount)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.wordClass, _this.wordClass) || other.wordClass == _this.wordClass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrainingDto;
  return Object.hash(runtimeType,_this.id,_this.hour,_this.minute,const DeepCollectionEquality().hash(_this.weekdays),_this.wordCount,_this.createdAt,_this.language,_this.wordClass);
}

@override
String toString() {
  final _this = this as TrainingDto;
  return 'TrainingDto(id: ${_this.id}, hour: ${_this.hour}, minute: ${_this.minute}, weekdays: ${_this.weekdays}, wordCount: ${_this.wordCount}, createdAt: ${_this.createdAt}, language: ${_this.language}, wordClass: ${_this.wordClass})';
}


}

/// @nodoc
abstract mixin class $TrainingDtoCopyWith<$Res>  {
  factory $TrainingDtoCopyWith(TrainingDto value, $Res Function(TrainingDto) _then) = _$TrainingDtoCopyWithImpl;
@useResult
$Res call({
 String id, int hour, int minute, List<int> weekdays, int wordCount, DateTime createdAt, Language language, WordClass? wordClass
});




}
/// @nodoc
class _$TrainingDtoCopyWithImpl<$Res>
    implements $TrainingDtoCopyWith<$Res> {
  _$TrainingDtoCopyWithImpl(this._self, this._then);

  final TrainingDto _self;
  final $Res Function(TrainingDto) _then;

/// Create a copy of TrainingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? hour = null,Object? minute = null,Object? weekdays = null,Object? wordCount = null,Object? createdAt = null,Object? language = null,Object? wordClass = freezed,}) {
  return _then(TrainingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,minute: null == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int,weekdays: null == weekdays ? _self.weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<int>,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingDto].
extension TrainingDtoPatterns on TrainingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingDto value)  $default,){
final _that = this;
switch (_that) {
case _TrainingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingDto value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int hour,  int minute,  List<int> weekdays,  int wordCount,  DateTime createdAt,  Language language,  WordClass? wordClass)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingDto() when $default != null:
return $default(_that.id,_that.hour,_that.minute,_that.weekdays,_that.wordCount,_that.createdAt,_that.language,_that.wordClass);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int hour,  int minute,  List<int> weekdays,  int wordCount,  DateTime createdAt,  Language language,  WordClass? wordClass)  $default,) {final _that = this;
switch (_that) {
case _TrainingDto():
return $default(_that.id,_that.hour,_that.minute,_that.weekdays,_that.wordCount,_that.createdAt,_that.language,_that.wordClass);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int hour,  int minute,  List<int> weekdays,  int wordCount,  DateTime createdAt,  Language language,  WordClass? wordClass)?  $default,) {final _that = this;
switch (_that) {
case _TrainingDto() when $default != null:
return $default(_that.id,_that.hour,_that.minute,_that.weekdays,_that.wordCount,_that.createdAt,_that.language,_that.wordClass);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrainingDto extends TrainingDto {
  const _TrainingDto({required this.id, required this.hour, required this.minute, required  List<int> weekdays, required this.wordCount, required this.createdAt, this.language = Language.english, this.wordClass}): _weekdays = weekdays,super._();
  factory _TrainingDto.fromJson(Map<String, dynamic> json) => _$TrainingDtoFromJson(json);

@override final  String id;
@override final  int hour;
@override final  int minute;
 final  List<int> _weekdays;
@override List<int> get weekdays {
  if (_weekdays is EqualUnmodifiableListView) return _weekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekdays);
}

@override final  int wordCount;
@override final  DateTime createdAt;
@override@JsonKey() final  Language language;
@override final  WordClass? wordClass;

/// Create a copy of TrainingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingDtoCopyWith<_TrainingDto> get copyWith => __$TrainingDtoCopyWithImpl<_TrainingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrainingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingDto&&(identical(other.id, id) || other.id == id)&&(identical(other.hour, hour) || other.hour == hour)&&(identical(other.minute, minute) || other.minute == minute)&&const DeepCollectionEquality().equals(other.weekdays, _weekdays)&&(identical(other.wordCount, wordCount) || other.wordCount == wordCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.language, language) || other.language == language)&&(identical(other.wordClass, wordClass) || other.wordClass == wordClass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,hour,minute,const DeepCollectionEquality().hash(_weekdays),wordCount,createdAt,language,wordClass);
}

@override
String toString() {
    return 'TrainingDto(id: $id, hour: $hour, minute: $minute, weekdays: $weekdays, wordCount: $wordCount, createdAt: $createdAt, language: $language, wordClass: $wordClass)';
}


}

/// @nodoc
abstract mixin class _$TrainingDtoCopyWith<$Res> implements $TrainingDtoCopyWith<$Res> {
  factory _$TrainingDtoCopyWith(_TrainingDto value, $Res Function(_TrainingDto) _then) = __$TrainingDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int hour, int minute, List<int> weekdays, int wordCount, DateTime createdAt, Language language, WordClass? wordClass
});




}
/// @nodoc
class __$TrainingDtoCopyWithImpl<$Res>
    implements _$TrainingDtoCopyWith<$Res> {
  __$TrainingDtoCopyWithImpl(this._self, this._then);

  final _TrainingDto _self;
  final $Res Function(_TrainingDto) _then;

/// Create a copy of TrainingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? hour = null,Object? minute = null,Object? weekdays = null,Object? wordCount = null,Object? createdAt = null,Object? language = null,Object? wordClass = freezed,}) {
  return _then(_TrainingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,minute: null == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int,weekdays: null == weekdays ? _self._weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<int>,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,
  ));
}


}

// dart format on
