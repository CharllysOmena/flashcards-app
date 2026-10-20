// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Word {

 String get id; String get term; String get translation; DateTime get createdAt; Language get language; WordClass? get wordClass; WordResult? get lastResult; int get timesSeen; int get timesForgotten; List<WordResult> get recentResults; DateTime? get lastTrainedAt;
/// Create a copy of Word
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WordCopyWith<Word> get copyWith => _$WordCopyWithImpl<Word>(this as Word, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Word;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Word&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.term, _this.term) || other.term == _this.term)&&(identical(other.translation, _this.translation) || other.translation == _this.translation)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.wordClass, _this.wordClass) || other.wordClass == _this.wordClass)&&(identical(other.lastResult, _this.lastResult) || other.lastResult == _this.lastResult)&&(identical(other.timesSeen, _this.timesSeen) || other.timesSeen == _this.timesSeen)&&(identical(other.timesForgotten, _this.timesForgotten) || other.timesForgotten == _this.timesForgotten)&&const DeepCollectionEquality().equals(other.recentResults, _this.recentResults)&&(identical(other.lastTrainedAt, _this.lastTrainedAt) || other.lastTrainedAt == _this.lastTrainedAt));
}


@override
int get hashCode {
  final _this = this as Word;
  return Object.hash(runtimeType,_this.id,_this.term,_this.translation,_this.createdAt,_this.language,_this.wordClass,_this.lastResult,_this.timesSeen,_this.timesForgotten,const DeepCollectionEquality().hash(_this.recentResults),_this.lastTrainedAt);
}

@override
String toString() {
  final _this = this as Word;
  return 'Word(id: ${_this.id}, term: ${_this.term}, translation: ${_this.translation}, createdAt: ${_this.createdAt}, language: ${_this.language}, wordClass: ${_this.wordClass}, lastResult: ${_this.lastResult}, timesSeen: ${_this.timesSeen}, timesForgotten: ${_this.timesForgotten}, recentResults: ${_this.recentResults}, lastTrainedAt: ${_this.lastTrainedAt})';
}


}

