import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/words/bloc/word_list_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_language_repository.dart';
import '../../fakes/fake_word_repository.dart';
import '../../helpers/builders.dart';

void main() {
  late FakeWordRepository repository;
  late FakeLanguageRepository languages;
  late WordListBloc bloc;

  List<String> visible() => bloc.state.maybeWhen(
    ready: (_, _, _, visibleWords, _) =>
        visibleWords.map((w) => w.term).toList(),
    orElse: () => fail('not ready'),
  );

  setUp(() {
    repository = FakeWordRepository([
      buildWord('1', term: 'thorough', translation: 'minucioso'),
      buildWord('2', term: 'lighthouse', translation: 'farol'),
      buildWord('3', term: 'borrow', translation: 'pegar emprestado'),
    ]);
    languages = FakeLanguageRepository();
    bloc = WordListBloc(repository, languages);
  });

  tearDown(() => bloc.close());

  test('starts loading', () {
    expect(bloc.state, const WordListState.loading());
  });

  test('started lists every word', () async {
    bloc.add(const WordListEvent.started());
    await pumpEventQueue();
    expect(visible(), ['thorough', 'lighthouse', 'borrow']);
  });

  test('reacts to repository changes', () async {
    bloc.add(const WordListEvent.started());
    await pumpEventQueue();
    await repository.save(buildWord('4', term: 'wander'));
    await pumpEventQueue();
    expect(visible(), ['wander', 'thorough', 'lighthouse', 'borrow']);
  });

  test('search matches term or translation, ignoring case', () async {
    bloc.add(const WordListEvent.started());
    await pumpEventQueue();

    bloc.add(const WordListEvent.searchChanged('LIGHT'));
    await pumpEventQueue();
    expect(visible(), ['lighthouse']);

    bloc.add(const WordListEvent.searchChanged(' empres '));
    await pumpEventQueue();
    expect(visible(), ['borrow']);

    bloc.add(const WordListEvent.searchChanged(''));
    await pumpEventQueue();
    expect(visible(), hasLength(3));
  });

  test('keeps the search when the list changes', () async {
    bloc.add(const WordListEvent.started());
    await pumpEventQueue();
    bloc.add(const WordListEvent.searchChanged('o'));
    await pumpEventQueue();
    await repository.save(buildWord('4', term: 'zzz', translation: 'zzz'));
    await pumpEventQueue();

    expect(visible(), ['thorough', 'lighthouse', 'borrow']);
    bloc.state.whenOrNull(
      ready: (_, _, List<Word> allWords, _, String query) {
        expect(allWords, hasLength(4));
        expect(query, 'o');
      },
    );
  });

  test('lists only the words of the active language', () async {
    await repository.save(
      buildWord('es', term: 'faro', language: Language.spanish),
    );
    bloc.add(const WordListEvent.started());
    await pumpEventQueue();
    expect(visible(), ['thorough', 'lighthouse', 'borrow']);

    await languages.setActive(Language.spanish);
    await pumpEventQueue();
    expect(visible(), ['faro']);
    bloc.state.whenOrNull(
      ready: (storedWords, language, allWords, _, _) {
        expect(storedWords, hasLength(4));
        expect(language, Language.spanish);
        expect(allWords, hasLength(1));
      },
    );
  });

  test('starts in the stored active language and keeps the search', () async {
    await repository.save(
      buildWord('es', term: 'faro', language: Language.spanish),
    );
    languages.active = Language.spanish;
    bloc.add(const WordListEvent.started());
    await pumpEventQueue();
    expect(visible(), ['faro']);

    bloc.add(const WordListEvent.searchChanged('o'));
    await pumpEventQueue();
    await languages.setActive(Language.english);
    await pumpEventQueue();
    expect(visible(), ['thorough', 'lighthouse', 'borrow']);
  });

  test('deleted removes the word from the repository', () async {
    bloc.add(const WordListEvent.started());
    await pumpEventQueue();
    bloc.add(const WordListEvent.deleted('2'));
    await pumpEventQueue();
    expect(repository.words.map((word) => word.id), ['1', '3']);
    expect(visible(), ['thorough', 'borrow']);
  });
}
