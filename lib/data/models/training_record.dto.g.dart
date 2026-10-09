// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_record.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrainingRecordDto _$TrainingRecordDtoFromJson(Map<String, dynamic> json) =>
    _TrainingRecordDto(
      trainingId: json['trainingId'] as String,
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      day: (json['day'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      remembered: (json['remembered'] as num).toInt(),
    );

Map<String, dynamic> _$TrainingRecordDtoToJson(_TrainingRecordDto instance) =>
    <String, dynamic>{
      'trainingId': instance.trainingId,
      'year': instance.year,
      'month': instance.month,
      'day': instance.day,
      'total': instance.total,
      'remembered': instance.remembered,
    };
