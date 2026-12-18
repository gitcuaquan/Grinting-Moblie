// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkflowStep _$WorkflowStepFromJson(Map<String, dynamic> json) => WorkflowStep(
  id: json['id'] as String,
  workflowId: json['workflowId'] as String,
  operationId: json['operationId'] as String?,
  code: json['code'] as String,
  name: json['name'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  usesMachine: json['usesMachine'] as bool,
  instructionNote: json['instructionNote'] as String?,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$WorkflowStepToJson(WorkflowStep instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workflowId': instance.workflowId,
      'operationId': ?instance.operationId,
      'code': instance.code,
      'name': instance.name,
      'sortOrder': instance.sortOrder,
      'usesMachine': instance.usesMachine,
      'instructionNote': ?instance.instructionNote,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

Workflow _$WorkflowFromJson(Map<String, dynamic> json) => Workflow(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  technologyId: json['technologyId'] as String,
  technologyCode: json['technologyCode'] as String,
  technologyName: json['technologyName'] as String,
  description: json['description'] as String?,
  isActive: json['isActive'] as bool,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  steps: (json['steps'] as List<dynamic>)
      .map((e) => WorkflowStep.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WorkflowToJson(Workflow instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'technologyId': instance.technologyId,
  'technologyCode': instance.technologyCode,
  'technologyName': instance.technologyName,
  'description': ?instance.description,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'steps': instance.steps.map((e) => e.toJson()).toList(),
};

WorkshopWorkflow _$WorkshopWorkflowFromJson(Map<String, dynamic> json) =>
    WorkshopWorkflow(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      technologyId: json['technologyId'] as String,
      technologyCode: json['technologyCode'] as String,
      technologyName: json['technologyName'] as String,
      description: json['description'] as String?,
      isActive: json['isActive'] as bool,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      steps: (json['steps'] as List<dynamic>)
          .map((e) => WorkflowStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      workshopId: json['workshopId'] as String,
      workshopIsActive: json['workshopIsActive'] as bool,
    );

Map<String, dynamic> _$WorkshopWorkflowToJson(WorkshopWorkflow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'technologyId': instance.technologyId,
      'technologyCode': instance.technologyCode,
      'technologyName': instance.technologyName,
      'description': ?instance.description,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'steps': instance.steps.map((e) => e.toJson()).toList(),
      'workshopId': instance.workshopId,
      'workshopIsActive': instance.workshopIsActive,
    };

WorkflowSnapshotStep _$WorkflowSnapshotStepFromJson(
  Map<String, dynamic> json,
) => WorkflowSnapshotStep(
  stepId: json['stepId'] as String,
  operationId: json['operationId'] as String?,
  operationCode: json['operationCode'] as String?,
  code: json['code'] as String,
  name: json['name'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  usesMachine: json['usesMachine'] as bool,
  instructionNote: json['instructionNote'] as String?,
);

Map<String, dynamic> _$WorkflowSnapshotStepToJson(
  WorkflowSnapshotStep instance,
) => <String, dynamic>{
  'stepId': instance.stepId,
  'operationId': ?instance.operationId,
  'operationCode': ?instance.operationCode,
  'code': instance.code,
  'name': instance.name,
  'sortOrder': instance.sortOrder,
  'usesMachine': instance.usesMachine,
  'instructionNote': ?instance.instructionNote,
};

WorkflowSnapshot _$WorkflowSnapshotFromJson(Map<String, dynamic> json) =>
    WorkflowSnapshot(
      workflowId: json['workflowId'] as String,
      workflowCode: json['workflowCode'] as String,
      workflowName: json['workflowName'] as String,
      technologyCode: json['technologyCode'] as String,
      steps: (json['steps'] as List<dynamic>)
          .map((e) => WorkflowSnapshotStep.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WorkflowSnapshotToJson(WorkflowSnapshot instance) =>
    <String, dynamic>{
      'workflowId': instance.workflowId,
      'workflowCode': instance.workflowCode,
      'workflowName': instance.workflowName,
      'technologyCode': instance.technologyCode,
      'steps': instance.steps.map((e) => e.toJson()).toList(),
    };
