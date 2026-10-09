part of 'history_bloc.dart';

@freezed
sealed class HistoryState with _$HistoryState {
  const factory HistoryState.loading() = _HistoryLoading;
  const factory HistoryState.ready({
    required List<TrainingDay> days,
    required DateTime month,
    required DateTime today,
    required List<int> trainedDaysInMonth,
    required int streak,
    required bool canGoNext,
  }) = _HistoryReady;
}
