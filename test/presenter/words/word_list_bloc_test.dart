import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/words/bloc/word_list_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_word_repository.dart';
import '../../helpers/builders.dart';

void main() {
  late FakeWordRepository repository;
  late WordListBloc bloc;

  List<String> visible() => bloc.state.maybeWhen(
    ready: (_, visibleWords, _) => visibleWords.map((w) => w.term).toList(),
    orElse: () => fail('not ready'),
  );

  setUp(() {
    repository = FakeWordRepository([
      buildWord('1', term: 'thorough', translation: 'minucioso'),
      buildWord('2', term: 'lighthouse', translation: 'farol'),
      buildWord('3', term: 'borrow', translation: 'pegar emprestado'),
    ]);
    bloc = WordListBloc(repository);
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
      ready: (List<Word> allWords, _, String query) {
        expect(allWords, hasLength(4));
        expect(query, 'o');
      },
    );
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
