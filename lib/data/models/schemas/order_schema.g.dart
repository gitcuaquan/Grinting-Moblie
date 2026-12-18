// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateOrderDesignForm _$CreateOrderDesignFormFromJson(
  Map<String, dynamic> json,
) => CreateOrderDesignForm(
  key: json['key'] as String,
  printPosition: json['printPosition'] as String,
  isPrintOversize: json['isPrintOversize'] as bool?,
  driverQty: (json['driverQty'] as num?)?.toDouble(),
  mockupImage: json['mockupImage'] as String,
  embroideryImage: json['embroideryImage'] as String?,
  designImage: json['designImage'] as String?,
  stitchCount: (json['stitchCount'] as num?)?.toInt(),
  colorCount: (json['colorCount'] as num?)?.toInt(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$CreateOrderDesignFormToJson(
  CreateOrderDesignForm instance,
) => <String, dynamic>{
  'key': instance.key,
  'printPosition': instance.printPosition,
  'isPrintOversize': ?instance.isPrintOversize,
  'driverQty': ?instance.driverQty,
  'mockupImage': instance.mockupImage,
  'embroideryImage': ?instance.embroideryImage,
  'designImage': ?instance.designImage,
  'stitchCount': ?instance.stitchCount,
  'colorCount': ?instance.colorCount,
  'note': ?instance.note,
};

CreateOrderItemForm _$CreateOrderItemFormFromJson(Map<String, dynamic> json) =>
    CreateOrderItemForm(
      key: json['key'] as String,
      productId: json['productId'] as String,
      driverKind: $enumDecodeNullable(
        _$TechnologyDriverKindEnumMap,
        json['driverKind'],
        unknownValue: TechnologyDriverKind.unknown,
      ),
      productVariantId: json['productVariantId'] as String,
      technologyId: json['technologyId'] as String,
      workflowId: json['workflowId'] as String?,
      technology: json['technology'] as String,
      quantity: (json['quantity'] as num).toInt(),
      difficultyLevel: $enumDecodeNullable(
        _$OrderDifficultyLevelEnumMap,
        json['difficultyLevel'],
        unknownValue: OrderDifficultyLevel.unknown,
      ),
      optionMaterialIds: (json['optionMaterialIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      itemNote: json['itemNote'] as String?,
      designNote: json['designNote'] as String?,
      adminNote: json['adminNote'] as String?,
      designs: (json['designs'] as List<dynamic>)
          .map((e) => CreateOrderDesignForm.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreateOrderItemFormToJson(
  CreateOrderItemForm instance,
) => <String, dynamic>{
  'key': instance.key,
  'productId': instance.productId,
  'driverKind': ?_$TechnologyDriverKindEnumMap[instance.driverKind],
  'productVariantId': instance.productVariantId,
  'technologyId': instance.technologyId,
  'workflowId': ?instance.workflowId,
  'technology': instance.technology,
  'quantity': instance.quantity,
  'difficultyLevel': ?_$OrderDifficultyLevelEnumMap[instance.difficultyLevel],
  'optionMaterialIds': ?instance.optionMaterialIds,
  'itemNote': ?instance.itemNote,
  'designNote': ?instance.designNote,
  'adminNote': ?instance.adminNote,
  'designs': instance.designs.map((e) => e.toJson()).toList(),
};

const _$TechnologyDriverKindEnumMap = {
  TechnologyDriverKind.stitchCount: 'stitch_count',
  TechnologyDriverKind.printArea: 'print_area',
  TechnologyDriverKind.colorCount: 'color_count',
  TechnologyDriverKind.positionCount: 'position_count',
  TechnologyDriverKind.unknown: '__unknown__',
};

const _$OrderDifficultyLevelEnumMap = {
  OrderDifficultyLevel.normal: 'normal',
  OrderDifficultyLevel.hard: 'hard',
  OrderDifficultyLevel.veryHard: 'very_hard',
  OrderDifficultyLevel.unknown: '__unknown__',
};

CreateOrderForm _$CreateOrderFormFromJson(Map<String, dynamic> json) =>
    CreateOrderForm(
      sellerId: json['sellerId'] as String,
      orderNumber: json['orderNumber'] as String,
      orderNote: json['orderNote'] as String?,
      shipName: json['shipName'] as String?,
      shipPhone: json['shipPhone'] as String?,
      shipAddress1: json['shipAddress1'] as String,
      shipAddress2: json['shipAddress2'] as String?,
      shipProvince: json['shipProvince'] as String?,
      shipCity: json['shipCity'] as String?,
      shipCountryCode: json['shipCountryCode'] as String?,
      shipPostalCode: json['shipPostalCode'] as String?,
      shipEmail: json['shipEmail'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((e) => CreateOrderItemForm.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreateOrderFormToJson(CreateOrderForm instance) =>
    <String, dynamic>{
      'sellerId': instance.sellerId,
      'orderNumber': instance.orderNumber,
      'orderNote': ?instance.orderNote,
      'shipName': ?instance.shipName,
      'shipPhone': ?instance.shipPhone,
      'shipAddress1': instance.shipAddress1,
      'shipAddress2': ?instance.shipAddress2,
      'shipProvince': ?instance.shipProvince,
      'shipCity': ?instance.shipCity,
      'shipCountryCode': ?instance.shipCountryCode,
      'shipPostalCode': ?instance.shipPostalCode,
      'shipEmail': ?instance.shipEmail,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };
