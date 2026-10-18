import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/builders.dart';
import '../../helpers/pump_app.dart';

void main() {
  final words = [for (var i = 0; i < 24; i++) buildWord('$i')];

  testWidgets('shows the defaults of a new training', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.trainingNew, words: words);

    expect(find.text('Novo treino'), findsOneWidget);
    expect(find.text('08:00'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(
      find.text('Você tem 24 palavras cadastradas em inglês.'),
      findsOneWidget,
    );
    for (final label in ['seg', 'ter', 'qua', 'qui', 'sex', 'sáb', 'dom']) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('saving without any weekday shows the error', (tester) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.trainingNew,
      words: words,
    );

    for (final weekday in [1, 3, 5]) {
      await tester.tap(find.byKey(ValueKey('weekday-$weekday')));
    }
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('Selecione ao menos um dia.'), findsOneWidget);
    expect(env.trainings.trainings, isEmpty);

    await tester.tap(find.byKey(const ValueKey('weekday-2')));
    await tester.pumpAndSettle();
    expect(find.text('Selecione ao menos um dia.'), findsNothing);
  });

  testWidgets('the stepper stops at one word', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.trainingNew, words: words);

    for (var i = 0; i < 12; i++) {
      await tester.tap(find.byTooltip('Diminuir'), warnIfMissed: false);
      await tester.pump();
    }
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('word-count'))).data,
      '1',
    );
    expect(find.text('palavra'), findsOneWidget);
    expect(find.text('Mínimo de 1 palavra por treino.'), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(
            find.widgetWithIcon(IconButton, Icons.remove_rounded),
          )
          .onPressed,
      isNull,
    );

    await tester.tap(find.byTooltip('Aumentar'));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('word-count'))).data,
      '2',
    );
  });

  testWidgets('the time picker sheet changes the time', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.trainingNew, words: words);

    await tester.tap(find.text('08:00'));
    await tester.pumpAndSettle();
    expect(find.text('Horário do treino'), findsOneWidget);

    await tester.drag(find.text('08'), const Offset(0, -48));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();
    expect(find.text('09:00'), findsOneWidget);
  });

  testWidgets('saving stores, asks permission, schedules and goes back', (
    tester,
  ) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.trainingNew,
      words: words,
    );

    await tester.tap(find.text('Todos os dias'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    final saved = env.trainings.trainings.single;
    expect(saved.weekdays, [1, 2, 3, 4, 5, 6, 7]);
    expect(saved.wordCount, 10);
    expect(env.notifications.permissionRequests, 1);
    expect(env.notifications.scheduled.single.training, saved);
    expect(env.notifications.scheduled.single.wordCount, 10);

    expect(find.text('Treino manual'), findsOneWidget);
    expect(find.text('todos os dias · 10 palavras · Geral'), findsOneWidget);
  });

  testWidgets('editing loads the training and deleting cancels it', (
    tester,
  ) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.trainingEdit('r'),
      words: words,
      trainings: [
        buildTraining(
          'r',
          hour: 21,
          minute: 5,
          weekdays: [6, 7],
          wordCount: 15,
        ),
      ],
    );

    expect(find.text('Editar treino'), findsOneWidget);
    expect(find.text('21:05'), findsOneWidget);
    expect(find.text('15'), findsOneWidget);

    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(env.notifications.permissionRequests, 0);
    expect(env.notifications.calls, ['cancel:r', 'schedule:r']);
    expect(find.text('sáb dom · 15 palavras · Geral'), findsOneWidget);

    await tester.tap(find.byTooltip('Excluir treino'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Excluir'));
    await tester.pumpAndSettle();
    expect(env.trainings.trainings, isEmpty);
    expect(env.notifications.cancelled, ['r', 'r']);
    expect(find.text('Sem treinos agendados'), findsOneWidget);
  });

  testWidgets('choosing a class saves a training of that class', (
    tester,
  ) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.trainingNew,
      words: [
        ...words,
        buildWord('v1', wordClass: WordClass.verb),
        buildWord('v2', wordClass: WordClass.verb),
      ],
    );

    expect(find.text('Geral (todas as classes)'), findsOneWidget);
    await tester.tap(find.text('Geral (todas as classes)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Verbo').last);
    await tester.pumpAndSettle();
    expect(
      find.text('Você tem 2 palavras cadastradas da classe verbo em inglês.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(env.trainings.trainings.single.wordClass, WordClass.verb);
    expect(env.notifications.scheduled.single.wordCount, 2);
    expect(find.text('seg qua sex · 10 palavras · Verbo'), findsOneWidget);
  });
}
