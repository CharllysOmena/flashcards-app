part of 'training_session_bloc.dart';

@freezed
abstract class StreakDay with _$StreakDay {
  const factory StreakDay({
    required DateTime date,
    required bool trained,
    required bool isToday,
  }) = _StreakDay;
}

@freezed
sealed class TrainingSessionState with _$TrainingSessionState {
  const factory TrainingSessionState.loading() = _SessionLoading;
  const factory TrainingSessionState.empty({
    Language? language,
    WordClass? wordClass,
    @Default(WordFilter.all) WordFilter filter,
  }) = _SessionEmpty;
  const factory TrainingSessionState.inProgress({
    required List<Word> words,
    required int index,
    required bool isFlipped,
    required List<bool> answers,
    String? trainingId,
    @Default(WordFilter.all) WordFilter filter,
  }) = _SessionInProgress;
  const factory TrainingSessionState.finished({
    required int total,
    required int remembered,
    required List<Word> toReview,
    required int streak,
    required List<StreakDay> lastDays,
    String? trainingId,
    @Default(WordFilter.all) WordFilter filter,
  }) = _SessionFinished;
}
