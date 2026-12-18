// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VariantReservation _$VariantReservationFromJson(Map<String, dynamic> json) =>
    VariantReservation(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderStatus: json['orderStatus'] as String,
      itemStatus: json['itemStatus'] as String,
      qty: (json['qty'] as num).toInt(),
      reservedAt: json['reservedAt'] as String,
    );

Map<String, dynamic> _$VariantReservationToJson(VariantReservation instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderStatus': instance.orderStatus,
      'itemStatus': instance.itemStatus,
      'qty': instance.qty,
      'reservedAt': instance.reservedAt,
    };

StockRow _$StockRowFromJson(Map<String, dynamic> json) => StockRow(
  itemKind: $enumDecode(
    _$InventoryItemKindEnumMap,
    json['itemKind'],
    unknownValue: InventoryItemKind.unknown,
  ),
  itemId: json['itemId'] as String,
  sku: json['sku'] as String?,
  name: json['name'] as String?,
  productId: json['productId'] as String?,
  productSku: json['productSku'] as String?,
  variantName: json['variantName'] as String?,
  uom: json['uom'] as String?,
  qty: (json['qty'] as num).toInt(),
  reservedQty: (json['reservedQty'] as num).toInt(),
  availableQty: (json['availableQty'] as num).toInt(),
  avgCost: json['avgCost'] as Money?,
  value: json['value'] as Money?,
  asOf: json['asOf'] as String?,
  isActive: json['isActive'] as bool?,
  hasLedger: json['hasLedger'] as bool,
);

Map<String, dynamic> _$StockRowToJson(StockRow instance) => <String, dynamic>{
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'sku': ?instance.sku,
  'name': ?instance.name,
  'productId': ?instance.productId,
  'productSku': ?instance.productSku,
  'variantName': ?instance.variantName,
  'uom': ?instance.uom,
  'qty': instance.qty,
  'reservedQty': instance.reservedQty,
  'availableQty': instance.availableQty,
  'avgCost': ?instance.avgCost,
  'value': ?instance.value,
  'asOf': ?instance.asOf,
  'isActive': ?instance.isActive,
  'hasLedger': instance.hasLedger,
};

const _$InventoryItemKindEnumMap = {
  InventoryItemKind.productVariant: 'product_variant',
  InventoryItemKind.material: 'material',
  InventoryItemKind.unknown: '__unknown__',
};

StockSummaryRow _$StockSummaryRowFromJson(Map<String, dynamic> json) =>
    StockSummaryRow(
      itemKind: $enumDecode(
        _$InventoryItemKindEnumMap,
        json['itemKind'],
        unknownValue: InventoryItemKind.unknown,
      ),
      itemId: json['itemId'] as String,
      sku: json['sku'] as String?,
      name: json['name'] as String?,
      variantName: json['variantName'] as String?,
      uom: json['uom'] as String?,
      openingQty: (json['openingQty'] as num).toInt(),
      openingValue: json['openingValue'] as Money,
      inQty: (json['inQty'] as num).toInt(),
      inValue: json['inValue'] as Money,
      outQty: (json['outQty'] as num).toInt(),
      outValue: json['outValue'] as Money,
      closingQty: (json['closingQty'] as num).toInt(),
      avgCost: json['avgCost'] as Money,
      closingValue: json['closingValue'] as Money,
    );

Map<String, dynamic> _$StockSummaryRowToJson(StockSummaryRow instance) =>
    <String, dynamic>{
      'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
      'itemId': instance.itemId,
      'sku': ?instance.sku,
      'name': ?instance.name,
      'variantName': ?instance.variantName,
      'uom': ?instance.uom,
      'openingQty': instance.openingQty,
      'openingValue': instance.openingValue,
      'inQty': instance.inQty,
      'inValue': instance.inValue,
      'outQty': instance.outQty,
      'outValue': instance.outValue,
      'closingQty': instance.closingQty,
      'avgCost': instance.avgCost,
      'closingValue': instance.closingValue,
    };

