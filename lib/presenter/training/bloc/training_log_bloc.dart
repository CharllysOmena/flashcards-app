import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/entities/training_log_entry.dart';
import 'package:flashcards/domain/entities/training_record.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/usecases/build_training_log.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_log_bloc.freezed.dart';
part 'training_log_event.dart';
part 'training_log_state.dart';

class TrainingLogBloc extends Bloc<TrainingLogEvent, TrainingLogState> {
  TrainingLogBloc(this._trainingRepository, this._recordRepository, this._clock)
    : super(const TrainingLogState.loading()) {
    on<TrainingLogEvent>(
      (event, emit) => event.when(started: (id) => _onStarted(id, emit)),
    );
  }

  final TrainingRepository _trainingRepository;
  final TrainingRecordRepository _recordRepository;
  final Clock _clock;

  List<Training>? _trainings;
  List<TrainingRecord>? _records;

  Future<void> _onStarted(String id, Emitter<TrainingLogState> emit) async {
    await Future.wait([
      emit.forEach(
        _trainingRepository.watchAll(),
        onData: (trainings) {
          _trainings = trainings;
          return _compose(id);
        },
      ),
      emit.forEach(
        _recordRepository.watchAll(),
        onData: (records) {
          _records = records;
          return _compose(id);
        },
      ),
    ]);
  }

  TrainingLogState _compose(String id) {
    final trainings = _trainings;
    final records = _records;
    if (trainings == null || records == null) {
      return const TrainingLogState.loading();
    }
    final training = trainings.where((item) => item.id == id).firstOrNull;
    if (training == null) {
      return const TrainingLogState.missing();
    }
    final entries = buildTrainingLog(training, records, _clock());
    return TrainingLogState.ready(
      training: training,
      entries: entries,
      doneCount: entries
          .where((entry) => entry.status == TrainingLogStatus.done)
          .length,
      missedCount: entries
          .where((entry) => entry.status == TrainingLogStatus.missed)
          .length,
    );
  }
}
