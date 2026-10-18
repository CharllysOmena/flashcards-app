part of 'word_list_bloc.dart';

@freezed
sealed class WordListState with _$WordListState {
  const factory WordListState.loading() = _WordListLoading;
  const factory WordListState.ready({
    required List<Word> storedWords,
    required Language language,
    required List<Word> allWords,
    required List<Word> visibleWords,
    @Default('') String query,
  }) = _WordListReady;
}
