// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingEvent()';
}


}

/// @nodoc
class $TrainingEventCopyWith<$Res>  {
$TrainingEventCopyWith(TrainingEvent _, $Res Function(TrainingEvent) __);
}


/// Adds pattern-matching-related methods to [TrainingEvent].
extension TrainingEventPatterns on TrainingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TrainingStarted value)?  started,TResult Function( _TrainingDeleted value)?  trainingDeleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingStarted() when started != null:
return started(_that);case _TrainingDeleted() when trainingDeleted != null:
return trainingDeleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TrainingStarted value)  started,required TResult Function( _TrainingDeleted value)  trainingDeleted,}){
final _that = this;
switch (_that) {
case _TrainingStarted():
return started(_that);case _TrainingDeleted():
return trainingDeleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TrainingStarted value)?  started,TResult? Function( _TrainingDeleted value)?  trainingDeleted,}){
final _that = this;
switch (_that) {
case _TrainingStarted() when started != null:
return started(_that);case _TrainingDeleted() when trainingDeleted != null:
return trainingDeleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String id)?  trainingDeleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingStarted() when started != null:
return started();case _TrainingDeleted() when trainingDeleted != null:
return trainingDeleted(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String id)  trainingDeleted,}) {final _that = this;
switch (_that) {
case _TrainingStarted():
return started();case _TrainingDeleted():
return trainingDeleted(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String id)?  trainingDeleted,}) {final _that = this;
switch (_that) {
case _TrainingStarted() when started != null:
return started();case _TrainingDeleted() when trainingDeleted != null:
return trainingDeleted(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingStarted implements TrainingEvent {
  const _TrainingStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingEvent.started()';
}


}




/// @nodoc


class _TrainingDeleted implements TrainingEvent {
  const _TrainingDeleted(this.id);
  

 final  String id;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingDeletedCopyWith<_TrainingDeleted> get copyWith => __$TrainingDeletedCopyWithImpl<_TrainingDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'TrainingEvent.trainingDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class _$TrainingDeletedCopyWith<$Res> implements $TrainingEventCopyWith<$Res> {
  factory _$TrainingDeletedCopyWith(_TrainingDeleted value, $Res Function(_TrainingDeleted) _then) = __$TrainingDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$TrainingDeletedCopyWithImpl<$Res>
    implements _$TrainingDeletedCopyWith<$Res> {
  __$TrainingDeletedCopyWithImpl(this._self, this._then);

  final _TrainingDeleted _self;
  final $Res Function(_TrainingDeleted) _then;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_TrainingDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TrainingState {

 bool get isLoading; Language get language; List<Word> get storedWords; List<Training> get storedTrainings; int get wordCount; Map<WordFilter, int> get filterCounts; List<Training> get trainings; Set<String> get doneTodayIds; int get todayWeekday; int get streak; bool get hasHistory;
/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingStateCopyWith<TrainingState> get copyWith => _$TrainingStateCopyWithImpl<TrainingState>(this as TrainingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingState&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.language, _this.language) || other.language == _this.language)&&const DeepCollectionEquality().equals(other.storedWords, _this.storedWords)&&const DeepCollectionEquality().equals(other.storedTrainings, _this.storedTrainings)&&(identical(other.wordCount, _this.wordCount) || other.wordCount == _this.wordCount)&&const DeepCollectionEquality().equals(other.filterCounts, _this.filterCounts)&&const DeepCollectionEquality().equals(other.trainings, _this.trainings)&&const DeepCollectionEquality().equals(other.doneTodayIds, _this.doneTodayIds)&&(identical(other.todayWeekday, _this.todayWeekday) || other.todayWeekday == _this.todayWeekday)&&(identical(other.streak, _this.streak) || other.streak == _this.streak)&&(identical(other.hasHistory, _this.hasHistory) || other.hasHistory == _this.hasHistory));
}


@override
int get hashCode {
  final _this = this as TrainingState;
  return Object.hash(runtimeType,_this.isLoading,_this.language,const DeepCollectionEquality().hash(_this.storedWords),const DeepCollectionEquality().hash(_this.storedTrainings),_this.wordCount,const DeepCollectionEquality().hash(_this.filterCounts),const DeepCollectionEquality().hash(_this.trainings),const DeepCollectionEquality().hash(_this.doneTodayIds),_this.todayWeekday,_this.streak,_this.hasHistory);
}

@override
String toString() {
  final _this = this as TrainingState;
  return 'TrainingState(isLoading: ${_this.isLoading}, language: ${_this.language}, storedWords: ${_this.storedWords}, storedTrainings: ${_this.storedTrainings}, wordCount: ${_this.wordCount}, filterCounts: ${_this.filterCounts}, trainings: ${_this.trainings}, doneTodayIds: ${_this.doneTodayIds}, todayWeekday: ${_this.todayWeekday}, streak: ${_this.streak}, hasHistory: ${_this.hasHistory})';
}


}

/// @nodoc
abstract mixin class $TrainingStateCopyWith<$Res>  {
  factory $TrainingStateCopyWith(TrainingState value, $Res Function(TrainingState) _then) = _$TrainingStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, Language language, List<Word> storedWords, List<Training> storedTrainings, int wordCount, Map<WordFilter, int> filterCounts, List<Training> trainings, Set<String> doneTodayIds, int todayWeekday, int streak, bool hasHistory
});




}
/// @nodoc
class _$TrainingStateCopyWithImpl<$Res>
    implements $TrainingStateCopyWith<$Res> {
  _$TrainingStateCopyWithImpl(this._self, this._then);

  final TrainingState _self;
  final $Res Function(TrainingState) _then;

/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? language = null,Object? storedWords = null,Object? storedTrainings = null,Object? wordCount = null,Object? filterCounts = null,Object? trainings = null,Object? doneTodayIds = null,Object? todayWeekday = null,Object? streak = null,Object? hasHistory = null,}) {
  return _then(TrainingState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,storedWords: null == storedWords ? _self.storedWords : storedWords // ignore: cast_nullable_to_non_nullable
as List<Word>,storedTrainings: null == storedTrainings ? _self.storedTrainings : storedTrainings // ignore: cast_nullable_to_non_nullable
as List<Training>,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,filterCounts: null == filterCounts ? _self.filterCounts : filterCounts // ignore: cast_nullable_to_non_nullable
as Map<WordFilter, int>,trainings: null == trainings ? _self.trainings : trainings // ignore: cast_nullable_to_non_nullable
as List<Training>,doneTodayIds: null == doneTodayIds ? _self.doneTodayIds : doneTodayIds // ignore: cast_nullable_to_non_nullable
as Set<String>,todayWeekday: null == todayWeekday ? _self.todayWeekday : todayWeekday // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,hasHistory: null == hasHistory ? _self.hasHistory : hasHistory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingState].
extension TrainingStatePatterns on TrainingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingState value)  $default,){
final _that = this;
switch (_that) {
case _TrainingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingState value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  Language language,  List<Word> storedWords,  List<Training> storedTrainings,  int wordCount,  Map<WordFilter, int> filterCounts,  List<Training> trainings,  Set<String> doneTodayIds,  int todayWeekday,  int streak,  bool hasHistory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
return $default(_that.isLoading,_that.language,_that.storedWords,_that.storedTrainings,_that.wordCount,_that.filterCounts,_that.trainings,_that.doneTodayIds,_that.todayWeekday,_that.streak,_that.hasHistory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  Language language,  List<Word> storedWords,  List<Training> storedTrainings,  int wordCount,  Map<WordFilter, int> filterCounts,  List<Training> trainings,  Set<String> doneTodayIds,  int todayWeekday,  int streak,  bool hasHistory)  $default,) {final _that = this;
switch (_that) {
case _TrainingState():
return $default(_that.isLoading,_that.language,_that.storedWords,_that.storedTrainings,_that.wordCount,_that.filterCounts,_that.trainings,_that.doneTodayIds,_that.todayWeekday,_that.streak,_that.hasHistory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  Language language,  List<Word> storedWords,  List<Training> storedTrainings,  int wordCount,  Map<WordFilter, int> filterCounts,  List<Training> trainings,  Set<String> doneTodayIds,  int todayWeekday,  int streak,  bool hasHistory)?  $default,) {final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
return $default(_that.isLoading,_that.language,_that.storedWords,_that.storedTrainings,_that.wordCount,_that.filterCounts,_that.trainings,_that.doneTodayIds,_that.todayWeekday,_that.streak,_that.hasHistory);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingState implements TrainingState {
  const _TrainingState({this.isLoading = true, this.language = Language.english,  List<Word> storedWords = const <Word>[],  List<Training> storedTrainings = const <Training>[], this.wordCount = 0,  Map<WordFilter, int> filterCounts = const <WordFilter, int>{},  List<Training> trainings = const <Training>[],  Set<String> doneTodayIds = const <String>{}, this.todayWeekday = 0, this.streak = 0, this.hasHistory = false}): _storedWords = storedWords,_storedTrainings = storedTrainings,_filterCounts = filterCounts,_trainings = trainings,_doneTodayIds = doneTodayIds;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  Language language;
 final  List<Word> _storedWords;
@override@JsonKey() List<Word> get storedWords {
  if (_storedWords is EqualUnmodifiableListView) return _storedWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_storedWords);
}

 final  List<Training> _storedTrainings;
@override@JsonKey() List<Training> get storedTrainings {
  if (_storedTrainings is EqualUnmodifiableListView) return _storedTrainings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_storedTrainings);
}

@override@JsonKey() final  int wordCount;
 final  Map<WordFilter, int> _filterCounts;
@override@JsonKey() Map<WordFilter, int> get filterCounts {
  if (_filterCounts is EqualUnmodifiableMapView) return _filterCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_filterCounts);
}

