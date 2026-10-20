import 'word.dart';

enum WordFilter { all, forgotten, unseen }

extension WordFilterMatch on WordFilter {
  bool matches(Word word) => switch (this) {
    WordFilter.all => true,
    WordFilter.forgotten => word.lastResult == WordResult.forgotten,
    WordFilter.unseen => word.lastResult == null,
  };
}

Map<WordFilter, int> countWordsByFilter(Iterable<Word> words) => {
  for (final filter in WordFilter.values)
    filter: words.where(filter.matches).length,
};
