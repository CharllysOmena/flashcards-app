import 'package:flashcards/data/models/training_record.dto.dart';
import 'package:flashcards/domain/entities/training_record.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/preferences_service.dart';
import 'package:flashcards/domain/usecases/calculate_streak.dart';

import 'json_list_store.dart';

class TrainingRecordRepositoryImpl implements TrainingRecordRepository {
  TrainingRecordRepositoryImpl(PreferencesService preferences, this._clock)
    : _store = JsonListStore(
        preferences: preferences,
        key: storageKey,
        fromJson: (json) => TrainingRecordDto.fromJson(json).toEntity(),
        toJson: (record) => TrainingRecordDto.fromEntity(record).toJson(),
      );

  static const storageKey = 'training_records';

  final JsonListStore<TrainingRecord> _store;
  final Clock _clock;

  @override
  Stream<List<TrainingRecord>> watchAll() => _store.watch();

  @override
  Future<List<TrainingRecord>> getAll() => _store.read();

  @override
  Future<void> register({
    required String trainingId,
    required int total,
    required int remembered,
  }) async {
    final today = dateOnly(_clock());
    final records = await _store.read();
    await _store.write([
      ...records.where(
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
  Future<void> deleteByTraining(String trainingId) async {
    final records = await _store.read();
    await _store.write(
      records.where((record) => record.trainingId != trainingId).toList(),
    );
  }
}
