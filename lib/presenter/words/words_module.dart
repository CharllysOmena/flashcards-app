import 'package:flashcards/domain/repositories/language_repository.dart';
import 'package:flashcards/domain/repositories/word_repository.dart';
import 'package:flashcards/domain/services/clock.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'bloc/word_form_bloc.dart';
import 'bloc/word_list_bloc.dart';
import 'pages/word_form_page.dart';
import 'pages/word_list_page.dart';

abstract final class WordsDependencies {
  static void register(GetIt getIt) {
    getIt
      ..registerFactory(
        () =>
            WordListBloc(getIt<WordRepository>(), getIt<LanguageRepository>()),
      )
      ..registerFactory(
        () => WordFormBloc(
          getIt<WordRepository>(),
          getIt<LanguageRepository>(),
          getIt<Clock>(),
        ),
      );
  }
}

abstract final class WordsRoutes {
  static List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.words,
      builder: (context, state) => BlocProvider(
        create: (_) =>
            GetIt.I<WordListBloc>()..add(const WordListEvent.started()),
        child: const WordListPage(),
      ),
      routes: [
        GoRoute(
          path: 'new',
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) =>
                GetIt.I<WordFormBloc>()..add(const WordFormEvent.started()),
            child: const WordFormPage(),
          ),
        ),
        GoRoute(
          path: ':id/edit',
          parentNavigatorKey: rootNavigatorKey,
          builder: (context, state) => BlocProvider(
            create: (_) =>
                GetIt.I<WordFormBloc>()
                  ..add(WordFormEvent.started(id: state.pathParameters['id'])),
            child: const WordFormPage(),
          ),
        ),
      ],
    ),
  ];
}
