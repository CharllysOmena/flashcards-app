import 'package:flashcards/domain/entities/language.dart';
import 'package:flashcards/domain/entities/training.dart';
import 'package:flashcards/domain/entities/word.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training.dto.freezed.dart';
part 'training.dto.g.dart';

@freezed
abstract class TrainingDto with _$TrainingDto {
  const TrainingDto._();

  const factory TrainingDto({
    required String id,
    required int hour,
    required int minute,
    required List<int> weekdays,
    required int wordCount,
    required DateTime createdAt,
    @Default(Language.english) Language language,
    WordClass? wordClass,
  }) = _TrainingDto;

  factory TrainingDto.fromJson(Map<String, dynamic> json) =>
      _$TrainingDtoFromJson(json);

  static TrainingDto fromEntity(Training training) => TrainingDto(
    id: training.id,
    hour: training.hour,
    minute: training.minute,
    weekdays: training.weekdays,
    wordCount: training.wordCount,
    createdAt: training.createdAt,
    language: training.language,
    wordClass: training.wordClass,
  );

  Training toEntity() => Training(
    id: id,
    hour: hour,
    minute: minute,
    weekdays: weekdays,
    wordCount: wordCount,
    createdAt: createdAt,
    language: language,
    wordClass: wordClass,
  );
}
