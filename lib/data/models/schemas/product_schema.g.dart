// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ProductOptionInputToJson(ProductOptionInput instance) =>
    <String, dynamic>{
      'code': ?instance.code,
      'name': instance.name,
      'values': instance.values,
    };

Map<String, dynamic> _$ProductPrintPositionInputToJson(
  ProductPrintPositionInput instance,
) => <String, dynamic>{
  'printPosition': instance.printPosition,
  'technologyId': instance.technologyId,
  'isOversizeDefault': ?instance.isOversizeDefault,
};

Map<String, dynamic> _$UpdateProductPositionConfigInputToJson(
  UpdateProductPositionConfigInput instance,
) => <String, dynamic>{
  'mockupUrl': instance.mockupUrl,
  'productionFileUrl': instance.productionFileUrl,
  'stitchCount': instance.stitchCount,
  'colorCount': instance.colorCount,
  'note': instance.note,
  'isOversizeDefault': ?instance.isOversizeDefault,
};

Map<String, dynamic> _$CreateProductInputToJson(
  CreateProductInput instance,
) => <String, dynamic>{
  'sku': instance.sku,
  'name': instance.name,
  'imageUrls': ?instance.imageUrls,
  'description': ?instance.description,
  'options': ?instance.options?.map((e) => e.toJson()).toList(),
  'categoryIds': instance.categoryIds,
  'printPositions': ?instance.printPositions?.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$UpdateProductInputToJson(UpdateProductInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'imageUrls': ?instance.imageUrls,
      'description': ?instance.description,
    };

Map<String, dynamic> _$SetProductCategoriesInputToJson(
  SetProductCategoriesInput instance,
) => <String, dynamic>{'categoryIds': instance.categoryIds};

Map<String, dynamic> _$AddProductOptionValueInputToJson(
  AddProductOptionValueInput instance,
) => <String, dynamic>{'value': instance.value};

Map<String, dynamic> _$UpdateProductVariantInputToJson(
  UpdateProductVariantInput instance,
) => <String, dynamic>{
  'variantSku': instance.variantSku,
  'weight': instance.weight,
  'length': instance.length,
  'width': instance.width,
  'height': instance.height,
  'gangsheetWidthPx': ?instance.gangsheetWidthPx,
  'gangsheetHeightPx': ?instance.gangsheetHeightPx,
  'gangsheetConfigSource':
      ?_$GangSheetConfigSourceEnumMap[instance.gangsheetConfigSource],
  'gangsheetRuleCode': ?instance.gangsheetRuleCode,
  'isOversizeDefault': ?instance.isOversizeDefault,
};

const _$GangSheetConfigSourceEnumMap = {
  GangSheetConfigSource.legacy: 'legacy',
  GangSheetConfigSource.recommended: 'recommended',
  GangSheetConfigSource.custom: 'custom',
  GangSheetConfigSource.unknown: '__unknown__',
};

Map<String, dynamic> _$UpdateProductVariantsInputItemToJson(
  UpdateProductVariantsInputItem instance,
) => <String, dynamic>{
  'variantSku': instance.variantSku,
  'weight': instance.weight,
  'length': instance.length,
  'width': instance.width,
  'height': instance.height,
  'gangsheetWidthPx': ?instance.gangsheetWidthPx,
  'gangsheetHeightPx': ?instance.gangsheetHeightPx,
  'gangsheetConfigSource':
      ?_$GangSheetConfigSourceEnumMap[instance.gangsheetConfigSource],
  'gangsheetRuleCode': ?instance.gangsheetRuleCode,
  'isOversizeDefault': ?instance.isOversizeDefault,
  'variantId': instance.variantId,
};

Map<String, dynamic> _$UpdateProductVariantsInputToJson(
  UpdateProductVariantsInput instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

Map<String, dynamic> _$SetProductVariantsStatusInputToJson(
  SetProductVariantsStatusInput instance,
) => <String, dynamic>{
  'variantIds': instance.variantIds,
  'isActive': instance.isActive,
};

Map<String, dynamic> _$SetProductsStatusInputToJson(
  SetProductsStatusInput instance,
) => <String, dynamic>{
  'productIds': instance.productIds,
  'isActive': instance.isActive,
};