 final  List<Training> _trainings;
@override@JsonKey() List<Training> get trainings {
  if (_trainings is EqualUnmodifiableListView) return _trainings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainings);
}

 final  Set<String> _doneTodayIds;
@override@JsonKey() Set<String> get doneTodayIds {
  if (_doneTodayIds is EqualUnmodifiableSetView) return _doneTodayIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_doneTodayIds);
}

@override@JsonKey() final  int todayWeekday;
@override@JsonKey() final  int streak;
@override@JsonKey() final  bool hasHistory;

/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingStateCopyWith<_TrainingState> get copyWith => __$TrainingStateCopyWithImpl<_TrainingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.language, language) || other.language == language)&&const DeepCollectionEquality().equals(other.storedWords, _storedWords)&&const DeepCollectionEquality().equals(other.storedTrainings, _storedTrainings)&&(identical(other.wordCount, wordCount) || other.wordCount == wordCount)&&const DeepCollectionEquality().equals(other.filterCounts, _filterCounts)&&const DeepCollectionEquality().equals(other.trainings, _trainings)&&const DeepCollectionEquality().equals(other.doneTodayIds, _doneTodayIds)&&(identical(other.todayWeekday, todayWeekday) || other.todayWeekday == todayWeekday)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.hasHistory, hasHistory) || other.hasHistory == hasHistory));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isLoading,language,const DeepCollectionEquality().hash(_storedWords),const DeepCollectionEquality().hash(_storedTrainings),wordCount,const DeepCollectionEquality().hash(_filterCounts),const DeepCollectionEquality().hash(_trainings),const DeepCollectionEquality().hash(_doneTodayIds),todayWeekday,streak,hasHistory);
}

