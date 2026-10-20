import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/notification_service.dart';
import 'package:flashcards/domain/usecases/calculate_streak.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_bloc.freezed.dart';
part 'training_event.dart';
part 'training_state.dart';

class TrainingBloc extends Bloc<TrainingEvent, TrainingState> {
  TrainingBloc(
    this._wordRepository,
    this._trainingRepository,
    this._recordRepository,
    this._historyRepository,
    this._notificationService,
    this._languageRepository,
    this._clock,
  ) : super(const TrainingState()) {
    on<TrainingEvent>(
      (event, emit) => event.when(
        started: () => _onStarted(emit),
        trainingDeleted: _onTrainingDeleted,
      ),
    );
  }

  final WordRepository _wordRepository;
  final TrainingRepository _trainingRepository;
  final TrainingRecordRepository _recordRepository;
  final TrainingHistoryRepository _historyRepository;
  final NotificationService _notificationService;
  final LanguageRepository _languageRepository;
  final Clock _clock;

  Future<void> _onStarted(Emitter<TrainingState> emit) async {
    emit(state.copyWith(language: await _languageRepository.getActive()));
    await Future.wait([
      emit.forEach(
        _languageRepository.watchActive(),
        onData: (language) => state.copyWith(
          language: language,
          wordCount: _countWords(state.storedWords, language),
          filterCounts: _countByFilter(state.storedWords, language),
          trainings: _trainingsOf(state.storedTrainings, language),
        ),
      ),
      emit.forEach(
        _wordRepository.watchAll(),
        onData: (words) => state.copyWith(
          isLoading: false,
          storedWords: words,
          wordCount: _countWords(words, state.language),
          filterCounts: _countByFilter(words, state.language),
        ),
      ),
      emit.forEach(
        _trainingRepository.watchAll(),
        onData: (trainings) => state.copyWith(
          storedTrainings: trainings,
          trainings: _trainingsOf(trainings, state.language),
        ),
      ),
      emit.forEach(
        _recordRepository.watchAll(),
        onData: (records) {
          final today = dateOnly(_clock());
          return state.copyWith(
            todayWeekday: today.weekday,
            doneTodayIds: {
              for (final record in records)
                if (record.date == today) record.trainingId,
            },
          );
        },
      ),
      emit.forEach(
        _historyRepository.watchAll(),
        onData: (days) => state.copyWith(
          streak: calculateStreak(days, _clock()),
          hasHistory: days.isNotEmpty,
        ),
      ),
    ]);
  }

  int _countWords(List<Word> words, Language language) =>
      words.where((word) => word.language == language).length;

  Map<WordFilter, int> _countByFilter(List<Word> words, Language language) =>
      countWordsByFilter(words.where((word) => word.language == language));

  List<Training> _trainingsOf(List<Training> trainings, Language language) =>
      trainings.where((training) => training.language == language).toList()
        ..sort(
          (a, b) => (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute),
        );

  Future<void> _onTrainingDeleted(String id) async {
    await _trainingRepository.delete(id);
    await _recordRepository.deleteByTraining(id);
    await _notificationService.cancelTraining(id);
  }
}
