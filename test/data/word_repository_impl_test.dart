import 'dart:convert';

import 'package:flashcards/data/repositories/word_repository_impl.dart';
import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_preferences_service.dart';
import '../helpers/builders.dart';

void main() {
  late FakePreferencesService preferences;
  late WordRepositoryImpl repository;

  setUp(() {
    preferences = FakePreferencesService();
    repository = WordRepositoryImpl(preferences);
  });

  test('returns an empty list when nothing is stored', () async {
    expect(await repository.getAll(), isEmpty);
  });

  test('returns an empty list when the stored value is corrupted', () async {
    preferences.values[WordRepositoryImpl.storageKey] = 'not json';
    expect(await repository.getAll(), isEmpty);
  });

  test('save stores the whole collection as one JSON list', () async {
    await repository.save(buildWord('1', term: 'thorough'));
    await repository.save(buildWord('2', term: 'borrow'));

    final raw = preferences.values[WordRepositoryImpl.storageKey]! as String;
    expect(jsonDecode(raw), hasLength(2));
    expect((await repository.getAll()).map((word) => word.term), [
      'borrow',
      'thorough',
    ]);
  });

  test('save replaces a word with the same id', () async {
    await repository.save(buildWord('1', term: 'thorough'));
    await repository.save(buildWord('1', term: 'through'));

    final words = await repository.getAll();
    expect(words, hasLength(1));
    expect(words.single.term, 'through');
  });

  test('getById finds a word and returns null when missing', () async {
    await repository.save(buildWord('1'));
    expect((await repository.getById('1'))?.id, '1');
    expect(await repository.getById('x'), isNull);
  });

  test('delete removes only the given word', () async {
    await repository.save(buildWord('1'));
    await repository.save(buildWord('2'));
    await repository.delete('1');
    expect((await repository.getAll()).map((word) => word.id), ['2']);
  });

  test('saveResults updates the last result of the given words', () async {
    await repository.save(buildWord('1'));
    await repository.save(buildWord('2'));
    await repository.save(buildWord('3'));
    await repository.saveResults({
      '1': WordResult.remembered,
      '2': WordResult.forgotten,
    }, at: fixedNow);

    final byId = {for (final word in await repository.getAll()) word.id: word};
    expect(byId['1']!.lastResult, WordResult.remembered);
    expect(byId['2']!.lastResult, WordResult.forgotten);
    expect(byId['3']!.lastResult, isNull);
  });

  test('saveResults accumulates the training stats', () async {
    await repository.save(buildWord('1'));
    for (final result in [
      WordResult.forgotten,
      WordResult.remembered,
      WordResult.forgotten,
      WordResult.forgotten,
      WordResult.remembered,
      WordResult.forgotten,
    ]) {
      await repository.saveResults({'1': result}, at: fixedNow);
    }

    final word = (await WordRepositoryImpl(preferences).getById('1'))!;
    expect(word.timesSeen, 6);
    expect(word.timesForgotten, 4);
    expect(word.recentResults, [
      WordResult.forgotten,
      WordResult.remembered,
      WordResult.forgotten,
      WordResult.forgotten,
      WordResult.remembered,
    ]);
    expect(word.lastTrainedAt, fixedNow);
  });

  test('legacy words seed the stats from the last result', () async {
    preferences.values[WordRepositoryImpl.storageKey] = jsonEncode([
      {
        'id': 'wrong',
        'term': 'a',
        'translation': 'b',
        'createdAt': '2026-10-01T00:00:00.000',
        'lastResult': 'forgotten',
      },
      {
        'id': 'new',
        'term': 'c',
        'translation': 'd',
        'createdAt': '2026-10-01T00:00:00.000',
      },
    ]);
    final byId = {for (final word in await repository.getAll()) word.id: word};
    expect(byId['wrong']!.timesSeen, 1);
    expect(byId['wrong']!.timesForgotten, 1);
    expect(byId['wrong']!.recentResults, [WordResult.forgotten]);
    expect(byId['new']!.timesSeen, 0);
    expect(byId['new']!.recentResults, isEmpty);
  });

  test('persists the word class', () async {
    await repository.save(buildWord('v', wordClass: WordClass.verb));
    expect(
      (await WordRepositoryImpl(preferences).getById('v'))?.wordClass,
      WordClass.verb,
    );
  });

  test('reads legacy words stored without a class', () async {
    preferences.values[WordRepositoryImpl.storageKey] = '[{"id":"1","term":"a","translation":"b","createdAt":"2026-10-01T00:00:00.000"}]';
    expect((await repository.getAll()).single.wordClass, isNull);
  });

  test('reads legacy words stored without a language as english', () async {
    preferences.values[WordRepositoryImpl.storageKey] = '[{"id":"1","term":"a","translation":"b","createdAt":"2026-10-01T00:00:00.000"}]';
    expect((await repository.getAll()).single.language, Language.english);
  });

  test('persists the language', () async {
    await repository.save(buildWord('es', language: Language.spanish));
    expect(
      (await WordRepositoryImpl(preferences).getById('es'))?.language,
      Language.spanish,
    );
  });

  test('a new instance reads what another one persisted', () async {
    final word = buildWord(
      '1',
      lastResult: WordResult.forgotten,
      timesSeen: 3,
      timesForgotten: 2,
      recentResults: const [WordResult.forgotten, WordResult.remembered],
      lastTrainedAt: fixedNow,
    );
    await repository.save(word);
    final words = await WordRepositoryImpl(preferences).getAll();
    expect(words.single, word);
  });

  test('watchAll emits the current list and every mutation', () async {
    await repository.save(buildWord('1'));
    final emissions = <List<String>>[];
    final subscription = repository.watchAll().listen(
      (words) => emissions.add(words.map((word) => word.id).toList()),
    );
    await pumpEventQueue();
    await repository.save(buildWord('2'));
    await repository.delete('1');
    await pumpEventQueue();
    await subscription.cancel();

    expect(emissions, [
      ['1'],
      ['2', '1'],
      ['2'],
    ]);
  });
}
