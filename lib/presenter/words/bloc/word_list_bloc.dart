import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_list_bloc.freezed.dart';
part 'word_list_event.dart';
part 'word_list_state.dart';

class WordListBloc extends Bloc<WordListEvent, WordListState> {
  WordListBloc(this._repository) : super(const WordListState.loading()) {
    on<WordListEvent>(
      (event, emit) => event.when(
        started: () => _onStarted(emit),
        searchChanged: (query) => _onSearchChanged(query, emit),
        deleted: _onDeleted,
      ),
    );
  }

  final WordRepository _repository;

  Future<void> _onStarted(Emitter<WordListState> emit) {
    return emit.forEach(
      _repository.watchAll(),
      onData: (words) => _ready(words, _currentQuery),
    );
  }

  Future<void> _onSearchChanged(
    String query,
    Emitter<WordListState> emit,
  ) async {
    state.whenOrNull(ready: (allWords, _, _) => emit(_ready(allWords, query)));
  }

  Future<void> _onDeleted(String id) => _repository.delete(id);

  String get _currentQuery =>
      state.maybeWhen(ready: (_, _, query) => query, orElse: () => '');

  WordListState _ready(List<Word> words, String query) {
    final needle = query.trim().toLowerCase();
    return WordListState.ready(
      allWords: words,
      visibleWords: needle.isEmpty
          ? words
          : words
                .where(
                  (word) =>
                      word.term.toLowerCase().contains(needle) ||
                      word.translation.toLowerCase().contains(needle),
                )
                .toList(),
      query: query,
    );
  }
}
