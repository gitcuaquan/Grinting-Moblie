// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PermissionOverride _$PermissionOverrideFromJson(Map<String, dynamic> json) =>
    PermissionOverride(
      permissionCode: json['permissionCode'] as String,
      effect: $enumDecode(
        _$PermissionEffectEnumMap,
        json['effect'],
        unknownValue: PermissionEffect.unknown,
      ),
      grantedBy: json['grantedBy'] as String,
      grantedAt: json['grantedAt'] as String,
    );

Map<String, dynamic> _$PermissionOverrideToJson(PermissionOverride instance) =>
    <String, dynamic>{
      'permissionCode': instance.permissionCode,
      'effect': _$PermissionEffectEnumMap[instance.effect]!,
      'grantedBy': instance.grantedBy,
      'grantedAt': instance.grantedAt,
    };

const _$PermissionEffectEnumMap = {
  PermissionEffect.grant: 'grant',
  PermissionEffect.deny: 'deny',
  PermissionEffect.unknown: '__unknown__',
};

SellerProfile _$SellerProfileFromJson(Map<String, dynamic> json) =>
    SellerProfile(
      code: json['code'] as String?,
      displayName: json['displayName'] as String,
      companyName: json['companyName'] as String?,
      contactName: json['contactName'] as String?,
      contactPhone: json['contactPhone'] as String?,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$SellerProfileToJson(SellerProfile instance) =>
    <String, dynamic>{
      'code': ?instance.code,
      'displayName': instance.displayName,
      'companyName': ?instance.companyName,
      'contactName': ?instance.contactName,
      'contactPhone': ?instance.contactPhone,
      'note': ?instance.note,
    };

UserDetail _$UserDetailFromJson(Map<String, dynamic> json) => UserDetail(
  id: json['id'] as String,
  email: json['email'] as String,
  fullName: json['fullName'] as String,
  phone: json['phone'] as String?,
  userType: $enumDecode(
    _$AuthUserTypeEnumMap,
    json['userType'],
    unknownValue: AuthUserType.unknown,
  ),
  status: $enumDecode(
    _$AuthUserStatusEnumMap,
    json['status'],
    unknownValue: AuthUserStatus.unknown,
  ),
  roleCode: json['roleCode'] as String?,
  activatedAt: json['activatedAt'] as String?,
  lastLoginAt: json['lastLoginAt'] as String?,
  createdAt: json['createdAt'] as String,
  workshops: (json['workshops'] as List<dynamic>)
      .map((e) => Workshop.fromJson(e as Map<String, dynamic>))
      .toList(),
  rolePermissionCodes: (json['rolePermissionCodes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  effectivePermissions: (json['effectivePermissions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  permissionOverrides: (json['permissionOverrides'] as List<dynamic>)
      .map((e) => PermissionOverride.fromJson(e as Map<String, dynamic>))
      .toList(),
  sellerProfile: json['sellerProfile'] == null
      ? null
      : SellerProfile.fromJson(json['sellerProfile'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserDetailToJson(UserDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'fullName': instance.fullName,
      'phone': ?instance.phone,
      'userType': _$AuthUserTypeEnumMap[instance.userType]!,
      'status': _$AuthUserStatusEnumMap[instance.status]!,
      'roleCode': ?instance.roleCode,
      'activatedAt': ?instance.activatedAt,
      'lastLoginAt': ?instance.lastLoginAt,
      'createdAt': instance.createdAt,
      'workshops': instance.workshops.map((e) => e.toJson()).toList(),
      'rolePermissionCodes': instance.rolePermissionCodes,
      'effectivePermissions': instance.effectivePermissions,
      'permissionOverrides': instance.permissionOverrides
          .map((e) => e.toJson())
          .toList(),
      'sellerProfile': ?instance.sellerProfile?.toJson(),
    };

const _$AuthUserTypeEnumMap = {
  AuthUserType.staff: 'staff',
  AuthUserType.seller: 'seller',
  AuthUserType.system: 'system',
  AuthUserType.unknown: '__unknown__',
};

const _$AuthUserStatusEnumMap = {
  AuthUserStatus.invited: 'invited',
  AuthUserStatus.active: 'active',
  AuthUserStatus.suspended: 'suspended',
  AuthUserStatus.unknown: '__unknown__',
};

UserSession _$UserSessionFromJson(Map<String, dynamic> json) => UserSession(
  id: json['id'] as String,
  issuedAt: json['issuedAt'] as String,
  expiresAt: json['expiresAt'] as String,
  ipAddress: json['ipAddress'] as String?,
  userAgent: json['userAgent'] as String?,
);

Map<String, dynamic> _$UserSessionToJson(UserSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'issuedAt': instance.issuedAt,
      'expiresAt': instance.expiresAt,
      'ipAddress': ?instance.ipAddress,
      'userAgent': ?instance.userAgent,
    };

Map<String, dynamic> _$UserSearchParamsToJson(UserSearchParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'keyword': ?instance.keyword,
      'userType': ?_$AuthUserTypeEnumMap[instance.userType],
      'status': ?_$AuthUserStatusEnumMap[instance.status],
      'workshopId': ?instance.workshopId,
    };
