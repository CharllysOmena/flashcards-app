import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/words/bloc/word_form_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_language_repository.dart';
import '../../fakes/fake_word_repository.dart';
import '../../helpers/builders.dart';

void main() {
  late FakeWordRepository repository;
  late FakeLanguageRepository languages;
  late WordFormBloc bloc;

  setUp(() {
    repository = FakeWordRepository([
      buildWord(
        '1',
        term: 'lighthouse',
        translation: 'farol',
        lastResult: WordResult.forgotten,
      ),
    ]);
    languages = FakeLanguageRepository();
    bloc = WordFormBloc(repository, languages, fixedClock);
  });

  tearDown(() => bloc.close());

  test('started without id opens an empty form', () async {
    bloc.add(const WordFormEvent.started());
    await pumpEventQueue();
    expect(bloc.state.status, WordFormStatus.editing);
    expect(bloc.state.original, isNull);
    expect(bloc.state.term, '');
  });

  test('started with id loads the word', () async {
    bloc.add(const WordFormEvent.started(id: '1'));
    await pumpEventQueue();
    expect(bloc.state.original?.id, '1');
    expect(bloc.state.term, 'lighthouse');
    expect(bloc.state.translation, 'farol');
    expect(bloc.state.wordClass, WordClass.noun);
  });

  test('submitting blank fields flags both and saves nothing', () async {
    bloc.add(const WordFormEvent.started());
    await pumpEventQueue();
    bloc
      ..add(const WordFormEvent.termChanged('   '))
      ..add(const WordFormEvent.submitted());
    await pumpEventQueue();
    expect(bloc.state.termInvalid, isTrue);
    expect(bloc.state.translationInvalid, isTrue);
    expect(bloc.state.status, WordFormStatus.editing);
    expect(repository.words, hasLength(1));
  });

  test('typing clears the error of that field only', () async {
    bloc.add(const WordFormEvent.started());
    await pumpEventQueue();
    bloc.add(const WordFormEvent.submitted());
    await pumpEventQueue();
    bloc.add(const WordFormEvent.termChanged('thorough'));
    await pumpEventQueue();
    expect(bloc.state.termInvalid, isFalse);
    expect(bloc.state.translationInvalid, isTrue);
  });

  test('submitting creates a trimmed word with id and creation date', () async {
    bloc.add(const WordFormEvent.started());
    await pumpEventQueue();
    bloc
      ..add(const WordFormEvent.termChanged('  thorough '))
      ..add(const WordFormEvent.translationChanged(' minucioso  '))
      ..add(const WordFormEvent.wordClassChanged(WordClass.adjective))
      ..add(const WordFormEvent.submitted());
    await pumpEventQueue();

    expect(bloc.state.status, WordFormStatus.saved);
    final created = repository.words.first;
    expect(created.term, 'thorough');
    expect(created.translation, 'minucioso');
    expect(created.id, fixedNow.microsecondsSinceEpoch.toString());
    expect(created.createdAt, fixedNow);
    expect(created.wordClass, WordClass.adjective);
    expect(created.lastResult, isNull);
  });

  test('the class is optional and can be cleared', () async {
    bloc.add(const WordFormEvent.started());
    await pumpEventQueue();
    bloc
      ..add(const WordFormEvent.termChanged('thorough'))
      ..add(const WordFormEvent.translationChanged('minucioso'))
      ..add(const WordFormEvent.wordClassChanged(WordClass.adjective))
      ..add(const WordFormEvent.wordClassChanged(null))
      ..add(const WordFormEvent.submitted());
    await pumpEventQueue();
    expect(bloc.state.status, WordFormStatus.saved);
    expect(repository.words.first.wordClass, isNull);
  });

  test('a new word starts in the active language', () async {
    languages.active = Language.french;
    bloc.add(const WordFormEvent.started());
    await pumpEventQueue();
    expect(bloc.state.language, Language.french);
    bloc
      ..add(const WordFormEvent.termChanged('phare'))
      ..add(const WordFormEvent.translationChanged('farol'))
      ..add(const WordFormEvent.submitted());
    await pumpEventQueue();
    expect(repository.words.first.language, Language.french);
  });

  test('an edited word keeps its language until it is changed', () async {
    languages.active = Language.french;
    bloc.add(const WordFormEvent.started(id: '1'));
    await pumpEventQueue();
    expect(bloc.state.language, Language.english);
    bloc
      ..add(const WordFormEvent.languageChanged(Language.german))
      ..add(const WordFormEvent.submitted());
    await pumpEventQueue();
    expect(repository.words.single.language, Language.german);
    expect(languages.active, Language.french);
  });

  test('submitting an edit keeps id, date and last result', () async {
    bloc.add(const WordFormEvent.started(id: '1'));
    await pumpEventQueue();
    bloc
      ..add(const WordFormEvent.translationChanged('farol marítimo'))
      ..add(const WordFormEvent.submitted());
    await pumpEventQueue();

    expect(
      repository.words.single,
      buildWord(
        '1',
        term: 'lighthouse',
        translation: 'farol marítimo',
        lastResult: WordResult.forgotten,
      ),
    );
  });

  test('deleted removes the loaded word', () async {
    bloc.add(const WordFormEvent.started(id: '1'));
    await pumpEventQueue();
    bloc.add(const WordFormEvent.deleted());
    await pumpEventQueue();
    expect(repository.words, isEmpty);
    expect(bloc.state.status, WordFormStatus.deleted);
  });
}
