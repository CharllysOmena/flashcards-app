// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_form_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WordFormEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WordFormEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WordFormEvent()';
}


}

/// @nodoc
class $WordFormEventCopyWith<$Res>  {
$WordFormEventCopyWith(WordFormEvent _, $Res Function(WordFormEvent) __);
}


/// Adds pattern-matching-related methods to [WordFormEvent].
extension WordFormEventPatterns on WordFormEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WordFormStarted value)?  started,TResult Function( _TermChanged value)?  termChanged,TResult Function( _TranslationChanged value)?  translationChanged,TResult Function( _WordClassChanged value)?  wordClassChanged,TResult Function( _LanguageChanged value)?  languageChanged,TResult Function( _WordFormSubmitted value)?  submitted,TResult Function( _WordFormDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordFormStarted() when started != null:
return started(_that);case _TermChanged() when termChanged != null:
return termChanged(_that);case _TranslationChanged() when translationChanged != null:
return translationChanged(_that);case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that);case _WordFormSubmitted() when submitted != null:
return submitted(_that);case _WordFormDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WordFormStarted value)  started,required TResult Function( _TermChanged value)  termChanged,required TResult Function( _TranslationChanged value)  translationChanged,required TResult Function( _WordClassChanged value)  wordClassChanged,required TResult Function( _LanguageChanged value)  languageChanged,required TResult Function( _WordFormSubmitted value)  submitted,required TResult Function( _WordFormDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case _WordFormStarted():
return started(_that);case _TermChanged():
return termChanged(_that);case _TranslationChanged():
return translationChanged(_that);case _WordClassChanged():
return wordClassChanged(_that);case _LanguageChanged():
return languageChanged(_that);case _WordFormSubmitted():
return submitted(_that);case _WordFormDeleted():
return deleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WordFormStarted value)?  started,TResult? Function( _TermChanged value)?  termChanged,TResult? Function( _TranslationChanged value)?  translationChanged,TResult? Function( _WordClassChanged value)?  wordClassChanged,TResult? Function( _LanguageChanged value)?  languageChanged,TResult? Function( _WordFormSubmitted value)?  submitted,TResult? Function( _WordFormDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case _WordFormStarted() when started != null:
return started(_that);case _TermChanged() when termChanged != null:
return termChanged(_that);case _TranslationChanged() when translationChanged != null:
return translationChanged(_that);case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that);case _WordFormSubmitted() when submitted != null:
return submitted(_that);case _WordFormDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? id)?  started,TResult Function( String term)?  termChanged,TResult Function( String translation)?  translationChanged,TResult Function( WordClass? wordClass)?  wordClassChanged,TResult Function( Language language)?  languageChanged,TResult Function()?  submitted,TResult Function()?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordFormStarted() when started != null:
return started(_that.id);case _TermChanged() when termChanged != null:
return termChanged(_that.term);case _TranslationChanged() when translationChanged != null:
return translationChanged(_that.translation);case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that.wordClass);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that.language);case _WordFormSubmitted() when submitted != null:
return submitted();case _WordFormDeleted() when deleted != null:
return deleted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? id)  started,required TResult Function( String term)  termChanged,required TResult Function( String translation)  translationChanged,required TResult Function( WordClass? wordClass)  wordClassChanged,required TResult Function( Language language)  languageChanged,required TResult Function()  submitted,required TResult Function()  deleted,}) {final _that = this;
switch (_that) {
case _WordFormStarted():
return started(_that.id);case _TermChanged():
return termChanged(_that.term);case _TranslationChanged():
return translationChanged(_that.translation);case _WordClassChanged():
return wordClassChanged(_that.wordClass);case _LanguageChanged():
return languageChanged(_that.language);case _WordFormSubmitted():
return submitted();case _WordFormDeleted():
return deleted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? id)?  started,TResult? Function( String term)?  termChanged,TResult? Function( String translation)?  translationChanged,TResult? Function( WordClass? wordClass)?  wordClassChanged,TResult? Function( Language language)?  languageChanged,TResult? Function()?  submitted,TResult? Function()?  deleted,}) {final _that = this;
switch (_that) {
case _WordFormStarted() when started != null:
return started(_that.id);case _TermChanged() when termChanged != null:
return termChanged(_that.term);case _TranslationChanged() when translationChanged != null:
return translationChanged(_that.translation);case _WordClassChanged() when wordClassChanged != null:
return wordClassChanged(_that.wordClass);case _LanguageChanged() when languageChanged != null:
return languageChanged(_that.language);case _WordFormSubmitted() when submitted != null:
return submitted();case _WordFormDeleted() when deleted != null:
return deleted();case _:
  return null;

}
}

}

