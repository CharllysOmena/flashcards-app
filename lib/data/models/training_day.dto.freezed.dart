// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_day.dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrainingDayDto {

 int get year; int get month; int get day; int get trainedCount; int get rememberedCount;
/// Create a copy of TrainingDayDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingDayDtoCopyWith<TrainingDayDto> get copyWith => _$TrainingDayDtoCopyWithImpl<TrainingDayDto>(this as TrainingDayDto, _$identity);

  /// Serializes this TrainingDayDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrainingDayDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingDayDto&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.trainedCount, _this.trainedCount) || other.trainedCount == _this.trainedCount)&&(identical(other.rememberedCount, _this.rememberedCount) || other.rememberedCount == _this.rememberedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrainingDayDto;
  return Object.hash(runtimeType,_this.year,_this.month,_this.day,_this.trainedCount,_this.rememberedCount);
}

@override
String toString() {
  final _this = this as TrainingDayDto;
  return 'TrainingDayDto(year: ${_this.year}, month: ${_this.month}, day: ${_this.day}, trainedCount: ${_this.trainedCount}, rememberedCount: ${_this.rememberedCount})';
}


}

/// @nodoc
abstract mixin class $TrainingDayDtoCopyWith<$Res>  {
  factory $TrainingDayDtoCopyWith(TrainingDayDto value, $Res Function(TrainingDayDto) _then) = _$TrainingDayDtoCopyWithImpl;
@useResult
$Res call({
 int year, int month, int day, int trainedCount, int rememberedCount
});




}
/// @nodoc
class _$TrainingDayDtoCopyWithImpl<$Res>
    implements $TrainingDayDtoCopyWith<$Res> {
  _$TrainingDayDtoCopyWithImpl(this._self, this._then);

  final TrainingDayDto _self;
  final $Res Function(TrainingDayDto) _then;

/// Create a copy of TrainingDayDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? day = null,Object? trainedCount = null,Object? rememberedCount = null,}) {
  return _then(TrainingDayDto(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,trainedCount: null == trainedCount ? _self.trainedCount : trainedCount // ignore: cast_nullable_to_non_nullable
as int,rememberedCount: null == rememberedCount ? _self.rememberedCount : rememberedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingDayDto].
extension TrainingDayDtoPatterns on TrainingDayDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingDayDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingDayDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingDayDto value)  $default,){
final _that = this;
switch (_that) {
case _TrainingDayDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingDayDto value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingDayDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  int day,  int trainedCount,  int rememberedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingDayDto() when $default != null:
return $default(_that.year,_that.month,_that.day,_that.trainedCount,_that.rememberedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  int day,  int trainedCount,  int rememberedCount)  $default,) {final _that = this;
switch (_that) {
case _TrainingDayDto():
return $default(_that.year,_that.month,_that.day,_that.trainedCount,_that.rememberedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  int day,  int trainedCount,  int rememberedCount)?  $default,) {final _that = this;
switch (_that) {
case _TrainingDayDto() when $default != null:
return $default(_that.year,_that.month,_that.day,_that.trainedCount,_that.rememberedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrainingDayDto extends TrainingDayDto {
  const _TrainingDayDto({required this.year, required this.month, required this.day, required this.trainedCount, required this.rememberedCount}): super._();
  factory _TrainingDayDto.fromJson(Map<String, dynamic> json) => _$TrainingDayDtoFromJson(json);

@override final  int year;
@override final  int month;
@override final  int day;
@override final  int trainedCount;
@override final  int rememberedCount;

/// Create a copy of TrainingDayDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingDayDtoCopyWith<_TrainingDayDto> get copyWith => __$TrainingDayDtoCopyWithImpl<_TrainingDayDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrainingDayDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingDayDto&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.day, day) || other.day == day)&&(identical(other.trainedCount, trainedCount) || other.trainedCount == trainedCount)&&(identical(other.rememberedCount, rememberedCount) || other.rememberedCount == rememberedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,year,month,day,trainedCount,rememberedCount);
}

@override
String toString() {
    return 'TrainingDayDto(year: $year, month: $month, day: $day, trainedCount: $trainedCount, rememberedCount: $rememberedCount)';
}


}

/// @nodoc
abstract mixin class _$TrainingDayDtoCopyWith<$Res> implements $TrainingDayDtoCopyWith<$Res> {
  factory _$TrainingDayDtoCopyWith(_TrainingDayDto value, $Res Function(_TrainingDayDto) _then) = __$TrainingDayDtoCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, int day, int trainedCount, int rememberedCount
});




}
/// @nodoc
class __$TrainingDayDtoCopyWithImpl<$Res>
    implements _$TrainingDayDtoCopyWith<$Res> {
  __$TrainingDayDtoCopyWithImpl(this._self, this._then);

  final _TrainingDayDto _self;
  final $Res Function(_TrainingDayDto) _then;

/// Create a copy of TrainingDayDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? day = null,Object? trainedCount = null,Object? rememberedCount = null,}) {
  return _then(_TrainingDayDto(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,trainedCount: null == trainedCount ? _self.trainedCount : trainedCount // ignore: cast_nullable_to_non_nullable
as int,rememberedCount: null == rememberedCount ? _self.rememberedCount : rememberedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
