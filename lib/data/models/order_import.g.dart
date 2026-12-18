// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_import.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderImportMessage _$OrderImportMessageFromJson(Map<String, dynamic> json) =>
    OrderImportMessage(
      rowNumber: (json['rowNumber'] as num?)?.toInt(),
      field: json['field'] as String?,
      message: json['message'] as String,
      code: json['code'] as String?,
    );

Map<String, dynamic> _$OrderImportMessageToJson(OrderImportMessage instance) =>
    <String, dynamic>{
      'rowNumber': ?instance.rowNumber,
      'field': ?instance.field,
      'message': instance.message,
      'code': ?instance.code,
    };

OrderImportPosition _$OrderImportPositionFromJson(Map<String, dynamic> json) =>
    OrderImportPosition(
      printPosition: json['printPosition'] as String,
      technologyCode: json['technologyCode'] as String,
    );

Map<String, dynamic> _$OrderImportPositionToJson(
  OrderImportPosition instance,
) => <String, dynamic>{
  'printPosition': instance.printPosition,
  'technologyCode': instance.technologyCode,
};

OrderImportItem _$OrderImportItemFromJson(Map<String, dynamic> json) =>
    OrderImportItem(
      rowNumber: (json['rowNumber'] as num).toInt(),
      variantSku: json['variantSku'] as String,
      productName: json['productName'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
      positions: (json['positions'] as List<dynamic>)
          .map((e) => OrderImportPosition.fromJson(e as Map<String, dynamic>))
          .toList(),
      lineTotal: json['lineTotal'] as Money?,
    );

Map<String, dynamic> _$OrderImportItemToJson(OrderImportItem instance) =>
    <String, dynamic>{
      'rowNumber': instance.rowNumber,
      'variantSku': instance.variantSku,
      'productName': ?instance.productName,
      'quantity': ?instance.quantity,
      'positions': instance.positions.map((e) => e.toJson()).toList(),
      'lineTotal': ?instance.lineTotal,
    };

OrderImportBatchResponse _$OrderImportBatchResponseFromJson(
  Map<String, dynamic> json,
) => OrderImportBatchResponse(
  id: json['id'] as String,
  status: $enumDecode(
    _$OrderImportBatchStatusEnumMap,
    json['status'],
    unknownValue: OrderImportBatchStatus.unknown,
  ),
  fileName: json['fileName'] as String,
  totalRows: (json['totalRows'] as num?)?.toInt(),
);

Map<String, dynamic> _$OrderImportBatchResponseToJson(
  OrderImportBatchResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': _$OrderImportBatchStatusEnumMap[instance.status]!,
  'fileName': instance.fileName,
  'totalRows': ?instance.totalRows,
};

const _$OrderImportBatchStatusEnumMap = {
  OrderImportBatchStatus.queued: 'queued',
  OrderImportBatchStatus.validating: 'validating',
  OrderImportBatchStatus.ready: 'ready',
  OrderImportBatchStatus.processing: 'processing',
  OrderImportBatchStatus.completed: 'completed',
  OrderImportBatchStatus.failed: 'failed',
  OrderImportBatchStatus.cancelled: 'cancelled',
  OrderImportBatchStatus.unknown: '__unknown__',
};

OrderImportBatchProgress _$OrderImportBatchProgressFromJson(
  Map<String, dynamic> json,
) => OrderImportBatchProgress(
  id: json['id'] as String,
  status: $enumDecode(
    _$OrderImportBatchStatusEnumMap,
    json['status'],
    unknownValue: OrderImportBatchStatus.unknown,
  ),
  fileName: json['fileName'] as String,
  totalRows: (json['totalRows'] as num?)?.toInt(),
  sellerId: json['sellerId'] as String,
  totalOrders: (json['totalOrders'] as num).toInt(),
  processedOrders: (json['processedOrders'] as num).toInt(),
  successOrders: (json['successOrders'] as num).toInt(),
  failedOrders: (json['failedOrders'] as num).toInt(),
  remainingOrders: (json['remainingOrders'] as num).toInt(),
  errorCount: (json['errorCount'] as num).toInt(),
  warningCount: (json['warningCount'] as num).toInt(),
  startedAt: json['startedAt'] as String?,
  completedAt: json['completedAt'] as String?,
  lastError: json['lastError'] as String?,
  result: json['result'] == null
      ? null
      : OrderImportResult.fromJson(json['result'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OrderImportBatchProgressToJson(
  OrderImportBatchProgress instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': _$OrderImportBatchStatusEnumMap[instance.status]!,
  'fileName': instance.fileName,
  'totalRows': ?instance.totalRows,
  'sellerId': instance.sellerId,
  'totalOrders': instance.totalOrders,
  'processedOrders': instance.processedOrders,
  'successOrders': instance.successOrders,
  'failedOrders': instance.failedOrders,
  'remainingOrders': instance.remainingOrders,
  'errorCount': instance.errorCount,
  'warningCount': instance.warningCount,
  'startedAt': ?instance.startedAt,
  'completedAt': ?instance.completedAt,
  'lastError': ?instance.lastError,
  'result': ?instance.result?.toJson(),
};

OrderImportBatchSummary _$OrderImportBatchSummaryFromJson(
  Map<String, dynamic> json,
) => OrderImportBatchSummary(
  id: json['id'] as String,
  status: $enumDecode(
    _$OrderImportBatchStatusEnumMap,
    json['status'],
    unknownValue: OrderImportBatchStatus.unknown,
  ),
  fileName: json['fileName'] as String,
  sellerId: json['sellerId'] as String,
  createdBy: json['createdBy'] as String,
  totalRows: (json['totalRows'] as num).toInt(),
  totalOrders: (json['totalOrders'] as num).toInt(),
  processedOrders: (json['processedOrders'] as num).toInt(),
  successOrders: (json['successOrders'] as num).toInt(),
  failedOrders: (json['failedOrders'] as num).toInt(),
  remainingOrders: (json['remainingOrders'] as num).toInt(),
  errorCount: (json['errorCount'] as num).toInt(),
  warningCount: (json['warningCount'] as num).toInt(),
  createdAt: json['createdAt'] as String,
  startedAt: json['startedAt'] as String?,
  completedAt: json['completedAt'] as String?,
  lastError: json['lastError'] as String?,
);

Map<String, dynamic> _$OrderImportBatchSummaryToJson(
  OrderImportBatchSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': _$OrderImportBatchStatusEnumMap[instance.status]!,
  'fileName': instance.fileName,
  'sellerId': instance.sellerId,
  'createdBy': instance.createdBy,
  'totalRows': instance.totalRows,
  'totalOrders': instance.totalOrders,
  'processedOrders': instance.processedOrders,
  'successOrders': instance.successOrders,
  'failedOrders': instance.failedOrders,
  'remainingOrders': instance.remainingOrders,
  'errorCount': instance.errorCount,
  'warningCount': instance.warningCount,
  'createdAt': instance.createdAt,
  'startedAt': ?instance.startedAt,
  'completedAt': ?instance.completedAt,
  'lastError': ?instance.lastError,
};

OrderImportCreatedOrder _$OrderImportCreatedOrderFromJson(
  Map<String, dynamic> json,
) => OrderImportCreatedOrder(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  orderIndex: (json['orderIndex'] as num).toInt(),
);

Map<String, dynamic> _$OrderImportCreatedOrderToJson(
  OrderImportCreatedOrder instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderNumber': ?instance.orderNumber,
  'orderIndex': instance.orderIndex,
};

OrderImportOrder _$OrderImportOrderFromJson(Map<String, dynamic> json) =>
    OrderImportOrder(
      orderNumber: json['orderNumber'] as String,
      rowNumbers: (json['rowNumbers'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      status: $enumDecode(
        _$OrderImportOrderStatusEnumMap,
        json['status'],
        unknownValue: OrderImportOrderStatus.unknown,
      ),
      shipName: json['shipName'] as String?,
      shipCountryCode: json['shipCountryCode'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderImportItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      sellingTotal: json['sellingTotal'] as Money?,
      orderCode: json['orderCode'] as String?,
      orderId: json['orderId'] as String?,
      errors: (json['errors'] as List<dynamic>)
          .map((e) => OrderImportMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
      warnings: (json['warnings'] as List<dynamic>)
          .map((e) => OrderImportMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderImportOrderToJson(OrderImportOrder instance) =>
    <String, dynamic>{
      'orderNumber': instance.orderNumber,
      'rowNumbers': instance.rowNumbers,
      'status': _$OrderImportOrderStatusEnumMap[instance.status]!,
      'shipName': ?instance.shipName,
      'shipCountryCode': ?instance.shipCountryCode,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'sellingTotal': ?instance.sellingTotal,
      'orderCode': ?instance.orderCode,
      'orderId': ?instance.orderId,
      'errors': instance.errors.map((e) => e.toJson()).toList(),
      'warnings': instance.warnings.map((e) => e.toJson()).toList(),
    };

const _$OrderImportOrderStatusEnumMap = {
  OrderImportOrderStatus.ok: 'ok',
  OrderImportOrderStatus.error: 'error',
  OrderImportOrderStatus.unknown: '__unknown__',
};

OrderImportResult _$OrderImportResultFromJson(Map<String, dynamic> json) =>
    OrderImportResult(
      fileName: json['fileName'] as String,
      sellerId: json['sellerId'] as String,
      totalRows: (json['totalRows'] as num).toInt(),
      orderCount: (json['orderCount'] as num).toInt(),
      okCount: (json['okCount'] as num).toInt(),
      errorCount: (json['errorCount'] as num).toInt(),
      warningCount: (json['warningCount'] as num).toInt(),
      committed: json['committed'] as bool,
      fileErrors: (json['fileErrors'] as List<dynamic>)
          .map((e) => OrderImportMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
      orders: (json['orders'] as List<dynamic>)
          .map((e) => OrderImportOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderImportResultToJson(OrderImportResult instance) =>
    <String, dynamic>{
      'fileName': instance.fileName,
      'sellerId': instance.sellerId,
      'totalRows': instance.totalRows,
      'orderCount': instance.orderCount,
      'okCount': instance.okCount,
      'errorCount': instance.errorCount,
      'warningCount': instance.warningCount,
      'committed': instance.committed,
      'fileErrors': instance.fileErrors.map((e) => e.toJson()).toList(),
      'orders': instance.orders.map((e) => e.toJson()).toList(),
    };
