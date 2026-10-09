import 'package:flashcards/presenter/onboarding/bloc/onboarding_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_onboarding_repository.dart';

void main() {
  late FakeOnboardingRepository repository;
  late OnboardingBloc bloc;

  setUp(() {
    repository = FakeOnboardingRepository();
    bloc = OnboardingBloc(repository);
  });

  tearDown(() => bloc.close());

  test('starts on the first page, not completed', () {
    expect(bloc.state, const OnboardingState());
  });

  test('pageChanged updates the current page', () async {
    bloc.add(const OnboardingEvent.pageChanged(2));
    await pumpEventQueue();
    expect(bloc.state.page, 2);
    expect(repository.seen, isFalse);
  });

  test('completed marks the onboarding as seen', () async {
    bloc.add(const OnboardingEvent.completed());
    await pumpEventQueue();
    expect(repository.seen, isTrue);
    expect(bloc.state.completed, isTrue);
  });
}
