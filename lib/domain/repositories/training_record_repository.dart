import '../entities/training_record.dart';

abstract class TrainingRecordRepository {
  Stream<List<TrainingRecord>> watchAll();

  Future<List<TrainingRecord>> getAll();

  Future<void> register({
    required String trainingId,
    required int total,
    required int remembered,
  });

  Future<void> deleteByTraining(String trainingId);
}
