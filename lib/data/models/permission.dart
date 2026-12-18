// Port từ shared/types/permission.ts.

import 'package:json_annotation/json_annotation.dart';

part 'permission.g.dart';

@JsonSerializable()
class Permission {
  const Permission({
    required this.code,
    required this.name,
    required this.module,
    required this.isSensitive,
  });

  factory Permission.fromJson(Map<String, dynamic> json) =>
      _$PermissionFromJson(json);

  /// Mã quyền, VD `User.Manage`.
  final String code;
  final String name;

  /// Nhóm chức năng.
  final String module;
  final bool isSensitive;

  Map<String, dynamic> toJson() => _$PermissionToJson(this);
}
