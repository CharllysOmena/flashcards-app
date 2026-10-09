import '../entities/training.dart';

abstract class TrainingRepository {
  Stream<List<Training>> watchAll();

  Future<List<Training>> getAll();

  Future<Training?> getById(String id);

  Future<void> save(Training training);

  Future<void> delete(String id);
}
