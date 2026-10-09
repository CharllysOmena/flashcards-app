import 'package:flashcards/data/repositories/training_history_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_preferences_service.dart';

void main() {
  late FakePreferencesService preferences;
  late DateTime now;
  late TrainingHistoryRepositoryImpl repository;

  setUp(() {
    preferences = FakePreferencesService();
    now = DateTime(2026, 10, 8, 7, 45);
    repository = TrainingHistoryRepositoryImpl(preferences, () => now);
  });

  test('starts empty', () async {
    expect(await repository.getAll(), isEmpty);
  });

  test('registerSession creates one record for the civil day', () async {
    await repository.registerSession(trained: 10, remembered: 7);

    final day = (await repository.getAll()).single;
    expect(day.date, DateTime(2026, 10, 8));
    expect(day.trainedCount, 10);
    expect(day.rememberedCount, 7);
  });

  test('sessions on the same day add up in the same record', () async {
    await repository.registerSession(trained: 10, remembered: 7);
    now = DateTime(2026, 10, 8, 23, 59);
    await repository.registerSession(trained: 5, remembered: 5);

    final day = (await repository.getAll()).single;
    expect(day.trainedCount, 15);
    expect(day.rememberedCount, 12);
  });

  test('a session on another day creates a new record', () async {
    await repository.registerSession(trained: 10, remembered: 7);
    now = DateTime(2026, 10, 9, 0, 1);
    await repository.registerSession(trained: 3, remembered: 1);

    final days = await TrainingHistoryRepositoryImpl(
      preferences,
      () => now,
    ).getAll();
    expect(days.map((day) => day.date), [
      DateTime(2026, 10, 8),
      DateTime(2026, 10, 9),
    ]);
    expect(days.last.trainedCount, 3);
  });

  test('watchAll emits after a session is registered', () async {
    final lengths = <int>[];
    final subscription = repository.watchAll().listen(
      (days) => lengths.add(days.length),
    );
    await pumpEventQueue();
    await repository.registerSession(trained: 1, remembered: 1);
    await pumpEventQueue();
    await subscription.cancel();
    expect(lengths, [0, 1]);
  });
}
