part of 'language_bloc.dart';

@freezed
sealed class LanguageEvent with _$LanguageEvent {
  const factory LanguageEvent.started() = _LanguageStarted;
  const factory LanguageEvent.changed(Language language) = _LanguageChanged;
}
