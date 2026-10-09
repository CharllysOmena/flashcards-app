import 'package:freezed_annotation/freezed_annotation.dart';

import 'training_record.dart';

part 'training_log_entry.freezed.dart';

enum TrainingLogStatus { done, missed, pending }

@freezed
abstract class TrainingLogEntry with _$TrainingLogEntry {
  const factory TrainingLogEntry({
    required DateTime date,
    required TrainingLogStatus status,
    TrainingRecord? record,
  }) = _TrainingLogEntry;
}
