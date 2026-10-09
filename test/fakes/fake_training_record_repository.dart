import 'package:flashcards/domain/entities/training_record.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/usecases/calculate_streak.dart';

import 'in_memory_store.dart';

class FakeTrainingRecordRepository implements TrainingRecordRepository {
  FakeTrainingRecordRepository(
    this.clock, [
    List<TrainingRecord> initial = const [],
  ]) : store = InMemoryStore(initial);

  final Clock clock;
  final InMemoryStore<TrainingRecord> store;

  List<TrainingRecord> get records => store.items;

  @override
  Stream<List<TrainingRecord>> watchAll() => store.watch();

  @override
  Future<List<TrainingRecord>> getAll() async => [...store.items];

  @override
  Future<void> register({
    required String trainingId,
    required int total,
    required int remembered,
  }) async {
    final today = dateOnly(clock());
    store.replace([
      ...store.items.where(
        (record) => record.trainingId != trainingId || record.date != today,
      ),
      TrainingRecord(
        trainingId: trainingId,
        date: today,
        total: total,
        remembered: remembered,
      ),
    ]);
  }

  @override
  Future<void> deleteByTraining(String trainingId) async => store.replace(
    store.items.where((record) => record.trainingId != trainingId).toList(),
  );
}
