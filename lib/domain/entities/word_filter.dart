import 'dart:math';

import '../usecases/recommend_words.dart';
import 'word.dart';

enum WordFilter { all, recommended, forgotten, unseen }

extension WordFilterMatch on WordFilter {
  bool matches(Word word) => switch (this) {
    WordFilter.all || WordFilter.recommended => true,
    WordFilter.forgotten => word.lastResult == WordResult.forgotten,
    WordFilter.unseen => word.lastResult == null,
  };
}

Map<WordFilter, int> countWordsByFilter(Iterable<Word> words) => {
  for (final filter in WordFilter.values)
    filter: switch (filter) {
      WordFilter.recommended => min(words.length, recommendedSessionSize),
      _ => words.where(filter.matches).length,
    },
};
