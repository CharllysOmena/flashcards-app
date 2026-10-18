import 'dart:math';

import 'package:flashcards/data/repositories/language_repository_impl.dart';
import 'package:flashcards/data/repositories/onboarding_repository_impl.dart';
import 'package:flashcards/data/repositories/training_history_repository_impl.dart';
import 'package:flashcards/data/repositories/training_record_repository_impl.dart';
import 'package:flashcards/data/repositories/training_repository_impl.dart';
import 'package:flashcards/data/repositories/word_repository_impl.dart';
import 'package:flashcards/data/services/local_notification_service.dart';
import 'package:flashcards/data/services/shared_preferences_service.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/onboarding_repository.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/notification_service.dart';
import 'package:flashcards/domain/services/preferences_service.dart';
import 'package:flashcards/presenter/history/history_module.dart';
import 'package:flashcards/presenter/language/bloc/language_bloc.dart';
import 'package:flashcards/presenter/language/language_module.dart';
import 'package:flashcards/presenter/onboarding/onboarding_module.dart';
import 'package:flashcards/presenter/session/session_module.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flashcards/presenter/shared/widgets/app_shell.dart';
import 'package:flashcards/presenter/training/training_module.dart';
import 'package:flashcards/presenter/words/words_module.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

void setupDependencies(GetIt getIt) {
  getIt
    ..registerLazySingleton<Clock>(() => DateTime.now)
    ..registerLazySingleton<Random>(Random.new)
    ..registerLazySingleton<PreferencesService>(
      () => SharedPreferencesService(SharedPreferencesAsync()),
    )
    ..registerLazySingleton<NotificationService>(
      () => LocalNotificationService(FlutterLocalNotificationsPlugin()),
    )
    ..registerLazySingleton<LanguageRepository>(
      () => LanguageRepositoryImpl(getIt<PreferencesService>()),
    )
    ..registerLazySingleton<WordRepository>(
      () => WordRepositoryImpl(getIt<PreferencesService>()),
    )
    ..registerLazySingleton<TrainingRepository>(
      () => TrainingRepositoryImpl(getIt<PreferencesService>(), getIt<Clock>()),
    )
    ..registerLazySingleton<TrainingRecordRepository>(
      () => TrainingRecordRepositoryImpl(
        getIt<PreferencesService>(),
        getIt<Clock>(),
      ),
    )
    ..registerLazySingleton<TrainingHistoryRepository>(
      () => TrainingHistoryRepositoryImpl(
        getIt<PreferencesService>(),
        getIt<Clock>(),
      ),
    )
    ..registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(getIt<PreferencesService>()),
    );
  registerFeatureDependencies(getIt);
}

void registerFeatureDependencies(GetIt getIt) {
  OnboardingDependencies.register(getIt);
  LanguageDependencies.register(getIt);
  WordsDependencies.register(getIt);
  TrainingDependencies.register(getIt);
  SessionDependencies.register(getIt);
  HistoryDependencies.register(getIt);
}

abstract final class AppRouter {
  static GoRouter create({required String initialLocation}) {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: initialLocation,
      redirect: (context, state) async => onboardingRedirect(
        seen: await GetIt.I<OnboardingRepository>().hasSeen(),
        uri: state.uri,
      ),
      routes: [
        ...OnboardingRoutes.routes,
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) => BlocProvider(
            create: (_) =>
                GetIt.I<LanguageBloc>()..add(const LanguageEvent.started()),
            child: AppShell(navigationShell: navigationShell),
          ),
          branches: [
            StatefulShellBranch(routes: WordsRoutes.routes),
            StatefulShellBranch(routes: TrainingRoutes.routes),
          ],
        ),
        ...SessionRoutes.routes,
        ...HistoryRoutes.routes,
      ],
    );
  }
}
