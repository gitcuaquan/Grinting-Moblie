// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pricing_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$PriceListBlankFormToJson(PriceListBlankForm instance) =>
    <String, dynamic>{
      'productVariantId': instance.productVariantId,
      'sku': instance.sku,
      'name': instance.name,
      'unitPrice': ?instance.unitPrice,
    };

Map<String, dynamic> _$PriceListDriverRateFormToJson(
  PriceListDriverRateForm instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'technologyName': instance.technologyName,
  'driverKind': ?instance.driverKind,
  'unitPrice': ?instance.unitPrice,
  'unitPriceSecond': ?instance.unitPriceSecond,
  'driverUnit': ?_$DriverUnitEnumMap[instance.driverUnit],
};

const _$DriverUnitEnumMap = {
  DriverUnit.stitch: 'stitch',
  DriverUnit.perStitch: 'per_stitch',
  DriverUnit.per100Stitches: 'per_100_stitches',
  DriverUnit.per1000Stitches: 'per_1000_stitches',
  DriverUnit.printArea: 'print_area',
  DriverUnit.perArea: 'per_area',
  DriverUnit.perColor: 'per_color',
  DriverUnit.perPosition: 'per_position',
  DriverUnit.unknown: '__unknown__',
};

Map<String, dynamic> _$PriceListDifficultyFormToJson(
  PriceListDifficultyForm instance,
) => <String, dynamic>{
  'level': _$OrderDifficultyLevelEnumMap[instance.level]!,
  'surcharge': ?instance.surcharge,
};

const _$OrderDifficultyLevelEnumMap = {
  OrderDifficultyLevel.normal: 'normal',
  OrderDifficultyLevel.hard: 'hard',
  OrderDifficultyLevel.veryHard: 'very_hard',
  OrderDifficultyLevel.unknown: '__unknown__',
};

Map<String, dynamic> _$PriceListOptionFormToJson(
  PriceListOptionForm instance,
) => <String, dynamic>{
  'materialId': instance.materialId,
  'sku': instance.sku,
  'name': instance.name,
  'surcharge': ?instance.surcharge,
};

Map<String, dynamic> _$PriceListPositionFormToJson(
  PriceListPositionForm instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'printPosition': instance.printPosition,
  'sku': instance.sku,
  'productName': instance.productName,
  'unitPrice': ?instance.unitPrice,
};

Map<String, dynamic> _$PriceListFormStateToJson(PriceListFormState instance) =>
    <String, dynamic>{
      'blanks': instance.blanks.map((e) => e.toJson()).toList(),
      'driverRates': instance.driverRates.map((e) => e.toJson()).toList(),
      'difficulty': instance.difficulty.map((e) => e.toJson()).toList(),
      'options': instance.options.map((e) => e.toJson()).toList(),
      'positions': instance.positions.map((e) => e.toJson()).toList(),
    };

Map<String, dynamic> _$PriceListBlankFormOutputToJson(
  PriceListBlankFormOutput instance,
) => <String, dynamic>{
  'productVariantId': instance.productVariantId,
  'sku': instance.sku,
  'name': instance.name,
  'unitPrice': instance.unitPrice,
};

Map<String, dynamic> _$PriceListDriverRateFormOutputToJson(
  PriceListDriverRateFormOutput instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'technologyName': instance.technologyName,
  'driverKind': ?instance.driverKind,
  'unitPrice': instance.unitPrice,
  'unitPriceSecond': ?instance.unitPriceSecond,
  'driverUnit': _$DriverUnitEnumMap[instance.driverUnit]!,
};

Map<String, dynamic> _$PriceListOptionFormOutputToJson(
  PriceListOptionFormOutput instance,
) => <String, dynamic>{
  'materialId': instance.materialId,
  'sku': instance.sku,
  'name': instance.name,
  'surcharge': instance.surcharge,
};

Map<String, dynamic> _$PriceListPositionFormOutputToJson(
  PriceListPositionFormOutput instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'printPosition': instance.printPosition,
  'sku': instance.sku,
  'productName': instance.productName,
  'unitPrice': instance.unitPrice,
};

Map<String, dynamic> _$PriceListFormOutputToJson(
  PriceListFormOutput instance,
) => <String, dynamic>{
  'blanks': instance.blanks.map((e) => e.toJson()).toList(),
  'driverRates': instance.driverRates.map((e) => e.toJson()).toList(),
  'difficulty': instance.difficulty.map((e) => e.toJson()).toList(),
  'options': instance.options.map((e) => e.toJson()).toList(),
  'positions': instance.positions.map((e) => e.toJson()).toList(),
};
