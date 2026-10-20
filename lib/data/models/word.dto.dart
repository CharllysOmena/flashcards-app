import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'word.dto.freezed.dart';
part 'word.dto.g.dart';

@freezed
abstract class WordDto with _$WordDto {
  const WordDto._();

  const factory WordDto({
    required String id,
    required String term,
    required String translation,
    required DateTime createdAt,
    @Default(Language.english) Language language,
    WordClass? wordClass,
    WordResult? lastResult,
    @Default(0) int timesSeen,
    @Default(0) int timesForgotten,
    @Default(<WordResult>[]) List<WordResult> recentResults,
    DateTime? lastTrainedAt,
  }) = _WordDto;

  factory WordDto.fromJson(Map<String, dynamic> json) =>
      _$WordDtoFromJson(json);

  static WordDto fromEntity(Word word) => WordDto(
    id: word.id,
    term: word.term,
    translation: word.translation,
    createdAt: word.createdAt,
    language: word.language,
    wordClass: word.wordClass,
    lastResult: word.lastResult,
    timesSeen: word.timesSeen,
    timesForgotten: word.timesForgotten,
    recentResults: word.recentResults,
    lastTrainedAt: word.lastTrainedAt,
  );

  Word toEntity() {
    final legacy = timesSeen == 0 ? lastResult : null;
    return Word(
      id: id,
      term: term,
      translation: translation,
      createdAt: createdAt,
      language: language,
      wordClass: wordClass,
      lastResult: lastResult,
      timesSeen: legacy == null ? timesSeen : 1,
      timesForgotten: legacy == WordResult.forgotten ? 1 : timesForgotten,
      recentResults: legacy == null ? recentResults : [legacy],
      lastTrainedAt: lastTrainedAt,
    );
  }
}
