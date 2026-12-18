// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardKpis _$DashboardKpisFromJson(Map<String, dynamic> json) =>
    DashboardKpis(
      pendingItems: (json['pendingItems'] as num).toInt(),
      pendingOrders: (json['pendingOrders'] as num).toInt(),
      unitsOnLine: (json['unitsOnLine'] as num).toInt(),
      unitsRunning: (json['unitsRunning'] as num).toInt(),
      machinesRunning: (json['machinesRunning'] as num).toInt(),
      machinesTotal: (json['machinesTotal'] as num).toInt(),
      qcWaiting: (json['qcWaiting'] as num).toInt(),
      packReadyOrders: (json['packReadyOrders'] as num).toInt(),
      gatheringOrders: (json['gatheringOrders'] as num).toInt(),
      shipmentsUnsent: (json['shipmentsUnsent'] as num).toInt(),
      slowOrders: (json['slowOrders'] as num).toInt(),
      slowOrderDays: (json['slowOrderDays'] as num).toInt(),
    );

Map<String, dynamic> _$DashboardKpisToJson(DashboardKpis instance) =>
    <String, dynamic>{
      'pendingItems': instance.pendingItems,
      'pendingOrders': instance.pendingOrders,
      'unitsOnLine': instance.unitsOnLine,
      'unitsRunning': instance.unitsRunning,
      'machinesRunning': instance.machinesRunning,
      'machinesTotal': instance.machinesTotal,
      'qcWaiting': instance.qcWaiting,
      'packReadyOrders': instance.packReadyOrders,
      'gatheringOrders': instance.gatheringOrders,
      'shipmentsUnsent': instance.shipmentsUnsent,
      'slowOrders': instance.slowOrders,
      'slowOrderDays': instance.slowOrderDays,
    };

DashboardAttentionSample _$DashboardAttentionSampleFromJson(
  Map<String, dynamic> json,
) => DashboardAttentionSample(
  id: json['id'] as String,
  label: json['label'] as String,
);

Map<String, dynamic> _$DashboardAttentionSampleToJson(
  DashboardAttentionSample instance,
) => <String, dynamic>{'id': instance.id, 'label': instance.label};

