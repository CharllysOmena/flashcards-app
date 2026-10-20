import 'package:freezed_annotation/freezed_annotation.dart';

import 'language.dart';

part 'word.freezed.dart';

enum WordResult { remembered, forgotten }

enum WordClass {
  noun,
  verb,
  adjective,
  adverb,
  pronoun,
  preposition,
  conjunction,
  interjection,
  expression,
}

@freezed
abstract class Word with _$Word {
  const factory Word({
    required String id,
    required String term,
    required String translation,
    required DateTime createdAt,
    required Language language,
    WordClass? wordClass,
    WordResult? lastResult,
    @Default(0) int timesSeen,
    @Default(0) int timesForgotten,
    @Default(<WordResult>[]) List<WordResult> recentResults,
    DateTime? lastTrainedAt,
  }) = _Word;
}

const recentResultsKept = 5;

extension WordTraining on Word {
  Word withResult(WordResult result, DateTime at) => copyWith(
    lastResult: result,
    timesSeen: timesSeen + 1,
    timesForgotten: timesForgotten + (result == WordResult.forgotten ? 1 : 0),
    recentResults: [result, ...recentResults].take(recentResultsKept).toList(),
    lastTrainedAt: at,
  );
}
