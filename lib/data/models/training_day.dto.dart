import 'package:flashcards/domain/entities/training_day.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_day.dto.freezed.dart';
part 'training_day.dto.g.dart';

@freezed
abstract class TrainingDayDto with _$TrainingDayDto {
  const TrainingDayDto._();

  const factory TrainingDayDto({
    required int year,
    required int month,
    required int day,
    required int trainedCount,
    required int rememberedCount,
  }) = _TrainingDayDto;

  factory TrainingDayDto.fromJson(Map<String, dynamic> json) =>
      _$TrainingDayDtoFromJson(json);

  static TrainingDayDto fromEntity(TrainingDay trainingDay) => TrainingDayDto(
    year: trainingDay.date.year,
    month: trainingDay.date.month,
    day: trainingDay.date.day,
    trainedCount: trainingDay.trainedCount,
    rememberedCount: trainingDay.rememberedCount,
  );

  TrainingDay toEntity() => TrainingDay(
    date: DateTime(year, month, day),
    trainedCount: trainedCount,
    rememberedCount: rememberedCount,
  );
}
