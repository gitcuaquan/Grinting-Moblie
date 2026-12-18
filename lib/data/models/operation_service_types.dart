// Port các type khai báo trong app/services/operation.service.ts.

import 'package:json_annotation/json_annotation.dart';

import 'operation.dart';

part 'operation_service_types.g.dart';

@JsonSerializable(createFactory: false)
class OperationSearchParams {
  const OperationSearchParams({
    this.technologyId,
    this.search,
    this.executionType,
    this.workflowEligible,
    this.includeInactive,
  });

  final String? technologyId;
  final String? search;
  final OperationExecutionType? executionType;
  final bool? workflowEligible;
  final bool? includeInactive;

  Map<String, dynamic> toJson() => _$OperationSearchParamsToJson(this);
}
