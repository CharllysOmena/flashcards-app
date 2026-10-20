// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_session_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingSessionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingSessionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingSessionEvent()';
}


}

/// @nodoc
class $TrainingSessionEventCopyWith<$Res>  {
$TrainingSessionEventCopyWith(TrainingSessionEvent _, $Res Function(TrainingSessionEvent) __);
}


/// Adds pattern-matching-related methods to [TrainingSessionEvent].
extension TrainingSessionEventPatterns on TrainingSessionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SessionStarted value)?  started,TResult Function( _Flipped value)?  flipped,TResult Function( _Answered value)?  answered,TResult Function( _Restarted value)?  restarted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionStarted() when started != null:
return started(_that);case _Flipped() when flipped != null:
return flipped(_that);case _Answered() when answered != null:
return answered(_that);case _Restarted() when restarted != null:
return restarted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SessionStarted value)  started,required TResult Function( _Flipped value)  flipped,required TResult Function( _Answered value)  answered,required TResult Function( _Restarted value)  restarted,}){
final _that = this;
switch (_that) {
case _SessionStarted():
return started(_that);case _Flipped():
return flipped(_that);case _Answered():
return answered(_that);case _Restarted():
return restarted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SessionStarted value)?  started,TResult? Function( _Flipped value)?  flipped,TResult? Function( _Answered value)?  answered,TResult? Function( _Restarted value)?  restarted,}){
final _that = this;
switch (_that) {
case _SessionStarted() when started != null:
return started(_that);case _Flipped() when flipped != null:
return flipped(_that);case _Answered() when answered != null:
return answered(_that);case _Restarted() when restarted != null:
return restarted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? trainingId,  WordFilter filter)?  started,TResult Function()?  flipped,TResult Function( bool remembered)?  answered,TResult Function()?  restarted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionStarted() when started != null:
return started(_that.trainingId,_that.filter);case _Flipped() when flipped != null:
return flipped();case _Answered() when answered != null:
return answered(_that.remembered);case _Restarted() when restarted != null:
return restarted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? trainingId,  WordFilter filter)  started,required TResult Function()  flipped,required TResult Function( bool remembered)  answered,required TResult Function()  restarted,}) {final _that = this;
switch (_that) {
case _SessionStarted():
return started(_that.trainingId,_that.filter);case _Flipped():
return flipped();case _Answered():
return answered(_that.remembered);case _Restarted():
return restarted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? trainingId,  WordFilter filter)?  started,TResult? Function()?  flipped,TResult? Function( bool remembered)?  answered,TResult? Function()?  restarted,}) {final _that = this;
switch (_that) {
case _SessionStarted() when started != null:
return started(_that.trainingId,_that.filter);case _Flipped() when flipped != null:
return flipped();case _Answered() when answered != null:
return answered(_that.remembered);case _Restarted() when restarted != null:
return restarted();case _:
  return null;

}
}

}

/// @nodoc


class _SessionStarted implements TrainingSessionEvent {
  const _SessionStarted({this.trainingId, this.filter = WordFilter.all});
  

 final  String? trainingId;
@JsonKey() final  WordFilter filter;

/// Create a copy of TrainingSessionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionStartedCopyWith<_SessionStarted> get copyWith => __$SessionStartedCopyWithImpl<_SessionStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionStarted&&(identical(other.trainingId, trainingId) || other.trainingId == trainingId)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,trainingId,filter);
}

@override
String toString() {
    return 'TrainingSessionEvent.started(trainingId: $trainingId, filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$SessionStartedCopyWith<$Res> implements $TrainingSessionEventCopyWith<$Res> {
  factory _$SessionStartedCopyWith(_SessionStarted value, $Res Function(_SessionStarted) _then) = __$SessionStartedCopyWithImpl;
@useResult
$Res call({
 String? trainingId, WordFilter filter
});




}
/// @nodoc
class __$SessionStartedCopyWithImpl<$Res>
    implements _$SessionStartedCopyWith<$Res> {
  __$SessionStartedCopyWithImpl(this._self, this._then);

  final _SessionStarted _self;
  final $Res Function(_SessionStarted) _then;

/// Create a copy of TrainingSessionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? trainingId = freezed,Object? filter = null,}) {
  return _then(_SessionStarted(
trainingId: freezed == trainingId ? _self.trainingId : trainingId // ignore: cast_nullable_to_non_nullable
as String?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WordFilter,
  ));
}


}

