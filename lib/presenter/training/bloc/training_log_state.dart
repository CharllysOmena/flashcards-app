part of 'training_log_bloc.dart';

@freezed
sealed class TrainingLogState with _$TrainingLogState {
  const factory TrainingLogState.loading() = _TrainingLogLoading;
  const factory TrainingLogState.missing() = _TrainingLogMissing;
  const factory TrainingLogState.ready({
    required Training training,
    required List<TrainingLogEntry> entries,
    required int doneCount,
    required int missedCount,
  }) = _TrainingLogReady;
}
