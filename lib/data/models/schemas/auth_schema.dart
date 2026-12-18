// Port từ shared/schemas/auth.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'auth_schema.g.dart';

@JsonSerializable(createFactory: false)
class PasswordLoginInput {
  const PasswordLoginInput({required this.email, required this.password});

  /// Email hợp lệ, tối đa 320 ký tự (đã trim).
  final String email;

  /// Lúc đăng nhập chỉ cần có nhập (1–128 ký tự) — độ dài đúng hay sai để máy chủ trả lời
  /// chung một câu.
  final String password;

  Map<String, dynamic> toJson() => _$PasswordLoginInputToJson(this);
}

@JsonSerializable(createFactory: false)
class ChangePasswordInput {
  const ChangePasswordInput({
    required this.currentPassword,
    required this.newPassword,
  });

  final String currentPassword;

  /// Mật khẩu: 8–128 ký tự, không ép quy tắc chữ hoa / ký tự đặc biệt.
  final String newPassword;

  Map<String, dynamic> toJson() => _$ChangePasswordInputToJson(this);
}

/// Quản trị đặt lại mật khẩu cho một tài khoản — mọi phiên của tài khoản đó bị thu hồi.
@JsonSerializable(createFactory: false)
class SetUserPasswordInput {
  const SetUserPasswordInput({required this.password});

  /// 8–128 ký tự.
  final String password;

  Map<String, dynamic> toJson() => _$SetUserPasswordInputToJson(this);
}
