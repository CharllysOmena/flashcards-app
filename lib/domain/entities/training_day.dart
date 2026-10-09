import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_day.freezed.dart';

@freezed
abstract class TrainingDay with _$TrainingDay {
  const factory TrainingDay({
    required DateTime date,
    required int trainedCount,
    required int rememberedCount,
  }) = _TrainingDay;
}
