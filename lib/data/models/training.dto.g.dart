// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrainingDto _$TrainingDtoFromJson(Map<String, dynamic> json) => _TrainingDto(
  id: json['id'] as String,
  hour: (json['hour'] as num).toInt(),
  minute: (json['minute'] as num).toInt(),
  weekdays: (json['weekdays'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  wordCount: (json['wordCount'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  wordClass: $enumDecodeNullable(_$WordClassEnumMap, json['wordClass']),
);

Map<String, dynamic> _$TrainingDtoToJson(_TrainingDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'hour': instance.hour,
      'minute': instance.minute,
      'weekdays': instance.weekdays,
      'wordCount': instance.wordCount,
      'createdAt': instance.createdAt.toIso8601String(),
      'wordClass': _$WordClassEnumMap[instance.wordClass],
    };

const _$WordClassEnumMap = {
  WordClass.noun: 'noun',
  WordClass.verb: 'verb',
  WordClass.adjective: 'adjective',
  WordClass.adverb: 'adverb',
  WordClass.pronoun: 'pronoun',
  WordClass.preposition: 'preposition',
  WordClass.conjunction: 'conjunction',
  WordClass.interjection: 'interjection',
  WordClass.expression: 'expression',
};
