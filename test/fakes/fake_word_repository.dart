import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';

import 'in_memory_store.dart';

class FakeWordRepository implements WordRepository {
  FakeWordRepository([List<Word> initial = const []])
    : store = InMemoryStore(initial);

  final InMemoryStore<Word> store;

  List<Word> get words => store.items;

  @override
  Stream<List<Word>> watchAll() => store.watch();

  @override
  Future<List<Word>> getAll() async => [...store.items];

  @override
  Future<Word?> getById(String id) async =>
      store.items.where((word) => word.id == id).firstOrNull;

  @override
  Future<void> save(Word word) async {
    final exists = store.items.any((item) => item.id == word.id);
    store.replace(
      exists
          ? store.items.map((item) => item.id == word.id ? word : item).toList()
          : [word, ...store.items],
    );
  }

  @override
  Future<void> delete(String id) async =>
      store.replace(store.items.where((word) => word.id != id).toList());

  @override
  Future<void> saveResults(Map<String, WordResult> results) async =>
      store.replace(
        store.items
            .map(
              (word) => results.containsKey(word.id)
                  ? word.copyWith(lastResult: results[word.id])
                  : word,
            )
            .toList(),
      );
}
