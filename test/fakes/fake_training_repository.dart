import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';

import 'in_memory_store.dart';

class FakeTrainingRepository implements TrainingRepository {
  FakeTrainingRepository([List<Training> initial = const []])
    : store = InMemoryStore(initial);

  final InMemoryStore<Training> store;

  List<Training> get trainings => store.items;

  @override
  Stream<List<Training>> watchAll() => store.watch();

  @override
  Future<List<Training>> getAll() async => [...store.items];

  @override
  Future<Training?> getById(String id) async =>
      store.items.where((training) => training.id == id).firstOrNull;

  @override
  Future<void> save(Training training) async {
    final exists = store.items.any((item) => item.id == training.id);
    store.replace(
      exists
          ? store.items
                .map((item) => item.id == training.id ? training : item)
                .toList()
          : [...store.items, training],
    );
  }

  @override
  Future<void> delete(String id) async => store.replace(
    store.items.where((training) => training.id != id).toList(),
  );
}
