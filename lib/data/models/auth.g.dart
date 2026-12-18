// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUser _$AuthUserFromJson(Map<String, dynamic> json) => AuthUser(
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
);

Map<String, dynamic> _$AuthUserToJson(AuthUser instance) => <String, dynamic>{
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

Workshop _$WorkshopFromJson(Map<String, dynamic> json) => Workshop(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  status: $enumDecode(
    _$WorkshopStatusEnumMap,
    json['status'],
    unknownValue: WorkshopStatus.unknown,
  ),
  timeZone: json['timeZone'] as String,
  currency: $enumDecode(
    _$CurrencyCodeEnumMap,
    json['currency'],
    unknownValue: CurrencyCode.unknown,
  ),
  currencyMinorUnits: (json['currencyMinorUnits'] as num).toInt(),
  enableExpressScan: json['enableExpressScan'] as bool,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$WorkshopToJson(Workshop instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'status': _$WorkshopStatusEnumMap[instance.status]!,
  'timeZone': instance.timeZone,
  'currency': _$CurrencyCodeEnumMap[instance.currency]!,
  'currencyMinorUnits': instance.currencyMinorUnits,
  'enableExpressScan': instance.enableExpressScan,
  'createdAt': ?instance.createdAt,
  'updatedAt': ?instance.updatedAt,
};

const _$WorkshopStatusEnumMap = {
  WorkshopStatus.active: 'active',
  WorkshopStatus.suspended: 'suspended',
  WorkshopStatus.unknown: '__unknown__',
};

const _$CurrencyCodeEnumMap = {
  CurrencyCode.usd: 'USD',
  CurrencyCode.vnd: 'VND',
  CurrencyCode.unknown: '__unknown__',
};

VerifySessionData _$VerifySessionDataFromJson(Map<String, dynamic> json) =>
    VerifySessionData(
      accessToken: json['accessToken'] as String,
      expiresAt: json['expiresAt'] as String,
      user: AuthUser.fromJson(json['user'] as Map<String, dynamic>),
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      workshops: (json['workshops'] as List<dynamic>)
          .map((e) => Workshop.fromJson(e as Map<String, dynamic>))
          .toList(),
      isWorkshopSelectionRequired: json['isWorkshopSelectionRequired'] as bool,
    );

Map<String, dynamic> _$VerifySessionDataToJson(VerifySessionData instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'expiresAt': instance.expiresAt,
      'user': instance.user.toJson(),
      'permissions': instance.permissions,
      'workshops': instance.workshops.map((e) => e.toJson()).toList(),
      'isWorkshopSelectionRequired': instance.isWorkshopSelectionRequired,
    };

MeData _$MeDataFromJson(Map<String, dynamic> json) => MeData(
  user: AuthUser.fromJson(json['user'] as Map<String, dynamic>),
  permissions: (json['permissions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  workshops: (json['workshops'] as List<dynamic>)
      .map((e) => Workshop.fromJson(e as Map<String, dynamic>))
      .toList(),
  activeWorkshop: json['activeWorkshop'] == null
      ? null
      : Workshop.fromJson(json['activeWorkshop'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MeDataToJson(MeData instance) => <String, dynamic>{
  'user': instance.user.toJson(),
  'permissions': instance.permissions,
  'workshops': instance.workshops.map((e) => e.toJson()).toList(),
  'activeWorkshop': ?instance.activeWorkshop?.toJson(),
};
