part of 'onboarding_bloc.dart';

@freezed
sealed class OnboardingEvent with _$OnboardingEvent {
  const factory OnboardingEvent.pageChanged(int page) = _PageChanged;
  const factory OnboardingEvent.completed() = _Completed;
}
