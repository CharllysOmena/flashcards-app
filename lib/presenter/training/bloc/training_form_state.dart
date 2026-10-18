part of 'training_form_bloc.dart';

enum TrainingFormStatus { loading, editing, saved }

@freezed
abstract class TrainingFormState with _$TrainingFormState {
  const factory TrainingFormState({
    @Default(TrainingFormStatus.loading) TrainingFormStatus status,
    Training? original,
    @Default(8) int hour,
    @Default(0) int minute,
    @Default(<int>[1, 3, 5]) List<int> weekdays,
    @Default(Language.english) Language language,
    WordClass? wordClass,
    @Default(10) int wordCount,
    @Default(0) int totalWords,
    @Default(false) bool weekdaysInvalid,
  }) = _TrainingFormState;
}
