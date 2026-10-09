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
    WordClass? wordClass,
    WordResult? lastResult,
  }) = _WordDto;

  factory WordDto.fromJson(Map<String, dynamic> json) =>
      _$WordDtoFromJson(json);

  static WordDto fromEntity(Word word) => WordDto(
    id: word.id,
    term: word.term,
    translation: word.translation,
    createdAt: word.createdAt,
    wordClass: word.wordClass,
    lastResult: word.lastResult,
  );

  Word toEntity() => Word(
    id: id,
    term: term,
    translation: translation,
    createdAt: createdAt,
    wordClass: wordClass,
    lastResult: lastResult,
  );
}
