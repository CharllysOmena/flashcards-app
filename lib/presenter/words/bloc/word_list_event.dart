part of 'word_list_bloc.dart';

@freezed
sealed class WordListEvent with _$WordListEvent {
  const factory WordListEvent.started() = _WordListStarted;
  const factory WordListEvent.searchChanged(String query) = _SearchChanged;
  const factory WordListEvent.deleted(String id) = _WordListDeleted;
}
