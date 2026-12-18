// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Operation _$OperationFromJson(Map<String, dynamic> json) => Operation(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  executionType: $enumDecode(
    _$OperationExecutionTypeEnumMap,
    json['executionType'],
    unknownValue: OperationExecutionType.unknown,
  ),
  appliesToAll: json['appliesToAll'] as bool,
  workflowEligible: json['workflowEligible'] as bool,
  technologyIds: (json['technologyIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  technologyCodes: (json['technologyCodes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  isActive: json['isActive'] as bool,
  sortOrder: (json['sortOrder'] as num).toInt(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$OperationToJson(Operation instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'description': ?instance.description,
  'executionType': _$OperationExecutionTypeEnumMap[instance.executionType]!,
  'appliesToAll': instance.appliesToAll,
  'workflowEligible': instance.workflowEligible,
  'technologyIds': instance.technologyIds,
  'technologyCodes': instance.technologyCodes,
  'isActive': instance.isActive,
  'sortOrder': instance.sortOrder,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

const _$OperationExecutionTypeEnumMap = {
  OperationExecutionType.manual: 'manual',
  OperationExecutionType.machine: 'machine',
  OperationExecutionType.unknown: '__unknown__',
};
