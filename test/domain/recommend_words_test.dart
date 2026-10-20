import 'dart:math';

import 'package:flashcards/domain/entities/word.dart';
import 'package:flashcards/domain/usecases/recommend_words.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/builders.dart';

void main() {
  const f = WordResult.forgotten;
  const r = WordResult.remembered;
  final yesterday = fixedNow.subtract(const Duration(days: 1));

  Word trained(
    String id, {
    required int seen,
    required int forgotten,
    required List<WordResult> recent,
    DateTime? at,
  }) => buildWord(
    id,
    timesSeen: seen,
    timesForgotten: forgotten,
    recentResults: recent,
    lastTrainedAt: at ?? yesterday,
  );

  double score(Word word) => recommendationScore(word, fixedNow);

  test('often missed > missed once > new > known', () {
    final often = trained(
      'often',
      seen: 10,
      forgotten: 8,
      recent: [f, f, r, f, f],
    );
    final once = trained('once', seen: 1, forgotten: 1, recent: [f]);
    final unseen = buildWord('new');
    final known = trained(
      'known',
      seen: 10,
      forgotten: 0,
      recent: [r, r, r, r, r],
    );

    expect(score(often), greaterThan(score(once)));
    expect(score(once), greaterThan(score(unseen)));
    expect(score(unseen), greaterThan(score(known)));
  });

  test('recent misses weigh more than old ones', () {
    final recentMiss = trained(
      'a',
      seen: 5,
      forgotten: 2,
      recent: [f, f, r, r, r],
    );
    final oldMiss = trained(
      'b',
      seen: 5,
      forgotten: 2,
      recent: [r, r, r, f, f],
    );
    expect(score(recentMiss), greaterThan(score(oldMiss)));
  });

  test('words not seen for a while climb back', () {
    final fresh = trained('a', seen: 5, forgotten: 0, recent: [r, r, r, r, r]);
    final stale = fresh.copyWith(
      lastTrainedAt: fixedNow.subtract(const Duration(days: 30)),
    );
    expect(score(stale), greaterThan(score(fresh)));
  });

  test(
    'recentErrorWeight is neutral without history and cautious with little',
    () {
      expect(recentErrorWeight(const []), 0.5);
      expect(recentErrorWeight(const [f]), 0.75);
      expect(recentErrorWeight(const [r]), 0.25);
    },
  );

  test('recommendWords takes the highest scores up to the limit', () {
    final known = [
      for (var i = 0; i < 12; i++)
        trained('known$i', seen: 10, forgotten: 0, recent: [r, r, r, r, r]),
    ];
    final missed = [
      for (var i = 0; i < 3; i++)
        trained('missed$i', seen: 4, forgotten: 3, recent: [f, f, r, f]),
    ];
    final picked = recommendWords([...known, ...missed], fixedNow, Random(1));

    expect(picked, hasLength(recommendedSessionSize));
    expect(picked.toSet().containsAll(missed), isTrue);
  });

  test('recommendWords is deterministic for a seeded random', () {
    final words = [for (var i = 0; i < 20; i++) buildWord('$i')];
    expect(
      recommendWords(words, fixedNow, Random(3)),
      recommendWords(words, fixedNow, Random(3)),
    );
  });
}
