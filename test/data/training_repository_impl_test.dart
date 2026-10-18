import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/data/repositories/training_repository_impl.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_preferences_service.dart';
import '../helpers/builders.dart';

void main() {
  late FakePreferencesService preferences;
  late TrainingRepositoryImpl repository;

  setUp(() {
    preferences = FakePreferencesService();
    repository = TrainingRepositoryImpl(preferences, fixedClock);
  });

  test('starts empty', () async {
    expect(await repository.getAll(), isEmpty);
  });

  test('save appends and persists every field', () async {
    final training = buildTraining(
      'a',
      hour: 21,
      minute: 5,
      weekdays: [6, 7],
      wordCount: 15,
    );
    await repository.save(training);
    await repository.save(buildTraining('b'));

    final stored = await TrainingRepositoryImpl(
      preferences,
      fixedClock,
    ).getAll();
    expect(stored, hasLength(2));
    expect(stored.first, training);
  });

  test('save replaces a training with the same id', () async {
    await repository.save(buildTraining('a', wordCount: 10));
    await repository.save(buildTraining('a', wordCount: 3));
    expect((await repository.getAll()).single.wordCount, 3);
  });

  test('getById returns null when missing', () async {
    await repository.save(buildTraining('a'));
    expect((await repository.getById('a'))?.id, 'a');
    expect(await repository.getById('z'), isNull);
  });

  test('delete removes the training', () async {
    await repository.save(buildTraining('a'));
    await repository.save(buildTraining('b'));
    await repository.delete('a');
    expect((await repository.getAll()).map((item) => item.id), ['b']);
  });

  test('persists the word class and creation date', () async {
    final training = buildTraining(
      'a',
      wordClass: WordClass.verb,
      createdAt: DateTime(2026, 9, 30, 7, 15),
    );
    await repository.save(training);
    final stored = await TrainingRepositoryImpl(
      preferences,
      fixedClock,
    ).getById('a');
    expect(stored, training);
  });

  test('migrates legacy reminders keeping ids', () async {
    preferences.values[TrainingRepositoryImpl.legacyStorageKey] =
        '[{"id":"42","hour":21,"minute":5,"weekdays":[6,7],"wordCount":15}]';

    final migrated = await repository.getAll();

    expect(
      migrated.single,
      buildTraining(
        '42',
        hour: 21,
        minute: 5,
        weekdays: [6, 7],
        wordCount: 15,
        createdAt: fixedNow,
      ),
    );
    expect(
      preferences.values.containsKey(TrainingRepositoryImpl.legacyStorageKey),
      isFalse,
    );
    expect(
      await TrainingRepositoryImpl(preferences, fixedClock).getAll(),
      migrated,
    );
  });

  test('reads trainings stored without a language as english', () async {
    preferences.values[TrainingRepositoryImpl.storageKey] = '[{"id":"1","hour":8,"minute":0,"weekdays":[1],"wordCount":3,"createdAt":"2026-10-01T00:00:00.000"}]';
    expect((await repository.getAll()).single.language, Language.english);
  });

  test('persists the language', () async {
    await repository.save(buildTraining('es', language: Language.spanish));
    expect(
      (await TrainingRepositoryImpl(preferences, fixedClock).getById('es'))
          ?.language,
      Language.spanish,
    );
  });

  test('watchAll emits migrated legacy reminders', () async {
    preferences.values[TrainingRepositoryImpl.legacyStorageKey] =
        '[{"id":"42","hour":8,"minute":0,"weekdays":[1],"wordCount":3}]';
    final first = await repository.watchAll().first;
    expect(first.single.id, '42');
  });

  test('watchAll emits on mutation', () async {
    final lengths = <int>[];
    final subscription = repository.watchAll().listen(
      (trainings) => lengths.add(trainings.length),
    );
    await pumpEventQueue();
    await repository.save(buildTraining('a'));
    await pumpEventQueue();
    await subscription.cancel();
    expect(lengths, [0, 1]);
  });
}
