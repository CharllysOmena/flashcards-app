import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'word_form_bloc.freezed.dart';
part 'word_form_event.dart';
part 'word_form_state.dart';

class WordFormBloc extends Bloc<WordFormEvent, WordFormState> {
  WordFormBloc(this._repository, this._languageRepository, this._clock)
    : super(const WordFormState()) {
    on<WordFormEvent>(
      (event, emit) => event.when(
        started: (id) => _onStarted(id, emit),
        termChanged: (term) => _onTermChanged(term, emit),
        translationChanged: (translation) =>
            _onTranslationChanged(translation, emit),
        wordClassChanged: (wordClass) => _onWordClassChanged(wordClass, emit),
        languageChanged: (language) => _onLanguageChanged(language, emit),
        submitted: () => _onSubmitted(emit),
        deleted: () => _onDeleted(emit),
      ),
    );
  }

  final WordRepository _repository;
  final LanguageRepository _languageRepository;
  final Clock _clock;

  Future<void> _onStarted(String? id, Emitter<WordFormState> emit) async {
    final original = id == null ? null : await _repository.getById(id);
    emit(
      WordFormState(
        status: WordFormStatus.editing,
        original: original,
        term: original?.term ?? '',
        translation: original?.translation ?? '',
        wordClass: original?.wordClass,
        language: original?.language ?? await _languageRepository.getActive(),
      ),
    );
  }

  Future<void> _onTermChanged(String term, Emitter<WordFormState> emit) async {
    emit(state.copyWith(term: term, termInvalid: false));
  }

  Future<void> _onTranslationChanged(
    String translation,
    Emitter<WordFormState> emit,
  ) async {
    emit(state.copyWith(translation: translation, translationInvalid: false));
  }

  Future<void> _onWordClassChanged(
    WordClass? wordClass,
    Emitter<WordFormState> emit,
  ) async {
    emit(state.copyWith(wordClass: wordClass));
  }

  Future<void> _onLanguageChanged(
    Language language,
    Emitter<WordFormState> emit,
  ) async {
    emit(state.copyWith(language: language));
  }

  Future<void> _onSubmitted(Emitter<WordFormState> emit) async {
    if (state.status != WordFormStatus.editing) {
      return;
    }
    final term = state.term.trim();
    final translation = state.translation.trim();
    if (term.isEmpty || translation.isEmpty) {
      emit(
        state.copyWith(
          termInvalid: term.isEmpty,
          translationInvalid: translation.isEmpty,
        ),
      );
      return;
    }
    final now = _clock();
    final original = state.original;
    await _repository.save(
      original == null
          ? Word(
              id: now.microsecondsSinceEpoch.toString(),
              term: term,
              translation: translation,
              createdAt: now,
              language: state.language,
              wordClass: state.wordClass,
            )
          : original.copyWith(
              term: term,
              translation: translation,
              language: state.language,
              wordClass: state.wordClass,
            ),
    );
    emit(state.copyWith(status: WordFormStatus.saved));
  }

  Future<void> _onDeleted(Emitter<WordFormState> emit) async {
    final original = state.original;
    if (original == null) {
      return;
    }
    await _repository.delete(original.id);
    emit(state.copyWith(status: WordFormStatus.deleted));
  }
}
