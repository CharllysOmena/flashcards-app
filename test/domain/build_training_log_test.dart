import 'package:flashcards/domain/entities/training_log_entry.dart';
import 'package:flashcards/domain/usecases/build_training_log.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/builders.dart';

void main() {
  final training = buildTraining(
    't',
    hour: 8,
    weekdays: [1, 3, 4],
    createdAt: DateTime(2026, 10, 1, 7),
  );

  test('lists scheduled days newest first as done, missed or pending', () {
    final record = buildRecord('t', 2026, 10, 5);
    final log = buildTrainingLog(training, [record], fixedNow);

    expect(log, [
      TrainingLogEntry(
        date: DateTime(2026, 10, 8),
        status: TrainingLogStatus.pending,
      ),
      TrainingLogEntry(
        date: DateTime(2026, 10, 7),
        status: TrainingLogStatus.missed,
      ),
      TrainingLogEntry(
        date: DateTime(2026, 10, 5),
        status: TrainingLogStatus.done,
        record: record,
      ),
      TrainingLogEntry(
        date: DateTime(2026, 10, 1),
        status: TrainingLogStatus.missed,
      ),
    ]);
  });

  test('today becomes done once it has a record', () {
    final log = buildTrainingLog(training, [
      buildRecord('t', 2026, 10, 8),
    ], fixedNow);
    expect(log.first.status, TrainingLogStatus.done);
  });

  test('the creation day does not count when created after the time', () {
    final late = training.copyWith(createdAt: DateTime(2026, 10, 1, 8));
    final log = buildTrainingLog(late, const [], fixedNow);
    expect(log.map((entry) => entry.date), [
      DateTime(2026, 10, 8),
      DateTime(2026, 10, 7),
      DateTime(2026, 10, 5),
    ]);
  });

  test('a record on an unscheduled day shows up as done', () {
    final record = buildRecord('t', 2026, 10, 6);
    final log = buildTrainingLog(training, [record], fixedNow);
    expect(
      log.singleWhere((entry) => entry.date == DateTime(2026, 10, 6)),
      TrainingLogEntry(
        date: DateTime(2026, 10, 6),
        status: TrainingLogStatus.done,
        record: record,
      ),
    );
  });

  test('ignores records of other trainings', () {
    final log = buildTrainingLog(training, [
      buildRecord('other', 2026, 10, 7),
    ], fixedNow);
    expect(
      log.singleWhere((entry) => entry.date == DateTime(2026, 10, 7)).status,
      TrainingLogStatus.missed,
    );
  });

  test('a training created today after the time has no entries yet', () {
    final fresh = training.copyWith(createdAt: fixedNow);
    expect(buildTrainingLog(fresh, const [], fixedNow), isEmpty);
  });
}
