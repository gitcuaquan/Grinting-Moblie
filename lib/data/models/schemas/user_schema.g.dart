// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateUserInputToJson(CreateUserInput instance) =>
    <String, dynamic>{
      'email': instance.email,
      'fullName': instance.fullName,
      'phone': ?instance.phone,
      'userType': _$AuthUserTypeEnumMap[instance.userType]!,
      'roleCode': instance.roleCode,
      'workshopIds': ?instance.workshopIds,
      'sellerDisplayName': ?instance.sellerDisplayName,
      'password': ?instance.password,
    };

const _$AuthUserTypeEnumMap = {
  AuthUserType.staff: 'staff',
  AuthUserType.seller: 'seller',
  AuthUserType.system: 'system',
  AuthUserType.unknown: '__unknown__',
};

Map<String, dynamic> _$CreateInternalUserInputToJson(
  CreateInternalUserInput instance,
) => <String, dynamic>{
  'email': instance.email,
  'fullName': instance.fullName,
  'phone': ?instance.phone,
  'roleCode': instance.roleCode,
  'workshopIds': ?instance.workshopIds,
  'password': instance.password,
};

Map<String, dynamic> _$CreateSellerInputToJson(CreateSellerInput instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'companyName': ?instance.companyName,
      'email': ?instance.email,
      'phone': ?instance.phone,
      'note': ?instance.note,
    };

Map<String, dynamic> _$UpdateSellerInputToJson(UpdateSellerInput instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'companyName': instance.companyName,
      'phone': instance.phone,
      'note': instance.note,
    };

Map<String, dynamic> _$UpdateUserProfileInputToJson(
  UpdateUserProfileInput instance,
) => <String, dynamic>{
  'fullName': instance.fullName,
  'phone': instance.phone,
  'roleCode': instance.roleCode,
};

Map<String, dynamic> _$UpdateInternalUserInputToJson(
  UpdateInternalUserInput instance,
) => <String, dynamic>{
  'fullName': instance.fullName,
  'phone': instance.phone,
  'roleCode': instance.roleCode,
  'workshopIds': instance.workshopIds,
  'password': instance.password,
};

Map<String, dynamic> _$UpdateUserStatusInputToJson(
  UpdateUserStatusInput instance,
) => <String, dynamic>{
  'status': _$AuthUserStatusEnumMap[instance.status]!,
  'reason': ?instance.reason,
};

const _$AuthUserStatusEnumMap = {
  AuthUserStatus.invited: 'invited',
  AuthUserStatus.active: 'active',
  AuthUserStatus.suspended: 'suspended',
  AuthUserStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$SetPermissionOverrideInputToJson(
  SetPermissionOverrideInput instance,
) => <String, dynamic>{
  'permissionCode': instance.permissionCode,
  'effect': _$PermissionEffectEnumMap[instance.effect]!,
};

const _$PermissionEffectEnumMap = {
  PermissionEffect.grant: 'grant',
  PermissionEffect.deny: 'deny',
  PermissionEffect.unknown: '__unknown__',
};

Map<String, dynamic> _$SetUserWorkshopsInputToJson(
  SetUserWorkshopsInput instance,
) => <String, dynamic>{'workshopIds': instance.workshopIds};

Map<String, dynamic> _$RevokeUserSessionsInputToJson(
  RevokeUserSessionsInput instance,
) => <String, dynamic>{'reason': instance.reason};
