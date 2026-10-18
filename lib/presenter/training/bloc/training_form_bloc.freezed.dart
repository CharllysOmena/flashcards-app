// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_form_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingFormEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingFormEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingFormEvent()';
}


}

/// @nodoc
class $TrainingFormEventCopyWith<$Res>  {
$TrainingFormEventCopyWith(TrainingFormEvent _, $Res Function(TrainingFormEvent) __);
}


/// Adds pattern-matching-related methods to [TrainingFormEvent].
extension TrainingFormEventPatterns on TrainingFormEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TrainingFormStarted value)?  started,TResult Function( _TimeChanged value)?  timeChanged,TResult Function( _WeekdayToggled value)?  weekdayToggled,TResult Function( _AllDaysSelected value)?  allDaysSelected,TResult Function( _WeekdaysSelected value)?  weekdaysSelected,TResult Function( _WordClassChanged value)?  wordClassChanged,TResult Function( _LanguageChanged value)?  languageChanged,TResult Function( _CountIncremented value)?  countIncremented,TResult Function( _CountDecremented value)?  countDecremented,TResult Function( _TrainingFormSubmitted value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingFormStarted() when started != null:
return started(_that);case _TimeChanged() when timeChanged != null:
return timeChanged(_that);case _WeekdayToggled() when weekdayToggled != null:
return weekdayToggled(_that);case _AllDaysSelected() when allDaysSelected != null:
return allDaysSelected(_that);case _WeekdaysSelected() when weekdaysSelected != null:
return weekdaysSelected(_that);case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that);case _CountIncremented() when countIncremented != null:
return countIncremented(_that);case _CountDecremented() when countDecremented != null:
return countDecremented(_that);case _TrainingFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TrainingFormStarted value)  started,required TResult Function( _TimeChanged value)  timeChanged,required TResult Function( _WeekdayToggled value)  weekdayToggled,required TResult Function( _AllDaysSelected value)  allDaysSelected,required TResult Function( _WeekdaysSelected value)  weekdaysSelected,required TResult Function( _WordClassChanged value)  wordClassChanged,required TResult Function( _LanguageChanged value)  languageChanged,required TResult Function( _CountIncremented value)  countIncremented,required TResult Function( _CountDecremented value)  countDecremented,required TResult Function( _TrainingFormSubmitted value)  submitted,}){
final _that = this;
switch (_that) {
case _TrainingFormStarted():
return started(_that);case _TimeChanged():
return timeChanged(_that);case _WeekdayToggled():
return weekdayToggled(_that);case _AllDaysSelected():
return allDaysSelected(_that);case _WeekdaysSelected():
return weekdaysSelected(_that);case _WordClassChanged():
return wordClassChanged(_that);case _LanguageChanged():
return languageChanged(_that);case _CountIncremented():
return countIncremented(_that);case _CountDecremented():
return countDecremented(_that);case _TrainingFormSubmitted():
return submitted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TrainingFormStarted value)?  started,TResult? Function( _TimeChanged value)?  timeChanged,TResult? Function( _WeekdayToggled value)?  weekdayToggled,TResult? Function( _AllDaysSelected value)?  allDaysSelected,TResult? Function( _WeekdaysSelected value)?  weekdaysSelected,TResult? Function( _WordClassChanged value)?  wordClassChanged,TResult? Function( _LanguageChanged value)?  languageChanged,TResult? Function( _CountIncremented value)?  countIncremented,TResult? Function( _CountDecremented value)?  countDecremented,TResult? Function( _TrainingFormSubmitted value)?  submitted,}){
final _that = this;
switch (_that) {
case _TrainingFormStarted() when started != null:
return started(_that);case _TimeChanged() when timeChanged != null:
return timeChanged(_that);case _WeekdayToggled() when weekdayToggled != null:
return weekdayToggled(_that);case _AllDaysSelected() when allDaysSelected != null:
return allDaysSelected(_that);case _WeekdaysSelected() when weekdaysSelected != null:
return weekdaysSelected(_that);case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that);case _CountIncremented() when countIncremented != null:
return countIncremented(_that);case _CountDecremented() when countDecremented != null:
return countDecremented(_that);case _TrainingFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? id)?  started,TResult Function( int hour,  int minute)?  timeChanged,TResult Function( int weekday)?  weekdayToggled,TResult Function()?  allDaysSelected,TResult Function()?  weekdaysSelected,TResult Function( WordClass? wordClass)?  wordClassChanged,TResult Function( Language language)?  languageChanged,TResult Function()?  countIncremented,TResult Function()?  countDecremented,TResult Function()?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingFormStarted() when started != null:
return started(_that.id);case _TimeChanged() when timeChanged != null:
return timeChanged(_that.hour,_that.minute);case _WeekdayToggled() when weekdayToggled != null:
return weekdayToggled(_that.weekday);case _AllDaysSelected() when allDaysSelected != null:
return allDaysSelected();case _WeekdaysSelected() when weekdaysSelected != null:
return weekdaysSelected();case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that.wordClass);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that.language);case _CountIncremented() when countIncremented != null:
return countIncremented();case _CountDecremented() when countDecremented != null:
return countDecremented();case _TrainingFormSubmitted() when submitted != null:
return submitted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? id)  started,required TResult Function( int hour,  int minute)  timeChanged,required TResult Function( int weekday)  weekdayToggled,required TResult Function()  allDaysSelected,required TResult Function()  weekdaysSelected,required TResult Function( WordClass? wordClass)  wordClassChanged,required TResult Function( Language language)  languageChanged,required TResult Function()  countIncremented,required TResult Function()  countDecremented,required TResult Function()  submitted,}) {final _that = this;
switch (_that) {
case _TrainingFormStarted():
return started(_that.id);case _TimeChanged():
return timeChanged(_that.hour,_that.minute);case _WeekdayToggled():
return weekdayToggled(_that.weekday);case _AllDaysSelected():
return allDaysSelected();case _WeekdaysSelected():
return weekdaysSelected();case _WordClassChanged():
return wordClassChanged(_that.wordClass);case _LanguageChanged():
return languageChanged(_that.language);case _CountIncremented():
return countIncremented();case _CountDecremented():
return countDecremented();case _TrainingFormSubmitted():
return submitted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? id)?  started,TResult? Function( int hour,  int minute)?  timeChanged,TResult? Function( int weekday)?  weekdayToggled,TResult? Function()?  allDaysSelected,TResult? Function()?  weekdaysSelected,TResult? Function( WordClass? wordClass)?  wordClassChanged,TResult? Function( Language language)?  languageChanged,TResult? Function()?  countIncremented,TResult? Function()?  countDecremented,TResult? Function()?  submitted,}) {final _that = this;
switch (_that) {
case _TrainingFormStarted() when started != null:
return started(_that.id);case _TimeChanged() when timeChanged != null:
return timeChanged(_that.hour,_that.minute);case _WeekdayToggled() when weekdayToggled != null:
return weekdayToggled(_that.weekday);case _AllDaysSelected() when allDaysSelected != null:
return allDaysSelected();case _WeekdaysSelected() when weekdaysSelected != null:
return weekdaysSelected();case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that.wordClass);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that.language);case _CountIncremented() when countIncremented != null:
return countIncremented();case _CountDecremented() when countDecremented != null:
return countDecremented();case _TrainingFormSubmitted() when submitted != null:
return submitted();case _:
  return null;

}
}

}