/// @nodoc


class _Flipped implements TrainingSessionEvent {
  const _Flipped();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Flipped);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingSessionEvent.flipped()';
}


}




/// @nodoc


class _Answered implements TrainingSessionEvent {
  const _Answered({required this.remembered});
  

 final  bool remembered;

/// Create a copy of TrainingSessionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnsweredCopyWith<_Answered> get copyWith => __$AnsweredCopyWithImpl<_Answered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Answered&&(identical(other.remembered, remembered) || other.remembered == remembered));
}


@override
int get hashCode {
    return Object.hash(runtimeType,remembered);
}

@override
String toString() {
    return 'TrainingSessionEvent.answered(remembered: $remembered)';
}


}

/// @nodoc
abstract mixin class _$AnsweredCopyWith<$Res> implements $TrainingSessionEventCopyWith<$Res> {
  factory _$AnsweredCopyWith(_Answered value, $Res Function(_Answered) _then) = __$AnsweredCopyWithImpl;
@useResult
$Res call({
 bool remembered
});




}
/// @nodoc
class __$AnsweredCopyWithImpl<$Res>
    implements _$AnsweredCopyWith<$Res> {
  __$AnsweredCopyWithImpl(this._self, this._then);

  final _Answered _self;
  final $Res Function(_Answered) _then;

/// Create a copy of TrainingSessionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? remembered = null,}) {
  return _then(_Answered(
remembered: null == remembered ? _self.remembered : remembered // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Restarted implements TrainingSessionEvent {
  const _Restarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Restarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingSessionEvent.restarted()';
}


}




/// @nodoc
mixin _$StreakDay {

 DateTime get date; bool get trained; bool get isToday;
/// Create a copy of StreakDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreakDayCopyWith<StreakDay> get copyWith => _$StreakDayCopyWithImpl<StreakDay>(this as StreakDay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StreakDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreakDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.trained, _this.trained) || other.trained == _this.trained)&&(identical(other.isToday, _this.isToday) || other.isToday == _this.isToday));
}


@override
int get hashCode {
  final _this = this as StreakDay;
  return Object.hash(runtimeType,_this.date,_this.trained,_this.isToday);
}

@override
String toString() {
  final _this = this as StreakDay;
  return 'StreakDay(date: ${_this.date}, trained: ${_this.trained}, isToday: ${_this.isToday})';
}


}

/// @nodoc
abstract mixin class $StreakDayCopyWith<$Res>  {
  factory $StreakDayCopyWith(StreakDay value, $Res Function(StreakDay) _then) = _$StreakDayCopyWithImpl;
@useResult
$Res call({
 DateTime date, bool trained, bool isToday
});




}
/// @nodoc
class _$StreakDayCopyWithImpl<$Res>
    implements $StreakDayCopyWith<$Res> {
  _$StreakDayCopyWithImpl(this._self, this._then);

  final StreakDay _self;
  final $Res Function(StreakDay) _then;

/// Create a copy of StreakDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? trained = null,Object? isToday = null,}) {
  return _then(StreakDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,trained: null == trained ? _self.trained : trained // ignore: cast_nullable_to_non_nullable
as bool,isToday: null == isToday ? _self.isToday : isToday // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StreakDay].
extension StreakDayPatterns on StreakDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreakDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreakDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreakDay value)  $default,){
final _that = this;
switch (_that) {
case _StreakDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreakDay value)?  $default,){
final _that = this;
switch (_that) {
case _StreakDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  bool trained,  bool isToday)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreakDay() when $default != null:
return $default(_that.date,_that.trained,_that.isToday);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  bool trained,  bool isToday)  $default,) {final _that = this;
switch (_that) {
case _StreakDay():
return $default(_that.date,_that.trained,_that.isToday);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  bool trained,  bool isToday)?  $default,) {final _that = this;
switch (_that) {
case _StreakDay() when $default != null:
return $default(_that.date,_that.trained,_that.isToday);case _:
  return null;

}
}

}

/// @nodoc


class _StreakDay implements StreakDay {
  const _StreakDay({required this.date, required this.trained, required this.isToday});
  

@override final  DateTime date;
@override final  bool trained;
@override final  bool isToday;

/// Create a copy of StreakDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreakDayCopyWith<_StreakDay> get copyWith => __$StreakDayCopyWithImpl<_StreakDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreakDay&&(identical(other.date, date) || other.date == date)&&(identical(other.trained, trained) || other.trained == trained)&&(identical(other.isToday, isToday) || other.isToday == isToday));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,trained,isToday);
}