/// @nodoc
abstract mixin class $WordCopyWith<$Res>  {
  factory $WordCopyWith(Word value, $Res Function(Word) _then) = _$WordCopyWithImpl;
@useResult
$Res call({
 String id, String term, String translation, DateTime createdAt, Language language, WordClass? wordClass, WordResult? lastResult, int timesSeen, int timesForgotten, List<WordResult> recentResults, DateTime? lastTrainedAt
});




}
/// @nodoc
class _$WordCopyWithImpl<$Res>
    implements $WordCopyWith<$Res> {
  _$WordCopyWithImpl(this._self, this._then);

  final Word _self;
  final $Res Function(Word) _then;

/// Create a copy of Word
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? term = null,Object? translation = null,Object? createdAt = null,Object? language = null,Object? wordClass = freezed,Object? lastResult = freezed,Object? timesSeen = null,Object? timesForgotten = null,Object? recentResults = null,Object? lastTrainedAt = freezed,}) {
  return _then(Word(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as String,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,lastResult: freezed == lastResult ? _self.lastResult : lastResult // ignore: cast_nullable_to_non_nullable
as WordResult?,timesSeen: null == timesSeen ? _self.timesSeen : timesSeen // ignore: cast_nullable_to_non_nullable
as int,timesForgotten: null == timesForgotten ? _self.timesForgotten : timesForgotten // ignore: cast_nullable_to_non_nullable
as int,recentResults: null == recentResults ? _self.recentResults : recentResults // ignore: cast_nullable_to_non_nullable
as List<WordResult>,lastTrainedAt: freezed == lastTrainedAt ? _self.lastTrainedAt : lastTrainedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Word].
extension WordPatterns on Word {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Word value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Word() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Word value)  $default,){
final _that = this;
switch (_that) {
case _Word():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Word value)?  $default,){
final _that = this;
switch (_that) {
case _Word() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String term,  String translation,  DateTime createdAt,  Language language,  WordClass? wordClass,  WordResult? lastResult,  int timesSeen,  int timesForgotten,  List<WordResult> recentResults,  DateTime? lastTrainedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Word() when $default != null:
return $default(_that.id,_that.term,_that.translation,_that.createdAt,_that.language,_that.wordClass,_that.lastResult,_that.timesSeen,_that.timesForgotten,_that.recentResults,_that.lastTrainedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String term,  String translation,  DateTime createdAt,  Language language,  WordClass? wordClass,  WordResult? lastResult,  int timesSeen,  int timesForgotten,  List<WordResult> recentResults,  DateTime? lastTrainedAt)  $default,) {final _that = this;
switch (_that) {
case _Word():
return $default(_that.id,_that.term,_that.translation,_that.createdAt,_that.language,_that.wordClass,_that.lastResult,_that.timesSeen,_that.timesForgotten,_that.recentResults,_that.lastTrainedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String term,  String translation,  DateTime createdAt,  Language language,  WordClass? wordClass,  WordResult? lastResult,  int timesSeen,  int timesForgotten,  List<WordResult> recentResults,  DateTime? lastTrainedAt)?  $default,) {final _that = this;
switch (_that) {
case _Word() when $default != null:
return $default(_that.id,_that.term,_that.translation,_that.createdAt,_that.language,_that.wordClass,_that.lastResult,_that.timesSeen,_that.timesForgotten,_that.recentResults,_that.lastTrainedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Word implements Word {
  const _Word({required this.id, required this.term, required this.translation, required this.createdAt, required this.language, this.wordClass, this.lastResult, this.timesSeen = 0, this.timesForgotten = 0,  List<WordResult> recentResults = const <WordResult>[], this.lastTrainedAt}): _recentResults = recentResults;
  

@override final  String id;
@override final  String term;
@override final  String translation;
@override final  DateTime createdAt;
@override final  Language language;
@override final  WordClass? wordClass;
@override final  WordResult? lastResult;
@override@JsonKey() final  int timesSeen;
@override@JsonKey() final  int timesForgotten;
 final  List<WordResult> _recentResults;
@override@JsonKey() List<WordResult> get recentResults {
  if (_recentResults is EqualUnmodifiableListView) return _recentResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentResults);
}

@override final  DateTime? lastTrainedAt;

/// Create a copy of Word
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordCopyWith<_Word> get copyWith => __$WordCopyWithImpl<_Word>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Word&&(identical(other.id, id) || other.id == id)&&(identical(other.term, term) || other.term == term)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.language, language) || other.language == language)&&(identical(other.wordClass, wordClass) || other.wordClass == wordClass)&&(identical(other.lastResult, lastResult) || other.lastResult == lastResult)&&(identical(other.timesSeen, timesSeen) || other.timesSeen == timesSeen)&&(identical(other.timesForgotten, timesForgotten) || other.timesForgotten == timesForgotten)&&const DeepCollectionEquality().equals(other.recentResults, _recentResults)&&(identical(other.lastTrainedAt, lastTrainedAt) || other.lastTrainedAt == lastTrainedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,term,translation,createdAt,language,wordClass,lastResult,timesSeen,timesForgotten,const DeepCollectionEquality().hash(_recentResults),lastTrainedAt);
}

@override
String toString() {
    return 'Word(id: $id, term: $term, translation: $translation, createdAt: $createdAt, language: $language, wordClass: $wordClass, lastResult: $lastResult, timesSeen: $timesSeen, timesForgotten: $timesForgotten, recentResults: $recentResults, lastTrainedAt: $lastTrainedAt)';
}


}

/// @nodoc
abstract mixin class _$WordCopyWith<$Res> implements $WordCopyWith<$Res> {
  factory _$WordCopyWith(_Word value, $Res Function(_Word) _then) = __$WordCopyWithImpl;
@override @useResult
$Res call({
 String id, String term, String translation, DateTime createdAt, Language language, WordClass? wordClass, WordResult? lastResult, int timesSeen, int timesForgotten, List<WordResult> recentResults, DateTime? lastTrainedAt
});




}
/// @nodoc
class __$WordCopyWithImpl<$Res>
    implements _$WordCopyWith<$Res> {
  __$WordCopyWithImpl(this._self, this._then);

  final _Word _self;
  final $Res Function(_Word) _then;

/// Create a copy of Word
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? term = null,Object? translation = null,Object? createdAt = null,Object? language = null,Object? wordClass = freezed,Object? lastResult = freezed,Object? timesSeen = null,Object? timesForgotten = null,Object? recentResults = null,Object? lastTrainedAt = freezed,}) {
  return _then(_Word(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as String,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,wordClass: freezed == wordClass ? _self.wordClass : wordClass // ignore: cast_nullable_to_non_nullable
as WordClass?,lastResult: freezed == lastResult ? _self.lastResult : lastResult // ignore: cast_nullable_to_non_nullable
as WordResult?,timesSeen: null == timesSeen ? _self.timesSeen : timesSeen // ignore: cast_nullable_to_non_nullable
as int,timesForgotten: null == timesForgotten ? _self.timesForgotten : timesForgotten // ignore: cast_nullable_to_non_nullable
as int,recentResults: null == recentResults ? _self._recentResults : recentResults // ignore: cast_nullable_to_non_nullable
as List<WordResult>,lastTrainedAt: freezed == lastTrainedAt ? _self.lastTrainedAt : lastTrainedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
