// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductResponse _$ProductResponseFromJson(Map<String, dynamic> json) =>
    ProductResponse(
      id: json['id'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      slugName: json['slugName'] as String,
      imageUrls: (json['imageUrls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      description: json['description'] as String?,
      isActive: json['isActive'] as bool,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$ProductResponseToJson(ProductResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sku': instance.sku,
      'name': instance.name,
      'slugName': instance.slugName,
      'imageUrls': instance.imageUrls,
      'description': ?instance.description,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

ProductOptionResponse _$ProductOptionResponseFromJson(
  Map<String, dynamic> json,
) => ProductOptionResponse(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  values: (json['values'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$ProductOptionResponseToJson(
  ProductOptionResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'sortOrder': instance.sortOrder,
  'values': instance.values,
};

ProductVariantResponse _$ProductVariantResponseFromJson(
  Map<String, dynamic> json,
) => ProductVariantResponse(
  id: json['id'] as String,
  productId: json['productId'] as String,
  name: json['name'] as String?,
  variantSku: json['variantSku'] as String?,
  skuLocked: json['skuLocked'] as bool,
  qrPayload: json['qrPayload'] as String,
  isActive: json['isActive'] as bool,
  isOversizeDefault: json['isOversizeDefault'] as bool,
  optionValues: Map<String, String>.from(json['optionValues'] as Map),
  weight: (json['weight'] as num?)?.toDouble(),
  length: (json['length'] as num?)?.toDouble(),
  width: (json['width'] as num?)?.toDouble(),
  height: (json['height'] as num?)?.toDouble(),
  gangsheetWidthPx: (json['gangsheetWidthPx'] as num?)?.toInt(),
  gangsheetHeightPx: (json['gangsheetHeightPx'] as num?)?.toInt(),
  gangsheetConfigSource: $enumDecode(
    _$GangSheetConfigSourceEnumMap,
    json['gangsheetConfigSource'],
    unknownValue: GangSheetConfigSource.unknown,
  ),
  gangsheetRuleCode: json['gangsheetRuleCode'] as String?,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$ProductVariantResponseToJson(
  ProductVariantResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'productId': instance.productId,
  'name': ?instance.name,
  'variantSku': ?instance.variantSku,
  'skuLocked': instance.skuLocked,
  'qrPayload': instance.qrPayload,
  'isActive': instance.isActive,
  'isOversizeDefault': instance.isOversizeDefault,
  'optionValues': instance.optionValues,
  'weight': ?instance.weight,
  'length': ?instance.length,
  'width': ?instance.width,
  'height': ?instance.height,
  'gangsheetWidthPx': ?instance.gangsheetWidthPx,
  'gangsheetHeightPx': ?instance.gangsheetHeightPx,
  'gangsheetConfigSource':
      _$GangSheetConfigSourceEnumMap[instance.gangsheetConfigSource]!,
  'gangsheetRuleCode': ?instance.gangsheetRuleCode,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

const _$GangSheetConfigSourceEnumMap = {
  GangSheetConfigSource.legacy: 'legacy',
  GangSheetConfigSource.recommended: 'recommended',
  GangSheetConfigSource.custom: 'custom',
  GangSheetConfigSource.unknown: '__unknown__',
};

VariantStock _$VariantStockFromJson(Map<String, dynamic> json) => VariantStock(
  qty: (json['qty'] as num).toInt(),
  reservedQty: (json['reservedQty'] as num).toInt(),
  availableQty: (json['availableQty'] as num).toInt(),
  avgCost: json['avgCost'] as Money?,
  value: json['value'] as Money?,
  asOf: json['asOf'] as String?,
  hasLedger: json['hasLedger'] as bool,
);

Map<String, dynamic> _$VariantStockToJson(VariantStock instance) =>
    <String, dynamic>{
      'qty': instance.qty,
      'reservedQty': instance.reservedQty,
      'availableQty': instance.availableQty,
      'avgCost': ?instance.avgCost,
      'value': ?instance.value,
      'asOf': ?instance.asOf,
      'hasLedger': instance.hasLedger,
    };

ProductVariantWithStock _$ProductVariantWithStockFromJson(
  Map<String, dynamic> json,
) => ProductVariantWithStock(
  id: json['id'] as String,
  productId: json['productId'] as String,
  name: json['name'] as String?,
  variantSku: json['variantSku'] as String?,
  skuLocked: json['skuLocked'] as bool,
  qrPayload: json['qrPayload'] as String,
  isActive: json['isActive'] as bool,
  isOversizeDefault: json['isOversizeDefault'] as bool,
  optionValues: Map<String, String>.from(json['optionValues'] as Map),
  weight: (json['weight'] as num?)?.toDouble(),
  length: (json['length'] as num?)?.toDouble(),
  width: (json['width'] as num?)?.toDouble(),
  height: (json['height'] as num?)?.toDouble(),
  gangsheetWidthPx: (json['gangsheetWidthPx'] as num?)?.toInt(),
  gangsheetHeightPx: (json['gangsheetHeightPx'] as num?)?.toInt(),
  gangsheetConfigSource: $enumDecode(
    _$GangSheetConfigSourceEnumMap,
    json['gangsheetConfigSource'],
    unknownValue: GangSheetConfigSource.unknown,
  ),
  gangsheetRuleCode: json['gangsheetRuleCode'] as String?,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  stock: json['stock'] == null
      ? null
      : VariantStock.fromJson(json['stock'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductVariantWithStockToJson(
  ProductVariantWithStock instance,
) => <String, dynamic>{
  'id': instance.id,
  'productId': instance.productId,
  'name': ?instance.name,
  'variantSku': ?instance.variantSku,
  'skuLocked': instance.skuLocked,
  'qrPayload': instance.qrPayload,
  'isActive': instance.isActive,
  'isOversizeDefault': instance.isOversizeDefault,
  'optionValues': instance.optionValues,
  'weight': ?instance.weight,
  'length': ?instance.length,
  'width': ?instance.width,
  'height': ?instance.height,
  'gangsheetWidthPx': ?instance.gangsheetWidthPx,
  'gangsheetHeightPx': ?instance.gangsheetHeightPx,
  'gangsheetConfigSource':
      _$GangSheetConfigSourceEnumMap[instance.gangsheetConfigSource]!,
  'gangsheetRuleCode': ?instance.gangsheetRuleCode,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'stock': ?instance.stock?.toJson(),
};

ProductDetailResponse _$ProductDetailResponseFromJson(
  Map<String, dynamic> json,
) => ProductDetailResponse(
  id: json['id'] as String,
  sku: json['sku'] as String,
  name: json['name'] as String,
  slugName: json['slugName'] as String,
  imageUrls: (json['imageUrls'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  description: json['description'] as String?,
  isActive: json['isActive'] as bool,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  options: (json['options'] as List<dynamic>?)
      ?.map((e) => ProductOptionResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
  variants: (json['variants'] as List<dynamic>?)
      ?.map((e) => ProductVariantWithStock.fromJson(e as Map<String, dynamic>))
      .toList(),
  categories: (json['categories'] as List<dynamic>?)
      ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductDetailResponseToJson(
  ProductDetailResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'sku': instance.sku,
  'name': instance.name,
  'slugName': instance.slugName,
  'imageUrls': instance.imageUrls,
  'description': ?instance.description,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'options': ?instance.options?.map((e) => e.toJson()).toList(),
  'variants': ?instance.variants?.map((e) => e.toJson()).toList(),
  'categories': ?instance.categories?.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$ProductSearchParamsToJson(
  ProductSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'keyword': ?instance.keyword,
  'fields': ?instance.fields,
  'orderBy': ?instance.orderBy,
  'categoryId': ?instance.categoryId,
  'isActive': ?instance.isActive,
};

ProductPrintPosition _$ProductPrintPositionFromJson(
  Map<String, dynamic> json,
) => ProductPrintPosition(
  id: json['id'] as String,
  printPosition: json['printPosition'] as String,
  technologyId: json['technologyId'] as String,
  technologyCode: json['technologyCode'] as String,
  technologyName: json['technologyName'] as String,
  driverKind: $enumDecodeNullable(
    _$TechnologyDriverKindEnumMap,
    json['driverKind'],
    unknownValue: TechnologyDriverKind.unknown,
  ),
  isEnabledInWorkshop: json['isEnabledInWorkshop'] as bool,
  isOversizeDefault: json['isOversizeDefault'] as bool,
  sortOrder: (json['sortOrder'] as num).toInt(),
  mockupUrl: json['mockupUrl'] as String?,
  productionFileUrl: json['productionFileUrl'] as String?,
  stitchCount: (json['stitchCount'] as num?)?.toInt(),
  colorCount: (json['colorCount'] as num?)?.toInt(),
  note: json['note'] as String?,
  isInUse: json['isInUse'] as bool?,
);

Map<String, dynamic> _$ProductPrintPositionToJson(
  ProductPrintPosition instance,
) => <String, dynamic>{
  'id': instance.id,
  'printPosition': instance.printPosition,
  'technologyId': instance.technologyId,
  'technologyCode': instance.technologyCode,
  'technologyName': instance.technologyName,
  'driverKind': ?_$TechnologyDriverKindEnumMap[instance.driverKind],
  'isEnabledInWorkshop': instance.isEnabledInWorkshop,
  'isOversizeDefault': instance.isOversizeDefault,
  'sortOrder': instance.sortOrder,
  'mockupUrl': ?instance.mockupUrl,
  'productionFileUrl': ?instance.productionFileUrl,
  'stitchCount': ?instance.stitchCount,
  'colorCount': ?instance.colorCount,
  'note': ?instance.note,
  'isInUse': ?instance.isInUse,
};

const _$TechnologyDriverKindEnumMap = {
  TechnologyDriverKind.stitchCount: 'stitch_count',
  TechnologyDriverKind.printArea: 'print_area',
  TechnologyDriverKind.colorCount: 'color_count',
  TechnologyDriverKind.positionCount: 'position_count',
  TechnologyDriverKind.unknown: '__unknown__',
};

ProductOrderReadiness _$ProductOrderReadinessFromJson(
  Map<String, dynamic> json,
) => ProductOrderReadiness(
  isReady: json['isReady'] as bool,
  positionCount: (json['positionCount'] as num).toInt(),
  enabledTechnologyCount: (json['enabledTechnologyCount'] as num).toInt(),
  missingReason: json['missingReason'] as String?,
  missingMessage: json['missingMessage'] as String?,
);

Map<String, dynamic> _$ProductOrderReadinessToJson(
  ProductOrderReadiness instance,
) => <String, dynamic>{
  'isReady': instance.isReady,
  'positionCount': instance.positionCount,
  'enabledTechnologyCount': instance.enabledTechnologyCount,
  'missingReason': ?instance.missingReason,
  'missingMessage': ?instance.missingMessage,
};

const _$ProductSortFieldEnumMap = {
  ProductSortField.sku: 'sku',
  ProductSortField.name: 'name',
  ProductSortField.isActive: 'isActive',
  ProductSortField.createdAt: 'createdAt',
  ProductSortField.updatedAt: 'updatedAt',
};

const _$ProductDetailIncludeEnumMap = {
  ProductDetailInclude.options: 'options',
  ProductDetailInclude.variants: 'variants',
  ProductDetailInclude.categories: 'categories',
};

const _$ProductOptionSortFieldEnumMap = {
  ProductOptionSortField.code: 'code',
  ProductOptionSortField.name: 'name',
  ProductOptionSortField.sortOrder: 'sortOrder',
  ProductOptionSortField.createdAt: 'createdAt',
  ProductOptionSortField.updatedAt: 'updatedAt',
};

const _$ProductVariantSortFieldEnumMap = {
  ProductVariantSortField.name: 'name',
  ProductVariantSortField.variantSku: 'variantSku',
  ProductVariantSortField.isActive: 'isActive',
  ProductVariantSortField.weight: 'weight',
  ProductVariantSortField.createdAt: 'createdAt',
  ProductVariantSortField.updatedAt: 'updatedAt',
};
