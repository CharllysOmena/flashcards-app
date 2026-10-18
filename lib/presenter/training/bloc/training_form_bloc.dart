import 'dart:math';

import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/notification_service.dart';
import 'package:flashcards/presenter/shared/formatters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_form_bloc.freezed.dart';
part 'training_form_event.dart';
part 'training_form_state.dart';

class TrainingFormBloc extends Bloc<TrainingFormEvent, TrainingFormState> {
  TrainingFormBloc(
    this._trainingRepository,
    this._wordRepository,
    this._notificationService,
    this._languageRepository,
    this._clock,
  ) : super(const TrainingFormState()) {
    on<TrainingFormEvent>(
      (event, emit) => event.when(
        started: (id) => _onStarted(id, emit),
        timeChanged: (hour, minute) => _onTimeChanged(hour, minute, emit),
        weekdayToggled: (weekday) => _onWeekdayToggled(weekday, emit),
        allDaysSelected: () => _onWeekdaysReplaced(allDays, emit),
        weekdaysSelected: () => _onWeekdaysReplaced(workDays, emit),
        wordClassChanged: (wordClass) => _onWordClassChanged(wordClass, emit),
        languageChanged: (language) => _onLanguageChanged(language, emit),
        countIncremented: () => _onCountChanged(state.wordCount + 1, emit),
        countDecremented: () => _onCountChanged(state.wordCount - 1, emit),
        submitted: () => _onSubmitted(emit),
      ),
    );
  }

  static const allDays = [1, 2, 3, 4, 5, 6, 7];
  static const workDays = [1, 2, 3, 4, 5];
  static const minWordCount = 1;

  final TrainingRepository _trainingRepository;
  final WordRepository _wordRepository;
  final NotificationService _notificationService;
  final LanguageRepository _languageRepository;
  final Clock _clock;

  Future<void> _onStarted(String? id, Emitter<TrainingFormState> emit) async {
    final original = id == null ? null : await _trainingRepository.getById(id);
    final language =
        original?.language ?? await _languageRepository.getActive();
    final totalWords = await _countWords(language, original?.wordClass);
    emit(
      original == null
          ? TrainingFormState(
              status: TrainingFormStatus.editing,
              language: language,
              totalWords: totalWords,
            )
          : TrainingFormState(
              status: TrainingFormStatus.editing,
              original: original,
              hour: original.hour,
              minute: original.minute,
              weekdays: [...original.weekdays]..sort(),
              language: language,
              wordClass: original.wordClass,
              wordCount: original.wordCount,
              totalWords: totalWords,
            ),
    );
  }

  Future<void> _onTimeChanged(
    int hour,
    int minute,
    Emitter<TrainingFormState> emit,
  ) async {
    emit(state.copyWith(hour: hour, minute: minute));
  }

  Future<void> _onWeekdayToggled(
    int weekday,
    Emitter<TrainingFormState> emit,
  ) async {
    final weekdays = state.weekdays.contains(weekday)
        ? state.weekdays.where((day) => day != weekday).toList()
        : ([...state.weekdays, weekday]..sort());
    emit(state.copyWith(weekdays: weekdays, weekdaysInvalid: false));
  }

  Future<void> _onWeekdaysReplaced(
    List<int> weekdays,
    Emitter<TrainingFormState> emit,
  ) async {
    emit(state.copyWith(weekdays: weekdays, weekdaysInvalid: false));
  }

  Future<void> _onWordClassChanged(
    WordClass? wordClass,
    Emitter<TrainingFormState> emit,
  ) async {
    final totalWords = await _countWords(state.language, wordClass);
    emit(state.copyWith(wordClass: wordClass, totalWords: totalWords));
  }

  Future<void> _onLanguageChanged(
    Language language,
    Emitter<TrainingFormState> emit,
  ) async {
    final totalWords = await _countWords(language, state.wordClass);
    emit(state.copyWith(language: language, totalWords: totalWords));
  }

  Future<void> _onCountChanged(
    int count,
    Emitter<TrainingFormState> emit,
  ) async {
    emit(state.copyWith(wordCount: max(minWordCount, count)));
  }

  Future<void> _onSubmitted(Emitter<TrainingFormState> emit) async {
    if (state.status != TrainingFormStatus.editing) {
      return;
    }
    if (state.weekdays.isEmpty) {
      emit(state.copyWith(weekdaysInvalid: true));
      return;
    }
    final now = _clock();
    final training = Training(
      id: state.original?.id ?? now.microsecondsSinceEpoch.toString(),
      hour: state.hour,
      minute: state.minute,
      weekdays: state.weekdays,
      wordCount: state.wordCount,
      createdAt: state.original?.createdAt ?? now,
      language: state.language,
      wordClass: state.wordClass,
    );
    final isFirstTraining = (await _trainingRepository.getAll()).isEmpty;
    if (isFirstTraining) {
      await _notificationService.requestPermission();
    }
    await _trainingRepository.save(training);
    await _notificationService.cancelTraining(training.id);
    await _notificationService.scheduleTraining(
      training,
      wordCount: state.totalWords == 0
          ? training.wordCount
          : min(training.wordCount, state.totalWords),
      languageLabel: languageLabel(training.language),
    );
    emit(state.copyWith(status: TrainingFormStatus.saved));
  }

  Future<int> _countWords(Language language, WordClass? wordClass) async {
    final words = await _wordRepository.getAll();
    return words
        .where(
          (word) =>
              word.language == language &&
              (wordClass == null || word.wordClass == wordClass),
        )
        .length;
  }
}
