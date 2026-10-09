part of 'training_bloc.dart';

@freezed
sealed class TrainingEvent with _$TrainingEvent {
  const factory TrainingEvent.started() = _TrainingStarted;
  const factory TrainingEvent.trainingDeleted(String id) = _TrainingDeleted;
}
