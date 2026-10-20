import 'dart:math';

import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/repositories/training_record_repository.dart';
import 'package:flashcards/domain/repositories/training_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'bloc/training_session_bloc.dart';
import 'pages/training_session_page.dart';

abstract final class SessionDependencies {
  static void register(GetIt getIt) {
    getIt.registerFactory(
      () => TrainingSessionBloc(
        getIt<WordRepository>(),
        getIt<TrainingRepository>(),
        getIt<TrainingRecordRepository>(),
        getIt<TrainingHistoryRepository>(),
        getIt<LanguageRepository>(),
        getIt<Random>(),
        getIt<Clock>(),
      ),
    );
  }
}

abstract final class SessionRoutes {
  static List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.session,
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => BlocProvider(
        create: (_) => GetIt.I<TrainingSessionBloc>()
          ..add(
            TrainingSessionEvent.started(
              trainingId:
                  state.uri.queryParameters[AppRoutes.trainingIdParameter],
              filter: AppRoutes.filterOf(state.uri),
            ),
          ),
        child: const TrainingSessionPage(),
      ),
    ),
  ];
}
