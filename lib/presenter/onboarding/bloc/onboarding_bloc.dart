import 'package:flashcards/domain/repositories/onboarding_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_bloc.freezed.dart';
part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc(this._repository) : super(const OnboardingState()) {
    on<OnboardingEvent>(
      (event, emit) => event.when(
        pageChanged: (page) => _onPageChanged(page, emit),
        completed: () => _onCompleted(emit),
      ),
    );
  }

  static const pageCount = 3;

  final OnboardingRepository _repository;

  Future<void> _onPageChanged(int page, Emitter<OnboardingState> emit) async {
    emit(state.copyWith(page: page));
  }

  Future<void> _onCompleted(Emitter<OnboardingState> emit) async {
    await _repository.markSeen();
    emit(state.copyWith(completed: true));
  }
}
