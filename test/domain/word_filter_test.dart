import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/entities/word_filter.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/builders.dart';

void main() {
  final forgotten = buildWord('1', lastResult: WordResult.forgotten);
  final remembered = buildWord('2', lastResult: WordResult.remembered);
  final unseen = buildWord('3');

  test('recommended counts at most one session', () {
    final many = [for (var i = 0; i < 25; i++) buildWord('$i')];
    expect(countWordsByFilter(many)[WordFilter.recommended], 10);
  });

  test('all matches every word', () {
    expect(
      [forgotten, remembered, unseen].every(WordFilter.all.matches),
      isTrue,
    );
  });

  test('forgotten matches only words missed last time', () {
    expect(WordFilter.forgotten.matches(forgotten), isTrue);
    expect(WordFilter.forgotten.matches(remembered), isFalse);
    expect(WordFilter.forgotten.matches(unseen), isFalse);
  });

  test('unseen matches only words never trained', () {
    expect(WordFilter.unseen.matches(unseen), isTrue);
    expect(WordFilter.unseen.matches(forgotten), isFalse);
    expect(WordFilter.unseen.matches(remembered), isFalse);
  });

  test('countWordsByFilter counts each filter', () {
    expect(countWordsByFilter([forgotten, remembered, unseen, unseen]), {
      WordFilter.all: 4,
      WordFilter.recommended: 4,
      WordFilter.forgotten: 1,
      WordFilter.unseen: 2,
    });
  });
}
