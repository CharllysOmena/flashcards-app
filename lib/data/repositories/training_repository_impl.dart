import 'dart:convert';

import 'package:flashcards/data/models/training.dto.dart';
import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/preferences_service.dart';

import 'json_list_store.dart';

class TrainingRepositoryImpl implements TrainingRepository {
  TrainingRepositoryImpl(this._preferences, this._clock)
    : _store = JsonListStore(
        preferences: _preferences,
        key: storageKey,
        fromJson: (json) => TrainingDto.fromJson(json).toEntity(),
        toJson: (training) => TrainingDto.fromEntity(training).toJson(),
      );

  static const storageKey = 'trainings';
  static const legacyStorageKey = 'reminders';

  final PreferencesService _preferences;
  final Clock _clock;
  final JsonListStore<Training> _store;
  Future<void>? _migration;

  @override
  Stream<List<Training>> watchAll() async* {
    await _migrated();
    yield* _store.watch();
  }

  @override
  Future<List<Training>> getAll() async {
    await _migrated();
    return _store.read();
  }

  @override
  Future<Training?> getById(String id) async {
    final trainings = await getAll();
    return trainings.where((training) => training.id == id).firstOrNull;
  }

  @override
  Future<void> save(Training training) async {
    final trainings = await getAll();
    final index = trainings.indexWhere((item) => item.id == training.id);
    if (index == -1) {
      trainings.add(training);
    } else {
      trainings[index] = training;
    }
    await _store.write(trainings);
  }

  @override
  Future<void> delete(String id) async {
    final trainings = await getAll();
    await _store.write(
      trainings.where((training) => training.id != id).toList(),
    );
  }

  Future<void> _migrated() => _migration ??= _migrateLegacy();

  Future<void> _migrateLegacy() async {
    final legacy = await _preferences.getString(legacyStorageKey);
    if (legacy == null) {
      return;
    }
    if (await _preferences.getString(storageKey) == null) {
      final createdAt = _clock().toIso8601String();
      try {
        final decoded = jsonDecode(legacy) as List<dynamic>;
        await _store.write([
          for (final item in decoded)
            TrainingDto.fromJson({
              ...item as Map<String, dynamic>,
              'createdAt': createdAt,
            }).toEntity(),
        ]);
      } on Object {
        await _store.write([]);
      }
    }
    await _preferences.remove(legacyStorageKey);
  }
}