StockSummaryTotals _$StockSummaryTotalsFromJson(Map<String, dynamic> json) =>
    StockSummaryTotals(
      openingValue: json['openingValue'] as Money,
      inValue: json['inValue'] as Money,
      outValue: json['outValue'] as Money,
      closingValue: json['closingValue'] as Money,
    );

Map<String, dynamic> _$StockSummaryTotalsToJson(StockSummaryTotals instance) =>
    <String, dynamic>{
      'openingValue': instance.openingValue,
      'inValue': instance.inValue,
      'outValue': instance.outValue,
      'closingValue': instance.closingValue,
    };

Map<String, dynamic> _$StockSummaryParamsToJson(StockSummaryParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'itemKind': ?_$InventoryItemKindEnumMap[instance.itemKind],
      'keyword': ?instance.keyword,
      'onlyMoved': ?instance.onlyMoved,
    };

Map<String, dynamic> _$StockSearchParamsToJson(StockSearchParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'itemKind': ?_$InventoryItemKindEnumMap[instance.itemKind],
      'keyword': ?instance.keyword,
      'hasStock': ?instance.hasStock,
      'orderBy': ?instance.orderBy,
    };

LedgerEntry _$LedgerEntryFromJson(Map<String, dynamic> json) => LedgerEntry(
  id: json['id'] as String,
  seq: (json['seq'] as num).toInt(),
  createdAt: json['createdAt'] as String,
  qtyDelta: (json['qtyDelta'] as num).toInt(),
  unitCost: json['unitCost'] as Money,
  balanceQtyAfter: (json['balanceQtyAfter'] as num).toInt(),
  avgCostAfter: json['avgCostAfter'] as Money,
  valueDelta: json['valueDelta'] as Money,
  documentId: json['documentId'] as String,
  docCode: json['docCode'] as String,
  docType: $enumDecode(
    _$InventoryDocTypeEnumMap,
    json['docType'],
    unknownValue: InventoryDocType.unknown,
  ),
  reason: json['reason'] as String?,
  productionUnitId: json['productionUnitId'] as String?,
  unitCode: json['unitCode'] as String?,
  orderId: json['orderId'] as String?,
  orderCode: json['orderCode'] as String?,
  supplierId: json['supplierId'] as String?,
  supplierCode: json['supplierCode'] as String?,
  supplierName: json['supplierName'] as String?,
  supplierDocNo: json['supplierDocNo'] as String?,
  attachmentKey: json['attachmentKey'] as String?,
  createdByName: json['createdByName'] as String?,
  reversalOfDocCode: json['reversalOfDocCode'] as String?,
  reversedByDocCode: json['reversedByDocCode'] as String?,
);

Map<String, dynamic> _$LedgerEntryToJson(LedgerEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'seq': instance.seq,
      'createdAt': instance.createdAt,
      'qtyDelta': instance.qtyDelta,
      'unitCost': instance.unitCost,
      'balanceQtyAfter': instance.balanceQtyAfter,
      'avgCostAfter': instance.avgCostAfter,
      'valueDelta': instance.valueDelta,
      'documentId': instance.documentId,
      'docCode': instance.docCode,
      'docType': _$InventoryDocTypeEnumMap[instance.docType]!,
      'reason': ?instance.reason,
      'productionUnitId': ?instance.productionUnitId,
      'unitCode': ?instance.unitCode,
      'orderId': ?instance.orderId,
      'orderCode': ?instance.orderCode,
      'supplierId': ?instance.supplierId,
      'supplierCode': ?instance.supplierCode,
      'supplierName': ?instance.supplierName,
      'supplierDocNo': ?instance.supplierDocNo,
      'attachmentKey': ?instance.attachmentKey,
      'createdByName': ?instance.createdByName,
      'reversalOfDocCode': ?instance.reversalOfDocCode,
      'reversedByDocCode': ?instance.reversedByDocCode,
    };

