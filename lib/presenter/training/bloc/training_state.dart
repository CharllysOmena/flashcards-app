part of 'training_bloc.dart';

@freezed
abstract class TrainingState with _$TrainingState {
  const factory TrainingState({
    @Default(true) bool isLoading,
    @Default(Language.english) Language language,
    @Default(<Word>[]) List<Word> storedWords,
    @Default(<Training>[]) List<Training> storedTrainings,
    @Default(0) int wordCount,
    @Default(<WordFilter, int>{}) Map<WordFilter, int> filterCounts,
    @Default(<Training>[]) List<Training> trainings,
    @Default(<String>{}) Set<String> doneTodayIds,
    @Default(0) int todayWeekday,
    @Default(0) int streak,
    @Default(false) bool hasHistory,
  }) = _TrainingState;
}
