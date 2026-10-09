// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingRecord {

 String get trainingId; DateTime get date; int get total; int get remembered;
/// Create a copy of TrainingRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingRecordCopyWith<TrainingRecord> get copyWith => _$TrainingRecordCopyWithImpl<TrainingRecord>(this as TrainingRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingRecord&&(identical(other.trainingId, _this.trainingId) || other.trainingId == _this.trainingId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.remembered, _this.remembered) || other.remembered == _this.remembered));
}


@override
int get hashCode {
  final _this = this as TrainingRecord;
  return Object.hash(runtimeType,_this.trainingId,_this.date,_this.total,_this.remembered);
}

@override
String toString() {
  final _this = this as TrainingRecord;
  return 'TrainingRecord(trainingId: ${_this.trainingId}, date: ${_this.date}, total: ${_this.total}, remembered: ${_this.remembered})';
}


}

/// @nodoc
abstract mixin class $TrainingRecordCopyWith<$Res>  {
  factory $TrainingRecordCopyWith(TrainingRecord value, $Res Function(TrainingRecord) _then) = _$TrainingRecordCopyWithImpl;
@useResult
$Res call({
 String trainingId, DateTime date, int total, int remembered
});




}
/// @nodoc
class _$TrainingRecordCopyWithImpl<$Res>
    implements $TrainingRecordCopyWith<$Res> {
  _$TrainingRecordCopyWithImpl(this._self, this._then);

  final TrainingRecord _self;
  final $Res Function(TrainingRecord) _then;

/// Create a copy of TrainingRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trainingId = null,Object? date = null,Object? total = null,Object? remembered = null,}) {
  return _then(TrainingRecord(
trainingId: null == trainingId ? _self.trainingId : trainingId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remembered: null == remembered ? _self.remembered : remembered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingRecord].
extension TrainingRecordPatterns on TrainingRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingRecord value)  $default,){
final _that = this;
switch (_that) {
case _TrainingRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingRecord value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String trainingId,  DateTime date,  int total,  int remembered)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingRecord() when $default != null:
return $default(_that.trainingId,_that.date,_that.total,_that.remembered);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String trainingId,  DateTime date,  int total,  int remembered)  $default,) {final _that = this;
switch (_that) {
case _TrainingRecord():
return $default(_that.trainingId,_that.date,_that.total,_that.remembered);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String trainingId,  DateTime date,  int total,  int remembered)?  $default,) {final _that = this;
switch (_that) {
case _TrainingRecord() when $default != null:
return $default(_that.trainingId,_that.date,_that.total,_that.remembered);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingRecord implements TrainingRecord {
  const _TrainingRecord({required this.trainingId, required this.date, required this.total, required this.remembered});
  

@override final  String trainingId;
@override final  DateTime date;
@override final  int total;
@override final  int remembered;

/// Create a copy of TrainingRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingRecordCopyWith<_TrainingRecord> get copyWith => __$TrainingRecordCopyWithImpl<_TrainingRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingRecord&&(identical(other.trainingId, trainingId) || other.trainingId == trainingId)&&(identical(other.date, date) || other.date == date)&&(identical(other.total, total) || other.total == total)&&(identical(other.remembered, remembered) || other.remembered == remembered));
}


@override
int get hashCode {
    return Object.hash(runtimeType,trainingId,date,total,remembered);
}

@override
String toString() {
    return 'TrainingRecord(trainingId: $trainingId, date: $date, total: $total, remembered: $remembered)';
}


}

/// @nodoc
abstract mixin class _$TrainingRecordCopyWith<$Res> implements $TrainingRecordCopyWith<$Res> {
  factory _$TrainingRecordCopyWith(_TrainingRecord value, $Res Function(_TrainingRecord) _then) = __$TrainingRecordCopyWithImpl;
@override @useResult
$Res call({
 String trainingId, DateTime date, int total, int remembered
});




}
/// @nodoc
class __$TrainingRecordCopyWithImpl<$Res>
    implements _$TrainingRecordCopyWith<$Res> {
  __$TrainingRecordCopyWithImpl(this._self, this._then);

  final _TrainingRecord _self;
  final $Res Function(_TrainingRecord) _then;

/// Create a copy of TrainingRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trainingId = null,Object? date = null,Object? total = null,Object? remembered = null,}) {
  return _then(_TrainingRecord(
trainingId: null == trainingId ? _self.trainingId : trainingId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remembered: null == remembered ? _self.remembered : remembered // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
