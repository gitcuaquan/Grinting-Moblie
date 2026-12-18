// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderShipmentBrief _$OrderShipmentBriefFromJson(Map<String, dynamic> json) =>
    OrderShipmentBrief(
      id: json['id'] as String,
      carrierCode: json['carrierCode'] as String?,
      carrierName: json['carrierName'] as String?,
      trackingNumber: json['trackingNumber'] as String?,
      labelUrl: json['labelUrl'] as String?,
    );

Map<String, dynamic> _$OrderShipmentBriefToJson(OrderShipmentBrief instance) =>
    <String, dynamic>{
      'id': instance.id,
      'carrierCode': ?instance.carrierCode,
      'carrierName': ?instance.carrierName,
      'trackingNumber': ?instance.trackingNumber,
      'labelUrl': ?instance.labelUrl,
    };

OrderManualTracking _$OrderManualTrackingFromJson(Map<String, dynamic> json) =>
    OrderManualTracking(
      id: json['id'] as String,
      carrierName: json['carrierName'] as String?,
      trackingNumber: json['trackingNumber'] as String?,
      labelKey: json['labelKey'] as String?,
      labelLink: json['labelLink'] as String?,
      labelUrl: json['labelUrl'] as String?,
      printable: json['printable'] as bool,
    );

Map<String, dynamic> _$OrderManualTrackingToJson(
  OrderManualTracking instance,
) => <String, dynamic>{
  'id': instance.id,
  'carrierName': ?instance.carrierName,
  'trackingNumber': ?instance.trackingNumber,
  'labelKey': ?instance.labelKey,
  'labelLink': ?instance.labelLink,
  'labelUrl': ?instance.labelUrl,
  'printable': instance.printable,
};

