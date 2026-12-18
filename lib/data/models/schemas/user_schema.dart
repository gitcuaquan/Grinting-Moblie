// Port từ shared/schemas/user.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../auth.dart';
import '../user.dart';

part 'user_schema.g.dart';

@JsonSerializable(createFactory: false)
class CreateUserInput {
  const CreateUserInput({
    required this.email,
    required this.fullName,
    this.phone,
    required this.userType,
    required this.roleCode,
    this.workshopIds,
    this.sellerDisplayName,
    this.password,
  });

  /// Email hợp lệ, tối đa 320 ký tự.
  final String email;

  /// 1–200 ký tự.
  final String fullName;

  /// Tối đa 30 ký tự.
  final String? phone;

  /// Chỉ nhận `staff` hoặc `seller`.
  final AuthUserType userType;

  /// 1–60 ký tự.
  final String roleCode;
  final List<String>? workshopIds;

  /// Bắt buộc khi `userType` là `seller`.
  final String? sellerDisplayName;

  /// 8–128 ký tự. Bỏ trống thì tài khoản chưa đăng nhập được cho tới khi quản trị đặt mật khẩu.
  final String? password;

  Map<String, dynamic> toJson() => _$CreateUserInputToJson(this);
}

/// Form **tạo tài khoản nội bộ** (staff/admin). Không có field `userType` — app tự gắn
/// `userType: staff` khi gọi `create`. BE là cửa chốt cuối (`assertRoleUserTypeCompatible`).
@JsonSerializable(createFactory: false)
class CreateInternalUserInput {
  const CreateInternalUserInput({
    required this.email,
    required this.fullName,
    this.phone,
    required this.roleCode,
    this.workshopIds,
    required this.password,
  });

  final String email;
  final String fullName;
  final String? phone;
  final String roleCode;
  final List<String>? workshopIds;

  /// Tài khoản nội bộ tạo ra là để đăng nhập — đặt mật khẩu (8–128 ký tự) ngay lúc tạo.
  final String password;

  Map<String, dynamic> toJson() => _$CreateInternalUserInputToJson(this);
}

/// Form **tạo khách hàng** (seller). Chỉ `fullName` là bắt buộc — không có mật khẩu/vai trò/tài
/// khoản đăng nhập. Gọi `POST /sellers`; backend tự gắn `userType: seller`, vai trò seller, sinh
/// mã khách hàng (CUS-xxxxxx), và đặt trạng thái "đang hoạt động".
@JsonSerializable(createFactory: false)
class CreateSellerInput {
  const CreateSellerInput({
    required this.fullName,
    this.companyName,
    this.email,
    this.phone,
    this.note,
  });

  /// Tên khách hàng, 1–200 ký tự.
  final String fullName;

  /// Tối đa 200 ký tự.
  final String? companyName;

  /// Tuỳ chọn: khách gửi đơn không cần đăng nhập. Nhận cả chuỗi rỗng; chỉ validate định dạng
  /// khi có nhập.
  final String? email;

  /// Tối đa 30 ký tự.
  final String? phone;

  /// Tối đa 1000 ký tự.
  final String? note;

  Map<String, dynamic> toJson() => _$CreateSellerInputToJson(this);
}

/// Form **sửa thông tin khách hàng**: tên, công ty, SĐT, ghi chú. Email và mã khách hàng khoá
/// (định danh ổn định). Gọi `PATCH /sellers/:id`. Gửi `null` để xoá giá trị.
@JsonSerializable(createFactory: false)
class UpdateSellerInput {
  const UpdateSellerInput({
    required this.fullName,
    this.companyName,
    this.phone,
    this.note,
  });

  final String fullName;
  @JsonKey(includeIfNull: true)
  final String? companyName;
  @JsonKey(includeIfNull: true)
  final String? phone;
  @JsonKey(includeIfNull: true)
  final String? note;

  Map<String, dynamic> toJson() => _$UpdateSellerInputToJson(this);
}

@JsonSerializable(createFactory: false)
class UpdateUserProfileInput {
  const UpdateUserProfileInput({
    required this.fullName,
    this.phone,
    required this.roleCode,
  });

  /// 1–200 ký tự.
  final String fullName;

  /// Tối đa 30 ký tự; `null` để xoá.
  @JsonKey(includeIfNull: true)
  final String? phone;

  /// 1–60 ký tự.
  final String roleCode;

  Map<String, dynamic> toJson() => _$UpdateUserProfileInputToJson(this);
}

/// Form **sửa tài khoản nội bộ** — gộp hồ sơ, xưởng và mật khẩu vào một lần lưu.
@JsonSerializable(createFactory: false)
class UpdateInternalUserInput extends UpdateUserProfileInput {
  const UpdateInternalUserInput({
    required super.fullName,
    super.phone,
    required super.roleCode,
    required this.workshopIds,
    required this.password,
  });

  final List<String> workshopIds;

  /// Chuỗi rỗng là không đổi; có nhập thì phải đủ luật như lúc tạo (8–128 ký tự).
  final String password;

  @override
  Map<String, dynamic> toJson() => _$UpdateInternalUserInputToJson(this);
}

@JsonSerializable(createFactory: false)
class UpdateUserStatusInput {
  const UpdateUserStatusInput({required this.status, this.reason});

  /// Chỉ nhận `active` hoặc `suspended`.
  final AuthUserStatus status;

  /// Tối đa 500 ký tự.
  final String? reason;

  Map<String, dynamic> toJson() => _$UpdateUserStatusInputToJson(this);
}

@JsonSerializable(createFactory: false)
class SetPermissionOverrideInput {
  const SetPermissionOverrideInput({
    required this.permissionCode,
    required this.effect,
  });

  final String permissionCode;
  final PermissionEffect effect;

  Map<String, dynamic> toJson() => _$SetPermissionOverrideInputToJson(this);
}

@JsonSerializable(createFactory: false)
class SetUserWorkshopsInput {
  const SetUserWorkshopsInput({required this.workshopIds});

  final List<String> workshopIds;

  Map<String, dynamic> toJson() => _$SetUserWorkshopsInputToJson(this);
}

@JsonSerializable(createFactory: false)
class RevokeUserSessionsInput {
  const RevokeUserSessionsInput({required this.reason});

  /// Lý do bắt buộc, 1–500 ký tự.
  final String reason;

  Map<String, dynamic> toJson() => _$RevokeUserSessionsInputToJson(this);
}
