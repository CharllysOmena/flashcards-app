// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_day.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingDay {

 DateTime get date; int get trainedCount; int get rememberedCount;
/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingDayCopyWith<TrainingDay> get copyWith => _$TrainingDayCopyWithImpl<TrainingDay>(this as TrainingDay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.trainedCount, _this.trainedCount) || other.trainedCount == _this.trainedCount)&&(identical(other.rememberedCount, _this.rememberedCount) || other.rememberedCount == _this.rememberedCount));
}


@override
int get hashCode {
  final _this = this as TrainingDay;
  return Object.hash(runtimeType,_this.date,_this.trainedCount,_this.rememberedCount);
}

@override
String toString() {
  final _this = this as TrainingDay;
  return 'TrainingDay(date: ${_this.date}, trainedCount: ${_this.trainedCount}, rememberedCount: ${_this.rememberedCount})';
}


}

/// @nodoc
abstract mixin class $TrainingDayCopyWith<$Res>  {
  factory $TrainingDayCopyWith(TrainingDay value, $Res Function(TrainingDay) _then) = _$TrainingDayCopyWithImpl;
@useResult
$Res call({
 DateTime date, int trainedCount, int rememberedCount
});




}
/// @nodoc
class _$TrainingDayCopyWithImpl<$Res>
    implements $TrainingDayCopyWith<$Res> {
  _$TrainingDayCopyWithImpl(this._self, this._then);

  final TrainingDay _self;
  final $Res Function(TrainingDay) _then;

/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? trainedCount = null,Object? rememberedCount = null,}) {
  return _then(TrainingDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,trainedCount: null == trainedCount ? _self.trainedCount : trainedCount // ignore: cast_nullable_to_non_nullable
as int,rememberedCount: null == rememberedCount ? _self.rememberedCount : rememberedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingDay].
extension TrainingDayPatterns on TrainingDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingDay value)  $default,){
final _that = this;
switch (_that) {
case _TrainingDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingDay value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int trainedCount,  int rememberedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
return $default(_that.date,_that.trainedCount,_that.rememberedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int trainedCount,  int rememberedCount)  $default,) {final _that = this;
switch (_that) {
case _TrainingDay():
return $default(_that.date,_that.trainedCount,_that.rememberedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int trainedCount,  int rememberedCount)?  $default,) {final _that = this;
switch (_that) {
case _TrainingDay() when $default != null:
return $default(_that.date,_that.trainedCount,_that.rememberedCount);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingDay implements TrainingDay {
  const _TrainingDay({required this.date, required this.trainedCount, required this.rememberedCount});
  

@override final  DateTime date;
@override final  int trainedCount;
@override final  int rememberedCount;

/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingDayCopyWith<_TrainingDay> get copyWith => __$TrainingDayCopyWithImpl<_TrainingDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingDay&&(identical(other.date, date) || other.date == date)&&(identical(other.trainedCount, trainedCount) || other.trainedCount == trainedCount)&&(identical(other.rememberedCount, rememberedCount) || other.rememberedCount == rememberedCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,trainedCount,rememberedCount);
}

@override
String toString() {
    return 'TrainingDay(date: $date, trainedCount: $trainedCount, rememberedCount: $rememberedCount)';
}


}

/// @nodoc
abstract mixin class _$TrainingDayCopyWith<$Res> implements $TrainingDayCopyWith<$Res> {
  factory _$TrainingDayCopyWith(_TrainingDay value, $Res Function(_TrainingDay) _then) = __$TrainingDayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int trainedCount, int rememberedCount
});




}
/// @nodoc
class __$TrainingDayCopyWithImpl<$Res>
    implements _$TrainingDayCopyWith<$Res> {
  __$TrainingDayCopyWithImpl(this._self, this._then);

  final _TrainingDay _self;
  final $Res Function(_TrainingDay) _then;

/// Create a copy of TrainingDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? trainedCount = null,Object? rememberedCount = null,}) {
  return _then(_TrainingDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,trainedCount: null == trainedCount ? _self.trainedCount : trainedCount // ignore: cast_nullable_to_non_nullable
as int,rememberedCount: null == rememberedCount ? _self.rememberedCount : rememberedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
