import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/builders.dart';
import '../../helpers/pump_app.dart';

void main() {
  final words = [
    for (var i = 0; i < 3; i++) buildWord('v$i', wordClass: WordClass.verb),
    buildWord('n'),
  ];
  final training = buildTraining(
    't',
    weekdays: [1, 3, 4],
    wordCount: 2,
    wordClass: WordClass.verb,
    createdAt: DateTime(2026, 10, 1, 7),
  );

  testWidgets('the training card shows today status and opens the log', (
    tester,
  ) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.training,
      words: words,
      trainings: [training],
      records: [buildRecord('t', 2026, 10, 5, total: 2, remembered: 1)],
    );

    expect(find.text('qua qui seg · 2 palavras · Verbo'), findsNothing);
    expect(find.text('seg qua qui · 2 palavras · Verbo'), findsOneWidget);
    expect(find.text('Pendente hoje'), findsOneWidget);

    await tester.tap(find.text('08:00'));
    await tester.pumpAndSettle();

    expect(find.text('Histórico do treino'), findsOneWidget);
    expect(find.text('treino feito'), findsOneWidget);
    expect(find.text('treinos perdidos'), findsOneWidget);
    expect(find.text('Pendente'), findsOneWidget);
    expect(find.text('Perdido'), findsNWidgets(2));
    expect(find.text('Feito · 1/2'), findsOneWidget);
  });

  testWidgets('"Treinar agora" runs the training and records it', (
    tester,
  ) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.trainingLog('t'),
      words: words,
      trainings: [training],
    );

    await tester.tap(find.text('Treinar agora'));
    await tester.pumpAndSettle();
    expect(find.text('1 de 2'), findsOneWidget);

    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byKey(const ValueKey('training-card')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lembrei'));
      await tester.pumpAndSettle();
    }

    expect(
      env.records.records.single,
      buildRecord('t', 2026, 10, 8, total: 2, remembered: 2),
    );

    await tester.tap(find.text('Concluir'));
    await tester.pumpAndSettle();
    expect(find.text('Feito · 2/2'), findsOneWidget);
    expect(find.text('Pendente'), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Feito hoje'), findsOneWidget);
  });

  testWidgets('a training of a class without words shows why', (tester) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.sessionFor(trainingId: 't'),
      words: [buildWord('n')],
      trainings: [training],
    );
    expect(
      find.text(
        'Este treino usa a classe verbo, e você ainda não tem palavras nela.',
      ),
      findsOneWidget,
    );
  });
}
