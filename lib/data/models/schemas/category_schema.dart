// Port từ shared/schemas/category.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import 'common_schema.dart';

part 'category_schema.g.dart';

@JsonSerializable(createFactory: false)
class CreateCategoryInput {
  const CreateCategoryInput({
    required this.name,
    this.description,
    this.sortOrder = 0,
    this.productIds,
  });

  /// 1–200 ký tự.
  final String name;

  /// Tối đa 2000 ký tự.
  final String? description;
  final int sortOrder;
  final List<String>? productIds;

  Map<String, dynamic> toJson() => _$CreateCategoryInputToJson(this);
}

/// Giống lúc tạo nhưng không gán mặt hàng, và `sortOrder` bắt buộc.
@JsonSerializable(createFactory: false)
class UpdateCategoryInput {
  const UpdateCategoryInput({
    required this.name,
    this.description,
    required this.sortOrder,
  });

  final String name;
  final String? description;
  final int sortOrder;

  Map<String, dynamic> toJson() => _$UpdateCategoryInputToJson(this);
}

typedef SetCategoryStatusInput = SetActiveStatusInput;

@JsonSerializable(createFactory: false)
class SetCategoryProductsInput {
  const SetCategoryProductsInput({required this.productIds});

  final List<String> productIds;

  Map<String, dynamic> toJson() => _$SetCategoryProductsInputToJson(this);
}
