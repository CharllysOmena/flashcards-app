import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/builders.dart';
import '../../helpers/pump_app.dart';

void main() {
  final words = [
    buildWord('wrong', term: 'thorough', lastResult: WordResult.forgotten),
    buildWord('known', term: 'harbor', lastResult: WordResult.remembered),
    buildWord('new', term: 'lighthouse'),
  ];

  ListTile option(WidgetTester tester, String name) =>
      tester.widget<ListTile>(find.byKey(ValueKey('word-filter-$name')));

  testWidgets('starting asks what to train and trains only those words', (
    tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.training, words: words);

    expect(
      find.text('Pratique com todas as 3 palavras agora.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Começar treino'));
    await tester.pumpAndSettle();
    expect(find.text('O que você quer treinar?'), findsOneWidget);
    expect(find.text('Todas'), findsOneWidget);
    expect(find.text('Recomendadas'), findsOneWidget);
    expect(find.text('Erradas'), findsOneWidget);
    expect(find.text('Novas'), findsOneWidget);

    await tester.tap(find.text('Erradas'));
    await tester.pumpAndSettle();
    expect(find.text('1 de 1'), findsOneWidget);
    expect(find.text('thorough'), findsOneWidget);
  });

  testWidgets('dismissing the sheet stays on the training tab', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.training, words: words);

    await tester.tap(find.text('Começar treino'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('O que você quer treinar?'), findsNothing);
    expect(find.text('Treino manual'), findsOneWidget);
  });

  testWidgets('options without words are disabled', (tester) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.training,
      words: [words[1]],
    );

    await tester.tap(find.text('Começar treino'));
    await tester.pumpAndSettle();
    expect(option(tester, 'all').enabled, isTrue);
    expect(option(tester, 'recommended').enabled, isTrue);
    expect(option(tester, 'forgotten').enabled, isFalse);
    expect(option(tester, 'unseen').enabled, isFalse);
  });

  testWidgets('an empty filtered session offers to train every word', (
    tester,
  ) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.sessionFor(filter: WordFilter.forgotten),
      words: [words[1]],
    );

    expect(find.text('Nenhuma palavra para treinar'), findsOneWidget);
    expect(
      find.text('Nenhuma palavra errada em inglês. Bom sinal!'),
      findsOneWidget,
    );
    await tester.tap(find.text('Treinar todas'));
    await tester.pumpAndSettle();
    expect(find.text('1 de 1'), findsOneWidget);
  });
}
