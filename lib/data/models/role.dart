// Port từ shared/types/role.ts.

import 'package:json_annotation/json_annotation.dart';

part 'role.g.dart';

@JsonSerializable()
class Role {
  const Role({
    required this.id,
    required this.code,
    required this.name,
    required this.isSystem,
    required this.permissionCodes,
    required this.assignedUserCount,
  });

  factory Role.fromJson(Map<String, dynamic> json) => _$RoleFromJson(json);

  final String id;
  final String code;
  final String name;
  final bool isSystem;
  final List<String> permissionCodes;

  /// Số tài khoản đang lấy vai trò này làm vai trò chính. Dùng để cảnh báo trước khi xoá và
  /// hiển thị "· N tài khoản".
  final int assignedUserCount;

  Map<String, dynamic> toJson() => _$RoleToJson(this);
}

/// DTO nhẹ cho ô chọn vai trò (form tài khoản): KHÔNG kèm `permissionCodes`, nên endpoint mở
/// được cho cả `User.Manage` lẫn `Permission.Manage` mà không lộ gói quyền chi tiết.
@JsonSerializable()
class RoleOption {
  const RoleOption({
    required this.code,
    required this.name,
    required this.isSystem,
  });

  factory RoleOption.fromJson(Map<String, dynamic> json) =>
      _$RoleOptionFromJson(json);

  final String code;
  final String name;
  final bool isSystem;

  Map<String, dynamic> toJson() => _$RoleOptionToJson(this);
}
