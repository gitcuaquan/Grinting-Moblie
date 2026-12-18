// Port từ shared/types/auth.ts.

import 'package:json_annotation/json_annotation.dart';

part 'auth.g.dart';

@JsonEnum(alwaysCreate: true)
enum AuthUserType {
  staff,
  seller,
  system,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum AuthUserStatus {
  invited,
  active,
  suspended,
  @JsonValue('__unknown__')
  unknown,
}

/// Đúng domain BE/DB: `active` | `suspended`.
@JsonEnum(alwaysCreate: true)
enum WorkshopStatus {
  active,
  suspended,
  @JsonValue('__unknown__')
  unknown,
}

/// Mỗi xưởng đúng một loại tiền. Xưởng dựng mới mà không khai thì BE lấy `USD`.
@JsonEnum(alwaysCreate: true)
enum CurrencyCode {
  @JsonValue('USD')
  usd,
  @JsonValue('VND')
  vnd,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.fullName,
    this.phone,
    required this.userType,
    required this.status,
    this.roleCode,
    this.activatedAt,
    this.lastLoginAt,
    required this.createdAt,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);

  final String id;
  final String email;
  final String fullName;
  final String? phone;
  @JsonKey(unknownEnumValue: AuthUserType.unknown)
  final AuthUserType userType;
  @JsonKey(unknownEnumValue: AuthUserStatus.unknown)
  final AuthUserStatus status;
  final String? roleCode;
  final String? activatedAt;
  final String? lastLoginAt;
  final String createdAt;

  Map<String, dynamic> toJson() => _$AuthUserToJson(this);
}

@JsonSerializable()
class Workshop {
  const Workshop({
    required this.id,
    required this.code,
    required this.name,
    required this.status,
    required this.timeZone,
    required this.currency,
    required this.currencyMinorUnits,
    required this.enableExpressScan,
    this.createdAt,
    this.updatedAt,
  });

  factory Workshop.fromJson(Map<String, dynamic> json) =>
      _$WorkshopFromJson(json);

  final String id;
  final String code;
  final String name;
  @JsonKey(unknownEnumValue: WorkshopStatus.unknown)
  final WorkshopStatus status;
  final String timeZone;
  @JsonKey(unknownEnumValue: CurrencyCode.unknown)
  final CurrencyCode currency;

  /// Số chữ số thập phân của loại tiền — 2 với USD, 0 với VND. **Mọi số tiền của xưởng này
  /// đọc theo nó**: `90000` là `$900.00` hay `90.000 ₫` tuỳ đúng con số này.
  final int currencyMinorUnits;

  /// Xưởng chạy **Trạm Xuất Nhanh** (quét một lần, đơn đã chốt đi thẳng tới Chờ giao). Bật thì
  /// menu chỉ hiện trạm này và ẩn Trạm Sản Xuất; tắt thì ngược lại.
  final bool enableExpressScan;
  final String? createdAt;
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$WorkshopToJson(this);
}

@JsonSerializable()
class VerifySessionData {
  const VerifySessionData({
    required this.accessToken,
    required this.expiresAt,
    required this.user,
    required this.permissions,
    required this.workshops,
    required this.isWorkshopSelectionRequired,
  });

  factory VerifySessionData.fromJson(Map<String, dynamic> json) =>
      _$VerifySessionDataFromJson(json);

  final String accessToken;
  final String expiresAt;
  final AuthUser user;

  /// Mã quyền, VD `Category.View`, `User.Manage`.
  final List<String> permissions;
  final List<Workshop> workshops;
  final bool isWorkshopSelectionRequired;

  Map<String, dynamic> toJson() => _$VerifySessionDataToJson(this);
}

@JsonSerializable()
class MeData {
  const MeData({
    required this.user,
    required this.permissions,
    required this.workshops,
    this.activeWorkshop,
  });

  factory MeData.fromJson(Map<String, dynamic> json) => _$MeDataFromJson(json);

  final AuthUser user;
  final List<String> permissions;
  final List<Workshop> workshops;
  final Workshop? activeWorkshop;

  Map<String, dynamic> toJson() => _$MeDataToJson(this);
}
