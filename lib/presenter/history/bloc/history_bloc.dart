import 'package:flashcards/domain/entities/training_day.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/usecases/calculate_streak.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_bloc.freezed.dart';
part 'history_event.dart';
part 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc(this._repository, this._clock)
    : super(const HistoryState.loading()) {
    on<HistoryEvent>(
      (event, emit) => event.when(
        started: () => _onStarted(emit),
        previousMonth: () => _onMonthShifted(-1, emit),
        nextMonth: () => _onMonthShifted(1, emit),
      ),
    );
  }

  final TrainingHistoryRepository _repository;
  final Clock _clock;

  Future<void> _onStarted(Emitter<HistoryState> emit) {
    return emit.forEach(
      _repository.watchAll(),
      onData: (days) {
        final today = dateOnly(_clock());
        final month = state.maybeWhen(
          ready: (_, month, _, _, _, _) => month,
          orElse: () => DateTime(today.year, today.month),
        );
        return _ready(days, month, today);
      },
    );
  }

  Future<void> _onMonthShifted(int delta, Emitter<HistoryState> emit) async {
    state.whenOrNull(
      ready: (days, month, today, _, _, canGoNext) {
        if (delta > 0 && !canGoNext) {
          return;
        }
        emit(_ready(days, DateTime(month.year, month.month + delta), today));
      },
    );
  }

  HistoryState _ready(List<TrainingDay> days, DateTime month, DateTime today) {
    return HistoryState.ready(
      days: days,
      month: month,
      today: today,
      trainedDaysInMonth:
          days
              .where(
                (day) =>
                    day.date.year == month.year &&
                    day.date.month == month.month,
              )
              .map((day) => day.date.day)
              .toSet()
              .toList()
            ..sort(),
      streak: calculateStreak(days, today),
      canGoNext: month.isBefore(DateTime(today.year, today.month)),
    );
  }
}
