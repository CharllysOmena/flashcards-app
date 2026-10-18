import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_list_bloc.freezed.dart';
part 'word_list_event.dart';
part 'word_list_state.dart';

class WordListBloc extends Bloc<WordListEvent, WordListState> {
  WordListBloc(this._repository, this._languageRepository)
    : super(const WordListState.loading()) {
    on<WordListEvent>(
      (event, emit) => event.when(
        started: () => _onStarted(emit),
        searchChanged: (query) => _onSearchChanged(query, emit),
        deleted: _onDeleted,
      ),
    );
  }

  final WordRepository _repository;
  final LanguageRepository _languageRepository;

  Future<void> _onStarted(Emitter<WordListState> emit) async {
    final initialLanguage = await _languageRepository.getActive();
    await Future.wait([
      emit.forEach(
        _repository.watchAll(),
        onData: (words) => state.maybeWhen(
          ready: (_, language, _, _, query) => _ready(words, language, query),
          orElse: () => _ready(words, initialLanguage, ''),
        ),
      ),
      emit.forEach(
        _languageRepository.watchActive(),
        onData: (language) => state.maybeWhen(
          ready: (storedWords, _, _, _, query) =>
              _ready(storedWords, language, query),
          orElse: () => state,
        ),
      ),
    ]);
  }

  Future<void> _onSearchChanged(
    String query,
    Emitter<WordListState> emit,
  ) async {
    state.whenOrNull(
      ready: (storedWords, language, _, _, _) =>
          emit(_ready(storedWords, language, query)),
    );
  }

  Future<void> _onDeleted(String id) => _repository.delete(id);

  WordListState _ready(
    List<Word> storedWords,
    Language language,
    String query,
  ) {
    final needle = query.trim().toLowerCase();
    final words = storedWords
        .where((word) => word.language == language)
        .toList();
    return WordListState.ready(
      storedWords: storedWords,
      language: language,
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
