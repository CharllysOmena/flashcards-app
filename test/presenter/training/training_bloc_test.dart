import 'package:flashcards/presenter/training/bloc/training_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_notification_service.dart';
import '../../fakes/fake_training_repository.dart';
import '../../fakes/fake_training_history_repository.dart';
import '../../fakes/fake_training_record_repository.dart';
import '../../fakes/fake_word_repository.dart';
import '../../helpers/builders.dart';

void main() {
  late FakeWordRepository words;
  late FakeTrainingRepository trainings;
  late FakeTrainingRecordRepository records;
  late FakeTrainingHistoryRepository history;
  late FakeNotificationService notifications;
  late TrainingBloc bloc;

  setUp(() {
    words = FakeWordRepository([buildWord('1'), buildWord('2')]);
    trainings = FakeTrainingRepository([
      buildTraining('late', hour: 21),
      buildTraining('early', hour: 8, minute: 30),
    ]);
    records = FakeTrainingRecordRepository(fixedClock, [
      buildRecord('late', 2026, 10, 8),
      buildRecord('early', 2026, 10, 7),
    ]);
    history = FakeTrainingHistoryRepository(fixedClock, [
      buildDay(2026, 10, 8),
      buildDay(2026, 10, 7),
    ]);
    notifications = FakeNotificationService();
    bloc = TrainingBloc(
      words,
      trainings,
      records,
      history,
      notifications,
      fixedClock,
    );
  });

  tearDown(() => bloc.close());

  test('starts loading', () {
    expect(bloc.state, const TrainingState());
  });

  test('started loads word count, sorted trainings and streak', () async {
    bloc.add(const TrainingEvent.started());
    await pumpEventQueue();
    expect(bloc.state.isLoading, isFalse);
    expect(bloc.state.wordCount, 2);
    expect(bloc.state.trainings.map((r) => r.id), ['early', 'late']);
    expect(bloc.state.streak, 2);
    expect(bloc.state.hasHistory, isTrue);
    expect(bloc.state.doneTodayIds, {'late'});
    expect(bloc.state.todayWeekday, fixedNow.weekday);
  });

  test('marks a training as done today when its record arrives', () async {
    bloc.add(const TrainingEvent.started());
    await pumpEventQueue();
    await records.register(trainingId: 'early', total: 3, remembered: 2);
    await pumpEventQueue();
    expect(bloc.state.doneTodayIds, {'late', 'early'});
  });

  test('reacts to changes in each repository', () async {
    bloc.add(const TrainingEvent.started());
    await pumpEventQueue();
    await words.delete('1');
    await trainings.save(buildTraining('noon', hour: 12));
    history.store.replace([]);
    await pumpEventQueue();

    expect(bloc.state.wordCount, 1);
    expect(bloc.state.trainings.map((r) => r.id), ['early', 'noon', 'late']);
    expect(bloc.state.streak, 0);
    expect(bloc.state.hasHistory, isFalse);
  });

  test('trainingDeleted deletes and cancels its notifications', () async {
    bloc.add(const TrainingEvent.started());
    await pumpEventQueue();
    bloc.add(const TrainingEvent.trainingDeleted('late'));
    await pumpEventQueue();

    expect(trainings.trainings.map((r) => r.id), ['early']);
    expect(notifications.cancelled, ['late']);
    expect(records.records.map((r) => r.trainingId), ['early']);
    expect(bloc.state.trainings.map((r) => r.id), ['early']);
  });
}
