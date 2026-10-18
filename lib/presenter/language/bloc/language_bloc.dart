import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'language_bloc.freezed.dart';
part 'language_event.dart';
part 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc(this._repository) : super(const LanguageState()) {
    on<LanguageEvent>(
      (event, emit) =>
          event.when(started: () => _onStarted(emit), changed: _onChanged),
    );
  }

  final LanguageRepository _repository;

  Future<void> _onStarted(Emitter<LanguageState> emit) {
    return emit.forEach(
      _repository.watchActive(),
      onData: (language) => LanguageState(language: language),
    );
  }

  Future<void> _onChanged(Language language) => _repository.setActive(language);
}
