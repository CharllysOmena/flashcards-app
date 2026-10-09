import 'package:flashcards/domain/repositories/onboarding_repository.dart';
import 'package:flashcards/domain/services/preferences_service.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._preferences);

  static const storageKey = 'onboarding_seen';

  final PreferencesService _preferences;

  @override
  Future<bool> hasSeen() async =>
      await _preferences.getBool(storageKey) ?? false;

  @override
  Future<void> markSeen() => _preferences.setBool(storageKey, true);
}
