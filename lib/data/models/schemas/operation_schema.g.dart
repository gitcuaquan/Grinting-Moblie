// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operation_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateOperationInputToJson(
  CreateOperationInput instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'description': ?instance.description,
  'executionType': _$OperationExecutionTypeEnumMap[instance.executionType]!,
  'appliesToAll': instance.appliesToAll,
  'workflowEligible': instance.workflowEligible,
  'technologyIds': instance.technologyIds,
  'isActive': instance.isActive,
  'sortOrder': instance.sortOrder,
};

const _$OperationExecutionTypeEnumMap = {
  OperationExecutionType.manual: 'manual',
  OperationExecutionType.machine: 'machine',
  OperationExecutionType.unknown: '__unknown__',
};

Map<String, dynamic> _$UpdateOperationInputToJson(
  UpdateOperationInput instance,
) => <String, dynamic>{
  'code': ?instance.code,
  'name': ?instance.name,
  'description': ?instance.description,
  'executionType': ?_$OperationExecutionTypeEnumMap[instance.executionType],
  'appliesToAll': ?instance.appliesToAll,
  'workflowEligible': ?instance.workflowEligible,
  'technologyIds': ?instance.technologyIds,
  'isActive': ?instance.isActive,
  'sortOrder': ?instance.sortOrder,
};
