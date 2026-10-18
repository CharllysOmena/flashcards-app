import 'dart:math';

import 'package:flashcards/app_module.dart';
import 'package:flashcards/app_widget.dart';
import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/entities/training_day.dart';
import 'package:flashcards/domain/entities/training_record.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/onboarding_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/notification_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../fakes/fake_language_repository.dart';
import '../fakes/fake_notification_service.dart';
import '../fakes/fake_onboarding_repository.dart';
import '../fakes/fake_training_repository.dart';
import '../fakes/fake_training_history_repository.dart';
import '../fakes/fake_training_record_repository.dart';
import '../fakes/fake_word_repository.dart';
import 'builders.dart';

class TestEnvironment {
  TestEnvironment({
    required this.words,
    required this.trainings,
    required this.records,
    required this.history,
    required this.onboarding,
    required this.languages,
    required this.notifications,
    required this.router,
  });

  final FakeWordRepository words;
  final FakeTrainingRepository trainings;
  final FakeTrainingRecordRepository records;
  final FakeTrainingHistoryRepository history;
  final FakeOnboardingRepository onboarding;
  final FakeLanguageRepository languages;
  final FakeNotificationService notifications;
  final GoRouter router;
}

Future<TestEnvironment> pumpApp(
  WidgetTester tester, {
  required String initialLocation,
  List<Word> words = const [],
  List<Training> trainings = const [],
  List<TrainingRecord> records = const [],
  List<TrainingDay> history = const [],
  bool onboardingSeen = true,
  Language activeLanguage = Language.english,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final getIt = GetIt.I;
  await getIt.reset();
  addTearDown(getIt.reset);

  final wordRepository = FakeWordRepository(words);
  final trainingRepository = FakeTrainingRepository(trainings);
  final recordRepository = FakeTrainingRecordRepository(fixedClock, records);
  final historyRepository = FakeTrainingHistoryRepository(fixedClock, history);
  final onboardingRepository = FakeOnboardingRepository(seen: onboardingSeen);
  final languageRepository = FakeLanguageRepository(activeLanguage);
  final notificationService = FakeNotificationService();

  getIt
    ..registerLazySingleton<Clock>(() => fixedClock)
    ..registerLazySingleton<Random>(() => Random(1))
    ..registerLazySingleton<NotificationService>(() => notificationService)
    ..registerLazySingleton<LanguageRepository>(() => languageRepository)
    ..registerLazySingleton<WordRepository>(() => wordRepository)
    ..registerLazySingleton<TrainingRepository>(() => trainingRepository)
    ..registerLazySingleton<TrainingRecordRepository>(() => recordRepository)
    ..registerLazySingleton<TrainingHistoryRepository>(() => historyRepository)
    ..registerLazySingleton<OnboardingRepository>(() => onboardingRepository);
  registerFeatureDependencies(getIt);

  final router = AppRouter.create(initialLocation: initialLocation);
  addTearDown(router.dispose);
  await tester.pumpWidget(AppWidget(router: router));
  await tester.pumpAndSettle();

  return TestEnvironment(
    words: wordRepository,
    trainings: trainingRepository,
    records: recordRepository,
    history: historyRepository,
    onboarding: onboardingRepository,
    languages: languageRepository,
    notifications: notificationService,
    router: router,
  );
}
