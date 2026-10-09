import 'package:flashcards/domain/entities/training_record.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_record.dto.freezed.dart';
part 'training_record.dto.g.dart';

@freezed
abstract class TrainingRecordDto with _$TrainingRecordDto {
  const TrainingRecordDto._();

  const factory TrainingRecordDto({
    required String trainingId,
    required int year,
    required int month,
    required int day,
    required int total,
    required int remembered,
  }) = _TrainingRecordDto;

  factory TrainingRecordDto.fromJson(Map<String, dynamic> json) =>
      _$TrainingRecordDtoFromJson(json);

  static TrainingRecordDto fromEntity(TrainingRecord record) =>
      TrainingRecordDto(
        trainingId: record.trainingId,
        year: record.date.year,
        month: record.date.month,
        day: record.date.day,
        total: record.total,
        remembered: record.remembered,
      );

  TrainingRecord toEntity() => TrainingRecord(
    trainingId: trainingId,
    date: DateTime(year, month, day),
    total: total,
    remembered: remembered,
  );
}
