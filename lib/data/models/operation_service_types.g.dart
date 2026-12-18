// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operation_service_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$OperationSearchParamsToJson(
  OperationSearchParams instance,
) => <String, dynamic>{
  'technologyId': ?instance.technologyId,
  'search': ?instance.search,
  'executionType': ?_$OperationExecutionTypeEnumMap[instance.executionType],
  'workflowEligible': ?instance.workflowEligible,
  'includeInactive': ?instance.includeInactive,
};

const _$OperationExecutionTypeEnumMap = {
  OperationExecutionType.manual: 'manual',
  OperationExecutionType.machine: 'machine',
  OperationExecutionType.unknown: '__unknown__',
};
