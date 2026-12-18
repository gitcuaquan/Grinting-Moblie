// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateMaterialInputToJson(
  CreateMaterialInput instance,
) => <String, dynamic>{
  'sku': instance.sku,
  'name': instance.name,
  'uom': instance.uom,
  'issueMode': ?_$MaterialIssueModeEnumMap[instance.issueMode],
  'description': ?instance.description,
};

const _$MaterialIssueModeEnumMap = {
  MaterialIssueMode.backflush: 'backflush',
  MaterialIssueMode.manual: 'manual',
  MaterialIssueMode.unknown: '__unknown__',
};

Map<String, dynamic> _$UpdateMaterialInputToJson(
  UpdateMaterialInput instance,
) => <String, dynamic>{
  'name': instance.name,
  'uom': instance.uom,
  'issueMode': ?_$MaterialIssueModeEnumMap[instance.issueMode],
  'description': ?instance.description,
};
