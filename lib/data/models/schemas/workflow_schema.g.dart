// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$WorkflowStepInputToJson(WorkflowStepInput instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'operationId': instance.operationId,
      'sortOrder': instance.sortOrder,
      'usesMachineOverride': ?instance.usesMachineOverride,
      'instructionNote': ?instance.instructionNote,
    };

Map<String, dynamic> _$CreateWorkflowInputToJson(
  CreateWorkflowInput instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'technologyId': instance.technologyId,
  'description': ?instance.description,
  'steps': instance.steps.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$UpdateWorkflowInputToJson(
  UpdateWorkflowInput instance,
) => <String, dynamic>{
  'code': ?instance.code,
  'name': ?instance.name,
  'technologyId': ?instance.technologyId,
  'description': ?instance.description,
  'steps': ?instance.steps?.map((e) => e.toJson()).toList(),
  'isActive': ?instance.isActive,
};

Map<String, dynamic> _$SetWorkshopWorkflowInputToJson(
  SetWorkshopWorkflowInput instance,
) => <String, dynamic>{'isActive': instance.isActive};

Map<String, dynamic> _$LinkWorkshopWorkflowInputToJson(
  LinkWorkshopWorkflowInput instance,
) => <String, dynamic>{'workflowId': instance.workflowId};
