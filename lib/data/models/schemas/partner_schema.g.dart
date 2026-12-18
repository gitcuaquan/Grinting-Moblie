// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partner_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$PartnerOrderItemPositionToJson(
  PartnerOrderItemPosition instance,
) => <String, dynamic>{
  'printPosition': instance.printPosition,
  'driverQty': instance.driverQty,
};

Map<String, dynamic> _$PartnerOrderItemDesignToJson(
  PartnerOrderItemDesign instance,
) => <String, dynamic>{
  'designType': _$PartnerOrderDesignTypeEnumMap[instance.designType]!,
  'printPosition': instance.printPosition,
  'url': instance.url,
  'thumbUrl': ?instance.thumbUrl,
  'fileExt': ?instance.fileExt,
  'stitchCount': ?instance.stitchCount,
  'colorCount': ?instance.colorCount,
  'stitchSource': ?_$DriverQtySourceEnumMap[instance.stitchSource],
  'note': ?instance.note,
  'isPrintOversize': ?instance.isPrintOversize,
  'isRedesignManual': ?instance.isRedesignManual,
  'isRedesignSpecial': ?instance.isRedesignSpecial,
  'isRedesignCustomSize': ?instance.isRedesignCustomSize,
  'gangsheetWidthIn': ?instance.gangsheetWidthIn,
  'gangsheetHeightIn': ?instance.gangsheetHeightIn,
};

const _$PartnerOrderDesignTypeEnumMap = {
  PartnerOrderDesignType.mockup: 'mockup',
  PartnerOrderDesignType.design: 'design',
  PartnerOrderDesignType.embroidery: 'embroidery',
};

const _$DriverQtySourceEnumMap = {
  DriverQtySource.manual: 'manual',
  DriverQtySource.parsed: 'parsed',
  DriverQtySource.unknown: '__unknown__',
};

Map<String, dynamic> _$PartnerOrderItemPayloadToJson(
  PartnerOrderItemPayload instance,
) => <String, dynamic>{
  'itemId': ?instance.itemId,
  'itemID': ?instance.itemID,
  'externalItemId': ?instance.externalItemId,
  'sellerItemId': ?instance.sellerItemId,
  'productVariantId': ?instance.productVariantId,
  'variantSku': ?instance.variantSku,
  'technologyId': ?instance.technologyId,
  'technologyCode': ?instance.technologyCode,
  'workflowId': ?instance.workflowId,
  'quantity': instance.quantity,
  'difficultyLevel': ?_$OrderDifficultyLevelEnumMap[instance.difficultyLevel],
  'itemNote': ?instance.itemNote,
  'driverQtySource': ?_$DriverQtySourceEnumMap[instance.driverQtySource],
  'positions': ?instance.positions?.map((e) => e.toJson()).toList(),
  'optionMaterialIds': ?instance.optionMaterialIds,
  'designs': ?instance.designs?.map((e) => e.toJson()).toList(),
};

const _$OrderDifficultyLevelEnumMap = {
  OrderDifficultyLevel.normal: 'normal',
  OrderDifficultyLevel.hard: 'hard',
  OrderDifficultyLevel.veryHard: 'very_hard',
  OrderDifficultyLevel.unknown: '__unknown__',
};

Map<String, dynamic> _$PartnerOrderPayloadToJson(
  PartnerOrderPayload instance,
) => <String, dynamic>{
  'sellerId': ?instance.sellerId,
  'orderNumber': instance.orderNumber,
  'shipName': ?instance.shipName,
  'shipPhone': ?instance.shipPhone,
  'shipAddress1': ?instance.shipAddress1,
  'shipAddress2': ?instance.shipAddress2,
  'shipProvince': ?instance.shipProvince,
  'shipCity': ?instance.shipCity,
  'shipCountryCode': ?instance.shipCountryCode,
  'shipPostalCode': ?instance.shipPostalCode,
  'shipEmail': ?instance.shipEmail,
  'note': ?instance.note,
  'carrierName': ?instance.carrierName,
  'trackingNumber': ?instance.trackingNumber,
  'labelUrl': ?instance.labelUrl,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$PartnerCatalogQueryToJson(
  PartnerCatalogQuery instance,
) => <String, dynamic>{
  'keyword': ?instance.keyword,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};
