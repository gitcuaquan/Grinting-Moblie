// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technology.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Technology _$TechnologyFromJson(Map<String, dynamic> json) => Technology(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  driverKind: $enumDecode(
    _$TechnologyDriverKindEnumMap,
    json['driverKind'],
    unknownValue: TechnologyDriverKind.unknown,
  ),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$TechnologyToJson(Technology instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'driverKind': _$TechnologyDriverKindEnumMap[instance.driverKind]!,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

const _$TechnologyDriverKindEnumMap = {
  TechnologyDriverKind.stitchCount: 'stitch_count',
  TechnologyDriverKind.printArea: 'print_area',
  TechnologyDriverKind.colorCount: 'color_count',
  TechnologyDriverKind.positionCount: 'position_count',
  TechnologyDriverKind.unknown: '__unknown__',
};

Map<String, dynamic> _$TechnologySearchParamsToJson(
  TechnologySearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'keyword': ?instance.keyword,
  'fields': ?instance.fields,
  'orderBy': ?_$TechnologyOrderByEnumMap[instance.orderBy],
  'driverKind': ?_$TechnologyDriverKindEnumMap[instance.driverKind],
};

const _$TechnologyOrderByEnumMap = {
  TechnologyOrderBy.code: 'code',
  TechnologyOrderBy.name: 'name',
  TechnologyOrderBy.driverKind: 'driverKind',
  TechnologyOrderBy.createdAt: 'createdAt',
  TechnologyOrderBy.updatedAt: 'updatedAt',
};
