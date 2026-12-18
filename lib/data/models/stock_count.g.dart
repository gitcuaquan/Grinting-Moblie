// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockCount _$StockCountFromJson(Map<String, dynamic> json) => StockCount(
  id: json['id'] as String,
  period: json['period'] as String,
  countFrom: json['countFrom'] as String?,
  countTo: json['countTo'] as String?,
  status: json['status'] as StockCountStatus,
  openedByName: json['openedByName'] as String?,
  openedAt: json['openedAt'] as String,
  approvedByManagerName: json['approvedByManagerName'] as String?,
  approvedByAccountantName: json['approvedByAccountantName'] as String?,
  isAwaitingApproval: json['isAwaitingApproval'] as bool,
  closedByName: json['closedByName'] as String?,
  closedAt: json['closedAt'] as String?,
  lineCount: (json['lineCount'] as num).toInt(),
  countedLineCount: (json['countedLineCount'] as num).toInt(),
  varianceLineCount: (json['varianceLineCount'] as num).toInt(),
  remainingLineCount: (json['remainingLineCount'] as num).toInt(),
  adjustmentDocCode: json['adjustmentDocCode'] as String?,
);

Map<String, dynamic> _$StockCountToJson(StockCount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'period': instance.period,
      'countFrom': ?instance.countFrom,
      'countTo': ?instance.countTo,
      'status': instance.status,
      'openedByName': ?instance.openedByName,
      'openedAt': instance.openedAt,
      'approvedByManagerName': ?instance.approvedByManagerName,
      'approvedByAccountantName': ?instance.approvedByAccountantName,
      'isAwaitingApproval': instance.isAwaitingApproval,
      'closedByName': ?instance.closedByName,
      'closedAt': ?instance.closedAt,
      'lineCount': instance.lineCount,
      'countedLineCount': instance.countedLineCount,
      'varianceLineCount': instance.varianceLineCount,
      'remainingLineCount': instance.remainingLineCount,
      'adjustmentDocCode': ?instance.adjustmentDocCode,
    };

StockCountLine _$StockCountLineFromJson(Map<String, dynamic> json) =>
    StockCountLine(
      id: json['id'] as String,
      productVariantId: json['productVariantId'] as String?,
      materialId: json['materialId'] as String?,
      itemKind: $enumDecode(
        _$InventoryItemKindEnumMap,
        json['itemKind'],
        unknownValue: InventoryItemKind.unknown,
      ),
      itemSku: json['itemSku'] as String,
      itemName: json['itemName'] as String,
      uom: json['uom'] as String?,
      bookQty: (json['bookQty'] as num).toInt(),
      countedQty: (json['countedQty'] as num?)?.toInt(),
      variance: (json['variance'] as num?)?.toInt(),
      varianceReason: json['varianceReason'] as String?,
    );

Map<String, dynamic> _$StockCountLineToJson(StockCountLine instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productVariantId': ?instance.productVariantId,
      'materialId': ?instance.materialId,
      'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
      'itemSku': instance.itemSku,
      'itemName': instance.itemName,
      'uom': ?instance.uom,
      'bookQty': instance.bookQty,
      'countedQty': ?instance.countedQty,
      'variance': ?instance.variance,
      'varianceReason': ?instance.varianceReason,
    };

const _$InventoryItemKindEnumMap = {
  InventoryItemKind.productVariant: 'product_variant',
  InventoryItemKind.material: 'material',
  InventoryItemKind.unknown: '__unknown__',
};

StockCountDetail _$StockCountDetailFromJson(Map<String, dynamic> json) =>
    StockCountDetail(
      count: StockCount.fromJson(json['count'] as Map<String, dynamic>),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => StockCountLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StockCountDetailToJson(StockCountDetail instance) =>
    <String, dynamic>{
      'count': instance.count.toJson(),
      'lines': instance.lines.map((e) => e.toJson()).toList(),
    };

Map<String, dynamic> _$StockCountSearchParamsToJson(
  StockCountSearchParams instance,
) => <String, dynamic>{'status': ?instance.status, 'limit': ?instance.limit};

Map<String, dynamic> _$StockCountDetailParamsToJson(
  StockCountDetailParams instance,
) => <String, dynamic>{'onlyVariance': ?instance.onlyVariance};

Map<String, dynamic> _$StockCountEntryInputToJson(
  StockCountEntryInput instance,
) => <String, dynamic>{
  'lineId': instance.lineId,
  'countedQty': instance.countedQty,
  'reason': ?instance.reason,
};

Map<String, dynamic> _$StockCountEntriesInputToJson(
  StockCountEntriesInput instance,
) => <String, dynamic>{'lines': instance.lines.map((e) => e.toJson()).toList()};
