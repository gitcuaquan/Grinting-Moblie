// Port từ shared/types/workflow.ts.

import 'package:json_annotation/json_annotation.dart';

part 'workflow.g.dart';

@JsonSerializable()
class WorkflowStep {
  const WorkflowStep({
    required this.id,
    required this.workflowId,
    this.operationId,
    required this.code,
    required this.name,
    required this.sortOrder,
    required this.usesMachine,
    this.instructionNote,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WorkflowStep.fromJson(Map<String, dynamic> json) =>
      _$WorkflowStepFromJson(json);

  final String id;
  final String workflowId;

  /// Tham chiếu canonical tới Công đoạn chuẩn. `null` cho step legacy chưa map (giữ code/name cũ).
  final String? operationId;

  /// Bản denormalized (copy từ operation lúc lưu) để hiển thị + tương thích ngược.
  final String code;
  final String name;
  final int sortOrder;
  final bool usesMachine;
  final String? instructionNote;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$WorkflowStepToJson(this);
}

@JsonSerializable()
class Workflow {
  const Workflow({
    required this.id,
    required this.code,
    required this.name,
    required this.technologyId,
    required this.technologyCode,
    required this.technologyName,
    this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.steps,
  });

  factory Workflow.fromJson(Map<String, dynamic> json) =>
      _$WorkflowFromJson(json);

  final String id;
  final String code;
  final String name;
  final String technologyId;
  final String technologyCode;
  final String technologyName;
  final String? description;
  final bool isActive;
  final String createdAt;
  final String updatedAt;
  final List<WorkflowStep> steps;

  Map<String, dynamic> toJson() => _$WorkflowToJson(this);
}

@JsonSerializable()
class WorkshopWorkflow extends Workflow {
  const WorkshopWorkflow({
    required super.id,
    required super.code,
    required super.name,
    required super.technologyId,
    required super.technologyCode,
    required super.technologyName,
    super.description,
    required super.isActive,
    required super.createdAt,
    required super.updatedAt,
    required super.steps,
    required this.workshopId,
    required this.workshopIsActive,
  });

  factory WorkshopWorkflow.fromJson(Map<String, dynamic> json) =>
      _$WorkshopWorkflowFromJson(json);

  final String workshopId;
  final bool workshopIsActive;

  @override
  Map<String, dynamic> toJson() => _$WorkshopWorkflowToJson(this);
}

@JsonSerializable()
class WorkflowSnapshotStep {
  const WorkflowSnapshotStep({
    required this.stepId,
    this.operationId,
    this.operationCode,
    required this.code,
    required this.name,
    required this.sortOrder,
    required this.usesMachine,
    this.instructionNote,
  });

  factory WorkflowSnapshotStep.fromJson(Map<String, dynamic> json) =>
      _$WorkflowSnapshotStepFromJson(json);

  final String stepId;

  /// Công đoạn canonical được chụp vào đơn. Không có ở snapshot đơn cũ và step legacy chưa map.
  final String? operationId;
  final String? operationCode;
  final String code;
  final String name;
  final int sortOrder;
  final bool usesMachine;

  /// Hướng dẫn công đoạn — chụp vào đơn mới. Snapshot của đơn cũ không có trường này.
  final String? instructionNote;

  Map<String, dynamic> toJson() => _$WorkflowSnapshotStepToJson(this);
}

@JsonSerializable()
class WorkflowSnapshot {
  const WorkflowSnapshot({
    required this.workflowId,
    required this.workflowCode,
    required this.workflowName,
    required this.technologyCode,
    required this.steps,
  });

  factory WorkflowSnapshot.fromJson(Map<String, dynamic> json) =>
      _$WorkflowSnapshotFromJson(json);

  final String workflowId;
  final String workflowCode;
  final String workflowName;
  final String technologyCode;
  final List<WorkflowSnapshotStep> steps;

  Map<String, dynamic> toJson() => _$WorkflowSnapshotToJson(this);
}
