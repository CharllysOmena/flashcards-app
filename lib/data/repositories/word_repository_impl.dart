import 'package:flashcards/data/models/word.dto.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/preferences_service.dart';

import 'json_list_store.dart';

class WordRepositoryImpl implements WordRepository {
  WordRepositoryImpl(PreferencesService preferences)
    : _store = JsonListStore(
        preferences: preferences,
        key: storageKey,
        fromJson: (json) => WordDto.fromJson(json).toEntity(),
        toJson: (word) => WordDto.fromEntity(word).toJson(),
      );

  static const storageKey = 'words';

  final JsonListStore<Word> _store;

  @override
  Stream<List<Word>> watchAll() => _store.watch();

  @override
  Future<List<Word>> getAll() => _store.read();

  @override
  Future<Word?> getById(String id) async {
    final words = await _store.read();
    return words.where((word) => word.id == id).firstOrNull;
  }

  @override
  Future<void> save(Word word) async {
    final words = await _store.read();
    final index = words.indexWhere((item) => item.id == word.id);
    if (index == -1) {
      words.insert(0, word);
    } else {
      words[index] = word;
    }
    await _store.write(words);
  }

  @override
  Future<void> delete(String id) async {
    final words = await _store.read();
    await _store.write(words.where((word) => word.id != id).toList());
  }

  @override
  Future<void> saveResults(Map<String, WordResult> results) async {
    final words = await _store.read();
    await _store.write(
      words
          .map(
            (word) => results.containsKey(word.id)
                ? word.copyWith(lastResult: results[word.id])
                : word,
          )
          .toList(),
    );
  }
}
