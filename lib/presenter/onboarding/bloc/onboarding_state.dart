part of 'onboarding_bloc.dart';

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(0) int page,
    @Default(false) bool completed,
  }) = _OnboardingState;
}
