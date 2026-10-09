import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_record.freezed.dart';

@freezed
abstract class TrainingRecord with _$TrainingRecord {
  const factory TrainingRecord({
    required String trainingId,
    required DateTime date,
    required int total,
    required int remembered,
  }) = _TrainingRecord;
}
