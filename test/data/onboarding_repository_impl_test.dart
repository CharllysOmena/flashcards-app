import 'package:flashcards/data/repositories/onboarding_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_preferences_service.dart';

void main() {
  test('is not seen until marked, and the flag persists', () async {
    final preferences = FakePreferencesService();
    final repository = OnboardingRepositoryImpl(preferences);

    expect(await repository.hasSeen(), isFalse);
    await repository.markSeen();
    expect(await repository.hasSeen(), isTrue);
    expect(await OnboardingRepositoryImpl(preferences).hasSeen(), isTrue);
    expect(preferences.values[OnboardingRepositoryImpl.storageKey], isTrue);
  });
}
