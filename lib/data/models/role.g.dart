// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Role _$RoleFromJson(Map<String, dynamic> json) => Role(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  isSystem: json['isSystem'] as bool,
  permissionCodes: (json['permissionCodes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  assignedUserCount: (json['assignedUserCount'] as num).toInt(),
);

Map<String, dynamic> _$RoleToJson(Role instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'isSystem': instance.isSystem,
  'permissionCodes': instance.permissionCodes,
  'assignedUserCount': instance.assignedUserCount,
};

RoleOption _$RoleOptionFromJson(Map<String, dynamic> json) => RoleOption(
  code: json['code'] as String,
  name: json['name'] as String,
  isSystem: json['isSystem'] as bool,
);

Map<String, dynamic> _$RoleOptionToJson(RoleOption instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'isSystem': instance.isSystem,
    };
