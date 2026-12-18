// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ops_log_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpsLogDayWithParts _$OpsLogDayWithPartsFromJson(Map<String, dynamic> json) =>
    OpsLogDayWithParts(
      date: json['date'] as String,
      count: (json['count'] as num).toInt(),
      parts: (json['parts'] as num).toInt(),
    );

Map<String, dynamic> _$OpsLogDayWithPartsToJson(OpsLogDayWithParts instance) =>
    <String, dynamic>{
      'date': instance.date,
      'count': instance.count,
      'parts': instance.parts,
    };
