import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/training/bloc/training_form_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_language_repository.dart';
import '../../fakes/fake_notification_service.dart';
import '../../fakes/fake_training_repository.dart';
import '../../fakes/fake_word_repository.dart';
import '../../helpers/builders.dart';

void main() {
  late FakeWordRepository words;
  late FakeTrainingRepository trainings;
  late FakeNotificationService notifications;
  late FakeLanguageRepository languages;
  late TrainingFormBloc bloc;

  TrainingFormBloc build() =>
      TrainingFormBloc(trainings, words, notifications, languages, fixedClock);

  setUp(() {
    words = FakeWordRepository([
      for (var i = 0; i < 4; i++) buildWord('$i'),
      buildWord('v1', wordClass: WordClass.verb),
      buildWord('v2', wordClass: WordClass.verb),
    ]);
    trainings = FakeTrainingRepository();
    notifications = FakeNotificationService();
    languages = FakeLanguageRepository();
    bloc = build();
  });

  tearDown(() => bloc.close());

  test('started without id opens the defaults', () async {
    bloc.add(const TrainingFormEvent.started());
    await pumpEventQueue();
    expect(bloc.state.status, TrainingFormStatus.editing);
    expect(bloc.state.hour, 8);
    expect(bloc.state.minute, 0);
    expect(bloc.state.weekdays, [1, 3, 5]);
    expect(bloc.state.wordCount, 10);
    expect(bloc.state.totalWords, 6);
    expect(bloc.state.wordClass, isNull);
  });

  test('a new training uses the active language and its words', () async {
    await words.save(buildWord('es1', language: Language.spanish));
    await words.save(
      buildWord('es2', language: Language.spanish, wordClass: WordClass.verb),
    );
    languages.active = Language.spanish;
    bloc.add(const TrainingFormEvent.started());
    await pumpEventQueue();
    expect(bloc.state.language, Language.spanish);
    expect(bloc.state.totalWords, 2);

    bloc.add(const TrainingFormEvent.wordClassChanged(WordClass.verb));
    await pumpEventQueue();
    expect(bloc.state.totalWords, 1);

    bloc.add(const TrainingFormEvent.languageChanged(Language.english));
    await pumpEventQueue();
    expect(bloc.state.totalWords, 2);

    bloc
      ..add(const TrainingFormEvent.languageChanged(Language.spanish))
      ..add(const TrainingFormEvent.submitted());
    await pumpEventQueue();
    expect(trainings.trainings.single.language, Language.spanish);
    expect(notifications.scheduled.single.languageLabel, 'Espanhol');
    expect(notifications.scheduled.single.wordCount, 1);
  });

  test('an edited training keeps its own language', () async {
    await trainings.save(buildTraining('r', language: Language.german));
    bloc.add(const TrainingFormEvent.started(id: 'r'));
    await pumpEventQueue();
    expect(bloc.state.language, Language.german);
    expect(bloc.state.totalWords, 0);
  });

  test('started with id loads the training', () async {
    await trainings.save(
      buildTraining('r', hour: 21, minute: 15, weekdays: [7, 6], wordCount: 3),
    );
    bloc.add(const TrainingFormEvent.started(id: 'r'));
    await pumpEventQueue();
    expect(bloc.state.original?.id, 'r');
    expect(bloc.state.hour, 21);
    expect(bloc.state.minute, 15);
    expect(bloc.state.weekdays, [6, 7]);
    expect(bloc.state.wordCount, 3);
  });

  test('time, weekdays and shortcuts update the state', () async {
    bloc.add(const TrainingFormEvent.started());
    await pumpEventQueue();
    bloc
      ..add(const TrainingFormEvent.timeChanged(hour: 12, minute: 30))
      ..add(const TrainingFormEvent.weekdayToggled(1))
      ..add(const TrainingFormEvent.weekdayToggled(2));
    await pumpEventQueue();
    expect(bloc.state.hour, 12);
    expect(bloc.state.minute, 30);
    expect(bloc.state.weekdays, [2, 3, 5]);

    bloc.add(const TrainingFormEvent.allDaysSelected());
    await pumpEventQueue();
    expect(bloc.state.weekdays, [1, 2, 3, 4, 5, 6, 7]);

    bloc.add(const TrainingFormEvent.weekdaysSelected());
    await pumpEventQueue();
    expect(bloc.state.weekdays, [1, 2, 3, 4, 5]);
  });

  test('word count never goes below one', () async {
    await trainings.save(buildTraining('r', wordCount: 2));
    bloc.add(const TrainingFormEvent.started(id: 'r'));
    await pumpEventQueue();
    bloc
      ..add(const TrainingFormEvent.countDecremented())
      ..add(const TrainingFormEvent.countDecremented())
      ..add(const TrainingFormEvent.countDecremented());
    await pumpEventQueue();
    expect(bloc.state.wordCount, 1);

    bloc.add(const TrainingFormEvent.countIncremented());
    await pumpEventQueue();
    expect(bloc.state.wordCount, 2);
  });

  test(
    'submitting without weekdays flags the error and saves nothing',
    () async {
      bloc.add(const TrainingFormEvent.started());
      await pumpEventQueue();
      bloc
        ..add(const TrainingFormEvent.weekdayToggled(1))
        ..add(const TrainingFormEvent.weekdayToggled(3))
        ..add(const TrainingFormEvent.weekdayToggled(5))
        ..add(const TrainingFormEvent.submitted());
      await pumpEventQueue();

      expect(bloc.state.weekdaysInvalid, isTrue);
      expect(bloc.state.status, TrainingFormStatus.editing);
      expect(trainings.trainings, isEmpty);
      expect(notifications.calls, isEmpty);

      bloc.add(const TrainingFormEvent.weekdayToggled(4));
      await pumpEventQueue();
      expect(bloc.state.weekdaysInvalid, isFalse);
    },
  );

  test(
    'first training asks permission, saves, cancels then schedules',
    () async {
      bloc.add(const TrainingFormEvent.started());
      await pumpEventQueue();
      bloc.add(const TrainingFormEvent.submitted());
      await pumpEventQueue();

      final id = fixedNow.microsecondsSinceEpoch.toString();
      expect(bloc.state.status, TrainingFormStatus.saved);
      expect(
        trainings.trainings.single,
        buildTraining(id, createdAt: fixedNow),
      );
      expect(notifications.calls, ['permission', 'cancel:$id', 'schedule:$id']);
      expect(notifications.scheduled.single.wordCount, 6);
    },
  );

  test('later trainings do not ask permission again', () async {
    await trainings.save(buildTraining('existing'));
    bloc.add(const TrainingFormEvent.started());
    await pumpEventQueue();
    bloc.add(const TrainingFormEvent.submitted());
    await pumpEventQueue();
    expect(notifications.permissionRequests, 0);
    expect(trainings.trainings, hasLength(2));
  });

  test('saving still works when permission is denied', () async {
    notifications.permissionGranted = false;
    bloc.add(const TrainingFormEvent.started());
    await pumpEventQueue();
    bloc.add(const TrainingFormEvent.submitted());
    await pumpEventQueue();
    expect(bloc.state.status, TrainingFormStatus.saved);
    expect(trainings.trainings, hasLength(1));
  });

  test('editing keeps the id and reschedules', () async {
    await trainings.save(buildTraining('r', wordCount: 2));
    bloc.add(const TrainingFormEvent.started(id: 'r'));
    await pumpEventQueue();
    bloc
      ..add(const TrainingFormEvent.timeChanged(hour: 6, minute: 45))
      ..add(const TrainingFormEvent.submitted());
    await pumpEventQueue();

    expect(trainings.trainings.single.id, 'r');
    expect(trainings.trainings.single.hour, 6);
    expect(notifications.calls, ['cancel:r', 'schedule:r']);
    expect(notifications.scheduled.single.wordCount, 2);
  });

  test('editing keeps the creation date', () async {
    final createdAt = DateTime(2026, 9, 1, 7);
    await trainings.save(buildTraining('r', createdAt: createdAt));
    bloc.add(const TrainingFormEvent.started(id: 'r'));
    await pumpEventQueue();
    bloc.add(const TrainingFormEvent.submitted());
    await pumpEventQueue();
    expect(trainings.trainings.single.createdAt, createdAt);
  });

  test('choosing a class counts and schedules only its words', () async {
    bloc.add(const TrainingFormEvent.started());
    await pumpEventQueue();
    bloc.add(const TrainingFormEvent.wordClassChanged(WordClass.verb));
    await pumpEventQueue();
    expect(bloc.state.wordClass, WordClass.verb);
    expect(bloc.state.totalWords, 2);

    bloc.add(const TrainingFormEvent.submitted());
    await pumpEventQueue();
    expect(trainings.trainings.single.wordClass, WordClass.verb);
    expect(notifications.scheduled.single.wordCount, 2);
  });

  test('going back to general counts every word', () async {
    await trainings.save(buildTraining('r', wordClass: WordClass.verb));
    bloc.add(const TrainingFormEvent.started(id: 'r'));
    await pumpEventQueue();
    expect(bloc.state.wordClass, WordClass.verb);
    expect(bloc.state.totalWords, 2);

    bloc.add(const TrainingFormEvent.wordClassChanged(null));
    await pumpEventQueue();
    expect(bloc.state.wordClass, isNull);
    expect(bloc.state.totalWords, 6);
  });
}
