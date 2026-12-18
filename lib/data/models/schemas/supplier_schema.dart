// Port từ shared/schemas/supplier.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import 'common_schema.dart';

part 'supplier_schema.g.dart';

/// Mã NCC do hệ thống cấp — không nhận từ người dùng. Trường tuỳ chọn được gọt khoảng trắng;
/// chuỗi rỗng coi như bỏ trống (BE lưu NULL).
@JsonSerializable(createFactory: false)
class CreateSupplierInput {
  const CreateSupplierInput({
    required this.name,
    this.taxCode,
    this.contactName,
    this.phone,
    this.email,
    this.address,
    this.note,
  });

  /// 1–200 ký tự.
  final String name;

  /// Tối đa 32 ký tự.
  final String? taxCode;

  /// Tối đa 120 ký tự.
  final String? contactName;

  /// Tối đa 32 ký tự.
  final String? phone;

  /// Chuỗi rỗng hoặc email hợp lệ, tối đa 200 ký tự.
  final String? email;

  /// Tối đa 500 ký tự.
  final String? address;

  /// Tối đa 2000 ký tự.
  final String? note;

  Map<String, dynamic> toJson() => _$CreateSupplierInputToJson(this);
}

/// Sửa được mọi trường trừ mã — đổi tên không đụng snapshot trên phiếu cũ.
typedef UpdateSupplierInput = CreateSupplierInput;

typedef SetSupplierStatusInput = SetActiveStatusInput;
