part of 'training_log_bloc.dart';

@freezed
sealed class TrainingLogEvent with _$TrainingLogEvent {
  const factory TrainingLogEvent.started(String id) = _TrainingLogStarted;
}
