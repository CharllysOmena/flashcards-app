part of 'word_form_bloc.dart';

@freezed
sealed class WordFormEvent with _$WordFormEvent {
  const factory WordFormEvent.started({String? id}) = _WordFormStarted;
  const factory WordFormEvent.termChanged(String term) = _TermChanged;
  const factory WordFormEvent.translationChanged(String translation) =
      _TranslationChanged;
  const factory WordFormEvent.wordClassChanged(WordClass? wordClass) =
      _WordClassChanged;
  const factory WordFormEvent.languageChanged(Language language) =
      _LanguageChanged;
  const factory WordFormEvent.submitted() = _WordFormSubmitted;
  const factory WordFormEvent.deleted() = _WordFormDeleted;
}
