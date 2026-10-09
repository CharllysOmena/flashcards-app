import 'package:flashcards/presenter/history/bloc/history_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_training_history_repository.dart';
import '../../helpers/builders.dart';

void main() {
  late FakeTrainingHistoryRepository repository;
  late HistoryBloc bloc;

  ({DateTime month, List<int> trained, int streak, bool canGoNext}) ready() =>
      bloc.state.maybeWhen(
        ready: (_, month, _, trainedDaysInMonth, streak, canGoNext) => (
          month: month,
          trained: trainedDaysInMonth,
          streak: streak,
          canGoNext: canGoNext,
        ),
        orElse: () => fail('not ready'),
      );

  setUp(() {
    repository = FakeTrainingHistoryRepository(fixedClock, [
      buildDay(2026, 10, 7),
      buildDay(2026, 10, 1),
      buildDay(2026, 10, 6),
      buildDay(2026, 9, 30),
    ]);
    bloc = HistoryBloc(repository, fixedClock);
  });

  tearDown(() => bloc.close());

  test('starts loading', () {
    expect(bloc.state, const HistoryState.loading());
  });

  test('started shows the current month, trained days and streak', () async {
    bloc.add(const HistoryEvent.started());
    await pumpEventQueue();
    expect(ready().month, DateTime(2026, 10));
    expect(ready().trained, [1, 6, 7]);
    expect(ready().streak, 2);
    expect(ready().canGoNext, isFalse);
  });

  test('previousMonth and nextMonth navigate, never past today', () async {
    bloc.add(const HistoryEvent.started());
    await pumpEventQueue();
    bloc.add(const HistoryEvent.nextMonth());
    await pumpEventQueue();
    expect(ready().month, DateTime(2026, 10));

    bloc.add(const HistoryEvent.previousMonth());
    await pumpEventQueue();
    expect(ready().month, DateTime(2026, 9));
    expect(ready().trained, [30]);
    expect(ready().streak, 2);
    expect(ready().canGoNext, isTrue);

    bloc.add(const HistoryEvent.nextMonth());
    await pumpEventQueue();
    expect(ready().month, DateTime(2026, 10));
  });

  test('crosses the year boundary going back', () async {
    bloc.add(const HistoryEvent.started());
    await pumpEventQueue();
    for (var i = 0; i < 10; i++) {
      bloc.add(const HistoryEvent.previousMonth());
    }
    await pumpEventQueue();
    expect(ready().month, DateTime(2025, 12));
  });

  test('updates when a session is registered, keeping the month', () async {
    bloc.add(const HistoryEvent.started());
    await pumpEventQueue();
    bloc.add(const HistoryEvent.previousMonth());
    await pumpEventQueue();
    await repository.registerSession(trained: 3, remembered: 2);
    await pumpEventQueue();
    expect(ready().month, DateTime(2026, 9));
    expect(ready().streak, 3);
  });
}
