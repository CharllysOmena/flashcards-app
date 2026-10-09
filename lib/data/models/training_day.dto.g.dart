// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_day.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrainingDayDto _$TrainingDayDtoFromJson(Map<String, dynamic> json) =>
    _TrainingDayDto(
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      day: (json['day'] as num).toInt(),
      trainedCount: (json['trainedCount'] as num).toInt(),
      rememberedCount: (json['rememberedCount'] as num).toInt(),
    );

Map<String, dynamic> _$TrainingDayDtoToJson(_TrainingDayDto instance) =>
    <String, dynamic>{
      'year': instance.year,
      'month': instance.month,
      'day': instance.day,
      'trainedCount': instance.trainedCount,
      'rememberedCount': instance.rememberedCount,
    };