/// @nodoc


class _TrainingFormStarted implements TrainingFormEvent {
  const _TrainingFormStarted({this.id});
  

 final  String? id;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingFormStartedCopyWith<_TrainingFormStarted> get copyWith => __$TrainingFormStartedCopyWithImpl<_TrainingFormStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingFormStarted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'TrainingFormEvent.started(id: $id)';
}


}

/// @nodoc
abstract mixin class _$TrainingFormStartedCopyWith<$Res> implements $TrainingFormEventCopyWith<$Res> {
  factory _$TrainingFormStartedCopyWith(_TrainingFormStarted value, $Res Function(_TrainingFormStarted) _then) = __$TrainingFormStartedCopyWithImpl;
@useResult
$Res call({
 String? id
});




}
/// @nodoc
class __$TrainingFormStartedCopyWithImpl<$Res>
    implements _$TrainingFormStartedCopyWith<$Res> {
  __$TrainingFormStartedCopyWithImpl(this._self, this._then);

  final _TrainingFormStarted _self;
  final $Res Function(_TrainingFormStarted) _then;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = freezed,}) {
  return _then(_TrainingFormStarted(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _TimeChanged implements TrainingFormEvent {
  const _TimeChanged({required this.hour, required this.minute});
  

 final  int hour;
 final  int minute;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeChangedCopyWith<_TimeChanged> get copyWith => __$TimeChangedCopyWithImpl<_TimeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeChanged&&(identical(other.hour, hour) || other.hour == hour)&&(identical(other.minute, minute) || other.minute == minute));
}


@override
int get hashCode {
    return Object.hash(runtimeType,hour,minute);
}

@override
String toString() {
    return 'TrainingFormEvent.timeChanged(hour: $hour, minute: $minute)';
}


}

/// @nodoc
abstract mixin class _$TimeChangedCopyWith<$Res> implements $TrainingFormEventCopyWith<$Res> {
  factory _$TimeChangedCopyWith(_TimeChanged value, $Res Function(_TimeChanged) _then) = __$TimeChangedCopyWithImpl;
@useResult
$Res call({
 int hour, int minute
});




}
/// @nodoc
class __$TimeChangedCopyWithImpl<$Res>
    implements _$TimeChangedCopyWith<$Res> {
  __$TimeChangedCopyWithImpl(this._self, this._then);

  final _TimeChanged _self;
  final $Res Function(_TimeChanged) _then;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hour = null,Object? minute = null,}) {
  return _then(_TimeChanged(
hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,minute: null == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _WeekdayToggled implements TrainingFormEvent {
  const _WeekdayToggled(this.weekday);
  

 final  int weekday;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeekdayToggledCopyWith<_WeekdayToggled> get copyWith => __$WeekdayToggledCopyWithImpl<_WeekdayToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekdayToggled&&(identical(other.weekday, weekday) || other.weekday == weekday));
}


@override
int get hashCode {
    return Object.hash(runtimeType,weekday);
}

@override
String toString() {
    return 'TrainingFormEvent.weekdayToggled(weekday: $weekday)';
}


}

/// @nodoc
abstract mixin class _$WeekdayToggledCopyWith<$Res> implements $TrainingFormEventCopyWith<$Res> {
  factory _$WeekdayToggledCopyWith(_WeekdayToggled value, $Res Function(_WeekdayToggled) _then) = __$WeekdayToggledCopyWithImpl;
@useResult
$Res call({
 int weekday
});




}
/// @nodoc
class __$WeekdayToggledCopyWithImpl<$Res>
    implements _$WeekdayToggledCopyWith<$Res> {
  __$WeekdayToggledCopyWithImpl(this._self, this._then);

  final _WeekdayToggled _self;
  final $Res Function(_WeekdayToggled) _then;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? weekday = null,}) {
  return _then(_WeekdayToggled(
null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _AllDaysSelected implements TrainingFormEvent {
  const _AllDaysSelected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllDaysSelected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingFormEvent.allDaysSelected()';
}


}




/// @nodoc


class _WeekdaysSelected implements TrainingFormEvent {
  const _WeekdaysSelected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekdaysSelected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingFormEvent.weekdaysSelected()';
}


}




/// @nodoc


class _WordClassChanged implements TrainingFormEvent {
  const _WordClassChanged(this.wordClass);
  

 final  WordClass? wordClass;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordClassChangedCopyWith<_WordClassChanged> get copyWith => __$WordClassChangedCopyWithImpl<_WordClassChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordClassChanged&&(identical(other.wordClass, wordClass) || other.wordClass == wordClass));
}