const _$InventoryDocTypeEnumMap = {
  InventoryDocType.goodsReceipt: 'goods_receipt',
  InventoryDocType.stockOut: 'stock_out',
  InventoryDocType.disposal: 'disposal',
  InventoryDocType.countAdjustment: 'count_adjustment',
  InventoryDocType.reversal: 'reversal',
  InventoryDocType.costAdjustment: 'cost_adjustment',
  InventoryDocType.unknown: '__unknown__',
};

LedgerPeriodTotals _$LedgerPeriodTotalsFromJson(Map<String, dynamic> json) =>
    LedgerPeriodTotals(
      openingQty: (json['openingQty'] as num).toInt(),
      inQty: (json['inQty'] as num).toInt(),
      outQty: (json['outQty'] as num).toInt(),
      closingQty: (json['closingQty'] as num).toInt(),
      entryCount: (json['entryCount'] as num).toInt(),
    );

Map<String, dynamic> _$LedgerPeriodTotalsToJson(LedgerPeriodTotals instance) =>
    <String, dynamic>{
      'openingQty': instance.openingQty,
      'inQty': instance.inQty,
      'outQty': instance.outQty,
      'closingQty': instance.closingQty,
      'entryCount': instance.entryCount,
    };

Map<String, dynamic> _$LedgerSearchParamsToJson(LedgerSearchParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
      'itemId': instance.itemId,
      'docType': ?_$InventoryDocTypeEnumMap[instance.docType],
      'keyword': ?instance.keyword,
      'orderBy': ?instance.orderBy,
    };

InsufficientStockDetail _$InsufficientStockDetailFromJson(
  Map<String, dynamic> json,
) => InsufficientStockDetail(
  itemKind: $enumDecode(
    _$InventoryItemKindEnumMap,
    json['itemKind'],
    unknownValue: InventoryItemKind.unknown,
  ),
  itemId: json['itemId'] as String,
  requested: (json['requested'] as num).toInt(),
  onHand: (json['onHand'] as num).toInt(),
  reserved: (json['reserved'] as num?)?.toInt(),
  available: (json['available'] as num?)?.toInt(),
);

Map<String, dynamic> _$InsufficientStockDetailToJson(
  InsufficientStockDetail instance,
) => <String, dynamic>{
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'requested': instance.requested,
  'onHand': instance.onHand,
  'reserved': ?instance.reserved,
  'available': ?instance.available,
};

Map<String, dynamic> _$ReverseStockDocumentInputToJson(
  ReverseStockDocumentInput instance,
) => <String, dynamic>{'reason': instance.reason};

StockReconciliationItem _$StockReconciliationItemFromJson(
  Map<String, dynamic> json,
) => StockReconciliationItem(
  itemKind: $enumDecode(
    _$InventoryItemKindEnumMap,
    json['itemKind'],
    unknownValue: InventoryItemKind.unknown,
  ),
  itemId: json['itemId'] as String,
  sku: json['sku'] as String?,
  name: json['name'] as String?,
  variantName: json['variantName'] as String?,
  issues: (json['issues'] as List<dynamic>)
      .map(
        (e) => $enumDecode(
          _$StockReconciliationIssueKindEnumMap,
          e,
          unknownValue: StockReconciliationIssueKind.unknown,
        ),
      )
      .toList(),
  ledgerBalance: (json['ledgerBalance'] as num).toInt(),
  calculatedBalance: (json['calculatedBalance'] as num).toInt(),
  reservedQty: (json['reservedQty'] as num).toInt(),
  entryCount: (json['entryCount'] as num).toInt(),
  firstBreakDocCode: json['firstBreakDocCode'] as String?,
  firstBreakAt: json['firstBreakAt'] as String?,
);

Map<String, dynamic> _$StockReconciliationItemToJson(
  StockReconciliationItem instance,
) => <String, dynamic>{
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'sku': ?instance.sku,
  'name': ?instance.name,
  'variantName': ?instance.variantName,
  'issues': instance.issues
      .map((e) => _$StockReconciliationIssueKindEnumMap[e]!)
      .toList(),
  'ledgerBalance': instance.ledgerBalance,
  'calculatedBalance': instance.calculatedBalance,
  'reservedQty': instance.reservedQty,
  'entryCount': instance.entryCount,
  'firstBreakDocCode': ?instance.firstBreakDocCode,
  'firstBreakAt': ?instance.firstBreakAt,
};

