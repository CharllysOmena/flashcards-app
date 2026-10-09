import '../entities/training_day.dart';

DateTime dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

DateTime previousDay(DateTime day) =>
    DateTime(day.year, day.month, day.day - 1);

int calculateStreak(List<TrainingDay> days, DateTime today) {
  final trained = days.map((day) => dateOnly(day.date)).toSet();
  var cursor = dateOnly(today);
  if (!trained.contains(cursor)) {
    cursor = previousDay(cursor);
  }
  var streak = 0;
  while (trained.contains(cursor)) {
    streak++;
    cursor = previousDay(cursor);
  }
  return streak;
}