DashboardAttentionItem _$DashboardAttentionItemFromJson(
  Map<String, dynamic> json,
) => DashboardAttentionItem(
  key: $enumDecode(
    _$DashboardAttentionKeyEnumMap,
    json['key'],
    unknownValue: DashboardAttentionKey.unknown,
  ),
  count: (json['count'] as num).toInt(),
  samples: (json['samples'] as List<dynamic>)
      .map((e) => DashboardAttentionSample.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DashboardAttentionItemToJson(
  DashboardAttentionItem instance,
) => <String, dynamic>{
  'key': _$DashboardAttentionKeyEnumMap[instance.key]!,
  'count': instance.count,
  'samples': instance.samples.map((e) => e.toJson()).toList(),
};

const _$DashboardAttentionKeyEnumMap = {
  DashboardAttentionKey.missingDesign: 'missing_design',
  DashboardAttentionKey.stalledUnits: 'stalled_units',
  DashboardAttentionKey.qcFailed: 'qc_failed',
  DashboardAttentionKey.draftDocuments: 'draft_documents',
  DashboardAttentionKey.blankShortage: 'blank_shortage',
  DashboardAttentionKey.materialNegative: 'material_negative',
  DashboardAttentionKey.productNoPosition: 'product_no_position',
  DashboardAttentionKey.unknown: '__unknown__',
};

DashboardAttention _$DashboardAttentionFromJson(Map<String, dynamic> json) =>
    DashboardAttention(
      items: (json['items'] as List<dynamic>)
          .map(
            (e) => DashboardAttentionItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      stalledHours: (json['stalledHours'] as num).toDouble(),
    );

Map<String, dynamic> _$DashboardAttentionToJson(DashboardAttention instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'stalledHours': instance.stalledHours,
    };

DashboardOrdersDailyPoint _$DashboardOrdersDailyPointFromJson(
  Map<String, dynamic> json,
) => DashboardOrdersDailyPoint(
  date: json['date'] as String,
  orders: (json['orders'] as num).toInt(),
  items: (json['items'] as num).toInt(),
  cancelled: (json['cancelled'] as num).toInt(),
);

Map<String, dynamic> _$DashboardOrdersDailyPointToJson(
  DashboardOrdersDailyPoint instance,
) => <String, dynamic>{
  'date': instance.date,
  'orders': instance.orders,
  'items': instance.items,
  'cancelled': instance.cancelled,
};

DashboardOrdersDaily _$DashboardOrdersDailyFromJson(
  Map<String, dynamic> json,
) => DashboardOrdersDaily(
  days: $enumDecode(
    _$DashboardOrdersDailyRangeEnumMap,
    json['days'],
    unknownValue: DashboardOrdersDailyRange.unknown,
  ),
  timeZone: json['timeZone'] as String,
  from: json['from'] as String,
  to: json['to'] as String,
  total: (json['total'] as num).toInt(),
  average: (json['average'] as num).toDouble(),
  totalCancelled: (json['totalCancelled'] as num).toInt(),
  series: (json['series'] as List<dynamic>)
      .map((e) => DashboardOrdersDailyPoint.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DashboardOrdersDailyToJson(
  DashboardOrdersDaily instance,
) => <String, dynamic>{
  'days': _$DashboardOrdersDailyRangeEnumMap[instance.days]!,
  'timeZone': instance.timeZone,
  'from': instance.from,
  'to': instance.to,
  'total': instance.total,
  'average': instance.average,
  'totalCancelled': instance.totalCancelled,
  'series': instance.series.map((e) => e.toJson()).toList(),
};

const _$DashboardOrdersDailyRangeEnumMap = {
  DashboardOrdersDailyRange.d7: 7,
  DashboardOrdersDailyRange.d30: 30,
  DashboardOrdersDailyRange.d90: 90,
  DashboardOrdersDailyRange.unknown: -1,
};

DashboardStockAlertSummary _$DashboardStockAlertSummaryFromJson(
  Map<String, dynamic> json,
) => DashboardStockAlertSummary(
  blanks: (json['blanks'] as num).toInt(),
  orders: (json['orders'] as num).toInt(),
  items: (json['items'] as num).toInt(),
);

Map<String, dynamic> _$DashboardStockAlertSummaryToJson(
  DashboardStockAlertSummary instance,
) => <String, dynamic>{
  'blanks': instance.blanks,
  'orders': instance.orders,
  'items': instance.items,
};

DashboardStockAlertRowSampleOrder _$DashboardStockAlertRowSampleOrderFromJson(
  Map<String, dynamic> json,
) => DashboardStockAlertRowSampleOrder(
  id: json['id'] as String,
  code: json['code'] as String,
);

Map<String, dynamic> _$DashboardStockAlertRowSampleOrderToJson(
  DashboardStockAlertRowSampleOrder instance,
) => <String, dynamic>{'id': instance.id, 'code': instance.code};

DashboardStockAlertRow _$DashboardStockAlertRowFromJson(
  Map<String, dynamic> json,
) => DashboardStockAlertRow(
  productVariantId: json['productVariantId'] as String,
  sku: json['sku'] as String?,
  name: json['name'] as String,
  available: (json['available'] as num).toInt(),
  needed: (json['needed'] as num).toInt(),
  remaining: (json['remaining'] as num).toInt(),
  shortage: (json['shortage'] as num).toInt(),
  orders: (json['orders'] as num).toInt(),
  sampleOrders: (json['sampleOrders'] as List<dynamic>)
      .map(
        (e) => DashboardStockAlertRowSampleOrder.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
  level: $enumDecode(
    _$DashboardStockAlertLevelEnumMap,
    json['level'],
    unknownValue: DashboardStockAlertLevel.unknown,
  ),
  stockUrl: json['stockUrl'] as String,
);

Map<String, dynamic> _$DashboardStockAlertRowToJson(
  DashboardStockAlertRow instance,
) => <String, dynamic>{
  'productVariantId': instance.productVariantId,
  'sku': ?instance.sku,
  'name': instance.name,
  'available': instance.available,
  'needed': instance.needed,
  'remaining': instance.remaining,
  'shortage': instance.shortage,
  'orders': instance.orders,
  'sampleOrders': instance.sampleOrders.map((e) => e.toJson()).toList(),
  'level': _$DashboardStockAlertLevelEnumMap[instance.level]!,
  'stockUrl': instance.stockUrl,
};

const _$DashboardStockAlertLevelEnumMap = {
  DashboardStockAlertLevel.out: 'out',
  DashboardStockAlertLevel.low: 'low',
  DashboardStockAlertLevel.unknown: '__unknown__',
};

DashboardStockAlerts _$DashboardStockAlertsFromJson(
  Map<String, dynamic> json,
) => DashboardStockAlerts(
  threshold: (json['threshold'] as num).toInt(),
  outOfStock: DashboardStockAlertSummary.fromJson(
    json['outOfStock'] as Map<String, dynamic>,
  ),
  lowStock: DashboardStockAlertSummary.fromJson(
    json['lowStock'] as Map<String, dynamic>,
  ),
  rows: (json['rows'] as List<dynamic>)
      .map((e) => DashboardStockAlertRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  truncated: json['truncated'] as bool,
);

Map<String, dynamic> _$DashboardStockAlertsToJson(
  DashboardStockAlerts instance,
) => <String, dynamic>{
  'threshold': instance.threshold,
  'outOfStock': instance.outOfStock.toJson(),
  'lowStock': instance.lowStock.toJson(),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
  'truncated': instance.truncated,
};
