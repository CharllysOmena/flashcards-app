import '../entities/training_day.dart';

abstract class TrainingHistoryRepository {
  Stream<List<TrainingDay>> watchAll();

  Future<List<TrainingDay>> getAll();

  Future<void> registerSession({required int trained, required int remembered});
}