@override
String toString() {
    return 'TrainingState(isLoading: $isLoading, language: $language, storedWords: $storedWords, storedTrainings: $storedTrainings, wordCount: $wordCount, filterCounts: $filterCounts, trainings: $trainings, doneTodayIds: $doneTodayIds, todayWeekday: $todayWeekday, streak: $streak, hasHistory: $hasHistory)';
}


}

/// @nodoc
abstract mixin class _$TrainingStateCopyWith<$Res> implements $TrainingStateCopyWith<$Res> {
  factory _$TrainingStateCopyWith(_TrainingState value, $Res Function(_TrainingState) _then) = __$TrainingStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, Language language, List<Word> storedWords, List<Training> storedTrainings, int wordCount, Map<WordFilter, int> filterCounts, List<Training> trainings, Set<String> doneTodayIds, int todayWeekday, int streak, bool hasHistory
});




}
/// @nodoc
class __$TrainingStateCopyWithImpl<$Res>
    implements _$TrainingStateCopyWith<$Res> {
  __$TrainingStateCopyWithImpl(this._self, this._then);

  final _TrainingState _self;
  final $Res Function(_TrainingState) _then;

/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? language = null,Object? storedWords = null,Object? storedTrainings = null,Object? wordCount = null,Object? filterCounts = null,Object? trainings = null,Object? doneTodayIds = null,Object? todayWeekday = null,Object? streak = null,Object? hasHistory = null,}) {
  return _then(_TrainingState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,storedWords: null == storedWords ? _self._storedWords : storedWords // ignore: cast_nullable_to_non_nullable
as List<Word>,storedTrainings: null == storedTrainings ? _self._storedTrainings : storedTrainings // ignore: cast_nullable_to_non_nullable
as List<Training>,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,filterCounts: null == filterCounts ? _self._filterCounts : filterCounts // ignore: cast_nullable_to_non_nullable
as Map<WordFilter, int>,trainings: null == trainings ? _self._trainings : trainings // ignore: cast_nullable_to_non_nullable
as List<Training>,doneTodayIds: null == doneTodayIds ? _self._doneTodayIds : doneTodayIds // ignore: cast_nullable_to_non_nullable
as Set<String>,todayWeekday: null == todayWeekday ? _self.todayWeekday : todayWeekday // ignore: cast_nullable_to_non_nullable
as int,streak: null == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as int,hasHistory: null == hasHistory ? _self.hasHistory : hasHistory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
