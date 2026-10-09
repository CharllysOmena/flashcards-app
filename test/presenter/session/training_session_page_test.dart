import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/builders.dart';
import '../../helpers/pump_app.dart';

void main() {
  final words = [
    buildWord('1', term: 'thorough', translation: 'minucioso'),
    buildWord('2', term: 'lighthouse', translation: 'farol'),
  ];

  Word currentWord(WidgetTester tester) =>
      words.firstWhere((word) => tester.any(find.text(word.term)));

  testWidgets('without words shows the empty state leading to the form', (
    tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.session);

    expect(find.text('Nenhuma palavra para treinar'), findsOneWidget);
    await tester.tap(find.text('Cadastrar palavra'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Nova palavra'), findsOneWidget);
  });

  testWidgets('shows the front, flips, answers and ends with the summary', (
    tester,
  ) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.session,
      words: words,
    );

    expect(find.text('1 de 2'), findsOneWidget);
    expect(find.text('Toque para virar'), findsOneWidget);
    expect(find.text('Lembrei'), findsNothing);
    final first = currentWord(tester);
    expect(find.text(first.translation), findsNothing);

    await tester.tap(find.text('Ver tradução'));
    await tester.pumpAndSettle();
    expect(find.text(first.translation), findsOneWidget);
    expect(find.text('Toque para desvirar'), findsOneWidget);
    expect(find.text('Ver tradução'), findsNothing);

    await tester.tap(find.text('Lembrei'));
    await tester.pumpAndSettle();
    expect(find.text('2 de 2'), findsOneWidget);
    expect(find.text(first.term), findsNothing);
    expect(find.text('Ver tradução'), findsOneWidget);
    expect(env.history.days, isEmpty);

    final second = currentWord(tester);
    await tester.tap(find.byKey(const ValueKey('training-card')));
    await tester.pumpAndSettle();
    expect(find.text(second.translation), findsOneWidget);
    await tester.tap(find.text('Não lembrei'));
    await tester.pumpAndSettle();

    expect(find.text('Treino concluído'), findsOneWidget);
    expect(find.text('palavras treinadas'), findsOneWidget);
    expect(find.text('lembrada'), findsOneWidget);
    expect(find.text('Para rever'), findsOneWidget);
    expect(find.text(second.term), findsOneWidget);
    expect(find.text('1 dia'), findsOneWidget);

    final day = env.history.days.single;
    expect(day.trainedCount, 2);
    expect(day.rememberedCount, 1);
    expect(
      env.words.words.firstWhere((word) => word.id == first.id).lastResult,
      WordResult.remembered,
    );
    expect(
      env.words.words.firstWhere((word) => word.id == second.id).lastResult,
      WordResult.forgotten,
    );
  });

  testWidgets('tapping the card again unflips it', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.session, words: words);

    await tester.tap(find.byKey(const ValueKey('training-card')));
    await tester.pumpAndSettle();
    expect(find.text('Toque para desvirar'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('training-card')));
    await tester.pumpAndSettle();
    expect(find.text('Toque para virar'), findsOneWidget);
    expect(find.text('Ver tradução'), findsOneWidget);
    expect(find.text('1 de 2'), findsOneWidget);
  });

  testWidgets('answer buttons stay inactive until the flip ends', (
    tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.session, words: words);

    await tester.tap(find.text('Ver tradução'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Lembrei'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.text('1 de 2'), findsOneWidget);
  });

  testWidgets('dragging the flipped card past the threshold answers', (
    tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.session, words: words);
    final card = find.byKey(const ValueKey('training-card'));

    await tester.drag(card, const Offset(250, 0));
    await tester.pumpAndSettle();
    expect(find.text('1 de 2'), findsOneWidget);

    await tester.tap(card);
    await tester.pumpAndSettle();
    await tester.drag(card, const Offset(60, 0));
    await tester.pumpAndSettle();
    expect(find.text('1 de 2'), findsOneWidget);

    await tester.drag(card, const Offset(-250, 0));
    await tester.pumpAndSettle();
    expect(find.text('2 de 2'), findsOneWidget);
  });

  testWidgets('leaving midway registers nothing', (tester) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.session,
      words: words,
    );

    await tester.tap(find.text('Ver tradução'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lembrei'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Sair do treino'));
    await tester.pumpAndSettle();

    expect(find.text('Palavras'), findsWidgets);
    expect(env.history.days, isEmpty);
    expect(env.words.words.every((word) => word.lastResult == null), isTrue);
  });

  testWidgets('a training session trains the amount of the training', (
    tester,
  ) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.sessionFor(trainingId: 'r'),
      words: words,
      trainings: [buildTraining('r', wordCount: 1)],
    );
    expect(find.text('1 de 1'), findsOneWidget);
  });

  testWidgets('"Treinar de novo" restarts and "Concluir" leaves', (
    tester,
  ) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.session,
      words: [words.first],
    );

    await tester.tap(find.text('Ver tradução'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lembrei'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Treinar de novo'));
    await tester.pumpAndSettle();
    expect(find.text('1 de 1'), findsOneWidget);

    await tester.tap(find.text('Ver tradução'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lembrei'));
    await tester.pumpAndSettle();
    expect(env.history.days.single.trainedCount, 2);

    await tester.tap(find.text('Concluir'));
    await tester.pumpAndSettle();
    expect(find.text('1 palavra'), findsOneWidget);
  });

  testWidgets('with reduced motion the session still works using fades', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await pumpApp(tester, initialLocation: AppRoutes.session, words: words);

    await tester.tap(find.text('Ver tradução'));
    await tester.pumpAndSettle();
    expect(find.byType(Transform), findsWidgets);
    await tester.tap(find.text('Lembrei'));
    await tester.pumpAndSettle();
    expect(find.text('2 de 2'), findsOneWidget);
  });
}
