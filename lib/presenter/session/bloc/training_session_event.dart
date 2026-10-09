part of 'training_session_bloc.dart';

@freezed
sealed class TrainingSessionEvent with _$TrainingSessionEvent {
  const factory TrainingSessionEvent.started({String? trainingId}) =
      _SessionStarted;
  const factory TrainingSessionEvent.flipped() = _Flipped;
  const factory TrainingSessionEvent.answered({required bool remembered}) =
      _Answered;
  const factory TrainingSessionEvent.restarted() = _Restarted;
}
