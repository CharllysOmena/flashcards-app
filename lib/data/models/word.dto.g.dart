// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WordDto _$WordDtoFromJson(Map<String, dynamic> json) => _WordDto(
  id: json['id'] as String,
  term: json['term'] as String,
  translation: json['translation'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  language:
      $enumDecodeNullable(_$LanguageEnumMap, json['language']) ??
      Language.english,
  wordClass: $enumDecodeNullable(_$WordClassEnumMap, json['wordClass']),
  lastResult: $enumDecodeNullable(_$WordResultEnumMap, json['lastResult']),
);

Map<String, dynamic> _$WordDtoToJson(_WordDto instance) => <String, dynamic>{
  'id': instance.id,
  'term': instance.term,
  'translation': instance.translation,
  'createdAt': instance.createdAt.toIso8601String(),
  'language': _$LanguageEnumMap[instance.language]!,
  'wordClass': _$WordClassEnumMap[instance.wordClass],
  'lastResult': _$WordResultEnumMap[instance.lastResult],
};

const _$LanguageEnumMap = {
  Language.english: 'english',
  Language.spanish: 'spanish',
  Language.french: 'french',
  Language.german: 'german',
  Language.italian: 'italian',
  Language.portuguese: 'portuguese',
  Language.japanese: 'japanese',
  Language.korean: 'korean',
  Language.mandarin: 'mandarin',
  Language.russian: 'russian',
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

const _$WordResultEnumMap = {
  WordResult.remembered: 'remembered',
  WordResult.forgotten: 'forgotten',
};