@override
String toString() {
    return 'StreakDay(date: $date, trained: $trained, isToday: $isToday)';
}


}

/// @nodoc
abstract mixin class _$StreakDayCopyWith<$Res> implements $StreakDayCopyWith<$Res> {
  factory _$StreakDayCopyWith(_StreakDay value, $Res Function(_StreakDay) _then) = __$StreakDayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, bool trained, bool isToday
});




}
/// @nodoc
class __$StreakDayCopyWithImpl<$Res>
    implements _$StreakDayCopyWith<$Res> {
  __$StreakDayCopyWithImpl(this._self, this._then);

  final _StreakDay _self;
  final $Res Function(_StreakDay) _then;

/// Create a copy of StreakDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? trained = null,Object? isToday = null,}) {
  return _then(_StreakDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,trained: null == trained ? _self.trained : trained // ignore: cast_nullable_to_non_nullable
as bool,isToday: null == isToday ? _self.isToday : isToday // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$TrainingSessionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingSessionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingSessionState()';
}


}

/// @nodoc
class $TrainingSessionStateCopyWith<$Res>  {
$TrainingSessionStateCopyWith(TrainingSessionState _, $Res Function(TrainingSessionState) __);
}


/// Adds pattern-matching-related methods to [TrainingSessionState].
extension TrainingSessionStatePatterns on TrainingSessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SessionLoading value)?  loading,TResult Function( _SessionEmpty value)?  empty,TResult Function( _SessionInProgress value)?  inProgress,TResult Function( _SessionFinished value)?  finished,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionLoading() when loading != null:
return loading(_that);case _SessionEmpty() when empty != null:
return empty(_that);case _SessionInProgress() when inProgress != null:
return inProgress(_that);case _SessionFinished() when finished != null:
return finished(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SessionLoading value)  loading,required TResult Function( _SessionEmpty value)  empty,required TResult Function( _SessionInProgress value)  inProgress,required TResult Function( _SessionFinished value)  finished,}){
final _that = this;
switch (_that) {
case _SessionLoading():
return loading(_that);case _SessionEmpty():
return empty(_that);case _SessionInProgress():
return inProgress(_that);case _SessionFinished():
return finished(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SessionLoading value)?  loading,TResult? Function( _SessionEmpty value)?  empty,TResult? Function( _SessionInProgress value)?  inProgress,TResult? Function( _SessionFinished value)?  finished,}){
final _that = this;
switch (_that) {
case _SessionLoading() when loading != null:
return loading(_that);case _SessionEmpty() when empty != null:
return empty(_that);case _SessionInProgress() when inProgress != null:
return inProgress(_that);case _SessionFinished() when finished != null:
return finished(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Language? language,  WordClass? wordClass,  WordFilter filter)?  empty,TResult Function( List<Word> words,  int index,  bool isFlipped,  List<bool> answers,  String? trainingId,  WordFilter filter)?  inProgress,TResult Function( int total,  int remembered,  List<Word> toReview,  int streak,  List<StreakDay> lastDays,  String? trainingId,  WordFilter filter)?  finished,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionLoading() when loading != null:
return loading();case _SessionEmpty() when empty != null:
return empty(_that.language,_that.wordClass,_that.filter);case _SessionInProgress() when inProgress != null:
return inProgress(_that.words,_that.index,_that.isFlipped,_that.answers,_that.trainingId,_that.filter);case _SessionFinished() when finished != null:
return finished(_that.total,_that.remembered,_that.toReview,_that.streak,_that.lastDays,_that.trainingId,_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Language? language,  WordClass? wordClass,  WordFilter filter)  empty,required TResult Function( List<Word> words,  int index,  bool isFlipped,  List<bool> answers,  String? trainingId,  WordFilter filter)  inProgress,required TResult Function( int total,  int remembered,  List<Word> toReview,  int streak,  List<StreakDay> lastDays,  String? trainingId,  WordFilter filter)  finished,}) {final _that = this;
switch (_that) {
case _SessionLoading():
return loading();case _SessionEmpty():
return empty(_that.language,_that.wordClass,_that.filter);case _SessionInProgress():
return inProgress(_that.words,_that.index,_that.isFlipped,_that.answers,_that.trainingId,_that.filter);case _SessionFinished():
return finished(_that.total,_that.remembered,_that.toReview,_that.streak,_that.lastDays,_that.trainingId,_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Language? language,  WordClass? wordClass,  WordFilter filter)?  empty,TResult? Function( List<Word> words,  int index,  bool isFlipped,  List<bool> answers,  String? trainingId,  WordFilter filter)?  inProgress,TResult? Function( int total,  int remembered,  List<Word> toReview,  int streak,  List<StreakDay> lastDays,  String? trainingId,  WordFilter filter)?  finished,}) {final _that = this;
switch (_that) {
case _SessionLoading() when loading != null:
return loading();case _SessionEmpty() when empty != null:
return empty(_that.language,_that.wordClass,_that.filter);case _SessionInProgress() when inProgress != null:
return inProgress(_that.words,_that.index,_that.isFlipped,_that.answers,_that.trainingId,_that.filter);case _SessionFinished() when finished != null:
return finished(_that.total,_that.remembered,_that.toReview,_that.streak,_that.lastDays,_that.trainingId,_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class _SessionLoading implements TrainingSessionState {
  const _SessionLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingSessionState.loading()';
}


}




/// @nodoc


class _SessionEmpty implements TrainingSessionState {
  const _SessionEmpty({this.language, this.wordClass, this.filter = WordFilter.all});
  

 final  Language? language;
 final  WordClass? wordClass;
@JsonKey() final  WordFilter filter;

/// Create a copy of TrainingSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionEmptyCopyWith<_SessionEmpty> get copyWith => __$SessionEmptyCopyWithImpl<_SessionEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionEmpty&&(identical(other.language, language) || other.language == language)&&(identical(other.wordClass, wordClass) || other.wordClass == wordClass)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,language,wordClass,filter);
}

@override
String toString() {
    return 'TrainingSessionState.empty(language: $language, wordClass: $wordClass, filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$SessionEmptyCopyWith<$Res> implements $TrainingSessionStateCopyWith<$Res> {
  factory _$SessionEmptyCopyWith(_SessionEmpty value, $Res Function(_SessionEmpty) _then) = __$SessionEmptyCopyWithImpl;
@useResult
$Res call({
 Language? language, WordClass? wordClass, WordFilter filter
});




}
/// @nodoc
class __$SessionEmptyCopyWithImpl<$Res>
    implements _$SessionEmptyCopyWith<$Res> {
  __$SessionEmptyCopyWithImpl(this._self, this._then);

  final _SessionEmpty _self;
  final $Res Function(_SessionEmpty) _then;

/// Create a copy of TrainingSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? language = freezed,Object? wordClass = freezed,Object? filter = null,}) {
  return _then(_SessionEmpty(
language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language?,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WordFilter,
  ));
}


}

/// @nodoc


class _SessionInProgress implements TrainingSessionState {
  const _SessionInProgress({required  List<Word> words, required this.index, required this.isFlipped, required  List<bool> answers, this.trainingId, this.filter = WordFilter.all}): _words = words,_answers = answers;
  

 final  List<Word> _words;
 List<Word> get words {
  if (_words is EqualUnmodifiableListView) return _words;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_words);
}

 final  int index;
 final  bool isFlipped;
 final  List<bool> _answers;
 List<bool> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

 final  String? trainingId;
@JsonKey() final  WordFilter filter;

/// Create a copy of TrainingSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionInProgressCopyWith<_SessionInProgress> get copyWith => __$SessionInProgressCopyWithImpl<_SessionInProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionInProgress&&const DeepCollectionEquality().equals(other.words, _words)&&(identical(other.index, index) || other.index == index)&&(identical(other.isFlipped, isFlipped) || other.isFlipped == isFlipped)&&const DeepCollectionEquality().equals(other.answers, _answers)&&(identical(other.trainingId, trainingId) || other.trainingId == trainingId)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_words),index,isFlipped,const DeepCollectionEquality().hash(_answers),trainingId,filter);
}

