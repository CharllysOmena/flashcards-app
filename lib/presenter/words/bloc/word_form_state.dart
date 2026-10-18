part of 'word_form_bloc.dart';

enum WordFormStatus { loading, editing, saved, deleted }

@freezed
abstract class WordFormState with _$WordFormState {
  const factory WordFormState({
    @Default(WordFormStatus.loading) WordFormStatus status,
    Word? original,
    @Default('') String term,
    @Default('') String translation,
    WordClass? wordClass,
    @Default(Language.english) Language language,
    @Default(false) bool termInvalid,
    @Default(false) bool translationInvalid,
  }) = _WordFormState;
}
