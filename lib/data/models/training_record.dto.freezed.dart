// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_record.dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrainingRecordDto {

 String get trainingId; int get year; int get month; int get day; int get total; int get remembered;
/// Create a copy of TrainingRecordDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingRecordDtoCopyWith<TrainingRecordDto> get copyWith => _$TrainingRecordDtoCopyWithImpl<TrainingRecordDto>(this as TrainingRecordDto, _$identity);

  /// Serializes this TrainingRecordDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrainingRecordDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingRecordDto&&(identical(other.trainingId, _this.trainingId) || other.trainingId == _this.trainingId)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.remembered, _this.remembered) || other.remembered == _this.remembered));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrainingRecordDto;
  return Object.hash(runtimeType,_this.trainingId,_this.year,_this.month,_this.day,_this.total,_this.remembered);
}

@override
String toString() {
  final _this = this as TrainingRecordDto;
  return 'TrainingRecordDto(trainingId: ${_this.trainingId}, year: ${_this.year}, month: ${_this.month}, day: ${_this.day}, total: ${_this.total}, remembered: ${_this.remembered})';
}


}

/// @nodoc
abstract mixin class $TrainingRecordDtoCopyWith<$Res>  {
  factory $TrainingRecordDtoCopyWith(TrainingRecordDto value, $Res Function(TrainingRecordDto) _then) = _$TrainingRecordDtoCopyWithImpl;
@useResult
$Res call({
 String trainingId, int year, int month, int day, int total, int remembered
});




}
/// @nodoc
class _$TrainingRecordDtoCopyWithImpl<$Res>
    implements $TrainingRecordDtoCopyWith<$Res> {
  _$TrainingRecordDtoCopyWithImpl(this._self, this._then);

  final TrainingRecordDto _self;
  final $Res Function(TrainingRecordDto) _then;

/// Create a copy of TrainingRecordDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trainingId = null,Object? year = null,Object? month = null,Object? day = null,Object? total = null,Object? remembered = null,}) {
  return _then(TrainingRecordDto(
trainingId: null == trainingId ? _self.trainingId : trainingId // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remembered: null == remembered ? _self.remembered : remembered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingRecordDto].
extension TrainingRecordDtoPatterns on TrainingRecordDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingRecordDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingRecordDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingRecordDto value)  $default,){
final _that = this;
switch (_that) {
case _TrainingRecordDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingRecordDto value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingRecordDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String trainingId,  int year,  int month,  int day,  int total,  int remembered)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingRecordDto() when $default != null:
return $default(_that.trainingId,_that.year,_that.month,_that.day,_that.total,_that.remembered);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String trainingId,  int year,  int month,  int day,  int total,  int remembered)  $default,) {final _that = this;
switch (_that) {
case _TrainingRecordDto():
return $default(_that.trainingId,_that.year,_that.month,_that.day,_that.total,_that.remembered);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String trainingId,  int year,  int month,  int day,  int total,  int remembered)?  $default,) {final _that = this;
switch (_that) {
case _TrainingRecordDto() when $default != null:
return $default(_that.trainingId,_that.year,_that.month,_that.day,_that.total,_that.remembered);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrainingRecordDto extends TrainingRecordDto {
  const _TrainingRecordDto({required this.trainingId, required this.year, required this.month, required this.day, required this.total, required this.remembered}): super._();
  factory _TrainingRecordDto.fromJson(Map<String, dynamic> json) => _$TrainingRecordDtoFromJson(json);

@override final  String trainingId;
@override final  int year;
@override final  int month;
@override final  int day;
@override final  int total;
@override final  int remembered;

/// Create a copy of TrainingRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingRecordDtoCopyWith<_TrainingRecordDto> get copyWith => __$TrainingRecordDtoCopyWithImpl<_TrainingRecordDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrainingRecordDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingRecordDto&&(identical(other.trainingId, trainingId) || other.trainingId == trainingId)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.day, day) || other.day == day)&&(identical(other.total, total) || other.total == total)&&(identical(other.remembered, remembered) || other.remembered == remembered));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,trainingId,year,month,day,total,remembered);
}

@override
String toString() {
    return 'TrainingRecordDto(trainingId: $trainingId, year: $year, month: $month, day: $day, total: $total, remembered: $remembered)';
}


}

/// @nodoc
abstract mixin class _$TrainingRecordDtoCopyWith<$Res> implements $TrainingRecordDtoCopyWith<$Res> {
  factory _$TrainingRecordDtoCopyWith(_TrainingRecordDto value, $Res Function(_TrainingRecordDto) _then) = __$TrainingRecordDtoCopyWithImpl;
@override @useResult
$Res call({
 String trainingId, int year, int month, int day, int total, int remembered
});




}
/// @nodoc
class __$TrainingRecordDtoCopyWithImpl<$Res>
    implements _$TrainingRecordDtoCopyWith<$Res> {
  __$TrainingRecordDtoCopyWithImpl(this._self, this._then);

  final _TrainingRecordDto _self;
  final $Res Function(_TrainingRecordDto) _then;

/// Create a copy of TrainingRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trainingId = null,Object? year = null,Object? month = null,Object? day = null,Object? total = null,Object? remembered = null,}) {
  return _then(_TrainingRecordDto(
trainingId: null == trainingId ? _self.trainingId : trainingId // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remembered: null == remembered ? _self.remembered : remembered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