@override
String toString() {
    return 'TrainingSessionState.inProgress(words: $words, index: $index, isFlipped: $isFlipped, answers: $answers, trainingId: $trainingId, filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$SessionInProgressCopyWith<$Res> implements $TrainingSessionStateCopyWith<$Res> {
  factory _$SessionInProgressCopyWith(_SessionInProgress value, $Res Function(_SessionInProgress) _then) = __$SessionInProgressCopyWithImpl;
@useResult
$Res call({
 List<Word> words, int index, bool isFlipped, List<bool> answers, String? trainingId, WordFilter filter
});




}
/// @nodoc
class __$SessionInProgressCopyWithImpl<$Res>
    implements _$SessionInProgressCopyWith<$Res> {
  __$SessionInProgressCopyWithImpl(this._self, this._then);

  final _SessionInProgress _self;
  final $Res Function(_SessionInProgress) _then;

/// Create a copy of TrainingSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? words = null,Object? index = null,Object? isFlipped = null,Object? answers = null,Object? trainingId = freezed,Object? filter = null,}) {
  return _then(_SessionInProgress(
words: null == words ? _self._words : words // ignore: cast_nullable_to_non_nullable
as List<Word>,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,isFlipped: null == isFlipped ? _self.isFlipped : isFlipped // ignore: cast_nullable_to_non_nullable
as bool,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<bool>,trainingId: freezed == trainingId ? _self.trainingId : trainingId // ignore: cast_nullable_to_non_nullable
as String?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WordFilter,
  ));
}


}