/// @nodoc


class _WordFormStarted implements WordFormEvent {
  const _WordFormStarted({this.id});
  

 final  String? id;

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordFormStartedCopyWith<_WordFormStarted> get copyWith => __$WordFormStartedCopyWithImpl<_WordFormStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordFormStarted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WordFormEvent.started(id: $id)';
}


}

/// @nodoc
abstract mixin class _$WordFormStartedCopyWith<$Res> implements $WordFormEventCopyWith<$Res> {
  factory _$WordFormStartedCopyWith(_WordFormStarted value, $Res Function(_WordFormStarted) _then) = __$WordFormStartedCopyWithImpl;
@useResult
$Res call({
 String? id
});




}
/// @nodoc
class __$WordFormStartedCopyWithImpl<$Res>
    implements _$WordFormStartedCopyWith<$Res> {
  __$WordFormStartedCopyWithImpl(this._self, this._then);

  final _WordFormStarted _self;
  final $Res Function(_WordFormStarted) _then;

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = freezed,}) {
  return _then(_WordFormStarted(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _TermChanged implements WordFormEvent {
  const _TermChanged(this.term);
  

 final  String term;

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TermChangedCopyWith<_TermChanged> get copyWith => __$TermChangedCopyWithImpl<_TermChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TermChanged&&(identical(other.term, term) || other.term == term));
}


@override
int get hashCode {
    return Object.hash(runtimeType,term);
}

@override
String toString() {
    return 'WordFormEvent.termChanged(term: $term)';
}


}

/// @nodoc
abstract mixin class _$TermChangedCopyWith<$Res> implements $WordFormEventCopyWith<$Res> {
  factory _$TermChangedCopyWith(_TermChanged value, $Res Function(_TermChanged) _then) = __$TermChangedCopyWithImpl;
@useResult
$Res call({
 String term
});




}
/// @nodoc
class __$TermChangedCopyWithImpl<$Res>
    implements _$TermChangedCopyWith<$Res> {
  __$TermChangedCopyWithImpl(this._self, this._then);

  final _TermChanged _self;
  final $Res Function(_TermChanged) _then;

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? term = null,}) {
  return _then(_TermChanged(
null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TranslationChanged implements WordFormEvent {
  const _TranslationChanged(this.translation);
  

 final  String translation;

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TranslationChangedCopyWith<_TranslationChanged> get copyWith => __$TranslationChangedCopyWithImpl<_TranslationChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TranslationChanged&&(identical(other.translation, translation) || other.translation == translation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,translation);
}

@override
String toString() {
    return 'WordFormEvent.translationChanged(translation: $translation)';
}


}

/// @nodoc
abstract mixin class _$TranslationChangedCopyWith<$Res> implements $WordFormEventCopyWith<$Res> {
  factory _$TranslationChangedCopyWith(_TranslationChanged value, $Res Function(_TranslationChanged) _then) = __$TranslationChangedCopyWithImpl;
@useResult
$Res call({
 String translation
});




}
/// @nodoc
class __$TranslationChangedCopyWithImpl<$Res>
    implements _$TranslationChangedCopyWith<$Res> {
  __$TranslationChangedCopyWithImpl(this._self, this._then);

  final _TranslationChanged _self;
  final $Res Function(_TranslationChanged) _then;

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? translation = null,}) {
  return _then(_TranslationChanged(
null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _WordClassChanged implements WordFormEvent {
  const _WordClassChanged(this.wordClass);
  

 final  WordClass? wordClass;

/// Create a copy of WordFormEvent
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
    return 'WordFormEvent.wordClassChanged(wordClass: $wordClass)';
}


}

/// @nodoc
abstract mixin class _$WordClassChangedCopyWith<$Res> implements $WordFormEventCopyWith<$Res> {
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

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? wordClass = freezed,}) {
  return _then(_WordClassChanged(
freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,
  ));
}


}

/// @nodoc


class _LanguageChanged implements WordFormEvent {
  const _LanguageChanged(this.language);
  

 final  Language language;

/// Create a copy of WordFormEvent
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
    return 'WordFormEvent.languageChanged(language: $language)';
}


}

