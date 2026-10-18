import 'package:flashcards/presenter/history/bloc/history_bloc.dart';
import 'package:flashcards/presenter/language/bloc/language_bloc.dart';
import 'package:flashcards/presenter/onboarding/bloc/onboarding_bloc.dart';
import 'package:flashcards/presenter/session/bloc/training_session_bloc.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flashcards/presenter/training/bloc/training_form_bloc.dart';
import 'package:flashcards/presenter/training/bloc/training_bloc.dart';
import 'package:flashcards/presenter/words/bloc/word_form_bloc.dart';
import 'package:flashcards/presenter/words/bloc/word_list_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'helpers/builders.dart';
import 'helpers/pump_app.dart';

void main() {
  final words = [buildWord('1'), buildWord('2'), buildWord('3')];

  testWidgets('every bloc resolves from the composition root', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.words);
    final getIt = GetIt.I;

    final blocs = [
      getIt<OnboardingBloc>(),
      getIt<WordListBloc>(),
      getIt<WordFormBloc>(),
      getIt<TrainingBloc>(),
      getIt<TrainingFormBloc>(),
      getIt<TrainingSessionBloc>(),
      getIt<HistoryBloc>(),
      getIt<LanguageBloc>(),
    ];
    expect(getIt<WordListBloc>(), isNot(same(blocs[1])));
    await tester.runAsync(() async {
      for (final bloc in blocs) {
        await bloc.close();
      }
    });
  });

  testWidgets('first launch shows the onboarding and then the word list', (
    tester,
  ) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.words,
      onboardingSeen: false,
    );

    expect(find.text('Cadastre suas palavras'), findsOneWidget);
    expect(find.text('Pular'), findsOneWidget);

    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();
    expect(find.text('Vire o card e confira'), findsOneWidget);

    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();
    expect(find.text('Agende seus treinos'), findsOneWidget);
    expect(find.text('Pular'), findsNothing);
    expect(env.onboarding.seen, isFalse);

    await tester.tap(find.text('Começar'));
    await tester.pumpAndSettle();
    expect(env.onboarding.seen, isTrue);
    expect(find.text('Nenhuma palavra ainda'), findsOneWidget);
  });

  testWidgets(
    'a notification on first launch resumes its session after onboarding',
    (tester) async {
      await pumpApp(
        tester,
        initialLocation: initialLocationForPayload('r'),
        onboardingSeen: false,
        words: words,
        trainings: [buildTraining('r', wordCount: 2)],
      );

      expect(find.text('Cadastre suas palavras'), findsOneWidget);
      await tester.tap(find.text('Pular'));
      await tester.pumpAndSettle();

      expect(find.text('1 de 2'), findsOneWidget);
      await tester.tap(find.byTooltip('Sair do treino'));
      await tester.pumpAndSettle();
      expect(find.text('3 palavras'), findsOneWidget);
    },
  );

  testWidgets('a notification launch with onboarding seen opens the session', (
    tester,
  ) async {
    await pumpApp(
      tester,
      initialLocation: initialLocationForPayload('r'),
      words: words,
      trainings: [buildTraining('r', wordCount: 2)],
    );
    expect(find.text('1 de 2'), findsOneWidget);
    expect(find.text('Cadastre suas palavras'), findsNothing);
  });

  testWidgets('the bottom bar switches between words and training', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpApp(
      tester,
      initialLocation: AppRoutes.words,
      words: words,
      history: [buildDay(2026, 10, 8), buildDay(2026, 10, 7)],
    );

    await tester.tap(find.text('Treino'));
    await tester.pumpAndSettle();
    expect(
      find.text('Pratique com todas as 3 palavras agora.'),
      findsOneWidget,
    );
    expect(find.text('Sem treinos agendados'), findsOneWidget);
    expect(find.text('2 dias de sequência'), findsOneWidget);

    await tester.tap(find.text('Histórico'));
    await tester.pumpAndSettle();
    expect(find.text('outubro de 2026'), findsOneWidget);
    expect(find.text('dias treinados em outubro'), findsOneWidget);
    expect(find.text('dias de sequência atual'), findsOneWidget);
    expect(find.byKey(const ValueKey('day-31')), findsOneWidget);
    expect(find.bySemanticsLabel('8, dia treinado, hoje'), findsOneWidget);
    expect(find.bySemanticsLabel('7, dia treinado'), findsOneWidget);

    await tester.tap(find.byTooltip('Mês anterior'));
    await tester.pumpAndSettle();
    expect(find.text('setembro de 2026'), findsOneWidget);
    expect(find.byKey(const ValueKey('day-31')), findsNothing);
    semantics.dispose();
  });

  testWidgets('training without words disables the session and trainings', (
    tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.training);

    expect(
      find.text('Cadastre pelo menos uma palavra para treinar.'),
      findsOneWidget,
    );
    expect(find.text('Treinos indisponíveis'), findsOneWidget);
    expect(find.text('Nenhum treino ainda'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Começar treino'),
          )
          .onPressed,
      isNull,
    );

    await tester.tap(find.text('Histórico'));
    await tester.pumpAndSettle();
    expect(find.text('Seu primeiro treino aparece aqui'), findsOneWidget);
  });
}
