// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'machine.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Machine _$MachineFromJson(Map<String, dynamic> json) => Machine(
  id: json['id'] as String,
  machineCode: json['machineCode'] as String,
  name: json['name'] as String,
  machineType: $enumDecode(
    _$MachineTypeEnumMap,
    json['machineType'],
    unknownValue: MachineType.unknown,
  ),
  status: $enumDecode(
    _$MachineStatusEnumMap,
    json['status'],
    unknownValue: MachineStatus.unknown,
  ),
  technologyId: json['technologyId'] as String?,
  technologyCode: json['technologyCode'] as String?,
  technologyName: json['technologyName'] as String?,
  capacity: (json['capacity'] as num).toInt(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$MachineToJson(Machine instance) => <String, dynamic>{
  'id': instance.id,
  'machineCode': instance.machineCode,
  'name': instance.name,
  'machineType': _$MachineTypeEnumMap[instance.machineType]!,
  'status': _$MachineStatusEnumMap[instance.status]!,
  'technologyId': ?instance.technologyId,
  'technologyCode': ?instance.technologyCode,
  'technologyName': ?instance.technologyName,
  'capacity': instance.capacity,
  'createdAt': instance.createdAt,
  'updatedAt': ?instance.updatedAt,
};

const _$MachineTypeEnumMap = {
  MachineType.production: 'production',
  MachineType.asset: 'asset',
  MachineType.unknown: '__unknown__',
};

const _$MachineStatusEnumMap = {
  MachineStatus.active: 'active',
  MachineStatus.maintenance: 'maintenance',
  MachineStatus.broken: 'broken',
  MachineStatus.retired: 'retired',
  MachineStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$MachineSearchParamsToJson(
  MachineSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'machineType': ?_$MachineTypeEnumMap[instance.machineType],
  'status': ?_$MachineStatusEnumMap[instance.status],
  'technologyId': ?instance.technologyId,
  'keyword': ?instance.keyword,
  'machineCodes': ?instance.machineCodes,
  'orderBy': ?instance.orderBy,
};

const _$MachineOrderByEnumMap = {
  MachineOrderBy.machineCode: 'machineCode',
  MachineOrderBy.name: 'name',
  MachineOrderBy.machineType: 'machineType',
  MachineOrderBy.status: 'status',
  MachineOrderBy.createdAt: 'createdAt',
  MachineOrderBy.updatedAt: 'updatedAt',
};
