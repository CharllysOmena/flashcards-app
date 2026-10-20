import 'dart:math';

import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/usecases/calculate_streak.dart';
import 'package:flashcards/domain/usecases/recommend_words.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_session_bloc.freezed.dart';
part 'training_session_event.dart';
part 'training_session_state.dart';

class TrainingSessionBloc
    extends Bloc<TrainingSessionEvent, TrainingSessionState> {
  TrainingSessionBloc(
    this._wordRepository,
    this._trainingRepository,
    this._recordRepository,
    this._historyRepository,
    this._languageRepository,
    this._random,
    this._clock,
  ) : super(const TrainingSessionState.loading()) {
    on<TrainingSessionEvent>(
      (event, emit) => event.when(
        started: (trainingId, filter) => _onStarted(trainingId, filter, emit),
        flipped: () => _onFlipped(emit),
        answered: (remembered) => _onAnswered(remembered, emit),
        restarted: () => _onRestarted(emit),
      ),
    );
  }

  static const streakDaysShown = 7;

  final WordRepository _wordRepository;
  final TrainingRepository _trainingRepository;
  final TrainingRecordRepository _recordRepository;
  final TrainingHistoryRepository _historyRepository;
  final LanguageRepository _languageRepository;
  final Random _random;
  final Clock _clock;

  Future<void> _onStarted(
    String? trainingId,
    WordFilter requestedFilter,
    Emitter<TrainingSessionState> emit,
  ) async {
    emit(const TrainingSessionState.loading());
    final filter = trainingId == null ? requestedFilter : WordFilter.all;
    final training = trainingId == null
        ? null
        : await _trainingRepository.getById(trainingId);
    final language =
        training?.language ?? await _languageRepository.getActive();
    final wordClass = training?.wordClass;
    final allWords = await _wordRepository.getAll();
    final languageWords = [
      for (final word in allWords)
        if (word.language == language) word,
    ];
    final classWords = [
      for (final word in languageWords)
        if (wordClass == null || word.wordClass == wordClass) word,
    ];
    final words = filter == WordFilter.recommended
        ? recommendWords(classWords, _clock(), _random)
        : ([
            for (final word in classWords)
              if (filter.matches(word)) word,
          ]..shuffle(_random));
    if (words.isEmpty) {
      emit(
        TrainingSessionState.empty(
          language: allWords.isEmpty ? null : language,
          wordClass: languageWords.isEmpty ? null : wordClass,
          filter: classWords.isEmpty ? WordFilter.all : filter,
        ),
      );
      return;
    }
    final count = training == null
        ? words.length
        : min(max(training.wordCount, 1), words.length);
    emit(
      TrainingSessionState.inProgress(
        words: words.take(count).toList(),
        index: 0,
        isFlipped: false,
        answers: const [],
        trainingId: trainingId,
        filter: filter,
      ),
    );
  }

  Future<void> _onFlipped(Emitter<TrainingSessionState> emit) async {
    state.whenOrNull(
      inProgress: (words, index, isFlipped, answers, trainingId, filter) =>
          emit(
            TrainingSessionState.inProgress(
              words: words,
              index: index,
              isFlipped: !isFlipped,
              answers: answers,
              trainingId: trainingId,
              filter: filter,
            ),
          ),
    );
  }

  Future<void> _onAnswered(
    bool remembered,
    Emitter<TrainingSessionState> emit,
  ) async {
    await state.whenOrNull(
      inProgress: (words, index, isFlipped, answers, trainingId, filter) async {
        if (!isFlipped) {
          return;
        }
        final updated = [...answers, remembered];
        if (updated.length < words.length) {
          emit(
            TrainingSessionState.inProgress(
              words: words,
              index: index + 1,
              isFlipped: false,
              answers: updated,
              trainingId: trainingId,
              filter: filter,
            ),
          );
          return;
        }
        await _finish(words, updated, trainingId, filter, emit);
      },
    );
  }

  Future<void> _onRestarted(Emitter<TrainingSessionState> emit) {
    final (trainingId, filter) = state.maybeWhen(
      inProgress: (_, _, _, _, trainingId, filter) => (trainingId, filter),
      finished: (_, _, _, _, _, trainingId, filter) => (trainingId, filter),
      orElse: () => (null, WordFilter.all),
    );
    return _onStarted(trainingId, filter, emit);
  }

  Future<void> _finish(
    List<Word> words,
    List<bool> answers,
    String? trainingId,
    WordFilter filter,
    Emitter<TrainingSessionState> emit,
  ) async {
    final rememberedCount = answers.where((answer) => answer).length;
    await _historyRepository.registerSession(
      trained: words.length,
      remembered: rememberedCount,
    );
    if (trainingId != null &&
        await _trainingRepository.getById(trainingId) != null) {
      await _recordRepository.register(
        trainingId: trainingId,
        total: words.length,
        remembered: rememberedCount,
      );
    }
    await _wordRepository.saveResults({
      for (var i = 0; i < words.length; i++)
        words[i].id: answers[i] ? WordResult.remembered : WordResult.forgotten,
    }, at: _clock());
    final days = await _historyRepository.getAll();
    final today = dateOnly(_clock());
    final trainedDates = days.map((day) => dateOnly(day.date)).toSet();
    emit(
      TrainingSessionState.finished(
        total: words.length,
        remembered: rememberedCount,
        toReview: [
          for (var i = 0; i < words.length; i++)
            if (!answers[i]) words[i],
        ],
        streak: calculateStreak(days, today),
        lastDays: [
          for (var offset = streakDaysShown - 1; offset >= 0; offset--)
            _streakDay(
              DateTime(today.year, today.month, today.day - offset),
              trainedDates,
              today,
            ),
        ],
        trainingId: trainingId,
        filter: filter,
      ),
    );
  }

  StreakDay _streakDay(DateTime date, Set<DateTime> trained, DateTime today) =>
      StreakDay(
        date: date,
        trained: trained.contains(date),
        isToday: date == today,
      );
}
