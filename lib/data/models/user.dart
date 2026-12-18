// Port từ shared/types/user.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'auth.dart';

part 'user.g.dart';

@JsonEnum(alwaysCreate: true)
enum PermissionEffect {
  grant,
  deny,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class PermissionOverride {
  const PermissionOverride({
    required this.permissionCode,
    required this.effect,
    required this.grantedBy,
    required this.grantedAt,
  });

  factory PermissionOverride.fromJson(Map<String, dynamic> json) =>
      _$PermissionOverrideFromJson(json);

  final String permissionCode;
  @JsonKey(unknownEnumValue: PermissionEffect.unknown)
  final PermissionEffect effect;
  final String grantedBy;
  final String grantedAt;

  Map<String, dynamic> toJson() => _$PermissionOverrideToJson(this);
}

@JsonSerializable()
class SellerProfile {
  const SellerProfile({
    this.code,
    required this.displayName,
    this.companyName,
    this.contactName,
    this.contactPhone,
    this.note,
  });

  factory SellerProfile.fromJson(Map<String, dynamic> json) =>
      _$SellerProfileFromJson(json);

  /// Mã khách hàng đối ngoại (CUS-xxxxxx) — backend tự sinh, ổn định, không đổi khi sửa tên.
  final String? code;
  final String displayName;
  final String? companyName;
  final String? contactName;
  final String? contactPhone;
  final String? note;

  Map<String, dynamic> toJson() => _$SellerProfileToJson(this);
}

@JsonSerializable()
class UserDetail extends AuthUser {
  const UserDetail({
    required super.id,
    required super.email,
    required super.fullName,
    super.phone,
    required super.userType,
    required super.status,
    super.roleCode,
    super.activatedAt,
    super.lastLoginAt,
    required super.createdAt,
    required this.workshops,
    required this.rolePermissionCodes,
    required this.effectivePermissions,
    required this.permissionOverrides,
    this.sellerProfile,
  });

  factory UserDetail.fromJson(Map<String, dynamic> json) =>
      _$UserDetailFromJson(json);

  final List<Workshop> workshops;

  /// Gói quyền theo vai trò chính của tài khoản — để màn chi tiết tách rõ "quyền từ vai trò",
  /// "ngoại lệ" và "quyền hiệu lực" mà không phải gọi API vai trò (vốn cần `Permission.Manage`).
  final List<String> rolePermissionCodes;
  final List<String> effectivePermissions;
  final List<PermissionOverride> permissionOverrides;
  final SellerProfile? sellerProfile;

  @override
  Map<String, dynamic> toJson() => _$UserDetailToJson(this);
}

@JsonSerializable()
class UserSession {
  const UserSession({
    required this.id,
    required this.issuedAt,
    required this.expiresAt,
    this.ipAddress,
    this.userAgent,
  });

  factory UserSession.fromJson(Map<String, dynamic> json) =>
      _$UserSessionFromJson(json);

  final String id;
  final String issuedAt;
  final String expiresAt;
  final String? ipAddress;
  final String? userAgent;

  Map<String, dynamic> toJson() => _$UserSessionToJson(this);
}

/// Không có `orderBy`/`fields` — endpoint `/users` chưa hỗ trợ.
@JsonSerializable(createFactory: false)
class UserSearchParams extends PaginationParams {
  const UserSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.keyword,
    this.userType,
    this.status,
    this.workshopId,
  });

  final String? keyword;
  final AuthUserType? userType;
  final AuthUserStatus? status;
  final String? workshopId;

  @override
  Map<String, dynamic> toJson() => _$UserSearchParamsToJson(this);
}
