// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'word_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WordListEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WordListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WordListEvent()';
}


}

/// @nodoc
class $WordListEventCopyWith<$Res>  {
$WordListEventCopyWith(WordListEvent _, $Res Function(WordListEvent) __);
}


/// Adds pattern-matching-related methods to [WordListEvent].
extension WordListEventPatterns on WordListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WordListStarted value)?  started,TResult Function( _SearchChanged value)?  searchChanged,TResult Function( _WordListDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordListStarted() when started != null:
return started(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _WordListDeleted() when deleted != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WordListStarted value)  started,required TResult Function( _SearchChanged value)  searchChanged,required TResult Function( _WordListDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case _WordListStarted():
return started(_that);case _SearchChanged():
return searchChanged(_that);case _WordListDeleted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WordListStarted value)?  started,TResult? Function( _SearchChanged value)?  searchChanged,TResult? Function( _WordListDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case _WordListStarted() when started != null:
return started(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _WordListDeleted() when deleted != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String query)?  searchChanged,TResult Function( String id)?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordListStarted() when started != null:
return started();case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _WordListDeleted() when deleted != null:
return deleted(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String query)  searchChanged,required TResult Function( String id)  deleted,}) {final _that = this;
switch (_that) {
case _WordListStarted():
return started();case _SearchChanged():
return searchChanged(_that.query);case _WordListDeleted():
return deleted(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String query)?  searchChanged,TResult? Function( String id)?  deleted,}) {final _that = this;
switch (_that) {
case _WordListStarted() when started != null:
return started();case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _WordListDeleted() when deleted != null:
return deleted(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _WordListStarted implements WordListEvent {
  const _WordListStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordListStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WordListEvent.started()';
}


}




/// @nodoc


class _SearchChanged implements WordListEvent {
  const _SearchChanged(this.query);
  

 final  String query;

/// Create a copy of WordListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchChangedCopyWith<_SearchChanged> get copyWith => __$SearchChangedCopyWithImpl<_SearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'WordListEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchChangedCopyWith<$Res> implements $WordListEventCopyWith<$Res> {
  factory _$SearchChangedCopyWith(_SearchChanged value, $Res Function(_SearchChanged) _then) = __$SearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchChangedCopyWithImpl<$Res>
    implements _$SearchChangedCopyWith<$Res> {
  __$SearchChangedCopyWithImpl(this._self, this._then);

  final _SearchChanged _self;
  final $Res Function(_SearchChanged) _then;

/// Create a copy of WordListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _WordListDeleted implements WordListEvent {
  const _WordListDeleted(this.id);
  

 final  String id;

/// Create a copy of WordListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordListDeletedCopyWith<_WordListDeleted> get copyWith => __$WordListDeletedCopyWithImpl<_WordListDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordListDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WordListEvent.deleted(id: $id)';
}


}

/// @nodoc
abstract mixin class _$WordListDeletedCopyWith<$Res> implements $WordListEventCopyWith<$Res> {
  factory _$WordListDeletedCopyWith(_WordListDeleted value, $Res Function(_WordListDeleted) _then) = __$WordListDeletedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$WordListDeletedCopyWithImpl<$Res>
    implements _$WordListDeletedCopyWith<$Res> {
  __$WordListDeletedCopyWithImpl(this._self, this._then);

  final _WordListDeleted _self;
  final $Res Function(_WordListDeleted) _then;

/// Create a copy of WordListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_WordListDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WordListState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WordListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WordListState()';
}


}

/// @nodoc
class $WordListStateCopyWith<$Res>  {
$WordListStateCopyWith(WordListState _, $Res Function(WordListState) __);
}


/// Adds pattern-matching-related methods to [WordListState].
extension WordListStatePatterns on WordListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WordListLoading value)?  loading,TResult Function( _WordListReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WordListLoading() when loading != null:
return loading(_that);case _WordListReady() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WordListLoading value)  loading,required TResult Function( _WordListReady value)  ready,}){
final _that = this;
switch (_that) {
case _WordListLoading():
return loading(_that);case _WordListReady():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WordListLoading value)?  loading,TResult? Function( _WordListReady value)?  ready,}){
final _that = this;
switch (_that) {
case _WordListLoading() when loading != null:
return loading(_that);case _WordListReady() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Word> storedWords,  Language language,  List<Word> allWords,  List<Word> visibleWords,  String query)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WordListLoading() when loading != null:
return loading();case _WordListReady() when ready != null:
return ready(_that.storedWords,_that.language,_that.allWords,_that.visibleWords,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Word> storedWords,  Language language,  List<Word> allWords,  List<Word> visibleWords,  String query)  ready,}) {final _that = this;
switch (_that) {
case _WordListLoading():
return loading();case _WordListReady():
return ready(_that.storedWords,_that.language,_that.allWords,_that.visibleWords,_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Word> storedWords,  Language language,  List<Word> allWords,  List<Word> visibleWords,  String query)?  ready,}) {final _that = this;
switch (_that) {
case _WordListLoading() when loading != null:
return loading();case _WordListReady() when ready != null:
return ready(_that.storedWords,_that.language,_that.allWords,_that.visibleWords,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _WordListLoading implements WordListState {
  const _WordListLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordListLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WordListState.loading()';
}


}




/// @nodoc


class _WordListReady implements WordListState {
  const _WordListReady({required  List<Word> storedWords, required this.language, required  List<Word> allWords, required  List<Word> visibleWords, this.query = ''}): _storedWords = storedWords,_allWords = allWords,_visibleWords = visibleWords;
  

 final  List<Word> _storedWords;
 List<Word> get storedWords {
  if (_storedWords is EqualUnmodifiableListView) return _storedWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_storedWords);
}

 final  Language language;
 final  List<Word> _allWords;
 List<Word> get allWords {
  if (_allWords is EqualUnmodifiableListView) return _allWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allWords);
}

 final  List<Word> _visibleWords;
 List<Word> get visibleWords {
  if (_visibleWords is EqualUnmodifiableListView) return _visibleWords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visibleWords);
}