/// @nodoc
abstract mixin class _$LanguageChangedCopyWith<$Res> implements $WordFormEventCopyWith<$Res> {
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

/// Create a copy of WordFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? language = null,}) {
  return _then(_LanguageChanged(
null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,
  ));
}


}

/// @nodoc


class _WordFormSubmitted implements WordFormEvent {
  const _WordFormSubmitted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordFormSubmitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WordFormEvent.submitted()';
}


}




/// @nodoc


class _WordFormDeleted implements WordFormEvent {
  const _WordFormDeleted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordFormDeleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WordFormEvent.deleted()';
}


}




/// @nodoc
mixin _$WordFormState {

 WordFormStatus get status; Word? get original; String get term; String get translation; WordClass? get wordClass; Language get language; bool get termInvalid; bool get translationInvalid;
/// Create a copy of WordFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordFormStateCopyWith<WordFormState> get copyWith => _$WordFormStateCopyWithImpl<WordFormState>(this as WordFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WordFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WordFormState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.original, _this.original) || other.original == _this.original)&&(identical(other.term, _this.term) || other.term == _this.term)&&(identical(other.translation, _this.translation) || other.translation == _this.translation)&&(identical(other.wordClass, _this.wordClass) || other.wordClass == _this.wordClass)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.termInvalid, _this.termInvalid) || other.termInvalid == _this.termInvalid)&&(identical(other.translationInvalid, _this.translationInvalid) || other.translationInvalid == _this.translationInvalid));
}


@override
int get hashCode {
  final _this = this as WordFormState;
  return Object.hash(runtimeType,_this.status,_this.original,_this.term,_this.translation,_this.wordClass,_this.language,_this.termInvalid,_this.translationInvalid);
}

@override
String toString() {
  final _this = this as WordFormState;
  return 'WordFormState(status: ${_this.status}, original: ${_this.original}, term: ${_this.term}, translation: ${_this.translation}, wordClass: ${_this.wordClass}, language: ${_this.language}, termInvalid: ${_this.termInvalid}, translationInvalid: ${_this.translationInvalid})';
}


}

