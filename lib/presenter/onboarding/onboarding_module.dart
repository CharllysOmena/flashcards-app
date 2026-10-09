import 'package:flashcards/domain/repositories/onboarding_repository.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'bloc/onboarding_bloc.dart';
import 'pages/onboarding_page.dart';

abstract final class OnboardingDependencies {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => OnboardingBloc(getIt<OnboardingRepository>()));
  }
}

abstract final class OnboardingRoutes {
  static List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => BlocProvider(
        create: (_) => GetIt.I<OnboardingBloc>(),
        child: OnboardingPage(
          destination:
              state.uri.queryParameters[AppRoutes.fromParameter] ??
              AppRoutes.words,
        ),
      ),
    ),
  ];
}
