// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Permission _$PermissionFromJson(Map<String, dynamic> json) => Permission(
  code: json['code'] as String,
  name: json['name'] as String,
  module: json['module'] as String,
  isSensitive: json['isSensitive'] as bool,
);

Map<String, dynamic> _$PermissionToJson(Permission instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'module': instance.module,
      'isSensitive': instance.isSensitive,
    };
