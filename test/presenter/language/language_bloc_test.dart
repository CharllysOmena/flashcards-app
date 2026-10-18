import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/presenter/language/bloc/language_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_language_repository.dart';

void main() {
  late FakeLanguageRepository repository;
  late LanguageBloc bloc;

  setUp(() {
    repository = FakeLanguageRepository(Language.italian);
    bloc = LanguageBloc(repository);
  });

  tearDown(() => bloc.close());

  test('starts in english until the stored language loads', () {
    expect(bloc.state, const LanguageState());
  });

  test('started loads the active language', () async {
    bloc.add(const LanguageEvent.started());
    await pumpEventQueue();
    expect(bloc.state.language, Language.italian);
  });

  test('changed stores the language and updates the state', () async {
    bloc.add(const LanguageEvent.started());
    await pumpEventQueue();
    bloc.add(const LanguageEvent.changed(Language.korean));
    await pumpEventQueue();
    expect(repository.active, Language.korean);
    expect(bloc.state.language, Language.korean);
  });

  test('follows changes made elsewhere', () async {
    bloc.add(const LanguageEvent.started());
    await pumpEventQueue();
    await repository.setActive(Language.russian);
    await pumpEventQueue();
    expect(bloc.state.language, Language.russian);
  });
}
