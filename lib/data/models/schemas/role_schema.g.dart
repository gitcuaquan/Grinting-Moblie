// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateRoleInputToJson(CreateRoleInput instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'permissionCodes': ?instance.permissionCodes,
    };

Map<String, dynamic> _$UpdateRoleInputToJson(UpdateRoleInput instance) =>
    <String, dynamic>{'name': instance.name};

Map<String, dynamic> _$SetRolePermissionsInputToJson(
  SetRolePermissionsInput instance,
) => <String, dynamic>{'permissionCodes': instance.permissionCodes};
