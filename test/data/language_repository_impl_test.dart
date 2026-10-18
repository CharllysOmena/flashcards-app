import 'package:flashcards/data/repositories/language_repository_impl.dart';
import 'package:flashcards/domain/entities/language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_preferences_service.dart';

void main() {
  late FakePreferencesService preferences;
  late LanguageRepositoryImpl repository;

  setUp(() {
    preferences = FakePreferencesService();
    repository = LanguageRepositoryImpl(preferences);
  });

  test('defaults to english when nothing is stored', () async {
    expect(await repository.getActive(), Language.english);
  });

  test('falls back to english when the stored value is unknown', () async {
    preferences.values[LanguageRepositoryImpl.storageKey] = 'klingon';
    expect(await repository.getActive(), Language.english);
  });

  test('setActive persists the language by name', () async {
    await repository.setActive(Language.spanish);
    expect(preferences.values[LanguageRepositoryImpl.storageKey], 'spanish');
    expect(
      await LanguageRepositoryImpl(preferences).getActive(),
      Language.spanish,
    );
  });

  test('watchActive emits the current language and every change', () async {
    await repository.setActive(Language.french);
    final emissions = <Language>[];
    final subscription = repository.watchActive().listen(emissions.add);
    await pumpEventQueue();
    await repository.setActive(Language.german);
    await repository.setActive(Language.english);
    await pumpEventQueue();
    await subscription.cancel();

    expect(emissions, [Language.french, Language.german, Language.english]);
  });
}