OrderSummary _$OrderSummaryFromJson(Map<String, dynamic> json) => OrderSummary(
  id: json['id'] as String,
  sellerId: json['sellerId'] as String,
  orderCode: json['orderCode'] as String,
  publicRef: json['publicRef'] as String?,
  orderNumber: json['orderNumber'] as String?,
  source: json['source'] as String?,
  status: json['status'] as String,
  shipName: json['shipName'] as String?,
  shipPhone: json['shipPhone'] as String?,
  shipAddress1: json['shipAddress1'] as String?,
  shipAddress2: json['shipAddress2'] as String?,
  shipProvince: json['shipProvince'] as String?,
  shipCity: json['shipCity'] as String?,
  shipCountryCode: json['shipCountryCode'] as String?,
  shipPostalCode: json['shipPostalCode'] as String?,
  shipEmail: json['shipEmail'] as String?,
  sellingTotal: json['sellingTotal'] as Money,
  itemCount: (json['itemCount'] as num).toInt(),
  unitCount: (json['unitCount'] as num).toInt(),
  carrierNames: (json['carrierNames'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  trackingNumbers: (json['trackingNumbers'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  labelUrls: (json['labelUrls'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  shipments: (json['shipments'] as List<dynamic>?)
      ?.map((e) => OrderShipmentBrief.fromJson(e as Map<String, dynamic>))
      .toList(),
  manualTrackings: (json['manualTrackings'] as List<dynamic>?)
      ?.map((e) => OrderManualTracking.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdByName: json['createdByName'] as String?,
  slaLevel: (json['slaLevel'] as num?)?.toInt(),
  maxAgeHours: json['maxAgeHours'] as num?,
  lateItemCount: (json['lateItemCount'] as num?)?.toInt(),
  reference: json['reference'] == null
      ? null
      : OrderReference.fromJson(json['reference'] as Map<String, dynamic>),
  derivedOrders: (json['derivedOrders'] as List<dynamic>?)
      ?.map((e) => OrderReference.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$OrderSummaryToJson(
  OrderSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'sellerId': instance.sellerId,
  'orderCode': instance.orderCode,
  'publicRef': ?instance.publicRef,
  'orderNumber': ?instance.orderNumber,
  'source': ?instance.source,
  'status': instance.status,
  'shipName': ?instance.shipName,
  'shipPhone': ?instance.shipPhone,
  'shipAddress1': ?instance.shipAddress1,
  'shipAddress2': ?instance.shipAddress2,
  'shipProvince': ?instance.shipProvince,
  'shipCity': ?instance.shipCity,
  'shipCountryCode': ?instance.shipCountryCode,
  'shipPostalCode': ?instance.shipPostalCode,
  'shipEmail': ?instance.shipEmail,
  'sellingTotal': instance.sellingTotal,
  'itemCount': instance.itemCount,
  'unitCount': instance.unitCount,
  'carrierNames': instance.carrierNames,
  'trackingNumbers': instance.trackingNumbers,
  'labelUrls': instance.labelUrls,
  'shipments': ?instance.shipments?.map((e) => e.toJson()).toList(),
  'manualTrackings': ?instance.manualTrackings?.map((e) => e.toJson()).toList(),
  'createdByName': ?instance.createdByName,
  'slaLevel': ?instance.slaLevel,
  'maxAgeHours': ?instance.maxAgeHours,
  'lateItemCount': ?instance.lateItemCount,
  'reference': ?instance.reference?.toJson(),
  'derivedOrders': ?instance.derivedOrders?.map((e) => e.toJson()).toList(),
  'createdAt': instance.createdAt,
  'updatedAt': ?instance.updatedAt,
};

OrderReference _$OrderReferenceFromJson(Map<String, dynamic> json) =>
    OrderReference(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String?,
      kind: $enumDecode(
        _$OrderReorderKindEnumMap,
        json['kind'],
        unknownValue: OrderReorderKind.unknown,
      ),
    );

Map<String, dynamic> _$OrderReferenceToJson(OrderReference instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'kind': _$OrderReorderKindEnumMap[instance.kind]!,
    };

const _$OrderReorderKindEnumMap = {
  OrderReorderKind.resend: 'resend',
  OrderReorderKind.recreate: 'recreate',
  OrderReorderKind.unknown: '__unknown__',
};

Map<String, dynamic> _$ReorderInputItemToJson(ReorderInputItem instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'quantity': ?instance.quantity,
    };

Map<String, dynamic> _$ReorderInputToJson(ReorderInput instance) =>
    <String, dynamic>{
      'kind': _$OrderReorderKindEnumMap[instance.kind]!,
      'items': ?instance.items?.map((e) => e.toJson()).toList(),
      'reason': ?instance.reason,
      'chargeSeller': ?instance.chargeSeller,
      'targetWorkshopId': ?instance.targetWorkshopId,
      'claim': ?instance.claim?.toJson(),
    };

ReorderResult _$ReorderResultFromJson(Map<String, dynamic> json) =>
    ReorderResult(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      publicRef: json['publicRef'] as String,
      kind: $enumDecode(
        _$OrderReorderKindEnumMap,
        json['kind'],
        unknownValue: OrderReorderKind.unknown,
      ),
      sourceOrderId: json['sourceOrderId'] as String,
      workshopId: json['workshopId'] as String,
      warnings: (json['warnings'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      reworkUnitCodes: (json['reworkUnitCodes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ReorderResultToJson(ReorderResult instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'publicRef': instance.publicRef,
      'kind': _$OrderReorderKindEnumMap[instance.kind]!,
      'sourceOrderId': instance.sourceOrderId,
      'workshopId': instance.workshopId,
      'warnings': instance.warnings,
      'reworkUnitCodes': ?instance.reworkUnitCodes,
    };

Map<String, dynamic> _$OrderFilterToJson(
  OrderFilter instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'sellerId': ?instance.sellerId,
  'status': ?instance.status,
  'keyword': ?instance.keyword,
  'warehouseExport':
      ?_$OrderFilterWarehouseExportEnumMap[instance.warehouseExport],
  'orderNumbers': ?instance.orderNumbers,
  'orderRefs': ?instance.orderRefs,
  'itemRefs': ?instance.itemRefs,
  'trackingNumbers': ?instance.trackingNumbers,
  'sellerIds': ?instance.sellerIds,
  'itemStatuses': ?instance.itemStatuses,
  'procedureStatuses': ?instance.procedureStatuses,
  'excludeStatuses': ?instance.excludeStatuses,
  'redesign': ?_$OrderPresenceFilterEnumMap[instance.redesign],
  'operatorPreview': ?_$OrderPresenceFilterEnumMap[instance.operatorPreview],
  'shippingLabel': ?_$OrderPresenceFilterEnumMap[instance.shippingLabel],
  'tracking': ?_$OrderPresenceFilterEnumMap[instance.tracking],
  'carrier': ?_$OrderPresenceFilterEnumMap[instance.carrier],
  'technologyId': ?instance.technologyId,
  'technologyIds': ?instance.technologyIds,
  'lateProduction': ?instance.lateProduction,
  'slaLevel': ?instance.slaLevel,
  'orderBy': ?instance.orderBy,
};

const _$OrderFilterWarehouseExportEnumMap = {
  OrderFilterWarehouseExport.waiting: 'waiting',
  OrderFilterWarehouseExport.none: 'none',
};

const _$OrderPresenceFilterEnumMap = {
  OrderPresenceFilter.has: 'has',
  OrderPresenceFilter.none: 'none',
};

OrderExportRow _$OrderExportRowFromJson(Map<String, dynamic> json) =>
    OrderExportRow(
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String?,
      publicRef: json['publicRef'] as String?,
      orderStatus: json['orderStatus'] as String,
      sellerName: json['sellerName'] as String?,
      source: json['source'] as String?,
      orderCreatedAt: json['orderCreatedAt'] as String,
      createdByName: json['createdByName'] as String?,
      orderNote: json['orderNote'] as String?,
      orderTotal: json['orderTotal'] as Money,
      orderItemCount: (json['orderItemCount'] as num).toInt(),
      shipName: json['shipName'] as String?,
      shipPhone: json['shipPhone'] as String?,
      shipEmail: json['shipEmail'] as String?,
      shipAddress1: json['shipAddress1'] as String?,
      shipAddress2: json['shipAddress2'] as String?,
      shipCity: json['shipCity'] as String?,
      shipProvince: json['shipProvince'] as String?,
      shipPostalCode: json['shipPostalCode'] as String?,
      shipCountryCode: json['shipCountryCode'] as String?,
      carrierNames: json['carrierNames'] as String,
      trackingNumbers: json['trackingNumbers'] as String,
      itemCode: json['itemCode'] as String,
      itemId: json['itemId'] as String,
      externalItemId: json['externalItemId'] as String?,
      itemStatus: json['itemStatus'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      variantSku: json['variantSku'] as String,
      variantName: json['variantName'] as String?,
      technologyCode: json['technologyCode'] as String,
      printPositions: json['printPositions'] as String,
      quantity: (json['quantity'] as num).toInt(),
      doneQty: (json['doneQty'] as num).toInt(),
      difficultyLevel: json['difficultyLevel'] as String?,
      driverQty: (json['driverQty'] as num?)?.toDouble(),
      firstItemPrice: json['firstItemPrice'] as Money?,
      secondItemPrice: json['secondItemPrice'] as Money?,
      lineTotal: json['lineTotal'] as Money?,
      itemNote: json['itemNote'] as String?,
      designNote: json['designNote'] as String?,
      holdKind: json['holdKind'] as String?,
      holdReason: json['holdReason'] as String?,
      refundAmount: json['refundAmount'] as Money?,
      refundReason: json['refundReason'] as String?,
      mockupUrls: json['mockupUrls'] as String,
      productionFileUrls: json['productionFileUrls'] as String,
    );

Map<String, dynamic> _$OrderExportRowToJson(OrderExportRow instance) =>
    <String, dynamic>{
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'publicRef': ?instance.publicRef,
      'orderStatus': instance.orderStatus,
      'sellerName': ?instance.sellerName,
      'source': ?instance.source,
      'orderCreatedAt': instance.orderCreatedAt,
      'createdByName': ?instance.createdByName,
      'orderNote': ?instance.orderNote,
      'orderTotal': instance.orderTotal,
      'orderItemCount': instance.orderItemCount,
      'shipName': ?instance.shipName,
      'shipPhone': ?instance.shipPhone,
      'shipEmail': ?instance.shipEmail,
      'shipAddress1': ?instance.shipAddress1,
      'shipAddress2': ?instance.shipAddress2,
      'shipCity': ?instance.shipCity,
      'shipProvince': ?instance.shipProvince,
      'shipPostalCode': ?instance.shipPostalCode,
      'shipCountryCode': ?instance.shipCountryCode,
      'carrierNames': instance.carrierNames,
      'trackingNumbers': instance.trackingNumbers,
      'itemCode': instance.itemCode,
      'itemId': instance.itemId,
      'externalItemId': ?instance.externalItemId,
      'itemStatus': instance.itemStatus,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'variantName': ?instance.variantName,
      'technologyCode': instance.technologyCode,
      'printPositions': instance.printPositions,
      'quantity': instance.quantity,
      'doneQty': instance.doneQty,
      'difficultyLevel': ?instance.difficultyLevel,
      'driverQty': ?instance.driverQty,
      'firstItemPrice': ?instance.firstItemPrice,
      'secondItemPrice': ?instance.secondItemPrice,
      'lineTotal': ?instance.lineTotal,
      'itemNote': ?instance.itemNote,
      'designNote': ?instance.designNote,
      'holdKind': ?instance.holdKind,
      'holdReason': ?instance.holdReason,
      'refundAmount': ?instance.refundAmount,
      'refundReason': ?instance.refundReason,
      'mockupUrls': instance.mockupUrls,
      'productionFileUrls': instance.productionFileUrls,
    };

OrderExportMetaChunk _$OrderExportMetaChunkFromJson(
  Map<String, dynamic> json,
) => OrderExportMetaChunk(totalOrders: (json['totalOrders'] as num).toInt());

Map<String, dynamic> _$OrderExportMetaChunkToJson(
  OrderExportMetaChunk instance,
) => <String, dynamic>{'totalOrders': instance.totalOrders};

OrderExportRowsChunk _$OrderExportRowsChunkFromJson(
  Map<String, dynamic> json,
) => OrderExportRowsChunk(
  rows: (json['rows'] as List<dynamic>)
      .map((e) => OrderExportRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OrderExportRowsChunkToJson(
  OrderExportRowsChunk instance,
) => <String, dynamic>{'rows': instance.rows.map((e) => e.toJson()).toList()};

OrderExportErrorChunk _$OrderExportErrorChunkFromJson(
  Map<String, dynamic> json,
) => OrderExportErrorChunk(message: json['message'] as String);

Map<String, dynamic> _$OrderExportErrorChunkToJson(
  OrderExportErrorChunk instance,
) => <String, dynamic>{'message': instance.message};

OrderStatusCounts _$OrderStatusCountsFromJson(Map<String, dynamic> json) =>
    OrderStatusCounts(
      total: (json['total'] as num).toInt(),
      byStatus: Map<String, int>.from(json['byStatus'] as Map),
    );

Map<String, dynamic> _$OrderStatusCountsToJson(OrderStatusCounts instance) =>
    <String, dynamic>{'total': instance.total, 'byStatus': instance.byStatus};

OrderItem _$OrderItemFromJson(Map<String, dynamic> json) => OrderItem(
  id: json['id'] as String,
  externalItemId: json['externalItemId'] as String?,
  lineSequence: (json['lineSequence'] as num).toInt(),
  productVariantId: json['productVariantId'] as String,
  technologyId: json['technologyId'] as String,
  workflowId: json['workflowId'] as String?,
  snapWorkflow: json['snapWorkflow'] == null
      ? null
      : WorkflowSnapshot.fromJson(json['snapWorkflow'] as Map<String, dynamic>),
  technologyCode: json['technologyCode'] as String,
  snapProductSku: json['snapProductSku'] as String,
  snapProductName: json['snapProductName'] as String,
  snapVariantSku: json['snapVariantSku'] as String,
  quantity: (json['quantity'] as num).toInt(),
  difficultyLevel: $enumDecodeNullable(
    _$OrderDifficultyLevelEnumMap,
    json['difficultyLevel'],
    unknownValue: OrderDifficultyLevel.unknown,
  ),
  driverQty: (json['driverQty'] as num?)?.toDouble(),
  driverQtySource: $enumDecodeNullable(
    _$DriverQtySourceEnumMap,
    json['driverQtySource'],
    unknownValue: DriverQtySource.unknown,
  ),
  status: json['status'] as String,
  snapBlankPrice: json['snapBlankPrice'] as Money?,
  snapDriverUnit: json['snapDriverUnit'] as String?,
  snapDifficultyFee: json['snapDifficultyFee'] as Money?,
  snapOptionFee: json['snapOptionFee'] as Money?,
  snapDriverTotalFirst: json['snapDriverTotalFirst'] as Money?,
  snapDriverTotalSecond: json['snapDriverTotalSecond'] as Money?,
  snapFirstItemPrice: json['snapFirstItemPrice'] as Money?,
  snapSecondItemPrice: json['snapSecondItemPrice'] as Money?,
  snapLineTotal: json['snapLineTotal'] as Money?,
  holdKind: $enumDecodeNullable(
    _$OrderItemHoldKindEnumMap,
    json['holdKind'],
    unknownValue: OrderItemHoldKind.unknown,
  ),
  holdReason: json['holdReason'] as String?,
  heldAt: json['heldAt'] as String?,
  refundAmount: json['refundAmount'] as Money?,
  refundReason: json['refundReason'] as String?,
);

Map<String, dynamic> _$OrderItemToJson(OrderItem instance) => <String, dynamic>{
  'id': instance.id,
  'externalItemId': ?instance.externalItemId,
  'lineSequence': instance.lineSequence,
  'productVariantId': instance.productVariantId,
  'technologyId': instance.technologyId,
  'workflowId': ?instance.workflowId,
  'snapWorkflow': ?instance.snapWorkflow?.toJson(),
  'technologyCode': instance.technologyCode,
  'snapProductSku': instance.snapProductSku,
  'snapProductName': instance.snapProductName,
  'snapVariantSku': instance.snapVariantSku,
  'quantity': instance.quantity,
  'difficultyLevel': ?_$OrderDifficultyLevelEnumMap[instance.difficultyLevel],
  'driverQty': ?instance.driverQty,
  'driverQtySource': ?_$DriverQtySourceEnumMap[instance.driverQtySource],
  'status': instance.status,
  'snapBlankPrice': ?instance.snapBlankPrice,
  'snapDriverUnit': ?instance.snapDriverUnit,
  'snapDifficultyFee': ?instance.snapDifficultyFee,
  'snapOptionFee': ?instance.snapOptionFee,
  'snapDriverTotalFirst': ?instance.snapDriverTotalFirst,
  'snapDriverTotalSecond': ?instance.snapDriverTotalSecond,
  'snapFirstItemPrice': ?instance.snapFirstItemPrice,
  'snapSecondItemPrice': ?instance.snapSecondItemPrice,
  'snapLineTotal': ?instance.snapLineTotal,
  'holdKind': ?_$OrderItemHoldKindEnumMap[instance.holdKind],
  'holdReason': ?instance.holdReason,
  'heldAt': ?instance.heldAt,
  'refundAmount': ?instance.refundAmount,
  'refundReason': ?instance.refundReason,
};

const _$OrderDifficultyLevelEnumMap = {
  OrderDifficultyLevel.normal: 'normal',
  OrderDifficultyLevel.hard: 'hard',
  OrderDifficultyLevel.veryHard: 'very_hard',
  OrderDifficultyLevel.unknown: '__unknown__',
};

const _$DriverQtySourceEnumMap = {
  DriverQtySource.manual: 'manual',
  DriverQtySource.parsed: 'parsed',
  DriverQtySource.unknown: '__unknown__',
};

const _$OrderItemHoldKindEnumMap = {
  OrderItemHoldKind.hold: 'hold',
  OrderItemHoldKind.pause: 'pause',
  OrderItemHoldKind.unknown: '__unknown__',
};

OrderUnit _$OrderUnitFromJson(Map<String, dynamic> json) => OrderUnit(
  id: json['id'] as String,
  orderItemId: json['orderItemId'] as String,
  unitCode: json['unitCode'] as String,
  unitIndex: (json['unitIndex'] as num).toInt(),
  status: json['status'] as String,
  qrPayload: json['qrPayload'] as String?,
);

Map<String, dynamic> _$OrderUnitToJson(OrderUnit instance) => <String, dynamic>{
  'id': instance.id,
  'orderItemId': instance.orderItemId,
  'unitCode': instance.unitCode,
  'unitIndex': instance.unitIndex,
  'status': instance.status,
  'qrPayload': ?instance.qrPayload,
};

UnitPosition _$UnitPositionFromJson(Map<String, dynamic> json) => UnitPosition(
  productionUnitId: json['productionUnitId'] as String,
  seq: (json['seq'] as num).toInt(),
  printPosition: json['printPosition'] as String,
  designId: json['designId'] as String?,
  state: $enumDecode(
    _$UnitPositionStateEnumMap,
    json['state'],
    unknownValue: UnitPositionState.unknown,
  ),
);

Map<String, dynamic> _$UnitPositionToJson(UnitPosition instance) =>
    <String, dynamic>{
      'productionUnitId': instance.productionUnitId,
      'seq': instance.seq,
      'printPosition': instance.printPosition,
      'designId': ?instance.designId,
      'state': _$UnitPositionStateEnumMap[instance.state]!,
    };

const _$UnitPositionStateEnumMap = {
  UnitPositionState.pending: 'pending',
  UnitPositionState.running: 'running',
  UnitPositionState.done: 'done',
  UnitPositionState.unknown: '__unknown__',
};

OrderDetailUnit _$OrderDetailUnitFromJson(Map<String, dynamic> json) =>
    OrderDetailUnit(
      id: json['id'] as String,
      orderItemId: json['orderItemId'] as String,
      unitCode: json['unitCode'] as String,
      unitIndex: (json['unitIndex'] as num).toInt(),
      status: json['status'] as String,
      qrPayload: json['qrPayload'] as String?,
      positions: (json['positions'] as List<dynamic>)
          .map((e) => UnitPosition.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderDetailUnitToJson(OrderDetailUnit instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderItemId': instance.orderItemId,
      'unitCode': instance.unitCode,
      'unitIndex': instance.unitIndex,
      'status': instance.status,
      'qrPayload': ?instance.qrPayload,
      'positions': instance.positions.map((e) => e.toJson()).toList(),
    };

OrderDetailItemPositionTechnology _$OrderDetailItemPositionTechnologyFromJson(
  Map<String, dynamic> json,
) => OrderDetailItemPositionTechnology(
  printPosition: json['printPosition'] as String,
  technologyId: json['technologyId'] as String,
  technologyCode: json['technologyCode'] as String,
);

Map<String, dynamic> _$OrderDetailItemPositionTechnologyToJson(
  OrderDetailItemPositionTechnology instance,
) => <String, dynamic>{
  'printPosition': instance.printPosition,
  'technologyId': instance.technologyId,
  'technologyCode': instance.technologyCode,
};

OrderDetailItem _$OrderDetailItemFromJson(Map<String, dynamic> json) =>
    OrderDetailItem(
      id: json['id'] as String,
      externalItemId: json['externalItemId'] as String?,
      lineSequence: (json['lineSequence'] as num).toInt(),
      productVariantId: json['productVariantId'] as String,
      technologyId: json['technologyId'] as String,
      workflowId: json['workflowId'] as String?,
      snapWorkflow: json['snapWorkflow'] == null
          ? null
          : WorkflowSnapshot.fromJson(
              json['snapWorkflow'] as Map<String, dynamic>,
            ),
      technologyCode: json['technologyCode'] as String,
      snapProductSku: json['snapProductSku'] as String,
      snapProductName: json['snapProductName'] as String,
      snapVariantSku: json['snapVariantSku'] as String,
      quantity: (json['quantity'] as num).toInt(),
      difficultyLevel: $enumDecodeNullable(
        _$OrderDifficultyLevelEnumMap,
        json['difficultyLevel'],
        unknownValue: OrderDifficultyLevel.unknown,
      ),
      driverQty: (json['driverQty'] as num?)?.toDouble(),
      driverQtySource: $enumDecodeNullable(
        _$DriverQtySourceEnumMap,
        json['driverQtySource'],
        unknownValue: DriverQtySource.unknown,
      ),
      status: json['status'] as String,
      snapBlankPrice: json['snapBlankPrice'] as Money?,
      snapDriverUnit: json['snapDriverUnit'] as String?,
      snapDifficultyFee: json['snapDifficultyFee'] as Money?,
      snapOptionFee: json['snapOptionFee'] as Money?,
      snapDriverTotalFirst: json['snapDriverTotalFirst'] as Money?,
      snapDriverTotalSecond: json['snapDriverTotalSecond'] as Money?,
      snapFirstItemPrice: json['snapFirstItemPrice'] as Money?,
      snapSecondItemPrice: json['snapSecondItemPrice'] as Money?,
      snapLineTotal: json['snapLineTotal'] as Money?,
      holdKind: $enumDecodeNullable(
        _$OrderItemHoldKindEnumMap,
        json['holdKind'],
        unknownValue: OrderItemHoldKind.unknown,
      ),
      holdReason: json['holdReason'] as String?,
      heldAt: json['heldAt'] as String?,
      refundAmount: json['refundAmount'] as Money?,
      refundReason: json['refundReason'] as String?,
      orderId: json['orderId'] as String,
      stockQty: (json['stockQty'] as num).toInt(),
      doneQty: (json['doneQty'] as num).toInt(),
      productionStarted: json['productionStarted'] as bool,
      unitStage: json['unitStage'] as String?,
      reworkOpenQty: (json['reworkOpenQty'] as num).toInt(),
      variantName: json['variantName'] as String?,
      productImageUrl: json['productImageUrl'] as String?,
      printPositions: (json['printPositions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      positionTechnologies: (json['positionTechnologies'] as List<dynamic>?)
          ?.map(
            (e) => OrderDetailItemPositionTechnology.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      optionValues: (json['optionValues'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      itemNote: json['itemNote'] as String?,
      designNote: json['designNote'] as String?,
      adminNote: json['adminNote'] as String?,
      units: (json['units'] as List<dynamic>)
          .map((e) => OrderDetailUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
      designs: (json['designs'] as List<dynamic>)
          .map((e) => DesignFile.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderDetailItemToJson(
  OrderDetailItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'externalItemId': ?instance.externalItemId,
  'lineSequence': instance.lineSequence,
  'productVariantId': instance.productVariantId,
  'technologyId': instance.technologyId,
  'workflowId': ?instance.workflowId,
  'snapWorkflow': ?instance.snapWorkflow?.toJson(),
  'technologyCode': instance.technologyCode,
  'snapProductSku': instance.snapProductSku,
  'snapProductName': instance.snapProductName,
  'snapVariantSku': instance.snapVariantSku,
  'quantity': instance.quantity,
  'difficultyLevel': ?_$OrderDifficultyLevelEnumMap[instance.difficultyLevel],
  'driverQty': ?instance.driverQty,
  'driverQtySource': ?_$DriverQtySourceEnumMap[instance.driverQtySource],
  'status': instance.status,
  'snapBlankPrice': ?instance.snapBlankPrice,
  'snapDriverUnit': ?instance.snapDriverUnit,
  'snapDifficultyFee': ?instance.snapDifficultyFee,
  'snapOptionFee': ?instance.snapOptionFee,
  'snapDriverTotalFirst': ?instance.snapDriverTotalFirst,
  'snapDriverTotalSecond': ?instance.snapDriverTotalSecond,
  'snapFirstItemPrice': ?instance.snapFirstItemPrice,
  'snapSecondItemPrice': ?instance.snapSecondItemPrice,
  'snapLineTotal': ?instance.snapLineTotal,
  'holdKind': ?_$OrderItemHoldKindEnumMap[instance.holdKind],
  'holdReason': ?instance.holdReason,
  'heldAt': ?instance.heldAt,
  'refundAmount': ?instance.refundAmount,
  'refundReason': ?instance.refundReason,
  'orderId': instance.orderId,
  'stockQty': instance.stockQty,
  'doneQty': instance.doneQty,
  'productionStarted': instance.productionStarted,
  'unitStage': ?instance.unitStage,
  'reworkOpenQty': instance.reworkOpenQty,
  'variantName': ?instance.variantName,
  'productImageUrl': ?instance.productImageUrl,
  'printPositions': instance.printPositions,
  'positionTechnologies': ?instance.positionTechnologies
      ?.map((e) => e.toJson())
      .toList(),
  'optionValues': ?instance.optionValues,
  'itemNote': ?instance.itemNote,
  'designNote': ?instance.designNote,
  'adminNote': ?instance.adminNote,
  'units': instance.units.map((e) => e.toJson()).toList(),
  'designs': instance.designs.map((e) => e.toJson()).toList(),
};

OrderDetail _$OrderDetailFromJson(Map<String, dynamic> json) => OrderDetail(
  id: json['id'] as String,
  sellerId: json['sellerId'] as String,
  orderCode: json['orderCode'] as String,
  publicRef: json['publicRef'] as String?,
  orderNumber: json['orderNumber'] as String?,
  source: json['source'] as String?,
  status: json['status'] as String,
  shipName: json['shipName'] as String?,
  shipPhone: json['shipPhone'] as String?,
  shipAddress1: json['shipAddress1'] as String?,
  shipAddress2: json['shipAddress2'] as String?,
  shipProvince: json['shipProvince'] as String?,
  shipCity: json['shipCity'] as String?,
  shipCountryCode: json['shipCountryCode'] as String?,
  shipPostalCode: json['shipPostalCode'] as String?,
  shipEmail: json['shipEmail'] as String?,
  sellingTotal: json['sellingTotal'] as Money,
  itemCount: (json['itemCount'] as num).toInt(),
  unitCount: (json['unitCount'] as num).toInt(),
  carrierNames: (json['carrierNames'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  trackingNumbers: (json['trackingNumbers'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  labelUrls: (json['labelUrls'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  shipments: (json['shipments'] as List<dynamic>?)
      ?.map((e) => OrderShipmentBrief.fromJson(e as Map<String, dynamic>))
      .toList(),
  manualTrackings: (json['manualTrackings'] as List<dynamic>?)
      ?.map((e) => OrderManualTracking.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdByName: json['createdByName'] as String?,
  slaLevel: (json['slaLevel'] as num?)?.toInt(),
  maxAgeHours: json['maxAgeHours'] as num?,
  lateItemCount: (json['lateItemCount'] as num?)?.toInt(),
  reference: json['reference'] == null
      ? null
      : OrderReference.fromJson(json['reference'] as Map<String, dynamic>),
  derivedOrders: (json['derivedOrders'] as List<dynamic>?)
      ?.map((e) => OrderReference.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String?,
  note: json['note'] as String?,
  items: (json['items'] as List<dynamic>)
      .map((e) => OrderDetailItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OrderDetailToJson(
  OrderDetail instance,
) => <String, dynamic>{
  'id': instance.id,
  'sellerId': instance.sellerId,
  'orderCode': instance.orderCode,
  'publicRef': ?instance.publicRef,
  'orderNumber': ?instance.orderNumber,
  'source': ?instance.source,
  'status': instance.status,
  'shipName': ?instance.shipName,
  'shipPhone': ?instance.shipPhone,
  'shipAddress1': ?instance.shipAddress1,
  'shipAddress2': ?instance.shipAddress2,
  'shipProvince': ?instance.shipProvince,
  'shipCity': ?instance.shipCity,
  'shipCountryCode': ?instance.shipCountryCode,
  'shipPostalCode': ?instance.shipPostalCode,
  'shipEmail': ?instance.shipEmail,
  'sellingTotal': instance.sellingTotal,
  'itemCount': instance.itemCount,
  'unitCount': instance.unitCount,
  'carrierNames': instance.carrierNames,
  'trackingNumbers': instance.trackingNumbers,
  'labelUrls': instance.labelUrls,
  'shipments': ?instance.shipments?.map((e) => e.toJson()).toList(),
  'manualTrackings': ?instance.manualTrackings?.map((e) => e.toJson()).toList(),
  'createdByName': ?instance.createdByName,
  'slaLevel': ?instance.slaLevel,
  'maxAgeHours': ?instance.maxAgeHours,
  'lateItemCount': ?instance.lateItemCount,
  'reference': ?instance.reference?.toJson(),
  'derivedOrders': ?instance.derivedOrders?.map((e) => e.toJson()).toList(),
  'createdAt': instance.createdAt,
  'updatedAt': ?instance.updatedAt,
  'note': ?instance.note,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

OrderRedesignCapability _$OrderRedesignCapabilityFromJson(
  Map<String, dynamic> json,
) => OrderRedesignCapability(
  enabled: json['enabled'] as bool,
  reasonCode: json['reasonCode'] as String?,
);

Map<String, dynamic> _$OrderRedesignCapabilityToJson(
  OrderRedesignCapability instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'reasonCode': ?instance.reasonCode,
};

OrderRedesignJob _$OrderRedesignJobFromJson(Map<String, dynamic> json) =>
    OrderRedesignJob(
      jobId: json['jobId'] as String,
      orderId: json['orderId'] as String,
      orderItemId: json['orderItemId'] as String,
      designId: json['designId'] as String,
      status: $enumDecode(
        _$OrderRedesignJobStatusEnumMap,
        json['status'],
        unknownValue: OrderRedesignJobStatus.unknown,
      ),
      renderFingerprint: json['renderFingerprint'] as String,
      progressStage: json['progressStage'] as String?,
      progressCompleted: (json['progressCompleted'] as num?)?.toInt(),
      progressTotal: (json['progressTotal'] as num?)?.toInt(),
      attemptCount: (json['attemptCount'] as num).toInt(),
      lastError: json['lastError'] as String?,
      publicationStatus: $enumDecode(
        _$OrderRedesignPublicationStatusEnumMap,
        json['publicationStatus'],
        unknownValue: OrderRedesignPublicationStatus.unknown,
      ),
      reasonCode: json['reasonCode'] as String?,
      requestedByName: json['requestedByName'] as String?,
      requestReason: json['requestReason'] as String,
      artifactUrl: json['artifactUrl'] as String?,
      currentArtifactUrl: json['currentArtifactUrl'] as String?,
      requestedAt: json['requestedAt'] as String,
      completedAt: json['completedAt'] as String?,
    );

Map<String, dynamic> _$OrderRedesignJobToJson(OrderRedesignJob instance) =>
    <String, dynamic>{
      'jobId': instance.jobId,
      'orderId': instance.orderId,
      'orderItemId': instance.orderItemId,
      'designId': instance.designId,
      'status': _$OrderRedesignJobStatusEnumMap[instance.status]!,
      'renderFingerprint': instance.renderFingerprint,
      'progressStage': ?instance.progressStage,
      'progressCompleted': ?instance.progressCompleted,
      'progressTotal': ?instance.progressTotal,
      'attemptCount': instance.attemptCount,
      'lastError': ?instance.lastError,
      'publicationStatus':
          _$OrderRedesignPublicationStatusEnumMap[instance.publicationStatus]!,
      'reasonCode': ?instance.reasonCode,
      'requestedByName': ?instance.requestedByName,
      'requestReason': instance.requestReason,
      'artifactUrl': ?instance.artifactUrl,
      'currentArtifactUrl': ?instance.currentArtifactUrl,
      'requestedAt': instance.requestedAt,
      'completedAt': ?instance.completedAt,
    };

const _$OrderRedesignJobStatusEnumMap = {
  OrderRedesignJobStatus.pending: 'pending',
  OrderRedesignJobStatus.processing: 'processing',
  OrderRedesignJobStatus.completed: 'completed',
  OrderRedesignJobStatus.failed: 'failed',
  OrderRedesignJobStatus.superseded: 'superseded',
  OrderRedesignJobStatus.cancelled: 'cancelled',
  OrderRedesignJobStatus.unknown: '__unknown__',
};

const _$OrderRedesignPublicationStatusEnumMap = {
  OrderRedesignPublicationStatus.pending: 'pending',
  OrderRedesignPublicationStatus.published: 'published',
  OrderRedesignPublicationStatus.blocked: 'blocked',
  OrderRedesignPublicationStatus.superseded: 'superseded',
  OrderRedesignPublicationStatus.unknown: '__unknown__',
};

OrderRedesignDesignIssue _$OrderRedesignDesignIssueFromJson(
  Map<String, dynamic> json,
) => OrderRedesignDesignIssue(
  designId: json['designId'] as String?,
  orderItemId: json['orderItemId'] as String?,
  technologyCode: json['technologyCode'] as String?,
  reasonCode: json['reasonCode'] as String,
);

Map<String, dynamic> _$OrderRedesignDesignIssueToJson(
  OrderRedesignDesignIssue instance,
) => <String, dynamic>{
  'designId': ?instance.designId,
  'orderItemId': ?instance.orderItemId,
  'technologyCode': ?instance.technologyCode,
  'reasonCode': instance.reasonCode,
};

OrderRedesignOrderResult _$OrderRedesignOrderResultFromJson(
  Map<String, dynamic> json,
) => OrderRedesignOrderResult(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  status: $enumDecode(
    _$OrderRedesignOrderResultStatusEnumMap,
    json['status'],
    unknownValue: OrderRedesignOrderResultStatus.unknown,
  ),
  reasonCode: json['reasonCode'] as String?,
  jobs: (json['jobs'] as List<dynamic>)
      .map((e) => OrderRedesignJob.fromJson(e as Map<String, dynamic>))
      .toList(),
  issues: (json['issues'] as List<dynamic>)
      .map((e) => OrderRedesignDesignIssue.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OrderRedesignOrderResultToJson(
  OrderRedesignOrderResult instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'status': _$OrderRedesignOrderResultStatusEnumMap[instance.status]!,
  'reasonCode': ?instance.reasonCode,
  'jobs': instance.jobs.map((e) => e.toJson()).toList(),
  'issues': instance.issues.map((e) => e.toJson()).toList(),
};

const _$OrderRedesignOrderResultStatusEnumMap = {
  OrderRedesignOrderResultStatus.accepted: 'accepted',
  OrderRedesignOrderResultStatus.partial: 'partial',
  OrderRedesignOrderResultStatus.blocked: 'blocked',
  OrderRedesignOrderResultStatus.unknown: '__unknown__',
};

OrderRedesignBatchResult _$OrderRedesignBatchResultFromJson(
  Map<String, dynamic> json,
) => OrderRedesignBatchResult(
  acceptedJobCount: (json['acceptedJobCount'] as num).toInt(),
  orders: (json['orders'] as List<dynamic>)
      .map((e) => OrderRedesignOrderResult.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OrderRedesignBatchResultToJson(
  OrderRedesignBatchResult instance,
) => <String, dynamic>{
  'acceptedJobCount': instance.acceptedJobCount,
  'orders': instance.orders.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$CreateOrderRedesignInputToJson(
  CreateOrderRedesignInput instance,
) => <String, dynamic>{
  'orderIds': instance.orderIds,
  'requestKey': instance.requestKey,
};

OrderWorkQueueRow _$OrderWorkQueueRowFromJson(Map<String, dynamic> json) =>
    OrderWorkQueueRow(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String?,
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String?,
      orderItemId: json['orderItemId'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      variantSku: json['variantSku'] as String,
      variantName: json['variantName'] as String?,
      optionValues: (json['optionValues'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      quantity: (json['quantity'] as num).toInt(),
      missing: (json['missing'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      missingText: (json['missingText'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      orderCreatedAt: json['orderCreatedAt'] as String,
    );

Map<String, dynamic> _$OrderWorkQueueRowToJson(OrderWorkQueueRow instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'sellerId': instance.sellerId,
      'sellerName': ?instance.sellerName,
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'variantName': ?instance.variantName,
      'optionValues': ?instance.optionValues,
      'quantity': instance.quantity,
      'missing': instance.missing,
      'missingText': instance.missingText,
      'orderCreatedAt': instance.orderCreatedAt,
    };

Map<String, dynamic> _$OrderWorkQueueParamsToJson(
  OrderWorkQueueParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'sellerId': ?instance.sellerId,
};

Map<String, dynamic> _$CreateOrderDesignInputToJson(
  CreateOrderDesignInput instance,
) => <String, dynamic>{
  'printPosition': instance.printPosition,
  'driverQty': ?instance.driverQty,
  'mockupImage': instance.mockupImage,
  'embroideryImage': ?instance.embroideryImage,
  'designImage': ?instance.designImage,
  'stitchCount': ?instance.stitchCount,
  'colorCount': ?instance.colorCount,
  'note': ?instance.note,
  'isPrintOversize': ?instance.isPrintOversize,
};

Map<String, dynamic> _$CreateOrderItemInputToJson(
  CreateOrderItemInput instance,
) => <String, dynamic>{
  'productVariantId': instance.productVariantId,
  'technologyId': instance.technologyId,
  'workflowId': ?instance.workflowId,
  'technology': instance.technology,
  'quantity': instance.quantity,
  'difficultyLevel': ?_$OrderDifficultyLevelEnumMap[instance.difficultyLevel],
  'optionMaterialIds': ?instance.optionMaterialIds,
  'driverQtySource': ?_$DriverQtySourceEnumMap[instance.driverQtySource],
  'itemNote': ?instance.itemNote,
  'designNote': ?instance.designNote,
  'adminNote': ?instance.adminNote,
  'designs': instance.designs.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$CreateOrderInputToJson(CreateOrderInput instance) =>
    <String, dynamic>{
      'sellerId': instance.sellerId,
      'orderNumber': ?instance.orderNumber,
      'orderNote': ?instance.orderNote,
      'shipName': ?instance.shipName,
      'shipPhone': ?instance.shipPhone,
      'shipAddress1': ?instance.shipAddress1,
      'shipAddress2': ?instance.shipAddress2,
      'shipProvince': ?instance.shipProvince,
      'shipCity': ?instance.shipCity,
      'shipCountryCode': ?instance.shipCountryCode,
      'shipPostalCode': ?instance.shipPostalCode,
      'shipEmail': ?instance.shipEmail,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

CreateOrderResult _$CreateOrderResultFromJson(Map<String, dynamic> json) =>
    CreateOrderResult(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      publicRef: json['publicRef'] as String,
    );

Map<String, dynamic> _$CreateOrderResultToJson(CreateOrderResult instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'publicRef': instance.publicRef,
    };

Map<String, dynamic> _$UpdateOrderShippingInputToJson(
  UpdateOrderShippingInput instance,
) => <String, dynamic>{
  'shipName': instance.shipName,
  'shipPhone': instance.shipPhone,
  'shipAddress1': instance.shipAddress1,
  'shipAddress2': instance.shipAddress2,
  'shipProvince': instance.shipProvince,
  'shipCity': instance.shipCity,
  'shipCountryCode': instance.shipCountryCode,
  'shipEmail': instance.shipEmail,
  'note': ?instance.note,
};

OrderItemTechnologyOption _$OrderItemTechnologyOptionFromJson(
  Map<String, dynamic> json,
) => OrderItemTechnologyOption(
  technologyId: json['technologyId'] as String,
  technologyCode: json['technologyCode'] as String,
  technologyName: json['technologyName'] as String,
  driverKind: $enumDecodeNullable(
    _$TechnologyDriverKindEnumMap,
    json['driverKind'],
    unknownValue: TechnologyDriverKind.unknown,
  ),
  available: json['available'] as bool,
  reasonCode: json['reasonCode'] as String?,
  message: json['message'] as String?,
);

Map<String, dynamic> _$OrderItemTechnologyOptionToJson(
  OrderItemTechnologyOption instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'technologyCode': instance.technologyCode,
  'technologyName': instance.technologyName,
  'driverKind': ?_$TechnologyDriverKindEnumMap[instance.driverKind],
  'available': instance.available,
  'reasonCode': ?instance.reasonCode,
  'message': ?instance.message,
};

const _$TechnologyDriverKindEnumMap = {
  TechnologyDriverKind.stitchCount: 'stitch_count',
  TechnologyDriverKind.printArea: 'print_area',
  TechnologyDriverKind.colorCount: 'color_count',
  TechnologyDriverKind.positionCount: 'position_count',
  TechnologyDriverKind.unknown: '__unknown__',
};

OrderItemTechnologyOptions _$OrderItemTechnologyOptionsFromJson(
  Map<String, dynamic> json,
) => OrderItemTechnologyOptions(
  currentTechnologyId: json['currentTechnologyId'] as String,
  editable: json['editable'] as bool,
  reasonCode: json['reasonCode'] as String?,
  options: (json['options'] as List<dynamic>)
      .map((e) => OrderItemTechnologyOption.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OrderItemTechnologyOptionsToJson(
  OrderItemTechnologyOptions instance,
) => <String, dynamic>{
  'currentTechnologyId': instance.currentTechnologyId,
  'editable': instance.editable,
  'reasonCode': ?instance.reasonCode,
  'options': instance.options.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$UpdateOrderItemInputPositionToJson(
  UpdateOrderItemInputPosition instance,
) => <String, dynamic>{
  'printPosition': instance.printPosition,
  'driverQty': ?instance.driverQty,
};

Map<String, dynamic> _$UpdateOrderItemInputToJson(
  UpdateOrderItemInput instance,
) => <String, dynamic>{
  'quantity': ?instance.quantity,
  'technologyId': ?instance.technologyId,
  'expectedTechnologyId': ?instance.expectedTechnologyId,
  'difficultyLevel': ?_$OrderDifficultyLevelEnumMap[instance.difficultyLevel],
  'itemNote': ?instance.itemNote,
  'adminNote': ?instance.adminNote,
  'designNote': ?instance.designNote,
  'positions': ?instance.positions?.map((e) => e.toJson()).toList(),
  'optionMaterialIds': ?instance.optionMaterialIds,
};

CancelOrderItemResult _$CancelOrderItemResultFromJson(
  Map<String, dynamic> json,
) => CancelOrderItemResult(
  returnDocCode: json['returnDocCode'] as String?,
  orderStatus: json['orderStatus'] as String,
);

Map<String, dynamic> _$CancelOrderItemResultToJson(
  CancelOrderItemResult instance,
) => <String, dynamic>{
  'returnDocCode': ?instance.returnDocCode,
  'orderStatus': instance.orderStatus,
};

RefundOrderItemResult _$RefundOrderItemResultFromJson(
  Map<String, dynamic> json,
) => RefundOrderItemResult(
  returnDocCode: json['returnDocCode'] as String?,
  orderStatus: json['orderStatus'] as String,
  refundAmount: json['refundAmount'] as Money,
);

Map<String, dynamic> _$RefundOrderItemResultToJson(
  RefundOrderItemResult instance,
) => <String, dynamic>{
  'returnDocCode': ?instance.returnDocCode,
  'orderStatus': instance.orderStatus,
  'refundAmount': instance.refundAmount,
};

OrderLogEntry _$OrderLogEntryFromJson(Map<String, dynamic> json) =>
    OrderLogEntry(
      at: json['at'] as String,
      action: json['action'] as String,
      entityType: json['entityType'] as String,
      summary: json['summary'] as String,
      actorName: json['actorName'] as String?,
    );

Map<String, dynamic> _$OrderLogEntryToJson(OrderLogEntry instance) =>
    <String, dynamic>{
      'at': instance.at,
      'action': instance.action,
      'entityType': instance.entityType,
      'summary': instance.summary,
      'actorName': ?instance.actorName,
    };

Map<String, dynamic> _$AfterShipClaimPayloadPhotoToJson(
  AfterShipClaimPayloadPhoto instance,
) => <String, dynamic>{'s3Key': instance.s3Key};

Map<String, dynamic> _$AfterShipClaimPayloadToJson(
  AfterShipClaimPayload instance,
) => <String, dynamic>{
  'fault': _$AfterShipFaultEnumMap[instance.fault]!,
  'description': instance.description,
  'photos': instance.photos.map((e) => e.toJson()).toList(),
  'unitIds': instance.unitIds,
};

const _$AfterShipFaultEnumMap = {
  AfterShipFault.shipping: 'shipping',
  AfterShipFault.production: 'production',
};

AfterShipUnit _$AfterShipUnitFromJson(Map<String, dynamic> json) =>
    AfterShipUnit(
      unitId: json['unitId'] as String,
      unitCode: json['unitCode'] as String,
      orderItemId: json['orderItemId'] as String,
      status: json['status'] as String,
      qcUserId: json['qcUserId'] as String?,
      qcName: json['qcName'] as String?,
    );

Map<String, dynamic> _$AfterShipUnitToJson(AfterShipUnit instance) =>
    <String, dynamic>{
      'unitId': instance.unitId,
      'unitCode': instance.unitCode,
      'orderItemId': instance.orderItemId,
      'status': instance.status,
      'qcUserId': ?instance.qcUserId,
      'qcName': ?instance.qcName,
    };

const _$OrderOrderByEnumMap = {
  OrderOrderBy.orderCode: 'orderCode',
  OrderOrderBy.status: 'status',
  OrderOrderBy.sellingTotal: 'sellingTotal',
  OrderOrderBy.createdAt: 'createdAt',
  OrderOrderBy.updatedAt: 'updatedAt',
};