/// @nodoc
abstract mixin class $WordFormStateCopyWith<$Res>  {
  factory $WordFormStateCopyWith(WordFormState value, $Res Function(WordFormState) _then) = _$WordFormStateCopyWithImpl;
@useResult
$Res call({
 WordFormStatus status, Word? original, String term, String translation, WordClass? wordClass, Language language, bool termInvalid, bool translationInvalid
});


$WordCopyWith<$Res>? get original;

}
/// @nodoc
class _$WordFormStateCopyWithImpl<$Res>
    implements $WordFormStateCopyWith<$Res> {
  _$WordFormStateCopyWithImpl(this._self, this._then);

  final WordFormState _self;
  final $Res Function(WordFormState) _then;

/// Create a copy of WordFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? original = freezed,Object? term = null,Object? translation = null,Object? wordClass = freezed,Object? language = null,Object? termInvalid = null,Object? translationInvalid = null,}) {
  return _then(WordFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WordFormStatus,original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as Word?,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as String,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,termInvalid: null == termInvalid ? _self.termInvalid : termInvalid // ignore: cast_nullable_to_non_nullable
as bool,translationInvalid: null == translationInvalid ? _self.translationInvalid : translationInvalid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WordFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WordCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $WordCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}


/// Adds pattern-matching-related methods to [WordFormState].
extension WordFormStatePatterns on WordFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WordFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WordFormState value)  $default,){
final _that = this;
switch (_that) {
case _WordFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WordFormState value)?  $default,){
final _that = this;
switch (_that) {
case _WordFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WordFormStatus status,  Word? original,  String term,  String translation,  WordClass? wordClass,  Language language,  bool termInvalid,  bool translationInvalid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordFormState() when $default != null:
return $default(_that.status,_that.original,_that.term,_that.translation,_that.wordClass,_that.language,_that.termInvalid,_that.translationInvalid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WordFormStatus status,  Word? original,  String term,  String translation,  WordClass? wordClass,  Language language,  bool termInvalid,  bool translationInvalid)  $default,) {final _that = this;
switch (_that) {
case _WordFormState():
return $default(_that.status,_that.original,_that.term,_that.translation,_that.wordClass,_that.language,_that.termInvalid,_that.translationInvalid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WordFormStatus status,  Word? original,  String term,  String translation,  WordClass? wordClass,  Language language,  bool termInvalid,  bool translationInvalid)?  $default,) {final _that = this;
switch (_that) {
case _WordFormState() when $default != null:
return $default(_that.status,_that.original,_that.term,_that.translation,_that.wordClass,_that.language,_that.termInvalid,_that.translationInvalid);case _:
  return null;

}
}

}

/// @nodoc


class _WordFormState implements WordFormState {
  const _WordFormState({this.status = WordFormStatus.loading, this.original, this.term = '', this.translation = '', this.wordClass, this.language = Language.english, this.termInvalid = false, this.translationInvalid = false});
  

@override@JsonKey() final  WordFormStatus status;
@override final  Word? original;
@override@JsonKey() final  String term;
@override@JsonKey() final  String translation;
@override final  WordClass? wordClass;
@override@JsonKey() final  Language language;
@override@JsonKey() final  bool termInvalid;
@override@JsonKey() final  bool translationInvalid;

/// Create a copy of WordFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordFormStateCopyWith<_WordFormState> get copyWith => __$WordFormStateCopyWithImpl<_WordFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.original, original) || other.original == original)&&(identical(other.term, term) || other.term == term)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.wordClass, wordClass) || other.wordClass == wordClass)&&(identical(other.language, language) || other.language == language)&&(identical(other.termInvalid, termInvalid) || other.termInvalid == termInvalid)&&(identical(other.translationInvalid, translationInvalid) || other.translationInvalid == translationInvalid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,original,term,translation,wordClass,language,termInvalid,translationInvalid);
}

@override
String toString() {
    return 'WordFormState(status: $status, original: $original, term: $term, translation: $translation, wordClass: $wordClass, language: $language, termInvalid: $termInvalid, translationInvalid: $translationInvalid)';
}


}

/// @nodoc
abstract mixin class _$WordFormStateCopyWith<$Res> implements $WordFormStateCopyWith<$Res> {
  factory _$WordFormStateCopyWith(_WordFormState value, $Res Function(_WordFormState) _then) = __$WordFormStateCopyWithImpl;
@override @useResult
$Res call({
 WordFormStatus status, Word? original, String term, String translation, WordClass? wordClass, Language language, bool termInvalid, bool translationInvalid
});


@override $WordCopyWith<$Res>? get original;

}
/// @nodoc
class __$WordFormStateCopyWithImpl<$Res>
    implements _$WordFormStateCopyWith<$Res> {
  __$WordFormStateCopyWithImpl(this._self, this._then);

  final _WordFormState _self;
  final $Res Function(_WordFormState) _then;

/// Create a copy of WordFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? original = freezed,Object? term = null,Object? translation = null,Object? wordClass = freezed,Object? language = null,Object? termInvalid = null,Object? translationInvalid = null,}) {
  return _then(_WordFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WordFormStatus,original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as Word?,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as String,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,termInvalid: null == termInvalid ? _self.termInvalid : termInvalid // ignore: cast_nullable_to_non_nullable
as bool,translationInvalid: null == translationInvalid ? _self.translationInvalid : translationInvalid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WordFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WordCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $WordCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

// dart format on