@override
int get hashCode {
    return Object.hash(runtimeType,wordClass);
}

@override
String toString() {
    return 'TrainingFormEvent.wordClassChanged(wordClass: $wordClass)';
}


}

/// @nodoc
abstract mixin class _$WordClassChangedCopyWith<$Res> implements $TrainingFormEventCopyWith<$Res> {
  factory _$WordClassChangedCopyWith(_WordClassChanged value, $Res Function(_WordClassChanged) _then) = __$WordClassChangedCopyWithImpl;
@useResult
$Res call({
 WordClass? wordClass
});




}
/// @nodoc
class __$WordClassChangedCopyWithImpl<$Res>
    implements _$WordClassChangedCopyWith<$Res> {
  __$WordClassChangedCopyWithImpl(this._self, this._then);

  final _WordClassChanged _self;
  final $Res Function(_WordClassChanged) _then;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? wordClass = freezed,}) {
  return _then(_WordClassChanged(
freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,
  ));
}


}

/// @nodoc


class _LanguageChanged implements TrainingFormEvent {
  const _LanguageChanged(this.language);
  

 final  Language language;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageChangedCopyWith<_LanguageChanged> get copyWith => __$LanguageChangedCopyWithImpl<_LanguageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageChanged&&(identical(other.language, language) || other.language == language));
}


