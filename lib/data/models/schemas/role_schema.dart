// Port từ shared/schemas/role.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'role_schema.g.dart';

@JsonSerializable(createFactory: false)
class CreateRoleInput {
  const CreateRoleInput({
    required this.code,
    required this.name,
    this.permissionCodes,
  });

  /// Mã vai trò: viết thường, bắt đầu bằng chữ, chỉ chữ/số/`_`, dài 2–59 ký tự
  /// (`^[a-z][a-z0-9_]{1,58}$`). Bất biến sau khi tạo.
  final String code;

  /// 1–200 ký tự (đã trim).
  final String name;

  /// Tuỳ chọn: gán luôn gói quyền ngay khi tạo (trong CÙNG một transaction). Bỏ trống thì vai
  /// trò mới chưa có quyền. Dùng cho luồng "sao chép vai trò".
  final List<String>? permissionCodes;

  Map<String, dynamic> toJson() => _$CreateRoleInputToJson(this);
}

/// Chỉ đổi được TÊN. `code` và `isSystem` không bao giờ sửa được qua API.
@JsonSerializable(createFactory: false)
class UpdateRoleInput {
  const UpdateRoleInput({required this.name});

  final String name;

  Map<String, dynamic> toJson() => _$UpdateRoleInputToJson(this);
}

@JsonSerializable(createFactory: false)
class SetRolePermissionsInput {
  const SetRolePermissionsInput({required this.permissionCodes});

  final List<String> permissionCodes;

  Map<String, dynamic> toJson() => _$SetRolePermissionsInputToJson(this);
}