/// @nodoc


class _SessionFinished implements TrainingSessionState {
  const _SessionFinished({required this.total, required this.remembered, required  List<Word> toReview, required this.streak, required  List<StreakDay> lastDays, this.trainingId, this.filter = WordFilter.all}): _toReview = toReview,_lastDays = lastDays;
  

 final  int total;
 final  int remembered;
 final  List<Word> _toReview;
 List<Word> get toReview {
  if (_toReview is EqualUnmodifiableListView) return _toReview;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_toReview);
}

 final  int streak;
 final  List<StreakDay> _lastDays;
 List<StreakDay> get lastDays {
  if (_lastDays is EqualUnmodifiableListView) return _lastDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lastDays);
}

 final  String? trainingId;
@JsonKey() final  WordFilter filter;

/// Create a copy of TrainingSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionFinishedCopyWith<_SessionFinished> get copyWith => __$SessionFinishedCopyWithImpl<_SessionFinished>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionFinished&&(identical(other.total, total) || other.total == total)&&(identical(other.remembered, remembered) || other.remembered == remembered)&&const DeepCollectionEquality().equals(other.toReview, _toReview)&&(identical(other.streak, streak) || other.streak == streak)&&const DeepCollectionEquality().equals(other.lastDays, _lastDays)&&(identical(other.trainingId, trainingId) || other.trainingId == trainingId)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,total,remembered,const DeepCollectionEquality().hash(_toReview),streak,const DeepCollectionEquality().hash(_lastDays),trainingId,filter);
}

@override
String toString() {
    return 'TrainingSessionState.finished(total: $total, remembered: $remembered, toReview: $toReview, streak: $streak, lastDays: $lastDays, trainingId: $trainingId, filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$SessionFinishedCopyWith<$Res> implements $TrainingSessionStateCopyWith<$Res> {
  factory _$SessionFinishedCopyWith(_SessionFinished value, $Res Function(_SessionFinished) _then) = __$SessionFinishedCopyWithImpl;
@useResult
$Res call({
 int total, int remembered, List<Word> toReview, int streak, List<StreakDay> lastDays, String? trainingId, WordFilter filter
});




}
/// @nodoc
class __$SessionFinishedCopyWithImpl<$Res>
    implements _$SessionFinishedCopyWith<$Res> {
  __$SessionFinishedCopyWithImpl(this._self, this._then);

  final _SessionFinished _self;
  final $Res Function(_SessionFinished) _then;

/// Create a copy of TrainingSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? total = null,Object? remembered = null,Object? toReview = null,Object? streak = null,Object? lastDays = null,Object? trainingId = freezed,Object? filter = null,}) {
  return _then(_SessionFinished(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,remembered: null == remembered ? _self.remembered : remembered // ignore: cast_nullable_to_non_nullable
as int,toReview: null == toReview ? _self._toReview : toReview // ignore: cast_nullable_to_non_nullable
as List<Word>,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,lastDays: null == lastDays ? _self._lastDays : lastDays // ignore: cast_nullable_to_non_nullable
as List<StreakDay>,trainingId: freezed == trainingId ? _self.trainingId : trainingId // ignore: cast_nullable_to_non_nullable
as String?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WordFilter,
  ));
}


}

// dart format on
