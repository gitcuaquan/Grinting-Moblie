// Port từ shared/schemas/material.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../material.dart';
import 'common_schema.dart';

part 'material_schema.g.dart';

@JsonSerializable(createFactory: false)
class CreateMaterialInput {
  const CreateMaterialInput({
    required this.sku,
    required this.name,
    required this.uom,
    this.issueMode,
    this.description,
  });

  /// Tự đặt, chỉ cần duy nhất trong xưởng đang chọn. 1–64 ký tự.
  final String sku;

  /// 1–200 ký tự.
  final String name;

  /// 1–32 ký tự. Chỉ nhận đơn vị đếm được (cuộn, thùng, hộp, cây…), không nhận đơn vị đo
  /// lường (m, kg, lít…) vì kho trừ theo số nguyên đơn vị (PRD-79).
  final String uom;

  /// Bỏ trống = `manual` theo mặc định của BE.
  final MaterialIssueMode? issueMode;

  /// Tối đa 2000 ký tự.
  final String? description;

  Map<String, dynamic> toJson() => _$CreateMaterialInputToJson(this);
}

/// `sku` không đổi được qua PUT — phần còn lại y hệt lúc tạo.
@JsonSerializable(createFactory: false)
class UpdateMaterialInput {
  const UpdateMaterialInput({
    required this.name,
    required this.uom,
    this.issueMode,
    this.description,
  });

  final String name;
  final String uom;
  final MaterialIssueMode? issueMode;
  final String? description;

  Map<String, dynamic> toJson() => _$UpdateMaterialInputToJson(this);
}

typedef SetMaterialStatusInput = SetActiveStatusInput;