const _$StockReconciliationIssueKindEnumMap = {
  StockReconciliationIssueKind.chainBreak: 'chain_break',
  StockReconciliationIssueKind.balanceMismatch: 'balance_mismatch',
  StockReconciliationIssueKind.negativeBalance: 'negative_balance',
  StockReconciliationIssueKind.overReserved: 'over_reserved',
  StockReconciliationIssueKind.unknown: '__unknown__',
};

StockReconciliationReport _$StockReconciliationReportFromJson(
  Map<String, dynamic> json,
) => StockReconciliationReport(
  checkedAt: json['checkedAt'] as String,
  itemCount: (json['itemCount'] as num).toInt(),
  items: (json['items'] as List<dynamic>)
      .map((e) => StockReconciliationItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StockReconciliationReportToJson(
  StockReconciliationReport instance,
) => <String, dynamic>{
  'checkedAt': instance.checkedAt,
  'itemCount': instance.itemCount,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

InventoryDocumentRef _$InventoryDocumentRefFromJson(
  Map<String, dynamic> json,
) => InventoryDocumentRef(
  documentId: json['documentId'] as String,
  docCode: json['docCode'] as String,
);

Map<String, dynamic> _$InventoryDocumentRefToJson(
  InventoryDocumentRef instance,
) => <String, dynamic>{
  'documentId': instance.documentId,
  'docCode': instance.docCode,
};

Map<String, dynamic> _$ReceiptDraftLineInputToJson(
  ReceiptDraftLineInput instance,
) => <String, dynamic>{
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'qty': instance.qty,
  'unitCost': instance.unitCost,
};

Map<String, dynamic> _$CreateReceiptDraftInputToJson(
  CreateReceiptDraftInput instance,
) => <String, dynamic>{
  'reason': ?instance.reason,
  'supplierId': ?instance.supplierId,
  'supplierName': ?instance.supplierName,
  'supplierDocNo': ?instance.supplierDocNo,
  'attachmentKey': ?instance.attachmentKey,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$ReceiptDraftSearchParamsToJson(
  ReceiptDraftSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'isPosted': ?instance.isPosted,
  'docCodes': ?instance.docCodes,
  'docType': ?_$InventoryDocTypeEnumMap[instance.docType],
  'keyword': ?instance.keyword,
  'orderBy': ?instance.orderBy,
};

StockDocument _$StockDocumentFromJson(Map<String, dynamic> json) =>
    StockDocument(
      id: json['id'] as String,
      docCode: json['docCode'] as String,
      docType: $enumDecode(
        _$InventoryDocTypeEnumMap,
        json['docType'],
        unknownValue: InventoryDocType.unknown,
      ),
      reason: json['reason'] as String?,
      attachmentKey: json['attachmentKey'] as String?,
      postedAt: json['postedAt'] as String?,
      issuePurpose: $enumDecodeNullable(
        _$StockIssuePurposeEnumMap,
        json['issuePurpose'],
        unknownValue: StockIssuePurpose.unknown,
      ),
      disposalKind: $enumDecodeNullable(
        _$DisposalKindEnumMap,
        json['disposalKind'],
        unknownValue: DisposalKind.unknown,
      ),
      reworkUnitId: json['reworkUnitId'] as String?,
      createdBy: json['createdBy'] as String?,
      createdByName: json['createdByName'] as String?,
      postedBy: json['postedBy'] as String?,
      postedByName: json['postedByName'] as String?,
      cancelledBy: json['cancelledBy'] as String?,
      cancelledByName: json['cancelledByName'] as String?,
      cancelledAt: json['cancelledAt'] as String?,
      supplierId: json['supplierId'] as String?,
      supplierCode: json['supplierCode'] as String?,
      supplierName: json['supplierName'] as String?,
      supplierDocNo: json['supplierDocNo'] as String?,
      totalQty: (json['totalQty'] as num?)?.toInt(),
      lineCount: (json['lineCount'] as num?)?.toInt(),
      orderId: json['orderId'] as String?,
      orderCode: json['orderCode'] as String?,
      reversalOfDocumentId: json['reversalOfDocumentId'] as String?,
      reversalOfDocCode: json['reversalOfDocCode'] as String?,
      reversedByDocumentId: json['reversedByDocumentId'] as String?,
      reversedByDocCode: json['reversedByDocCode'] as String?,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$StockDocumentToJson(StockDocument instance) =>
    <String, dynamic>{
      'id': instance.id,
      'docCode': instance.docCode,
      'docType': _$InventoryDocTypeEnumMap[instance.docType]!,
      'reason': ?instance.reason,
      'attachmentKey': ?instance.attachmentKey,
      'postedAt': ?instance.postedAt,
      'issuePurpose': ?_$StockIssuePurposeEnumMap[instance.issuePurpose],
      'disposalKind': ?_$DisposalKindEnumMap[instance.disposalKind],
      'reworkUnitId': ?instance.reworkUnitId,
      'createdBy': ?instance.createdBy,
      'createdByName': ?instance.createdByName,
      'postedBy': ?instance.postedBy,
      'postedByName': ?instance.postedByName,
      'cancelledBy': ?instance.cancelledBy,
      'cancelledByName': ?instance.cancelledByName,
      'cancelledAt': ?instance.cancelledAt,
      'supplierId': ?instance.supplierId,
      'supplierCode': ?instance.supplierCode,
      'supplierName': ?instance.supplierName,
      'supplierDocNo': ?instance.supplierDocNo,
      'totalQty': ?instance.totalQty,
      'lineCount': ?instance.lineCount,
      'orderId': ?instance.orderId,
      'orderCode': ?instance.orderCode,
      'reversalOfDocumentId': ?instance.reversalOfDocumentId,
      'reversalOfDocCode': ?instance.reversalOfDocCode,
      'reversedByDocumentId': ?instance.reversedByDocumentId,
      'reversedByDocCode': ?instance.reversedByDocCode,
      'createdAt': instance.createdAt,
      'updatedAt': ?instance.updatedAt,
    };

const _$StockIssuePurposeEnumMap = {
  StockIssuePurpose.production: 'production',
  StockIssuePurpose.test: 'test',
  StockIssuePurpose.other: 'other',
  StockIssuePurpose.unknown: '__unknown__',
};

const _$DisposalKindEnumMap = {
  DisposalKind.rework: 'rework',
  DisposalKind.warehouseLoss: 'warehouse_loss',
  DisposalKind.unknown: '__unknown__',
};

Map<String, dynamic> _$StockDocumentSearchParamsToJson(
  StockDocumentSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'docType': ?_$InventoryDocTypeEnumMap[instance.docType],
  'docCodes': ?instance.docCodes,
  'issuePurpose': ?_$StockIssuePurposeEnumMap[instance.issuePurpose],
  'isPosted': ?instance.isPosted,
  'orderId': ?instance.orderId,
  'keyword': ?instance.keyword,
  'orderBy': ?instance.orderBy,
};

StockDocumentLine _$StockDocumentLineFromJson(Map<String, dynamic> json) =>
    StockDocumentLine(
      id: json['id'] as String,
      itemKind: $enumDecode(
        _$InventoryItemKindEnumMap,
        json['itemKind'],
        unknownValue: InventoryItemKind.unknown,
      ),
      itemId: json['itemId'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      variantName: json['variantName'] as String?,
      uom: json['uom'] as String?,
      qty: (json['qty'] as num).toInt(),
      unitCost: json['unitCost'] as Money,
      prevUnitCost: json['prevUnitCost'] as Money?,
      unitCode: json['unitCode'] as String?,
    );

Map<String, dynamic> _$StockDocumentLineToJson(StockDocumentLine instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
      'itemId': instance.itemId,
      'sku': instance.sku,
      'name': instance.name,
      'variantName': ?instance.variantName,
      'uom': ?instance.uom,
      'qty': instance.qty,
      'unitCost': instance.unitCost,
      'prevUnitCost': ?instance.prevUnitCost,
      'unitCode': ?instance.unitCode,
    };

ReceiptDiscrepancy _$ReceiptDiscrepancyFromJson(Map<String, dynamic> json) =>
    ReceiptDiscrepancy(
      id: json['id'] as String,
      itemKind: $enumDecode(
        _$InventoryItemKindEnumMap,
        json['itemKind'],
        unknownValue: InventoryItemKind.unknown,
      ),
      itemId: json['itemId'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      kind: $enumDecode(
        _$InventoryDiscrepancyKindEnumMap,
        json['kind'],
        unknownValue: InventoryDiscrepancyKind.unknown,
      ),
      qty: (json['qty'] as num).toInt(),
      note: json['note'] as String?,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$ReceiptDiscrepancyToJson(ReceiptDiscrepancy instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
      'itemId': instance.itemId,
      'sku': instance.sku,
      'name': instance.name,
      'kind': _$InventoryDiscrepancyKindEnumMap[instance.kind]!,
      'qty': instance.qty,
      'note': ?instance.note,
      'createdAt': instance.createdAt,
    };

const _$InventoryDiscrepancyKindEnumMap = {
  InventoryDiscrepancyKind.shortage: 'shortage',
  InventoryDiscrepancyKind.surplus: 'surplus',
  InventoryDiscrepancyKind.damaged: 'damaged',
  InventoryDiscrepancyKind.substandard: 'substandard',
  InventoryDiscrepancyKind.unknown: '__unknown__',
};

StockDocumentDetail _$StockDocumentDetailFromJson(Map<String, dynamic> json) =>
    StockDocumentDetail(
      document: StockDocument.fromJson(
        json['document'] as Map<String, dynamic>,
      ),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => StockDocumentLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      discrepancies: (json['discrepancies'] as List<dynamic>)
          .map((e) => ReceiptDiscrepancy.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StockDocumentDetailToJson(
  StockDocumentDetail instance,
) => <String, dynamic>{
  'document': instance.document.toJson(),
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'discrepancies': instance.discrepancies.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$PostReceiptLineInputToJson(
  PostReceiptLineInput instance,
) => <String, dynamic>{
  'lineId': instance.lineId,
  'receivedQty': instance.receivedQty,
};

Map<String, dynamic> _$PostReceiptDiscrepancyInputToJson(
  PostReceiptDiscrepancyInput instance,
) => <String, dynamic>{
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'kind': _$InventoryDiscrepancyKindEnumMap[instance.kind]!,
  'qty': instance.qty,
  'note': ?instance.note,
};

Map<String, dynamic> _$PostReceiptDraftInputToJson(
  PostReceiptDraftInput instance,
) => <String, dynamic>{
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'discrepancies': ?instance.discrepancies?.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$StockIssueLineInputToJson(
  StockIssueLineInput instance,
) => <String, dynamic>{
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'qty': instance.qty,
};

Map<String, dynamic> _$CreateStockIssueInputToJson(
  CreateStockIssueInput instance,
) => <String, dynamic>{
  'reason': instance.reason,
  'issuePurpose': _$StockIssuePurposeEnumMap[instance.issuePurpose]!,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$CostAdjustmentLineInputToJson(
  CostAdjustmentLineInput instance,
) => <String, dynamic>{
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'unitCost': instance.unitCost,
};

Map<String, dynamic> _$CreateCostAdjustmentInputToJson(
  CreateCostAdjustmentInput instance,
) => <String, dynamic>{
  'reason': instance.reason,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$CreateDisposalInputToJson(
  CreateDisposalInput instance,
) => <String, dynamic>{
  'reason': instance.reason,
  'disposalKind': _$DisposalKindEnumMap[instance.disposalKind]!,
  'reworkUnitId': ?instance.reworkUnitId,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};

StockExportDetailRow _$StockExportDetailRowFromJson(
  Map<String, dynamic> json,
) => StockExportDetailRow(
  occurredAt: json['occurredAt'] as String,
  docCode: json['docCode'] as String,
  docType: $enumDecode(
    _$InventoryDocTypeEnumMap,
    json['docType'],
    unknownValue: InventoryDocType.unknown,
  ),
  issuePurpose: $enumDecodeNullable(
    _$StockIssuePurposeEnumMap,
    json['issuePurpose'],
    unknownValue: StockIssuePurpose.unknown,
  ),
  disposalKind: $enumDecodeNullable(
    _$DisposalKindEnumMap,
    json['disposalKind'],
    unknownValue: DisposalKind.unknown,
  ),
  reason: json['reason'] as String?,
  supplierCode: json['supplierCode'] as String?,
  supplierName: json['supplierName'] as String?,
  supplierDocNo: json['supplierDocNo'] as String?,
  attachmentUrl: json['attachmentUrl'] as String?,
  itemKind: $enumDecode(
    _$InventoryItemKindEnumMap,
    json['itemKind'],
    unknownValue: InventoryItemKind.unknown,
  ),
  itemId: json['itemId'] as String,
  sku: json['sku'] as String,
  name: json['name'] as String,
  variantName: json['variantName'] as String?,
  uom: json['uom'] as String?,
  qtyIn: (json['qtyIn'] as num).toInt(),
  qtyOut: (json['qtyOut'] as num).toInt(),
  balanceAfter: (json['balanceAfter'] as num).toInt(),
  unitCost: json['unitCost'] as Money,
  amount: json['amount'] as Money,
  createdByName: json['createdByName'] as String?,
  docCreatedAt: json['docCreatedAt'] as String,
  postedByName: json['postedByName'] as String?,
);

Map<String, dynamic> _$StockExportDetailRowToJson(
  StockExportDetailRow instance,
) => <String, dynamic>{
  'occurredAt': instance.occurredAt,
  'docCode': instance.docCode,
  'docType': _$InventoryDocTypeEnumMap[instance.docType]!,
  'issuePurpose': ?_$StockIssuePurposeEnumMap[instance.issuePurpose],
  'disposalKind': ?_$DisposalKindEnumMap[instance.disposalKind],
  'reason': ?instance.reason,
  'supplierCode': ?instance.supplierCode,
  'supplierName': ?instance.supplierName,
  'supplierDocNo': ?instance.supplierDocNo,
  'attachmentUrl': ?instance.attachmentUrl,
  'itemKind': _$InventoryItemKindEnumMap[instance.itemKind]!,
  'itemId': instance.itemId,
  'sku': instance.sku,
  'name': instance.name,
  'variantName': ?instance.variantName,
  'uom': ?instance.uom,
  'qtyIn': instance.qtyIn,
  'qtyOut': instance.qtyOut,
  'balanceAfter': instance.balanceAfter,
  'unitCost': instance.unitCost,
  'amount': instance.amount,
  'createdByName': ?instance.createdByName,
  'docCreatedAt': instance.docCreatedAt,
  'postedByName': ?instance.postedByName,
};

StockExportIssueRow _$StockExportIssueRowFromJson(Map<String, dynamic> json) =>
    StockExportIssueRow(
      kind: $enumDecode(
        _$StockExportIssueKindEnumMap,
        json['kind'],
        unknownValue: StockExportIssueKind.unknown,
      ),
      occurredAt: json['occurredAt'] as String,
      docCode: json['docCode'] as String,
      detail: $enumDecodeNullable(
        _$InventoryDiscrepancyKindEnumMap,
        json['detail'],
        unknownValue: InventoryDiscrepancyKind.unknown,
      ),
      sku: json['sku'] as String?,
      name: json['name'] as String?,
      qty: (json['qty'] as num?)?.toInt(),
      note: json['note'] as String?,
      createdByName: json['createdByName'] as String?,
      actionByName: json['actionByName'] as String?,
    );

Map<String, dynamic> _$StockExportIssueRowToJson(
  StockExportIssueRow instance,
) => <String, dynamic>{
  'kind': _$StockExportIssueKindEnumMap[instance.kind]!,
  'occurredAt': instance.occurredAt,
  'docCode': instance.docCode,
  'detail': ?_$InventoryDiscrepancyKindEnumMap[instance.detail],
  'sku': ?instance.sku,
  'name': ?instance.name,
  'qty': ?instance.qty,
  'note': ?instance.note,
  'createdByName': ?instance.createdByName,
  'actionByName': ?instance.actionByName,
};

const _$StockExportIssueKindEnumMap = {
  StockExportIssueKind.receiptDiscrepancy: 'receipt_discrepancy',
  StockExportIssueKind.draftCancelled: 'draft_cancelled',
  StockExportIssueKind.unknown: '__unknown__',
};

StockExportMetaChunk _$StockExportMetaChunkFromJson(
  Map<String, dynamic> json,
) => StockExportMetaChunk(totalEntries: (json['totalEntries'] as num).toInt());

Map<String, dynamic> _$StockExportMetaChunkToJson(
  StockExportMetaChunk instance,
) => <String, dynamic>{'totalEntries': instance.totalEntries};

StockExportSummaryChunk _$StockExportSummaryChunkFromJson(
  Map<String, dynamic> json,
) => StockExportSummaryChunk(
  rows: (json['rows'] as List<dynamic>)
      .map((e) => StockSummaryRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StockExportSummaryChunkToJson(
  StockExportSummaryChunk instance,
) => <String, dynamic>{'rows': instance.rows.map((e) => e.toJson()).toList()};

StockExportDetailChunk _$StockExportDetailChunkFromJson(
  Map<String, dynamic> json,
) => StockExportDetailChunk(
  rows: (json['rows'] as List<dynamic>)
      .map((e) => StockExportDetailRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StockExportDetailChunkToJson(
  StockExportDetailChunk instance,
) => <String, dynamic>{'rows': instance.rows.map((e) => e.toJson()).toList()};

StockExportIssuesChunk _$StockExportIssuesChunkFromJson(
  Map<String, dynamic> json,
) => StockExportIssuesChunk(
  rows: (json['rows'] as List<dynamic>)
      .map((e) => StockExportIssueRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StockExportIssuesChunkToJson(
  StockExportIssuesChunk instance,
) => <String, dynamic>{'rows': instance.rows.map((e) => e.toJson()).toList()};

StockExportErrorChunk _$StockExportErrorChunkFromJson(
  Map<String, dynamic> json,
) => StockExportErrorChunk(message: json['message'] as String);

Map<String, dynamic> _$StockExportErrorChunkToJson(
  StockExportErrorChunk instance,
) => <String, dynamic>{'message': instance.message};

const _$InventoryStockOrderByEnumMap = {
  InventoryStockOrderBy.sku: 'sku',
  InventoryStockOrderBy.name: 'name',
  InventoryStockOrderBy.productSku: 'productSku',
  InventoryStockOrderBy.qty: 'qty',
  InventoryStockOrderBy.avgCost: 'avgCost',
  InventoryStockOrderBy.value: 'value',
  InventoryStockOrderBy.asOf: 'asOf',
};

const _$LedgerOrderByEnumMap = {
  LedgerOrderBy.crCode: 'crCode',
  LedgerOrderBy.docType: 'docType',
};

const _$ReceiptDraftOrderByEnumMap = {
  ReceiptDraftOrderBy.docCode: 'docCode',
  ReceiptDraftOrderBy.postedAt: 'postedAt',
  ReceiptDraftOrderBy.createdAt: 'createdAt',
  ReceiptDraftOrderBy.updatedAt: 'updatedAt',
};
