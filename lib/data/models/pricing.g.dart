// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pricing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PriceListVersion _$PriceListVersionFromJson(Map<String, dynamic> json) =>
    PriceListVersion(
      id: json['id'] as String,
      sellerId: json['sellerId'] as String,
      version: (json['version'] as num).toInt(),
      effectiveFrom: json['effectiveFrom'] as String,
      effectiveTo: json['effectiveTo'] as String?,
      isActive: json['isActive'] as bool,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$PriceListVersionToJson(PriceListVersion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sellerId': instance.sellerId,
      'version': instance.version,
      'effectiveFrom': instance.effectiveFrom,
      'effectiveTo': ?instance.effectiveTo,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt,
    };

PriceListBlank _$PriceListBlankFromJson(Map<String, dynamic> json) =>
    PriceListBlank(
      productVariantId: json['productVariantId'] as String,
      variantSku: json['variantSku'] as String,
      variantName: json['variantName'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      unitPrice: json['unitPrice'] as Money,
    );

Map<String, dynamic> _$PriceListBlankToJson(PriceListBlank instance) =>
    <String, dynamic>{
      'productVariantId': instance.productVariantId,
      'variantSku': instance.variantSku,
      'variantName': instance.variantName,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'unitPrice': instance.unitPrice,
    };

PriceListDriverRate _$PriceListDriverRateFromJson(Map<String, dynamic> json) =>
    PriceListDriverRate(
      technologyId: json['technologyId'] as String,
      technologyCode: json['technologyCode'] as String,
      technologyName: json['technologyName'] as String,
      driverKind: json['driverKind'] as String?,
      unitPrice: json['unitPrice'] as Money,
      unitPriceSecond: json['unitPriceSecond'] as Money?,
      driverUnit: $enumDecodeNullable(
        _$DriverUnitEnumMap,
        json['driverUnit'],
        unknownValue: DriverUnit.unknown,
      ),
    );

Map<String, dynamic> _$PriceListDriverRateToJson(
  PriceListDriverRate instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'technologyCode': instance.technologyCode,
  'technologyName': instance.technologyName,
  'driverKind': ?instance.driverKind,
  'unitPrice': instance.unitPrice,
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

PriceListDifficulty _$PriceListDifficultyFromJson(Map<String, dynamic> json) =>
    PriceListDifficulty(
      level: $enumDecode(
        _$OrderDifficultyLevelEnumMap,
        json['level'],
        unknownValue: OrderDifficultyLevel.unknown,
      ),
      surcharge: json['surcharge'] as Money,
    );

Map<String, dynamic> _$PriceListDifficultyToJson(
  PriceListDifficulty instance,
) => <String, dynamic>{
  'level': _$OrderDifficultyLevelEnumMap[instance.level]!,
  'surcharge': instance.surcharge,
};

const _$OrderDifficultyLevelEnumMap = {
  OrderDifficultyLevel.normal: 'normal',
  OrderDifficultyLevel.hard: 'hard',
  OrderDifficultyLevel.veryHard: 'very_hard',
  OrderDifficultyLevel.unknown: '__unknown__',
};

PriceListOption _$PriceListOptionFromJson(Map<String, dynamic> json) =>
    PriceListOption(
      materialId: json['materialId'] as String,
      materialSku: json['materialSku'] as String,
      materialName: json['materialName'] as String,
      uom: json['uom'] as String,
      surcharge: json['surcharge'] as Money,
    );

Map<String, dynamic> _$PriceListOptionToJson(PriceListOption instance) =>
    <String, dynamic>{
      'materialId': instance.materialId,
      'materialSku': instance.materialSku,
      'materialName': instance.materialName,
      'uom': instance.uom,
      'surcharge': instance.surcharge,
    };

PriceListPosition _$PriceListPositionFromJson(Map<String, dynamic> json) =>
    PriceListPosition(
      productId: json['productId'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      printPosition: json['printPosition'] as String,
      unitPrice: json['unitPrice'] as Money,
    );

Map<String, dynamic> _$PriceListPositionToJson(PriceListPosition instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'printPosition': instance.printPosition,
      'unitPrice': instance.unitPrice,
    };

PriceList _$PriceListFromJson(Map<String, dynamic> json) => PriceList(
  list: json['list'] == null
      ? null
      : PriceListVersion.fromJson(json['list'] as Map<String, dynamic>),
  blanks: (json['blanks'] as List<dynamic>)
      .map((e) => PriceListBlank.fromJson(e as Map<String, dynamic>))
      .toList(),
  driverRates: (json['driverRates'] as List<dynamic>)
      .map((e) => PriceListDriverRate.fromJson(e as Map<String, dynamic>))
      .toList(),
  difficulty: (json['difficulty'] as List<dynamic>)
      .map((e) => PriceListDifficulty.fromJson(e as Map<String, dynamic>))
      .toList(),
  options: (json['options'] as List<dynamic>)
      .map((e) => PriceListOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  positions: (json['positions'] as List<dynamic>)
      .map((e) => PriceListPosition.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PriceListToJson(PriceList instance) => <String, dynamic>{
  'list': ?instance.list?.toJson(),
  'blanks': instance.blanks.map((e) => e.toJson()).toList(),
  'driverRates': instance.driverRates.map((e) => e.toJson()).toList(),
  'difficulty': instance.difficulty.map((e) => e.toJson()).toList(),
  'options': instance.options.map((e) => e.toJson()).toList(),
  'positions': instance.positions.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$SavePriceListInputBlankToJson(
  SavePriceListInputBlank instance,
) => <String, dynamic>{
  'productVariantId': instance.productVariantId,
  'unitPrice': instance.unitPrice,
};

Map<String, dynamic> _$SavePriceListInputDriverRateToJson(
  SavePriceListInputDriverRate instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'unitPrice': instance.unitPrice,
  'unitPriceSecond': ?instance.unitPriceSecond,
  'driverUnit': _$DriverUnitEnumMap[instance.driverUnit]!,
};

Map<String, dynamic> _$SavePriceListInputDifficultyToJson(
  SavePriceListInputDifficulty instance,
) => <String, dynamic>{
  'level': _$OrderDifficultyLevelEnumMap[instance.level]!,
  'surcharge': instance.surcharge,
};

Map<String, dynamic> _$SavePriceListInputOptionToJson(
  SavePriceListInputOption instance,
) => <String, dynamic>{
  'materialId': instance.materialId,
  'surcharge': instance.surcharge,
};

Map<String, dynamic> _$SavePriceListInputPositionToJson(
  SavePriceListInputPosition instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'printPosition': instance.printPosition,
  'unitPrice': instance.unitPrice,
};

Map<String, dynamic> _$SavePriceListInputToJson(SavePriceListInput instance) =>
    <String, dynamic>{
      'blanks': instance.blanks.map((e) => e.toJson()).toList(),
      'driverRates': instance.driverRates.map((e) => e.toJson()).toList(),
      'difficulty': instance.difficulty.map((e) => e.toJson()).toList(),
      'options': instance.options.map((e) => e.toJson()).toList(),
      'positions': instance.positions.map((e) => e.toJson()).toList(),
    };

PositionRate _$PositionRateFromJson(Map<String, dynamic> json) => PositionRate(
  id: json['id'] as String,
  productId: json['productId'] as String,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  printPosition: json['printPosition'] as String,
  technologyId: json['technologyId'] as String,
  technologyCode: json['technologyCode'] as String,
  technologyName: json['technologyName'] as String,
  driverKind: $enumDecodeNullable(
    _$TechnologyDriverKindEnumMap,
    json['driverKind'],
    unknownValue: TechnologyDriverKind.unknown,
  ),
  processingPriceFirst: json['processingPriceFirst'] as Money,
  processingPriceSecond: json['processingPriceSecond'] as Money,
  normCostPriceFirst: json['normCostPriceFirst'] as Money,
  normCostPriceSecond: json['normCostPriceSecond'] as Money,
  effectiveFrom: json['effectiveFrom'] as String,
  effectiveTo: json['effectiveTo'] as String?,
  createdBy: json['createdBy'] as String?,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$PositionRateToJson(PositionRate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'printPosition': instance.printPosition,
      'technologyId': instance.technologyId,
      'technologyCode': instance.technologyCode,
      'technologyName': instance.technologyName,
      'driverKind': ?_$TechnologyDriverKindEnumMap[instance.driverKind],
      'processingPriceFirst': instance.processingPriceFirst,
      'processingPriceSecond': instance.processingPriceSecond,
      'normCostPriceFirst': instance.normCostPriceFirst,
      'normCostPriceSecond': instance.normCostPriceSecond,
      'effectiveFrom': instance.effectiveFrom,
      'effectiveTo': ?instance.effectiveTo,
      'createdBy': ?instance.createdBy,
      'createdAt': instance.createdAt,
    };

const _$TechnologyDriverKindEnumMap = {
  TechnologyDriverKind.stitchCount: 'stitch_count',
  TechnologyDriverKind.printArea: 'print_area',
  TechnologyDriverKind.colorCount: 'color_count',
  TechnologyDriverKind.positionCount: 'position_count',
  TechnologyDriverKind.unknown: '__unknown__',
};

Map<String, dynamic> _$PositionRateSearchParamsToJson(
  PositionRateSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'productId': ?instance.productId,
  'printPosition': ?instance.printPosition,
  'technologyId': ?instance.technologyId,
  'asOf': ?instance.asOf,
  'orderBy': ?instance.orderBy,
};

Map<String, dynamic> _$CreatePositionRateInputToJson(
  CreatePositionRateInput instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'printPosition': instance.printPosition,
  'technologyId': instance.technologyId,
  'processingPriceFirst': instance.processingPriceFirst,
  'processingPriceSecond': instance.processingPriceSecond,
  'normCostPriceFirst': instance.normCostPriceFirst,
  'normCostPriceSecond': instance.normCostPriceSecond,
  'effectiveFrom': ?instance.effectiveFrom,
};

const _$PositionRateOrderByEnumMap = {
  PositionRateOrderBy.productSku: 'productSku',
  PositionRateOrderBy.printPosition: 'printPosition',
  PositionRateOrderBy.technologyCode: 'technologyCode',
  PositionRateOrderBy.effectiveFrom: 'effectiveFrom',
  PositionRateOrderBy.processingPriceFirst: 'processingPriceFirst',
  PositionRateOrderBy.normCostPriceFirst: 'normCostPriceFirst',
};
