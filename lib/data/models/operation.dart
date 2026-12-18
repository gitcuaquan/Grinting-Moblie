// Port từ shared/types/operation.ts.
//
// Công đoạn chuẩn (Operation master-data). Danh mục dùng chung: Workflow chỉ sắp xếp
// Operation thành quy trình, không lưu tên công đoạn free-text làm canonical nữa.

import 'package:json_annotation/json_annotation.dart';

part 'operation.g.dart';

@JsonEnum(alwaysCreate: true)
enum OperationExecutionType {
  manual,
  machine,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class Operation {
  const Operation({
    required this.id,
    required this.code,
    required this.name,
    this.description,
    required this.executionType,
    required this.appliesToAll,
    required this.workflowEligible,
    required this.technologyIds,
    required this.technologyCodes,
    required this.isActive,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Operation.fromJson(Map<String, dynamic> json) =>
      _$OperationFromJson(json);

  final String id;
  final String code;
  final String name;
  final String? description;

  /// Cách thực hiện mặc định — WorkflowStep kế thừa, chỉ override khi thật sự cần.
  @JsonKey(unknownEnumValue: OperationExecutionType.unknown)
  final OperationExecutionType executionType;

  /// Dùng chung mọi công nghệ (QC, đóng gói…). Khi `true`, không cần khai technology cụ thể.
  final bool appliesToAll;

  /// Được phép dùng làm công đoạn trong Workflow sản xuất. QC/PACKING = `false` (luồng hệ
  /// thống sau sản xuất).
  final bool workflowEligible;
  final List<String> technologyIds;
  final List<String> technologyCodes;
  final bool isActive;
  final int sortOrder;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$OperationToJson(this);
}
