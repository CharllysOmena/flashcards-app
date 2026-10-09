import '../entities/training.dart';
import '../entities/training_log_entry.dart';
import '../entities/training_record.dart';
import 'calculate_streak.dart';

List<TrainingLogEntry> buildTrainingLog(
  Training training,
  List<TrainingRecord> records,
  DateTime now,
) {
  final today = dateOnly(now);
  final byDate = {
    for (final record in records)
      if (record.trainingId == training.id) dateOnly(record.date): record,
  };
  final createdDay = dateOnly(training.createdAt);
  final createdBeforeTime =
      training.createdAt.hour * 60 + training.createdAt.minute <
      training.hour * 60 + training.minute;
  final scheduled = <DateTime>{};
  for (
    var day = createdBeforeTime
        ? createdDay
        : DateTime(createdDay.year, createdDay.month, createdDay.day + 1);
    !day.isAfter(today);
    day = DateTime(day.year, day.month, day.day + 1)
  ) {
    if (training.weekdays.contains(day.weekday)) {
      scheduled.add(day);
    }
  }
  final dates = {...scheduled, ...byDate.keys}.toList()
    ..sort((a, b) => b.compareTo(a));
  return [
    for (final date in dates)
      TrainingLogEntry(
        date: date,
        record: byDate[date],
        status: byDate.containsKey(date)
            ? TrainingLogStatus.done
            : date == today
            ? TrainingLogStatus.pending
            : TrainingLogStatus.missed,
      ),
  ];
}
