// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_sla.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionSlaThresholds _$ProductionSlaThresholdsFromJson(
  Map<String, dynamic> json,
) => ProductionSlaThresholds(
  level1Hours: (json['level1Hours'] as num).toInt(),
  level2Hours: (json['level2Hours'] as num).toInt(),
  level3Hours: (json['level3Hours'] as num).toInt(),
  level4Hours: (json['level4Hours'] as num).toInt(),
);

Map<String, dynamic> _$ProductionSlaThresholdsToJson(
  ProductionSlaThresholds instance,
) => <String, dynamic>{
  'level1Hours': instance.level1Hours,
  'level2Hours': instance.level2Hours,
  'level3Hours': instance.level3Hours,
  'level4Hours': instance.level4Hours,
};

ProductionSlaLateItem _$ProductionSlaLateItemFromJson(
  Map<String, dynamic> json,
) => ProductionSlaLateItem(
  id: json['id'] as String,
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  orderCreatedAt: json['orderCreatedAt'] as String,
  orderStatus: json['orderStatus'] as String,
  lineSequence: (json['lineSequence'] as num).toInt(),
  productName: json['productName'] as String,
  variantName: json['variantName'] as String?,
  productImageUrl: json['productImageUrl'] as String?,
  quantity: (json['quantity'] as num).toInt(),
  status: json['status'] as String,
  ageHours: json['ageHours'] as num,
  ageDays: json['ageDays'] as num,
  slaLevel: (json['slaLevel'] as num).toInt(),
  productionDoneAt: json['productionDoneAt'] as String?,
);

Map<String, dynamic> _$ProductionSlaLateItemToJson(
  ProductionSlaLateItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderNumber': ?instance.orderNumber,
  'orderCreatedAt': instance.orderCreatedAt,
  'orderStatus': instance.orderStatus,
  'lineSequence': instance.lineSequence,
  'productName': instance.productName,
  'variantName': ?instance.variantName,
  'productImageUrl': ?instance.productImageUrl,
  'quantity': instance.quantity,
  'status': instance.status,
  'ageHours': instance.ageHours,
  'ageDays': instance.ageDays,
  'slaLevel': instance.slaLevel,
  'productionDoneAt': ?instance.productionDoneAt,
};

ProductionSlaSummary _$ProductionSlaSummaryFromJson(
  Map<String, dynamic> json,
) => ProductionSlaSummary(
  level0Count: (json['level0Count'] as num).toInt(),
  level1Count: (json['level1Count'] as num).toInt(),
  level2Count: (json['level2Count'] as num).toInt(),
  level3Count: (json['level3Count'] as num).toInt(),
  level4Count: (json['level4Count'] as num).toInt(),
  totalLateOrders: (json['totalLateOrders'] as num).toInt(),
  totalOpenOrders: (json['totalOpenOrders'] as num).toInt(),
);

Map<String, dynamic> _$ProductionSlaSummaryToJson(
  ProductionSlaSummary instance,
) => <String, dynamic>{
  'level0Count': instance.level0Count,
  'level1Count': instance.level1Count,
  'level2Count': instance.level2Count,
  'level3Count': instance.level3Count,
  'level4Count': instance.level4Count,
  'totalLateOrders': instance.totalLateOrders,
  'totalOpenOrders': instance.totalOpenOrders,
};
