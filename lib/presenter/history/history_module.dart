import 'package:flashcards/domain/repositories/training_history_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'bloc/history_bloc.dart';
import 'pages/history_page.dart';

abstract final class HistoryDependencies {
  static void register(GetIt getIt) {
    getIt.registerFactory(
      () => HistoryBloc(getIt<TrainingHistoryRepository>(), getIt<Clock>()),
    );
  }
}

abstract final class HistoryRoutes {
  static List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.history,
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => BlocProvider(
        create: (_) =>
            GetIt.I<HistoryBloc>()..add(const HistoryEvent.started()),
        child: const HistoryPage(),
      ),
    ),
  ];
}
