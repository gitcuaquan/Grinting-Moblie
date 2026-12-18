// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Material _$MaterialFromJson(Map<String, dynamic> json) => Material(
  id: json['id'] as String,
  sku: json['sku'] as String,
  name: json['name'] as String,
  uom: json['uom'] as String,
  issueMode: $enumDecode(
    _$MaterialIssueModeEnumMap,
    json['issueMode'],
    unknownValue: MaterialIssueMode.unknown,
  ),
  description: json['description'] as String?,
  isActive: json['isActive'] as bool,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$MaterialToJson(Material instance) => <String, dynamic>{
  'id': instance.id,
  'sku': instance.sku,
  'name': instance.name,
  'uom': instance.uom,
  'issueMode': _$MaterialIssueModeEnumMap[instance.issueMode]!,
  'description': ?instance.description,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

const _$MaterialIssueModeEnumMap = {
  MaterialIssueMode.backflush: 'backflush',
  MaterialIssueMode.manual: 'manual',
  MaterialIssueMode.unknown: '__unknown__',
};

Map<String, dynamic> _$MaterialSearchParamsToJson(
  MaterialSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'keyword': ?instance.keyword,
  'fields': ?instance.fields,
  'orderBy': ?_$MaterialOrderByEnumMap[instance.orderBy],
  'issueMode': ?_$MaterialIssueModeEnumMap[instance.issueMode],
  'isActive': ?instance.isActive,
};

const _$MaterialOrderByEnumMap = {
  MaterialOrderBy.sku: 'sku',
  MaterialOrderBy.name: 'name',
  MaterialOrderBy.uom: 'uom',
  MaterialOrderBy.issueMode: 'issueMode',
  MaterialOrderBy.isActive: 'isActive',
  MaterialOrderBy.createdAt: 'createdAt',
  MaterialOrderBy.updatedAt: 'updatedAt',
};
