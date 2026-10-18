part of 'training_form_bloc.dart';

@freezed
sealed class TrainingFormEvent with _$TrainingFormEvent {
  const factory TrainingFormEvent.started({String? id}) = _TrainingFormStarted;
  const factory TrainingFormEvent.timeChanged({
    required int hour,
    required int minute,
  }) = _TimeChanged;
  const factory TrainingFormEvent.weekdayToggled(int weekday) = _WeekdayToggled;
  const factory TrainingFormEvent.allDaysSelected() = _AllDaysSelected;
  const factory TrainingFormEvent.weekdaysSelected() = _WeekdaysSelected;
  const factory TrainingFormEvent.wordClassChanged(WordClass? wordClass) =
      _WordClassChanged;
  const factory TrainingFormEvent.languageChanged(Language language) =
      _LanguageChanged;
  const factory TrainingFormEvent.countIncremented() = _CountIncremented;
  const factory TrainingFormEvent.countDecremented() = _CountDecremented;
  const factory TrainingFormEvent.submitted() = _TrainingFormSubmitted;
}
