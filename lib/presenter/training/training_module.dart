import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/domain/services/notification_service.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'bloc/training_bloc.dart';
import 'bloc/training_form_bloc.dart';
import 'bloc/training_log_bloc.dart';
import 'pages/training_form_page.dart';
import 'pages/training_log_page.dart';
import 'pages/training_page.dart';

abstract final class TrainingDependencies {
  static void register(GetIt getIt) {
    getIt
      ..registerFactory(
        () => TrainingBloc(
          getIt<WordRepository>(),
          getIt<TrainingRepository>(),
          getIt<TrainingRecordRepository>(),
          getIt<TrainingHistoryRepository>(),
          getIt<NotificationService>(),
          getIt<LanguageRepository>(),
          getIt<Clock>(),
        ),
      )
      ..registerFactory(
        () => TrainingFormBloc(
          getIt<TrainingRepository>(),
          getIt<WordRepository>(),
          getIt<NotificationService>(),
          getIt<LanguageRepository>(),
          getIt<Clock>(),
        ),
      )
      ..registerFactory(
        () => TrainingLogBloc(
          getIt<TrainingRepository>(),
          getIt<TrainingRecordRepository>(),
          getIt<Clock>(),
        ),
      );
  }
}

abstract final class TrainingRoutes {
  static List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.training,
      builder: (context, state) => BlocProvider(
        create: (_) =>
            GetIt.I<TrainingBloc>()..add(const TrainingEvent.started()),
        child: const TrainingPage(),
      ),
      routes: [
        GoRoute(
          path: 'new',
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) =>
                GetIt.I<TrainingFormBloc>()
                  ..add(const TrainingFormEvent.started()),
            child: const TrainingFormPage(),
          ),
        ),
        GoRoute(
          path: ':id/edit',
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) => GetIt.I<TrainingFormBloc>()
              ..add(TrainingFormEvent.started(id: state.pathParameters['id'])),
            child: const TrainingFormPage(),
          ),
        ),
        GoRoute(
          path: ':id',
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) =>
                GetIt.I<TrainingLogBloc>()
                  ..add(TrainingLogEvent.started(state.pathParameters['id']!)),
            child: const TrainingLogPage(),
          ),
        ),
      ],
    ),
  ];
}