@override
int get hashCode {
    return Object.hash(runtimeType,language);
}

@override
String toString() {
    return 'TrainingFormEvent.languageChanged(language: $language)';
}


}

/// @nodoc
abstract mixin class _$LanguageChangedCopyWith<$Res> implements $TrainingFormEventCopyWith<$Res> {
  factory _$LanguageChangedCopyWith(_LanguageChanged value, $Res Function(_LanguageChanged) _then) = __$LanguageChangedCopyWithImpl;
@useResult
$Res call({
 Language language
});




}
/// @nodoc
class __$LanguageChangedCopyWithImpl<$Res>
    implements _$LanguageChangedCopyWith<$Res> {
  __$LanguageChangedCopyWithImpl(this._self, this._then);

  final _LanguageChanged _self;
  final $Res Function(_LanguageChanged) _then;

/// Create a copy of TrainingFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? language = null,}) {
  return _then(_LanguageChanged(
null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,
  ));
}


}

/// @nodoc


class _CountIncremented implements TrainingFormEvent {
  const _CountIncremented();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountIncremented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingFormEvent.countIncremented()';
}


}




/// @nodoc


class _CountDecremented implements TrainingFormEvent {
  const _CountDecremented();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountDecremented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingFormEvent.countDecremented()';
}


}




/// @nodoc


class _TrainingFormSubmitted implements TrainingFormEvent {
  const _TrainingFormSubmitted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingFormSubmitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TrainingFormEvent.submitted()';
}


}




/// @nodoc
mixin _$TrainingFormState {

 TrainingFormStatus get status; Training? get original; int get hour; int get minute; List<int> get weekdays; Language get language; WordClass? get wordClass; int get wordCount; int get totalWords; bool get weekdaysInvalid;
/// Create a copy of TrainingFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingFormStateCopyWith<TrainingFormState> get copyWith => _$TrainingFormStateCopyWithImpl<TrainingFormState>(this as TrainingFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrainingFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingFormState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.original, _this.original) || other.original == _this.original)&&(identical(other.hour, _this.hour) || other.hour == _this.hour)&&(identical(other.minute, _this.minute) || other.minute == _this.minute)&&const DeepCollectionEquality().equals(other.weekdays, _this.weekdays)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.wordClass, _this.wordClass) || other.wordClass == _this.wordClass)&&(identical(other.wordCount, _this.wordCount) || other.wordCount == _this.wordCount)&&(identical(other.totalWords, _this.totalWords) || other.totalWords == _this.totalWords)&&(identical(other.weekdaysInvalid, _this.weekdaysInvalid) || other.weekdaysInvalid == _this.weekdaysInvalid));
}


