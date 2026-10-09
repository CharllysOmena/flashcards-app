// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_log_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingLogEvent {

 String get id;
/// Create a copy of TrainingLogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingLogEventCopyWith<TrainingLogEvent> get copyWith => _$TrainingLogEventCopyWithImpl<TrainingLogEvent>(this as TrainingLogEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingLogEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingLogEvent&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as TrainingLogEvent;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as TrainingLogEvent;
  return 'TrainingLogEvent(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $TrainingLogEventCopyWith<$Res>  {
  factory $TrainingLogEventCopyWith(TrainingLogEvent value, $Res Function(TrainingLogEvent) _then) = _$TrainingLogEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$TrainingLogEventCopyWithImpl<$Res>
    implements $TrainingLogEventCopyWith<$Res> {
  _$TrainingLogEventCopyWithImpl(this._self, this._then);

  final TrainingLogEvent _self;
  final $Res Function(TrainingLogEvent) _then;

/// Create a copy of TrainingLogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(TrainingLogEvent.started(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingLogEvent].
extension TrainingLogEventPatterns on TrainingLogEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TrainingLogStarted value)?  started,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingLogStarted() when started != null:
return started(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TrainingLogStarted value)  started,}){
final _that = this;
switch (_that) {
case _TrainingLogStarted():
return started(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TrainingLogStarted value)?  started,}){
final _that = this;
switch (_that) {
case _TrainingLogStarted() when started != null:
return started(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id)?  started,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingLogStarted() when started != null:
return started(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id)  started,}) {final _that = this;
switch (_that) {
case _TrainingLogStarted():
return started(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id)?  started,}) {final _that = this;
switch (_that) {
case _TrainingLogStarted() when started != null:
return started(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingLogStarted implements TrainingLogEvent {
  const _TrainingLogStarted(this.id);
  

@override final  String id;

/// Create a copy of TrainingLogEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingLogStartedCopyWith<_TrainingLogStarted> get copyWith => __$TrainingLogStartedCopyWithImpl<_TrainingLogStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingLogStarted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'TrainingLogEvent.started(id: $id)';
}


}

/// @nodoc
abstract mixin class _$TrainingLogStartedCopyWith<$Res> implements $TrainingLogEventCopyWith<$Res> {
  factory _$TrainingLogStartedCopyWith(_TrainingLogStarted value, $Res Function(_TrainingLogStarted) _then) = __$TrainingLogStartedCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$TrainingLogStartedCopyWithImpl<$Res>
    implements _$TrainingLogStartedCopyWith<$Res> {
  __$TrainingLogStartedCopyWithImpl(this._self, this._then);

  final _TrainingLogStarted _self;
  final $Res Function(_TrainingLogStarted) _then;

/// Create a copy of TrainingLogEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_TrainingLogStarted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TrainingLogState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingLogState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingLogState()';
}


}

/// @nodoc
class $TrainingLogStateCopyWith<$Res>  {
$TrainingLogStateCopyWith(TrainingLogState _, $Res Function(TrainingLogState) __);
}


/// Adds pattern-matching-related methods to [TrainingLogState].
extension TrainingLogStatePatterns on TrainingLogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TrainingLogLoading value)?  loading,TResult Function( _TrainingLogMissing value)?  missing,TResult Function( _TrainingLogReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingLogLoading() when loading != null:
return loading(_that);case _TrainingLogMissing() when missing != null:
return missing(_that);case _TrainingLogReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TrainingLogLoading value)  loading,required TResult Function( _TrainingLogMissing value)  missing,required TResult Function( _TrainingLogReady value)  ready,}){
final _that = this;
switch (_that) {
case _TrainingLogLoading():
return loading(_that);case _TrainingLogMissing():
return missing(_that);case _TrainingLogReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TrainingLogLoading value)?  loading,TResult? Function( _TrainingLogMissing value)?  missing,TResult? Function( _TrainingLogReady value)?  ready,}){
final _that = this;
switch (_that) {
case _TrainingLogLoading() when loading != null:
return loading(_that);case _TrainingLogMissing() when missing != null:
return missing(_that);case _TrainingLogReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  missing,TResult Function( Training training,  List<TrainingLogEntry> entries,  int doneCount,  int missedCount)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingLogLoading() when loading != null:
return loading();case _TrainingLogMissing() when missing != null:
return missing();case _TrainingLogReady() when ready != null:
return ready(_that.training,_that.entries,_that.doneCount,_that.missedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  missing,required TResult Function( Training training,  List<TrainingLogEntry> entries,  int doneCount,  int missedCount)  ready,}) {final _that = this;
switch (_that) {
case _TrainingLogLoading():
return loading();case _TrainingLogMissing():
return missing();case _TrainingLogReady():
return ready(_that.training,_that.entries,_that.doneCount,_that.missedCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  missing,TResult? Function( Training training,  List<TrainingLogEntry> entries,  int doneCount,  int missedCount)?  ready,}) {final _that = this;
switch (_that) {
case _TrainingLogLoading() when loading != null:
return loading();case _TrainingLogMissing() when missing != null:
return missing();case _TrainingLogReady() when ready != null:
return ready(_that.training,_that.entries,_that.doneCount,_that.missedCount);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingLogLoading implements TrainingLogState {
  const _TrainingLogLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingLogLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingLogState.loading()';
}


}




/// @nodoc


class _TrainingLogMissing implements TrainingLogState {
  const _TrainingLogMissing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingLogMissing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingLogState.missing()';
}


}




/// @nodoc


class _TrainingLogReady implements TrainingLogState {
  const _TrainingLogReady({required this.training, required  List<TrainingLogEntry> entries, required this.doneCount, required this.missedCount}): _entries = entries;
  

 final  Training training;
 final  List<TrainingLogEntry> _entries;
 List<TrainingLogEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

 final  int doneCount;
 final  int missedCount;

/// Create a copy of TrainingLogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingLogReadyCopyWith<_TrainingLogReady> get copyWith => __$TrainingLogReadyCopyWithImpl<_TrainingLogReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingLogReady&&(identical(other.training, training) || other.training == training)&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.doneCount, doneCount) || other.doneCount == doneCount)&&(identical(other.missedCount, missedCount) || other.missedCount == missedCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,training,const DeepCollectionEquality().hash(_entries),doneCount,missedCount);
}

@override
String toString() {
    return 'TrainingLogState.ready(training: $training, entries: $entries, doneCount: $doneCount, missedCount: $missedCount)';
}


}

/// @nodoc
abstract mixin class _$TrainingLogReadyCopyWith<$Res> implements $TrainingLogStateCopyWith<$Res> {
  factory _$TrainingLogReadyCopyWith(_TrainingLogReady value, $Res Function(_TrainingLogReady) _then) = __$TrainingLogReadyCopyWithImpl;
@useResult
$Res call({
 Training training, List<TrainingLogEntry> entries, int doneCount, int missedCount
});


$TrainingCopyWith<$Res> get training;

}
/// @nodoc
class __$TrainingLogReadyCopyWithImpl<$Res>
    implements _$TrainingLogReadyCopyWith<$Res> {
  __$TrainingLogReadyCopyWithImpl(this._self, this._then);

  final _TrainingLogReady _self;
  final $Res Function(_TrainingLogReady) _then;

/// Create a copy of TrainingLogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? training = null,Object? entries = null,Object? doneCount = null,Object? missedCount = null,}) {
  return _then(_TrainingLogReady(
training: null == training ? _self.training : training // ignore: cast_nullable_to_non_nullable
as Training,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<TrainingLogEntry>,doneCount: null == doneCount ? _self.doneCount : doneCount // ignore: cast_nullable_to_non_nullable
as int,missedCount: null == missedCount ? _self.missedCount : missedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of TrainingLogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrainingCopyWith<$Res> get training {
  
  return $TrainingCopyWith<$Res>(_self.training, (value) {
    return _then(_self.copyWith(training: value));
  });
}
}

// dart format on
