// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_step_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CreateProductionStepInputToJson(
  CreateProductionStepInput instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'code': instance.code,
  'name': instance.name,
  'usesMachine': instance.usesMachine,
};

Map<String, dynamic> _$UpdateProductionStepInputToJson(
  UpdateProductionStepInput instance,
) => <String, dynamic>{
  'name': instance.name,
  'usesMachine': instance.usesMachine,
};

Map<String, dynamic> _$ReorderProductionStepsInputToJson(
  ReorderProductionStepsInput instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'orderedIds': instance.orderedIds,
};
