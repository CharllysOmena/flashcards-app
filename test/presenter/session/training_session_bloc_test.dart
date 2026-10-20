import 'dart:math';

import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flashcards/presenter/session/bloc/training_session_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_language_repository.dart';
import '../../fakes/fake_training_repository.dart';
import '../../fakes/fake_training_history_repository.dart';
import '../../fakes/fake_training_record_repository.dart';
import '../../fakes/fake_word_repository.dart';
import '../../helpers/builders.dart';

void main() {
  const seed = 7;
  late FakeWordRepository words;
  late FakeTrainingRepository trainings;
  late FakeTrainingRecordRepository records;
  late FakeTrainingHistoryRepository history;
  late FakeLanguageRepository languages;
  late TrainingSessionBloc bloc;

  final allWords = [for (var i = 0; i < 6; i++) buildWord('$i')];

  TrainingSessionBloc build() => TrainingSessionBloc(
    words,
    trainings,
    records,
    history,
    languages,
    Random(seed),
    fixedClock,
  );

  List<Word> queue() => bloc.state.maybeWhen(
    inProgress: (words, _, _, _, _, _) => words,
    orElse: () => fail('not in progress: ${bloc.state}'),
  );

  ({int index, bool isFlipped, List<bool> answers, String? trainingId})
  progress() => bloc.state.maybeWhen(
    inProgress: (_, index, isFlipped, answers, trainingId, _) => (
      index: index,
      isFlipped: isFlipped,
      answers: answers,
      trainingId: trainingId,
    ),
    orElse: () => fail('not in progress: ${bloc.state}'),
  );

  Future<void> answer(bool remembered) async {
    bloc
      ..add(const TrainingSessionEvent.flipped())
      ..add(TrainingSessionEvent.answered(remembered: remembered));
    await pumpEventQueue();
  }

  setUp(() {
    words = FakeWordRepository(allWords);
    trainings = FakeTrainingRepository([
      buildTraining('three', wordCount: 3),
      buildTraining('many', wordCount: 50),
      buildTraining('verbs', wordCount: 5, wordClass: WordClass.verb),
    ]);
    records = FakeTrainingRecordRepository(fixedClock);
    languages = FakeLanguageRepository();
    history = FakeTrainingHistoryRepository(fixedClock, [
      buildDay(2026, 10, 7),
      buildDay(2026, 10, 6),
    ]);
    bloc = build();
  });

  tearDown(() => bloc.close());

  test('starts loading', () {
    expect(bloc.state, const TrainingSessionState.loading());
  });

  test('a manual session uses only the active language', () async {
    await words.save(buildWord('es1', language: Language.spanish));
    await words.save(buildWord('es2', language: Language.spanish));
    bloc.add(const TrainingSessionEvent.started());
    await pumpEventQueue();
    expect(queue(), hasLength(6));
    expect(queue().every((w) => w.language == Language.english), isTrue);

    languages.active = Language.spanish;
    bloc.add(const TrainingSessionEvent.restarted());
    await pumpEventQueue();
    expect(queue().map((w) => w.id).toSet(), {'es1', 'es2'});
  });

  test('a training uses its own language, not the active one', () async {
    await words.save(buildWord('es1', language: Language.spanish));
    await trainings.save(
      buildTraining('es', wordCount: 5, language: Language.spanish),
    );
    bloc.add(const TrainingSessionEvent.started(trainingId: 'es'));
    await pumpEventQueue();
    expect(queue().map((w) => w.id), ['es1']);
  });

  test('a language without words is empty and names the language', () async {
    languages.active = Language.japanese;
    bloc.add(const TrainingSessionEvent.started());
    await pumpEventQueue();
    expect(
      bloc.state,
      const TrainingSessionState.empty(language: Language.japanese),
    );
  });

  test('without words the session is empty', () async {
    words.store.replace([]);
    bloc.add(const TrainingSessionEvent.started());
    await pumpEventQueue();
    expect(bloc.state, const TrainingSessionState.empty());
  });

  test(
    'manual session trains every word in the injected random order',
    () async {
      bloc.add(const TrainingSessionEvent.started());
      await pumpEventQueue();

      final expected = [...allWords]..shuffle(Random(seed));
      expect(queue(), expected);
      expect(queue(), isNot(allWords));
      expect(
        bloc.state,
        TrainingSessionState.inProgress(
          words: expected,
          index: 0,
          isFlipped: false,
          answers: const [],
        ),
      );
    },
  );

  test('training session draws N of the registered words', () async {
    bloc.add(const TrainingSessionEvent.started(trainingId: 'three'));
    await pumpEventQueue();

    final expected = ([...allWords]..shuffle(Random(seed))).take(3).toList();
    expect(queue(), expected);
  });

  test('training asking for more words than exist trains all', () async {
    bloc.add(const TrainingSessionEvent.started(trainingId: 'many'));
    await pumpEventQueue();
    expect(queue().toSet(), allWords.toSet());
  });

  test('class training only draws words of that class', () async {
    final verbs = [
      buildWord('v1', wordClass: WordClass.verb),
      buildWord('v2', wordClass: WordClass.verb),
    ];
    words.store.replace([...allWords, ...verbs]);
    bloc.add(const TrainingSessionEvent.started(trainingId: 'verbs'));
    await pumpEventQueue();
    expect(queue().toSet(), verbs.toSet());
  });

  test('class training without words of the class is empty', () async {
    bloc.add(const TrainingSessionEvent.started(trainingId: 'verbs'));
    await pumpEventQueue();
    expect(
      bloc.state,
      const TrainingSessionState.empty(
        language: Language.english,
        wordClass: WordClass.verb,
      ),
    );
  });

  test('finishing a training registers its record for today', () async {
    bloc.add(const TrainingSessionEvent.started(trainingId: 'three'));
    await pumpEventQueue();
    await answer(true);
    await answer(false);
    await answer(true);

    expect(
      records.records.single,
      buildRecord('three', 2026, 10, 8, total: 3, remembered: 2),
    );
  });

  test('manual and unknown-training sessions register no record', () async {
    words.store.replace([buildWord('only')]);
    bloc.add(const TrainingSessionEvent.started());
    await pumpEventQueue();
    await answer(true);
    bloc.add(const TrainingSessionEvent.started(trainingId: 'gone'));
    await pumpEventQueue();
    await answer(true);

    expect(records.records, isEmpty);
    expect(history.days, isNotEmpty);
  });

  test('unknown training falls back to every word', () async {
    bloc.add(const TrainingSessionEvent.started(trainingId: 'gone'));
    await pumpEventQueue();
    expect(queue(), hasLength(allWords.length));
  });

  test('flipped toggles the card', () async {
    bloc.add(const TrainingSessionEvent.started());
    await pumpEventQueue();
    bloc.add(const TrainingSessionEvent.flipped());
    await pumpEventQueue();
    expect(
      bloc.state.maybeWhen(
        inProgress: (_, _, isFlipped, _, _, _) => isFlipped,
        orElse: () => null,
      ),
      isTrue,
    );

    bloc.add(const TrainingSessionEvent.flipped());
    await pumpEventQueue();
    expect(
      bloc.state.maybeWhen(
        inProgress: (_, _, isFlipped, _, _, _) => isFlipped,
        orElse: () => null,
      ),
      isFalse,
    );
  });

  test('answering before flipping is ignored', () async {
    bloc
      ..add(const TrainingSessionEvent.started())
      ..add(const TrainingSessionEvent.answered(remembered: true));
    await pumpEventQueue();
    expect(progress().index, 0);
    expect(progress().answers, isEmpty);
  });

  test('answering advances to the next card, unflipped', () async {
    bloc.add(const TrainingSessionEvent.started());
    await pumpEventQueue();
    await answer(true);
    expect(progress().index, 1);
    expect(progress().isFlipped, isFalse);
    expect(progress().answers, [true]);
    expect(history.days, hasLength(2));
  });

  test('finishing registers the day, word results and the summary', () async {
    bloc.add(const TrainingSessionEvent.started(trainingId: 'three'));
    await pumpEventQueue();
    final trained = queue();
    await answer(true);
    await answer(false);
    await answer(true);

    final today = history.days.firstWhere(
      (day) => day.date == DateTime(2026, 10, 8),
    );
    expect(today.trainedCount, 3);
    expect(today.rememberedCount, 2);

    final byId = {for (final word in words.words) word.id: word.lastResult};
    expect(byId[trained[0].id], WordResult.remembered);
    expect(byId[trained[1].id], WordResult.forgotten);
    expect(byId[trained[2].id], WordResult.remembered);
    expect(byId.values.whereType<WordResult>(), hasLength(3));

    bloc.state.maybeWhen(
      finished: (total, remembered, toReview, streak, lastDays, trainingId, _) {
        expect(total, 3);
        expect(remembered, 2);
        expect(toReview, [trained[1]]);
        expect(streak, 3);
        expect(trainingId, 'three');
        expect(lastDays, hasLength(7));
        expect(lastDays.last.isToday, isTrue);
        expect(lastDays.last.date, DateTime(2026, 10, 8));
        expect(lastDays.map((day) => day.trained), [
          false,
          false,
          false,
          false,
          true,
          true,
          true,
        ]);
      },
      orElse: () => fail('not finished: ${bloc.state}'),
    );
  });

  test('an abandoned session registers nothing', () async {
    bloc.add(const TrainingSessionEvent.started());
    await pumpEventQueue();
    await answer(true);
    await answer(false);
    await bloc.close();

    expect(history.days, hasLength(2));
    expect(words.words.every((word) => word.lastResult == null), isTrue);
  });

  test('restarted begins a new session with the same training', () async {
    bloc.add(const TrainingSessionEvent.started(trainingId: 'three'));
    await pumpEventQueue();
    await answer(true);
    await answer(true);
    await answer(true);

    bloc.add(const TrainingSessionEvent.restarted());
    await pumpEventQueue();
    expect(queue(), hasLength(3));
    expect(progress().index, 0);
    expect(progress().answers, isEmpty);
    expect(progress().trainingId, 'three');
  });

  group('filter', () {
    setUp(() {
      words.store.replace([
        buildWord('wrong1', lastResult: WordResult.forgotten),
        buildWord('wrong2', lastResult: WordResult.forgotten),
        buildWord('known', lastResult: WordResult.remembered),
        buildWord('new1'),
        buildWord(
          'es-wrong',
          lastResult: WordResult.forgotten,
          language: Language.spanish,
        ),
      ]);
    });

    Set<String> ids() => queue().map((word) => word.id).toSet();

    test('forgotten trains only words missed last time', () async {
      bloc.add(
        const TrainingSessionEvent.started(filter: WordFilter.forgotten),
      );
      await pumpEventQueue();
      expect(ids(), {'wrong1', 'wrong2'});
    });

    test('unseen trains only words never trained', () async {
      bloc.add(const TrainingSessionEvent.started(filter: WordFilter.unseen));
      await pumpEventQueue();
      expect(ids(), {'new1'});
    });

    test('a scheduled training ignores the filter', () async {
      bloc.add(
        const TrainingSessionEvent.started(
          trainingId: 'many',
          filter: WordFilter.unseen,
        ),
      );
      await pumpEventQueue();
      expect(ids(), {'wrong1', 'wrong2', 'known', 'new1'});
      expect(
        bloc.state.maybeWhen(
          inProgress: (_, _, _, _, _, filter) => filter,
          orElse: () => null,
        ),
        WordFilter.all,
      );
    });

    test('a filter without words is empty and names the filter', () async {
      words.store.replace([
        buildWord('known', lastResult: WordResult.remembered),
      ]);
      bloc.add(
        const TrainingSessionEvent.started(filter: WordFilter.forgotten),
      );
      await pumpEventQueue();
      expect(
        bloc.state,
        const TrainingSessionState.empty(
          language: Language.english,
          filter: WordFilter.forgotten,
        ),
      );
    });

    test('without any word the filter is not reported', () async {
      words.store.replace([]);
      bloc.add(const TrainingSessionEvent.started(filter: WordFilter.unseen));
      await pumpEventQueue();
      expect(bloc.state, const TrainingSessionState.empty());
    });

    test('restarted keeps the filter and drops words now remembered', () async {
      bloc.add(
        const TrainingSessionEvent.started(filter: WordFilter.forgotten),
      );
      await pumpEventQueue();
      final first = queue().first.id;
      await answer(true);
      await answer(false);

      bloc.add(const TrainingSessionEvent.restarted());
      await pumpEventQueue();
      expect(ids(), {'wrong1', 'wrong2'}.difference({first}));
    });
  });

  group('recommended', () {
    test('trains the most missed words up to one session', () async {
      final known = [
        for (var i = 0; i < 12; i++)
          buildWord(
            'known$i',
            timesSeen: 6,
            recentResults: const [WordResult.remembered],
            lastTrainedAt: fixedNow,
          ),
      ];
      final missed = [
        for (var i = 0; i < 3; i++)
          buildWord(
            'missed$i',
            timesSeen: 4,
            timesForgotten: 3,
            recentResults: const [WordResult.forgotten, WordResult.forgotten],
            lastTrainedAt: fixedNow,
          ),
      ];
      words.store.replace([...known, ...missed]);
      bloc.add(
        const TrainingSessionEvent.started(filter: WordFilter.recommended),
      );
      await pumpEventQueue();
      expect(queue(), hasLength(10));
      expect(queue().toSet().containsAll(missed), isTrue);
    });

    test('finishing records the stats of each word', () async {
      words.store.replace([buildWord('1')]);
      bloc.add(const TrainingSessionEvent.started());
      await pumpEventQueue();
      await answer(false);

      final word = words.words.single;
      expect(word.timesSeen, 1);
      expect(word.timesForgotten, 1);
      expect(word.recentResults, [WordResult.forgotten]);
      expect(word.lastTrainedAt, fixedNow);
    });
  });
}