@JsonKey() final  String query;

/// Create a copy of WordListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WordListReadyCopyWith<_WordListReady> get copyWith => __$WordListReadyCopyWithImpl<_WordListReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WordListReady&&const DeepCollectionEquality().equals(other.storedWords, _storedWords)&&(identical(other.language, language) || other.language == language)&&const DeepCollectionEquality().equals(other.allWords, _allWords)&&const DeepCollectionEquality().equals(other.visibleWords, _visibleWords)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_storedWords),language,const DeepCollectionEquality().hash(_allWords),const DeepCollectionEquality().hash(_visibleWords),query);
}

@override
String toString() {
    return 'WordListState.ready(storedWords: $storedWords, language: $language, allWords: $allWords, visibleWords: $visibleWords, query: $query)';
}


}

/// @nodoc
abstract mixin class _$WordListReadyCopyWith<$Res> implements $WordListStateCopyWith<$Res> {
  factory _$WordListReadyCopyWith(_WordListReady value, $Res Function(_WordListReady) _then) = __$WordListReadyCopyWithImpl;
@useResult
$Res call({
 List<Word> storedWords, Language language, List<Word> allWords, List<Word> visibleWords, String query
});




}
/// @nodoc
class __$WordListReadyCopyWithImpl<$Res>
    implements _$WordListReadyCopyWith<$Res> {
  __$WordListReadyCopyWithImpl(this._self, this._then);

  final _WordListReady _self;
  final $Res Function(_WordListReady) _then;

/// Create a copy of WordListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? storedWords = null,Object? language = null,Object? allWords = null,Object? visibleWords = null,Object? query = null,}) {
  return _then(_WordListReady(
storedWords: null == storedWords ? _self._storedWords : storedWords // ignore: cast_nullable_to_non_nullable
as List<Word>,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,allWords: null == allWords ? _self._allWords : allWords // ignore: cast_nullable_to_non_nullable
as List<Word>,visibleWords: null == visibleWords ? _self._visibleWords : visibleWords // ignore: cast_nullable_to_non_nullable
as List<Word>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
