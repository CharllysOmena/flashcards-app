// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HistoryEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HistoryEvent()';
}


}

/// @nodoc
class $HistoryEventCopyWith<$Res>  {
$HistoryEventCopyWith(HistoryEvent _, $Res Function(HistoryEvent) __);
}


/// Adds pattern-matching-related methods to [HistoryEvent].
extension HistoryEventPatterns on HistoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _HistoryStarted value)?  started,TResult Function( _PreviousMonth value)?  previousMonth,TResult Function( _NextMonth value)?  nextMonth,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryStarted() when started != null:
return started(_that);case _PreviousMonth() when previousMonth != null:
return previousMonth(_that);case _NextMonth() when nextMonth != null:
return nextMonth(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _HistoryStarted value)  started,required TResult Function( _PreviousMonth value)  previousMonth,required TResult Function( _NextMonth value)  nextMonth,}){
final _that = this;
switch (_that) {
case _HistoryStarted():
return started(_that);case _PreviousMonth():
return previousMonth(_that);case _NextMonth():
return nextMonth(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _HistoryStarted value)?  started,TResult? Function( _PreviousMonth value)?  previousMonth,TResult? Function( _NextMonth value)?  nextMonth,}){
final _that = this;
switch (_that) {
case _HistoryStarted() when started != null:
return started(_that);case _PreviousMonth() when previousMonth != null:
return previousMonth(_that);case _NextMonth() when nextMonth != null:
return nextMonth(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  previousMonth,TResult Function()?  nextMonth,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryStarted() when started != null:
return started();case _PreviousMonth() when previousMonth != null:
return previousMonth();case _NextMonth() when nextMonth != null:
return nextMonth();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  previousMonth,required TResult Function()  nextMonth,}) {final _that = this;
switch (_that) {
case _HistoryStarted():
return started();case _PreviousMonth():
return previousMonth();case _NextMonth():
return nextMonth();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  previousMonth,TResult? Function()?  nextMonth,}) {final _that = this;
switch (_that) {
case _HistoryStarted() when started != null:
return started();case _PreviousMonth() when previousMonth != null:
return previousMonth();case _NextMonth() when nextMonth != null:
return nextMonth();case _:
  return null;

}
}

}

/// @nodoc


class _HistoryStarted implements HistoryEvent {
  const _HistoryStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HistoryEvent.started()';
}


}




/// @nodoc


class _PreviousMonth implements HistoryEvent {
  const _PreviousMonth();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviousMonth);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HistoryEvent.previousMonth()';
}


}




/// @nodoc


class _NextMonth implements HistoryEvent {
  const _NextMonth();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextMonth);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HistoryEvent.nextMonth()';
}


}




/// @nodoc
mixin _$HistoryState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HistoryState()';
}


}

/// @nodoc
class $HistoryStateCopyWith<$Res>  {
$HistoryStateCopyWith(HistoryState _, $Res Function(HistoryState) __);
}


/// Adds pattern-matching-related methods to [HistoryState].
extension HistoryStatePatterns on HistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _HistoryLoading value)?  loading,TResult Function( _HistoryReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryLoading() when loading != null:
return loading(_that);case _HistoryReady() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _HistoryLoading value)  loading,required TResult Function( _HistoryReady value)  ready,}){
final _that = this;
switch (_that) {
case _HistoryLoading():
return loading(_that);case _HistoryReady():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _HistoryLoading value)?  loading,TResult? Function( _HistoryReady value)?  ready,}){
final _that = this;
switch (_that) {
case _HistoryLoading() when loading != null:
return loading(_that);case _HistoryReady() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<TrainingDay> days,  DateTime month,  DateTime today,  List<int> trainedDaysInMonth,  int streak,  bool canGoNext)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryLoading() when loading != null:
return loading();case _HistoryReady() when ready != null:
return ready(_that.days,_that.month,_that.today,_that.trainedDaysInMonth,_that.streak,_that.canGoNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<TrainingDay> days,  DateTime month,  DateTime today,  List<int> trainedDaysInMonth,  int streak,  bool canGoNext)  ready,}) {final _that = this;
switch (_that) {
case _HistoryLoading():
return loading();case _HistoryReady():
return ready(_that.days,_that.month,_that.today,_that.trainedDaysInMonth,_that.streak,_that.canGoNext);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<TrainingDay> days,  DateTime month,  DateTime today,  List<int> trainedDaysInMonth,  int streak,  bool canGoNext)?  ready,}) {final _that = this;
switch (_that) {
case _HistoryLoading() when loading != null:
return loading();case _HistoryReady() when ready != null:
return ready(_that.days,_that.month,_that.today,_that.trainedDaysInMonth,_that.streak,_that.canGoNext);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryLoading implements HistoryState {
  const _HistoryLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HistoryState.loading()';
}


}




/// @nodoc


class _HistoryReady implements HistoryState {
  const _HistoryReady({required  List<TrainingDay> days, required this.month, required this.today, required  List<int> trainedDaysInMonth, required this.streak, required this.canGoNext}): _days = days,_trainedDaysInMonth = trainedDaysInMonth;
  

 final  List<TrainingDay> _days;
 List<TrainingDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  DateTime month;
 final  DateTime today;
 final  List<int> _trainedDaysInMonth;
 List<int> get trainedDaysInMonth {
  if (_trainedDaysInMonth is EqualUnmodifiableListView) return _trainedDaysInMonth;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainedDaysInMonth);
}

 final  int streak;
 final  bool canGoNext;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryReadyCopyWith<_HistoryReady> get copyWith => __$HistoryReadyCopyWithImpl<_HistoryReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryReady&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.month, month) || other.month == month)&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.trainedDaysInMonth, _trainedDaysInMonth)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.canGoNext, canGoNext) || other.canGoNext == canGoNext));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),month,today,const DeepCollectionEquality().hash(_trainedDaysInMonth),streak,canGoNext);
}

@override
String toString() {
    return 'HistoryState.ready(days: $days, month: $month, today: $today, trainedDaysInMonth: $trainedDaysInMonth, streak: $streak, canGoNext: $canGoNext)';
}


}

/// @nodoc
abstract mixin class _$HistoryReadyCopyWith<$Res> implements $HistoryStateCopyWith<$Res> {
  factory _$HistoryReadyCopyWith(_HistoryReady value, $Res Function(_HistoryReady) _then) = __$HistoryReadyCopyWithImpl;
@useResult
$Res call({
 List<TrainingDay> days, DateTime month, DateTime today, List<int> trainedDaysInMonth, int streak, bool canGoNext
});




}
/// @nodoc
class __$HistoryReadyCopyWithImpl<$Res>
    implements _$HistoryReadyCopyWith<$Res> {
  __$HistoryReadyCopyWithImpl(this._self, this._then);

  final _HistoryReady _self;
  final $Res Function(_HistoryReady) _then;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? days = null,Object? month = null,Object? today = null,Object? trainedDaysInMonth = null,Object? streak = null,Object? canGoNext = null,}) {
  return _then(_HistoryReady(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<TrainingDay>,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as DateTime,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,trainedDaysInMonth: null == trainedDaysInMonth ? _self._trainedDaysInMonth : trainedDaysInMonth // ignore: cast_nullable_to_non_nullable
as List<int>,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,canGoNext: null == canGoNext ? _self.canGoNext : canGoNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
