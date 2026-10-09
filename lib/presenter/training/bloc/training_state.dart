part of 'training_bloc.dart';

@freezed
abstract class TrainingState with _$TrainingState {
  const factory TrainingState({
    @Default(true) bool isLoading,
    @Default(0) int wordCount,
    @Default(<Training>[]) List<Training> trainings,
    @Default(<String>{}) Set<String> doneTodayIds,
    @Default(0) int todayWeekday,
    @Default(0) int streak,
    @Default(false) bool hasHistory,
  }) = _TrainingState;
}
