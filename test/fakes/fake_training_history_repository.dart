import 'package:flashcards/domain/entities/training_day.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/usecases/calculate_streak.dart';

import 'in_memory_store.dart';

class FakeTrainingHistoryRepository implements TrainingHistoryRepository {
  FakeTrainingHistoryRepository(
    this.clock, [
    List<TrainingDay> initial = const [],
  ]) : store = InMemoryStore(initial);

  final Clock clock;
  final InMemoryStore<TrainingDay> store;

  List<TrainingDay> get days => store.items;

  @override
  Stream<List<TrainingDay>> watchAll() => store.watch();

  @override
  Future<List<TrainingDay>> getAll() async => [...store.items];

  @override
  Future<void> registerSession({
    required int trained,
    required int remembered,
  }) async {
    final today = dateOnly(clock());
    final current = store.items.where((day) => day.date == today).firstOrNull;
    store.replace([
      ...store.items.where((day) => day.date != today),
      TrainingDay(
        date: today,
        trainedCount: (current?.trainedCount ?? 0) + trained,
        rememberedCount: (current?.rememberedCount ?? 0) + remembered,
      ),
    ]);
  }
}
