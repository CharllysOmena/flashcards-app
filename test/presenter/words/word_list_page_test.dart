import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/presenter/shared/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/builders.dart';
import '../../helpers/pump_app.dart';

void main() {
  final fewWords = [
    buildWord(
      '1',
      term: 'thorough',
      translation: 'minucioso',
      lastResult: WordResult.remembered,
    ),
    buildWord(
      '2',
      term: 'lighthouse',
      translation: 'farol',
      lastResult: WordResult.forgotten,
    ),
    buildWord('3', term: 'borrow', translation: 'pegar emprestado'),
  ];

  testWidgets('empty list invites to add the first word', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.words);

    expect(find.text('Nenhuma palavra ainda'), findsOneWidget);
    expect(find.text('Nova palavra'), findsNothing);

    await tester.tap(find.text('Cadastrar primeira palavra'));
    await tester.pumpAndSettle();
    expect(find.text('Informe a palavra.'), findsNothing);
    expect(find.widgetWithText(AppBar, 'Nova palavra'), findsOneWidget);
  });

  testWidgets('the language switcher separates the words', (tester) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.words,
      words: [
        ...fewWords,
        buildWord('es', term: 'faro', language: Language.spanish),
      ],
    );

    expect(find.text('3 palavras'), findsOneWidget);
    expect(find.text('faro'), findsNothing);

    await tester.tap(find.text('Inglês'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('language-spanish')));
    await tester.pumpAndSettle();

    expect(env.languages.active, Language.spanish);
    expect(find.text('Espanhol'), findsOneWidget);
    expect(find.text('1 palavra'), findsOneWidget);
    expect(find.text('faro'), findsOneWidget);
    expect(find.text('thorough'), findsNothing);

    await tester.tap(find.text('Treino'));
    await tester.pumpAndSettle();
    expect(find.text('Pratique com a sua palavra agora.'), findsOneWidget);
    expect(find.text('Espanhol'), findsOneWidget);
  });

  testWidgets('a language without words invites to add one', (tester) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.words,
      words: fewWords,
      activeLanguage: Language.french,
    );

    expect(find.text('Nenhuma palavra em francês'), findsOneWidget);
    await tester.tap(find.text('Cadastrar palavra'));
    await tester.pumpAndSettle();
    expect(find.text('Francês'), findsOneWidget);
  });

  testWidgets('lists words with translation and last result', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpApp(tester, initialLocation: AppRoutes.words, words: fewWords);

    expect(find.text('3 palavras'), findsOneWidget);
    expect(find.text('Suas palavras'), findsOneWidget);
    expect(find.text('thorough'), findsOneWidget);
    expect(find.text('minucioso · substantivo'), findsOneWidget);
    expect(find.text('nova'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Lembrada na última sessão')),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(RegExp('Não lembrada na última sessão')),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNothing);
    semantics.dispose();
  });

  testWidgets('saving a new word shows it in the list', (tester) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.words,
      words: fewWords,
    );

    await tester.tap(find.text('Nova palavra'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Informe a palavra.'), findsOneWidget);
    expect(find.text('Informe a tradução.'), findsOneWidget);
    expect(find.text('Não sei'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'wander');
    await tester.enterText(find.byType(TextFormField).last, 'vagar');
    await tester.tap(find.text('Não sei'), warnIfMissed: false);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Verbo').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(env.words.words, hasLength(4));
    expect(env.words.words.first.wordClass, WordClass.verb);
    expect(find.text('vagar · verbo'), findsOneWidget);
    expect(find.text('4 palavras'), findsOneWidget);
    expect(find.text('wander'), findsOneWidget);
  });

  testWidgets('tapping a word opens it for editing', (tester) async {
    await pumpApp(tester, initialLocation: AppRoutes.words, words: fewWords);

    await tester.tap(find.text('lighthouse'));
    await tester.pumpAndSettle();
    expect(find.text('Editar palavra'), findsOneWidget);
    expect(find.text('farol'), findsOneWidget);
    expect(find.text('Excluir palavra'), findsOneWidget);
  });

  testWidgets('search filters by term or translation', (tester) async {
    await pumpApp(
      tester,
      initialLocation: AppRoutes.words,
      words: [
        ...fewWords,
        buildWord('4', term: 'stubborn', translation: 'teimoso'),
        buildWord('5', term: 'wander', translation: 'vagar'),
        buildWord('6', term: 'ceiling', translation: 'teto'),
      ],
    );

    expect(find.text('Suas palavras'), findsNothing);
    await tester.enterText(find.byType(TextField), 'te');
    await tester.pumpAndSettle();

    expect(find.text('stubborn'), findsOneWidget);
    expect(find.text('ceiling'), findsOneWidget);
    expect(find.text('thorough'), findsNothing);
    expect(find.text('6 palavras'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pumpAndSettle();
    expect(find.textContaining('Nenhuma palavra encontrada'), findsOneWidget);
  });

  testWidgets('swiping asks for confirmation before deleting', (tester) async {
    final env = await pumpApp(
      tester,
      initialLocation: AppRoutes.words,
      words: fewWords,
    );

    await tester.drag(find.text('lighthouse'), const Offset(-350, 0));
    await tester.pumpAndSettle();
    expect(find.text('Excluir “lighthouse”?'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(env.words.words, hasLength(3));
    expect(find.text('lighthouse'), findsOneWidget);

    await tester.drag(find.text('lighthouse'), const Offset(-350, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Excluir'));
    await tester.pumpAndSettle();
    expect(env.words.words.map((word) => word.term), ['thorough', 'borrow']);
    expect(find.text('lighthouse'), findsNothing);
    expect(find.text('2 palavras'), findsOneWidget);
  });

  testWidgets('"Treinar agora" asks what to train and opens the session', (
    tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.words, words: fewWords);

    await tester.tap(find.text('Treinar agora'));
    await tester.pumpAndSettle();
    expect(find.text('O que você quer treinar?'), findsOneWidget);
    await tester.tap(find.text('Todas'));
    await tester.pumpAndSettle();
    expect(find.text('1 de 3'), findsOneWidget);
    expect(find.text('Ver tradução'), findsOneWidget);
  });
}
