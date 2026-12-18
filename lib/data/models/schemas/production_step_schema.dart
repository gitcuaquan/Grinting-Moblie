// Port từ shared/schemas/production-step.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'production_step_schema.g.dart';

@JsonSerializable(createFactory: false)
class CreateProductionStepInput {
  const CreateProductionStepInput({
    required this.technologyId,
    required this.code,
    required this.name,
    required this.usesMachine,
  });

  final String technologyId;

  /// Mã bước, 1–32 ký tự.
  final String code;

  /// Tên bước, 1–200 ký tự.
  final String name;
  final bool usesMachine;

  Map<String, dynamic> toJson() => _$CreateProductionStepInputToJson(this);
}

/// Bước đã tạo thì không đổi được công nghệ lẫn mã bước.
@JsonSerializable(createFactory: false)
class UpdateProductionStepInput {
  const UpdateProductionStepInput({
    required this.name,
    required this.usesMachine,
  });

  final String name;
  final bool usesMachine;

  Map<String, dynamic> toJson() => _$UpdateProductionStepInputToJson(this);
}

@JsonSerializable(createFactory: false)
class ReorderProductionStepsInput {
  const ReorderProductionStepsInput({
    required this.technologyId,
    required this.orderedIds,
  });

  final String technologyId;

  /// Ít nhất 1 phần tử.
  final List<String> orderedIds;

  Map<String, dynamic> toJson() => _$ReorderProductionStepsInputToJson(this);
}
