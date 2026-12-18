// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_import.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WarehouseImportPreviewLine _$WarehouseImportPreviewLineFromJson(
  Map<String, dynamic> json,
) => WarehouseImportPreviewLine(
  rowNumber: (json['rowNumber'] as num).toInt(),
  sku: json['sku'] as String,
  quantity: (json['quantity'] as num?)?.toInt(),
  unitCostMinor: json['unitCostMinor'] as String?,
  itemKind: $enumDecode(
    _$WarehouseImportItemKindEnumMap,
    json['itemKind'],
    unknownValue: WarehouseImportItemKind.unknown,
  ),
  itemId: json['itemId'] as String?,
  name: json['name'] as String?,
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  variantLabel: json['variantLabel'] as String?,
  availableQty: (json['availableQty'] as num?)?.toInt(),
  errors: (json['errors'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$WarehouseImportPreviewLineToJson(
  WarehouseImportPreviewLine instance,
) => <String, dynamic>{
  'rowNumber': instance.rowNumber,
  'sku': instance.sku,
  'quantity': ?instance.quantity,
  'unitCostMinor': ?instance.unitCostMinor,
  'itemKind': _$WarehouseImportItemKindEnumMap[instance.itemKind]!,
  'itemId': ?instance.itemId,
  'name': ?instance.name,
  'productId': ?instance.productId,
  'productName': ?instance.productName,
  'variantLabel': ?instance.variantLabel,
  'availableQty': ?instance.availableQty,
  'errors': instance.errors,
};

const _$WarehouseImportItemKindEnumMap = {
  WarehouseImportItemKind.productVariant: 'product_variant',
  WarehouseImportItemKind.material: 'material',
  WarehouseImportItemKind.unknown: '__unknown__',
};

WarehouseImportPreview _$WarehouseImportPreviewFromJson(
  Map<String, dynamic> json,
) => WarehouseImportPreview(
  fileName: json['fileName'] as String,
  totalRows: (json['totalRows'] as num).toInt(),
  validRows: (json['validRows'] as num).toInt(),
  errorCount: (json['errorCount'] as num).toInt(),
  fileErrors: (json['fileErrors'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  currencyMinorUnits: (json['currencyMinorUnits'] as num).toInt(),
  rows: (json['rows'] as List<dynamic>)
      .map(
        (e) => WarehouseImportPreviewLine.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$WarehouseImportPreviewToJson(
  WarehouseImportPreview instance,
) => <String, dynamic>{
  'fileName': instance.fileName,
  'totalRows': instance.totalRows,
  'validRows': instance.validRows,
  'errorCount': instance.errorCount,
  'fileErrors': instance.fileErrors,
  'currencyMinorUnits': instance.currencyMinorUnits,
  'rows': instance.rows.map((e) => e.toJson()).toList(),
};

const _$WarehouseImportKindEnumMap = {
  WarehouseImportKind.receiptDraft: 'receipt-draft',
  WarehouseImportKind.issue: 'issue',
  WarehouseImportKind.disposal: 'disposal',
};
