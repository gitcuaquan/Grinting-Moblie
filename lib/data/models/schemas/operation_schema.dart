// Port từ shared/schemas/operation.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../operation.dart';

part 'operation_schema.g.dart';

@JsonSerializable(createFactory: false)
class CreateOperationInput {
  const CreateOperationInput({
    required this.code,
    required this.name,
    this.description,
    this.executionType = OperationExecutionType.manual,
    this.appliesToAll = false,
    this.workflowEligible = true,
    this.technologyIds = const [],
    this.isActive = true,
    this.sortOrder = 0,
  });

  /// Mã là business identifier: chữ hoa, số và gạch dưới (`^[A-Z0-9_]+$`), 1–64 ký tự.
  final String code;

  /// 1–200 ký tự.
  final String name;

  /// Tối đa 2000 ký tự.
  final String? description;
  final OperationExecutionType executionType;
  final bool appliesToAll;

  /// Cho phép dùng trong workflow sản xuất — mặc định `true`; đặt `false` cho công đoạn luồng
  /// hệ thống.
  final bool workflowEligible;

  /// UUID công nghệ.
  final List<String> technologyIds;
  final bool isActive;

  /// Số nguyên ≥ 0.
  final int sortOrder;

  Map<String, dynamic> toJson() => _$CreateOperationInputToJson(this);
}

/// Mọi field của [CreateOperationInput] đều tuỳ chọn; không gửi = giữ nguyên.
@JsonSerializable(createFactory: false)
class UpdateOperationInput {
  const UpdateOperationInput({
    this.code,
    this.name,
    this.description,
    this.executionType,
    this.appliesToAll,
    this.workflowEligible,
    this.technologyIds,
    this.isActive,
    this.sortOrder,
  });

  final String? code;
  final String? name;

  /// Muốn xoá mô tả thì gửi chuỗi rỗng (null bị bỏ khỏi JSON, nghĩa là giữ nguyên).
  final String? description;
  final OperationExecutionType? executionType;
  final bool? appliesToAll;
  final bool? workflowEligible;
  final List<String>? technologyIds;
  final bool? isActive;
  final int? sortOrder;

  Map<String, dynamic> toJson() => _$UpdateOperationInputToJson(this);
}
