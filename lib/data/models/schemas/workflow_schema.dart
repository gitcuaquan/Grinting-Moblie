// Port từ shared/schemas/workflow.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'workflow_schema.g.dart';

/// Một bước trong payload tạo/sửa quy trình (`WorkflowStepInputSchema`).
@JsonSerializable(createFactory: false)
class WorkflowStepInput {
  const WorkflowStepInput({
    this.id,
    required this.operationId,
    required this.sortOrder,
    this.usesMachineOverride,
    this.instructionNote,
  });

  /// UUID bước đã có (khi sửa).
  final String? id;

  /// Canonical: mỗi bước chọn một Công đoạn chuẩn (UUID). code/name lấy từ operation ở server.
  final String operationId;

  /// Số nguyên ≥ 1.
  final int sortOrder;

  /// Override cách thực hiện: `null` = theo mặc định của operation; `true`/`false` = ép.
  final bool? usesMachineOverride;

  /// Tối đa 2000 ký tự.
  final String? instructionNote;

  Map<String, dynamic> toJson() => _$WorkflowStepInputToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateWorkflowInput {
  const CreateWorkflowInput({
    required this.code,
    required this.name,
    required this.technologyId,
    this.description,
    required this.steps,
  });

  /// 1–64 ký tự.
  final String code;

  /// 1–200 ký tự.
  final String name;

  /// UUID công nghệ.
  final String technologyId;

  /// Tối đa 2000 ký tự.
  final String? description;

  /// 1–100 bước.
  final List<WorkflowStepInput> steps;

  Map<String, dynamic> toJson() => _$CreateWorkflowInputToJson(this);
}

/// Mọi field của [CreateWorkflowInput] tuỳ chọn, thêm [isActive]. Không gửi = giữ nguyên.
@JsonSerializable(createFactory: false)
class UpdateWorkflowInput {
  const UpdateWorkflowInput({
    this.code,
    this.name,
    this.technologyId,
    this.description,
    this.steps,
    this.isActive,
  });

  final String? code;
  final String? name;
  final String? technologyId;

  /// Muốn xoá mô tả thì gửi chuỗi rỗng (null bị bỏ khỏi JSON, nghĩa là giữ nguyên).
  final String? description;
  final List<WorkflowStepInput>? steps;
  final bool? isActive;

  Map<String, dynamic> toJson() => _$UpdateWorkflowInputToJson(this);
}

@JsonSerializable(createFactory: false)
class SetWorkshopWorkflowInput {
  const SetWorkshopWorkflowInput({required this.isActive});

  final bool isActive;

  Map<String, dynamic> toJson() => _$SetWorkshopWorkflowInputToJson(this);
}

@JsonSerializable(createFactory: false)
class LinkWorkshopWorkflowInput {
  const LinkWorkshopWorkflowInput({required this.workflowId});

  /// UUID quy trình.
  final String workflowId;

  Map<String, dynamic> toJson() => _$LinkWorkshopWorkflowInputToJson(this);
}
