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
  }) = _Word;
}
