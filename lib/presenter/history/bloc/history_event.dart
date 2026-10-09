part of 'history_bloc.dart';

@freezed
sealed class HistoryEvent with _$HistoryEvent {
  const factory HistoryEvent.started() = _HistoryStarted;
  const factory HistoryEvent.previousMonth() = _PreviousMonth;
  const factory HistoryEvent.nextMonth() = _NextMonth;
}
