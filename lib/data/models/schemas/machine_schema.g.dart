// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'machine_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateMachineInputToJson(CreateMachineInput instance) =>
    <String, dynamic>{
      'machineCode': instance.machineCode,
      'name': instance.name,
      'machineType': _$MachineTypeEnumMap[instance.machineType]!,
      'technologyCode': instance.technologyCode,
      'capacity': instance.capacity,
    };

const _$MachineTypeEnumMap = {
  MachineType.production: 'production',
  MachineType.asset: 'asset',
  MachineType.unknown: '__unknown__',
};

Map<String, dynamic> _$UpdateMachineInputToJson(UpdateMachineInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'machineType': _$MachineTypeEnumMap[instance.machineType]!,
      'technologyCode': instance.technologyCode,
      'capacity': instance.capacity,
    };

Map<String, dynamic> _$SetMachineStatusInputToJson(
  SetMachineStatusInput instance,
) => <String, dynamic>{'status': _$MachineStatusEnumMap[instance.status]!};

const _$MachineStatusEnumMap = {
  MachineStatus.active: 'active',
  MachineStatus.maintenance: 'maintenance',
  MachineStatus.broken: 'broken',
  MachineStatus.retired: 'retired',
  MachineStatus.unknown: '__unknown__',
};
