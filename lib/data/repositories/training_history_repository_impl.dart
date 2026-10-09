import 'package:flashcards/data/models/training_day.dto.dart';
import 'package:flashcards/domain/entities/training_day.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/preferences_service.dart';
import 'package:flashcards/domain/usecases/calculate_streak.dart';

import 'json_list_store.dart';

class TrainingHistoryRepositoryImpl implements TrainingHistoryRepository {
  TrainingHistoryRepositoryImpl(PreferencesService preferences, this._clock)
    : _store = JsonListStore(
        preferences: preferences,
        key: storageKey,
        fromJson: (json) => TrainingDayDto.fromJson(json).toEntity(),
        toJson: (day) => TrainingDayDto.fromEntity(day).toJson(),
      );

  static const storageKey = 'training_history';

  final JsonListStore<TrainingDay> _store;
  final Clock _clock;

  @override
  Stream<List<TrainingDay>> watchAll() => _store.watch();

  @override
  Future<List<TrainingDay>> getAll() => _store.read();

  @override
  Future<void> registerSession({
    required int trained,
    required int remembered,
  }) async {
    final today = dateOnly(_clock());
    final days = await _store.read();
    final index = days.indexWhere((day) => day.date == today);
    if (index == -1) {
      days.add(
        TrainingDay(
          date: today,
          trainedCount: trained,
          rememberedCount: remembered,
        ),
      );
    } else {
      final current = days[index];
      days[index] = current.copyWith(
        trainedCount: current.trainedCount + trained,
        rememberedCount: current.rememberedCount + remembered,
      );
    }
    await _store.write(days);
  }
}
