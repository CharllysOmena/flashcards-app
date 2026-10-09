import 'package:flashcards/domain/entities/training_log_entry.dart';
import 'package:flashcards/presenter/training/bloc/training_log_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_training_record_repository.dart';
import '../../fakes/fake_training_repository.dart';
import '../../helpers/builders.dart';

void main() {
  late FakeTrainingRepository trainings;
  late FakeTrainingRecordRepository records;
  late TrainingLogBloc bloc;

  final training = buildTraining(
    't',
    weekdays: [1, 3, 4],
    createdAt: DateTime(2026, 10, 1, 7),
  );

  setUp(() {
    trainings = FakeTrainingRepository([training]);
    records = FakeTrainingRecordRepository(fixedClock, [
      buildRecord('t', 2026, 10, 5),
    ]);
    bloc = TrainingLogBloc(trainings, records, fixedClock);
  });

  tearDown(() => bloc.close());

  test('starts loading', () {
    expect(bloc.state, const TrainingLogState.loading());
  });

  test('started builds the log with done and missed counts', () async {
    bloc.add(const TrainingLogEvent.started('t'));
    await pumpEventQueue();

    bloc.state.maybeWhen(
      ready: (loaded, entries, doneCount, missedCount) {
        expect(loaded, training);
        expect(entries.map((entry) => entry.status), [
          TrainingLogStatus.pending,
          TrainingLogStatus.missed,
          TrainingLogStatus.done,
          TrainingLogStatus.missed,
        ]);
        expect(doneCount, 1);
        expect(missedCount, 2);
      },
      orElse: () => fail('not ready: ${bloc.state}'),
    );
  });

  test('reacts to a new record', () async {
    bloc.add(const TrainingLogEvent.started('t'));
    await pumpEventQueue();
    await records.register(trainingId: 't', total: 10, remembered: 9);
    await pumpEventQueue();

    bloc.state.maybeWhen(
      ready: (_, entries, doneCount, _) {
        expect(entries.first.status, TrainingLogStatus.done);
        expect(entries.first.record?.remembered, 9);
        expect(doneCount, 2);
      },
      orElse: () => fail('not ready: ${bloc.state}'),
    );
  });

  test('an unknown or deleted training is missing', () async {
    bloc.add(const TrainingLogEvent.started('t'));
    await pumpEventQueue();
    await trainings.delete('t');
    await pumpEventQueue();
    expect(bloc.state, const TrainingLogState.missing());
  });
}
