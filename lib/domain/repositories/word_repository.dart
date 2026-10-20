import '../entities/word.dart';

abstract class WordRepository {
  Stream<List<Word>> watchAll();

  Future<List<Word>> getAll();

  Future<Word?> getById(String id);

  Future<void> save(Word word);

  Future<void> delete(String id);

  Future<void> saveResults(
    Map<String, WordResult> results, {
    required DateTime at,
  });
}
