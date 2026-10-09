import 'package:flashcards/data/repositories/training_record_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_preferences_service.dart';
import '../helpers/builders.dart';

void main() {
  late FakePreferencesService preferences;
  late DateTime now;
  late TrainingRecordRepositoryImpl repository;

  setUp(() {
    preferences = FakePreferencesService();
    now = fixedNow;
    repository = TrainingRecordRepositoryImpl(preferences, () => now);
  });

  test('starts empty', () async {
    expect(await repository.getAll(), isEmpty);
  });

  test('register stores a record for today and persists it', () async {
    await repository.register(trainingId: 'a', total: 10, remembered: 8);

    final stored = await TrainingRecordRepositoryImpl(
      preferences,
      fixedClock,
    ).getAll();
    expect(
      stored.single,
      buildRecord('a', 2026, 10, 8, total: 10, remembered: 8),
    );
  });

  test('registering again on the same day replaces the record', () async {
    await repository.register(trainingId: 'a', total: 10, remembered: 8);
    await repository.register(trainingId: 'a', total: 10, remembered: 10);
    expect((await repository.getAll()).single.remembered, 10);
  });

  test('keeps one record per training and per day', () async {
    await repository.register(trainingId: 'a', total: 3, remembered: 1);
    await repository.register(trainingId: 'b', total: 3, remembered: 2);
    now = DateTime(2026, 10, 9, 8);
    await repository.register(trainingId: 'a', total: 3, remembered: 3);

    final records = await repository.getAll();
    expect(records, hasLength(3));
    expect(records.where((record) => record.trainingId == 'a'), hasLength(2));
  });

  test('deleteByTraining removes only that training records', () async {
    await repository.register(trainingId: 'a', total: 3, remembered: 1);
    await repository.register(trainingId: 'b', total: 3, remembered: 2);
    await repository.deleteByTraining('a');
    expect((await repository.getAll()).single.trainingId, 'b');
  });

  test('watchAll emits on mutation', () async {
    final lengths = <int>[];
    final subscription = repository.watchAll().listen(
      (records) => lengths.add(records.length),
    );
    await pumpEventQueue();
    await repository.register(trainingId: 'a', total: 3, remembered: 1);
    await pumpEventQueue();
    await subscription.cancel();
    expect(lengths, [0, 1]);
  });
}
