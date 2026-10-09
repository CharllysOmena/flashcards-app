// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_log_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingLogEntry {

 DateTime get date; TrainingLogStatus get status; TrainingRecord? get record;
/// Create a copy of TrainingLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingLogEntryCopyWith<TrainingLogEntry> get copyWith => _$TrainingLogEntryCopyWithImpl<TrainingLogEntry>(this as TrainingLogEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingLogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingLogEntry&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.record, _this.record) || other.record == _this.record));
}


@override
int get hashCode {
  final _this = this as TrainingLogEntry;
  return Object.hash(runtimeType,_this.date,_this.status,_this.record);
}

@override
String toString() {
  final _this = this as TrainingLogEntry;
  return 'TrainingLogEntry(date: ${_this.date}, status: ${_this.status}, record: ${_this.record})';
}


}

/// @nodoc
abstract mixin class $TrainingLogEntryCopyWith<$Res>  {
  factory $TrainingLogEntryCopyWith(TrainingLogEntry value, $Res Function(TrainingLogEntry) _then) = _$TrainingLogEntryCopyWithImpl;
@useResult
$Res call({
 DateTime date, TrainingLogStatus status, TrainingRecord? record
});


$TrainingRecordCopyWith<$Res>? get record;

}
/// @nodoc
class _$TrainingLogEntryCopyWithImpl<$Res>
    implements $TrainingLogEntryCopyWith<$Res> {
  _$TrainingLogEntryCopyWithImpl(this._self, this._then);

  final TrainingLogEntry _self;
  final $Res Function(TrainingLogEntry) _then;

/// Create a copy of TrainingLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? status = null,Object? record = freezed,}) {
  return _then(TrainingLogEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TrainingLogStatus,record: freezed == record ? _self.record : record // ignore: cast_nullable_to_non_nullable
as TrainingRecord?,
  ));
}
/// Create a copy of TrainingLogEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrainingRecordCopyWith<$Res>? get record {
    if (_self.record == null) {
    return null;
  }

  return $TrainingRecordCopyWith<$Res>(_self.record!, (value) {
    return _then(_self.copyWith(record: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrainingLogEntry].
extension TrainingLogEntryPatterns on TrainingLogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingLogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingLogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingLogEntry value)  $default,){
final _that = this;
switch (_that) {
case _TrainingLogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingLogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingLogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  TrainingLogStatus status,  TrainingRecord? record)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingLogEntry() when $default != null:
return $default(_that.date,_that.status,_that.record);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  TrainingLogStatus status,  TrainingRecord? record)  $default,) {final _that = this;
switch (_that) {
case _TrainingLogEntry():
return $default(_that.date,_that.status,_that.record);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  TrainingLogStatus status,  TrainingRecord? record)?  $default,) {final _that = this;
switch (_that) {
case _TrainingLogEntry() when $default != null:
return $default(_that.date,_that.status,_that.record);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingLogEntry implements TrainingLogEntry {
  const _TrainingLogEntry({required this.date, required this.status, this.record});
  

@override final  DateTime date;
@override final  TrainingLogStatus status;
@override final  TrainingRecord? record;

/// Create a copy of TrainingLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingLogEntryCopyWith<_TrainingLogEntry> get copyWith => __$TrainingLogEntryCopyWithImpl<_TrainingLogEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingLogEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status)&&(identical(other.record, record) || other.record == record));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,status,record);
}

@override
String toString() {
    return 'TrainingLogEntry(date: $date, status: $status, record: $record)';
}


}

/// @nodoc
abstract mixin class _$TrainingLogEntryCopyWith<$Res> implements $TrainingLogEntryCopyWith<$Res> {
  factory _$TrainingLogEntryCopyWith(_TrainingLogEntry value, $Res Function(_TrainingLogEntry) _then) = __$TrainingLogEntryCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, TrainingLogStatus status, TrainingRecord? record
});


@override $TrainingRecordCopyWith<$Res>? get record;

}
/// @nodoc
class __$TrainingLogEntryCopyWithImpl<$Res>
    implements _$TrainingLogEntryCopyWith<$Res> {
  __$TrainingLogEntryCopyWithImpl(this._self, this._then);

  final _TrainingLogEntry _self;
  final $Res Function(_TrainingLogEntry) _then;

/// Create a copy of TrainingLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? status = null,Object? record = freezed,}) {
  return _then(_TrainingLogEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TrainingLogStatus,record: freezed == record ? _self.record : record // ignore: cast_nullable_to_non_nullable
as TrainingRecord?,
  ));
}

/// Create a copy of TrainingLogEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrainingRecordCopyWith<$Res>? get record {
    if (_self.record == null) {
    return null;
  }

  return $TrainingRecordCopyWith<$Res>(_self.record!, (value) {
    return _then(_self.copyWith(record: value));
  });
}
}

// dart format on