@override
int get hashCode {
  final _this = this as TrainingFormState;
  return Object.hash(runtimeType,_this.status,_this.original,_this.hour,_this.minute,const DeepCollectionEquality().hash(_this.weekdays),_this.language,_this.wordClass,_this.wordCount,_this.totalWords,_this.weekdaysInvalid);
}

@override
String toString() {
  final _this = this as TrainingFormState;
  return 'TrainingFormState(status: ${_this.status}, original: ${_this.original}, hour: ${_this.hour}, minute: ${_this.minute}, weekdays: ${_this.weekdays}, language: ${_this.language}, wordClass: ${_this.wordClass}, wordCount: ${_this.wordCount}, totalWords: ${_this.totalWords}, weekdaysInvalid: ${_this.weekdaysInvalid})';
}


}

/// @nodoc
abstract mixin class $TrainingFormStateCopyWith<$Res>  {
  factory $TrainingFormStateCopyWith(TrainingFormState value, $Res Function(TrainingFormState) _then) = _$TrainingFormStateCopyWithImpl;
@useResult
$Res call({
 TrainingFormStatus status, Training? original, int hour, int minute, List<int> weekdays, Language language, WordClass? wordClass, int wordCount, int totalWords, bool weekdaysInvalid
});


$TrainingCopyWith<$Res>? get original;

}
/// @nodoc
class _$TrainingFormStateCopyWithImpl<$Res>
    implements $TrainingFormStateCopyWith<$Res> {
  _$TrainingFormStateCopyWithImpl(this._self, this._then);

  final TrainingFormState _self;
  final $Res Function(TrainingFormState) _then;

/// Create a copy of TrainingFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? original = freezed,Object? hour = null,Object? minute = null,Object? weekdays = null,Object? language = null,Object? wordClass = freezed,Object? wordCount = null,Object? totalWords = null,Object? weekdaysInvalid = null,}) {
  return _then(TrainingFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TrainingFormStatus,original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as Training?,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,minute: null == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int,weekdays: null == weekdays ? _self.weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<int>,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,totalWords: null == totalWords ? _self.totalWords : totalWords // ignore: cast_nullable_to_non_nullable
as int,weekdaysInvalid: null == weekdaysInvalid ? _self.weekdaysInvalid : weekdaysInvalid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of TrainingFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrainingCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $TrainingCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrainingFormState].
extension TrainingFormStatePatterns on TrainingFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingFormState value)  $default,){
final _that = this;
switch (_that) {
case _TrainingFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingFormState value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrainingFormStatus status,  Training? original,  int hour,  int minute,  List<int> weekdays,  Language language,  WordClass? wordClass,  int wordCount,  int totalWords,  bool weekdaysInvalid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingFormState() when $default != null:
return $default(_that.status,_that.original,_that.hour,_that.minute,_that.weekdays,_that.language,_that.wordClass,_that.wordCount,_that.totalWords,_that.weekdaysInvalid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrainingFormStatus status,  Training? original,  int hour,  int minute,  List<int> weekdays,  Language language,  WordClass? wordClass,  int wordCount,  int totalWords,  bool weekdaysInvalid)  $default,) {final _that = this;
switch (_that) {
case _TrainingFormState():
return $default(_that.status,_that.original,_that.hour,_that.minute,_that.weekdays,_that.language,_that.wordClass,_that.wordCount,_that.totalWords,_that.weekdaysInvalid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrainingFormStatus status,  Training? original,  int hour,  int minute,  List<int> weekdays,  Language language,  WordClass? wordClass,  int wordCount,  int totalWords,  bool weekdaysInvalid)?  $default,) {final _that = this;
switch (_that) {
case _TrainingFormState() when $default != null:
return $default(_that.status,_that.original,_that.hour,_that.minute,_that.weekdays,_that.language,_that.wordClass,_that.wordCount,_that.totalWords,_that.weekdaysInvalid);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingFormState implements TrainingFormState {
  const _TrainingFormState({this.status = TrainingFormStatus.loading, this.original, this.hour = 8, this.minute = 0,  List<int> weekdays = const <int>[1, 3, 5], this.language = Language.english, this.wordClass, this.wordCount = 10, this.totalWords = 0, this.weekdaysInvalid = false}): _weekdays = weekdays;
  

@override@JsonKey() final  TrainingFormStatus status;
@override final  Training? original;
@override@JsonKey() final  int hour;
@override@JsonKey() final  int minute;
 final  List<int> _weekdays;
@override@JsonKey() List<int> get weekdays {
  if (_weekdays is EqualUnmodifiableListView) return _weekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekdays);
}

@override@JsonKey() final  Language language;
@override final  WordClass? wordClass;
@override@JsonKey() final  int wordCount;
@override@JsonKey() final  int totalWords;
@override@JsonKey() final  bool weekdaysInvalid;

/// Create a copy of TrainingFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingFormStateCopyWith<_TrainingFormState> get copyWith => __$TrainingFormStateCopyWithImpl<_TrainingFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.original, original) || other.original == original)&&(identical(other.hour, hour) || other.hour == hour)&&(identical(other.minute, minute) || other.minute == minute)&&const DeepCollectionEquality().equals(other.weekdays, _weekdays)&&(identical(other.language, language) || other.language == language)&&(identical(other.wordClass, wordClass) || other.wordClass == wordClass)&&(identical(other.wordCount, wordCount) || other.wordCount == wordCount)&&(identical(other.totalWords, totalWords) || other.totalWords == totalWords)&&(identical(other.weekdaysInvalid, weekdaysInvalid) || other.weekdaysInvalid == weekdaysInvalid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,original,hour,minute,const DeepCollectionEquality().hash(_weekdays),language,wordClass,wordCount,totalWords,weekdaysInvalid);
}

@override
String toString() {
    return 'TrainingFormState(status: $status, original: $original, hour: $hour, minute: $minute, weekdays: $weekdays, language: $language, wordClass: $wordClass, wordCount: $wordCount, totalWords: $totalWords, weekdaysInvalid: $weekdaysInvalid)';
}


}

/// @nodoc
abstract mixin class _$TrainingFormStateCopyWith<$Res> implements $TrainingFormStateCopyWith<$Res> {
  factory _$TrainingFormStateCopyWith(_TrainingFormState value, $Res Function(_TrainingFormState) _then) = __$TrainingFormStateCopyWithImpl;
@override @useResult
$Res call({
 TrainingFormStatus status, Training? original, int hour, int minute, List<int> weekdays, Language language, WordClass? wordClass, int wordCount, int totalWords, bool weekdaysInvalid
});


@override $TrainingCopyWith<$Res>? get original;

}
/// @nodoc
class __$TrainingFormStateCopyWithImpl<$Res>
    implements _$TrainingFormStateCopyWith<$Res> {
  __$TrainingFormStateCopyWithImpl(this._self, this._then);

  final _TrainingFormState _self;
  final $Res Function(_TrainingFormState) _then;

/// Create a copy of TrainingFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? original = freezed,Object? hour = null,Object? minute = null,Object? weekdays = null,Object? language = null,Object? wordClass = freezed,Object? wordCount = null,Object? totalWords = null,Object? weekdaysInvalid = null,}) {
  return _then(_TrainingFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TrainingFormStatus,original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as Training?,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,minute: null == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int,weekdays: null == weekdays ? _self._weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<int>,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,wordCount: null == wordCount ? _self.wordCount : wordCount // ignore: cast_nullable_to_non_nullable
as int,totalWords: null == totalWords ? _self.totalWords : totalWords // ignore: cast_nullable_to_non_nullable
as int,weekdaysInvalid: null == weekdaysInvalid ? _self.weekdaysInvalid : weekdaysInvalid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TrainingFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrainingCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $TrainingCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

// dart format on
