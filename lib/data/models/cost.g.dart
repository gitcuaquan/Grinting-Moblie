// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderItemCost _$OrderItemCostFromJson(Map<String, dynamic> json) =>
    OrderItemCost(
      orderItemId: json['orderItemId'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      variantSku: json['variantSku'] as String,
      variantName: json['variantName'] as String?,
      optionValues: (json['optionValues'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      quantity: (json['quantity'] as num).toInt(),
      sellingTotal: json['sellingTotal'] as Money,
      estBlankCost: json['estBlankCost'] as Money?,
      estMaterialCost: json['estMaterialCost'] as Money?,
      estProcessingCost: json['estProcessingCost'] as Money?,
      estTotal: json['estTotal'] as Money?,
      missingNorms: (json['missingNorms'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      estComputedAt: json['estComputedAt'] as String?,
      actBlankCost: json['actBlankCost'] as Money?,
      actMaterialCost: json['actMaterialCost'] as Money?,
      actMachineCost: json['actMachineCost'] as Money?,
      actLaborCost: json['actLaborCost'] as Money?,
      actReworkCost: json['actReworkCost'] as Money?,
      actTotal: json['actTotal'] as Money?,
      missingRates: (json['missingRates'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      actComputedAt: json['actComputedAt'] as String?,
    );

Map<String, dynamic> _$OrderItemCostToJson(OrderItemCost instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'variantName': ?instance.variantName,
      'optionValues': ?instance.optionValues,
      'quantity': instance.quantity,
      'sellingTotal': instance.sellingTotal,
      'estBlankCost': ?instance.estBlankCost,
      'estMaterialCost': ?instance.estMaterialCost,
      'estProcessingCost': ?instance.estProcessingCost,
      'estTotal': ?instance.estTotal,
      'missingNorms': instance.missingNorms,
      'estComputedAt': ?instance.estComputedAt,
      'actBlankCost': ?instance.actBlankCost,
      'actMaterialCost': ?instance.actMaterialCost,
      'actMachineCost': ?instance.actMachineCost,
      'actLaborCost': ?instance.actLaborCost,
      'actReworkCost': ?instance.actReworkCost,
      'actTotal': ?instance.actTotal,
      'missingRates': instance.missingRates,
      'actComputedAt': ?instance.actComputedAt,
    };

OrderCost _$OrderCostFromJson(Map<String, dynamic> json) => OrderCost(
  sellingTotal: json['sellingTotal'] as Money,
  estTotal: json['estTotal'] as Money?,
  isComplete: json['isComplete'] as bool,
  missingNorms: (json['missingNorms'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  costBasis: json['costBasis'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => OrderItemCost.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OrderCostToJson(OrderCost instance) => <String, dynamic>{
  'sellingTotal': instance.sellingTotal,
  'estTotal': ?instance.estTotal,
  'isComplete': instance.isComplete,
  'missingNorms': instance.missingNorms,
  'costBasis': instance.costBasis,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

CostNormGap _$CostNormGapFromJson(Map<String, dynamic> json) => CostNormGap(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderItemId: json['orderItemId'] as String,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  variantName: json['variantName'] as String?,
  optionValues: (json['optionValues'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  missingNorms: (json['missingNorms'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  missingRates: (json['missingRates'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  estComputedAt: json['estComputedAt'] as String?,
  orderCreatedAt: json['orderCreatedAt'] as String,
);

Map<String, dynamic> _$CostNormGapToJson(CostNormGap instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantName': ?instance.variantName,
      'optionValues': ?instance.optionValues,
      'missingNorms': instance.missingNorms,
      'missingRates': instance.missingRates,
      'estComputedAt': ?instance.estComputedAt,
      'orderCreatedAt': instance.orderCreatedAt,
    };

Map<String, dynamic> _$CostNormGapParamsToJson(CostNormGapParams instance) =>
    <String, dynamic>{'limit': ?instance.limit};

CostVariance _$CostVarianceFromJson(Map<String, dynamic> json) => CostVariance(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderItemId: json['orderItemId'] as String,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  variantName: json['variantName'] as String?,
  optionValues: (json['optionValues'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  technologyCode: json['technologyCode'] as String,
  difficultyLevel: json['difficultyLevel'] as String?,
  quantity: (json['quantity'] as num).toInt(),
  sellingTotal: json['sellingTotal'] as Money,
  estTotal: json['estTotal'] as Money,
  actTotal: json['actTotal'] as Money,
  variance: json['variance'] as Money,
  variancePercent: (json['variancePercent'] as num?)?.toDouble(),
  reworkCost: json['reworkCost'] as Money?,
  missingRates: (json['missingRates'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  estComputedAt: json['estComputedAt'] as String?,
  actComputedAt: json['actComputedAt'] as String?,
);

Map<String, dynamic> _$CostVarianceToJson(CostVariance instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantName': ?instance.variantName,
      'optionValues': ?instance.optionValues,
      'technologyCode': instance.technologyCode,
      'difficultyLevel': ?instance.difficultyLevel,
      'quantity': instance.quantity,
      'sellingTotal': instance.sellingTotal,
      'estTotal': instance.estTotal,
      'actTotal': instance.actTotal,
      'variance': instance.variance,
      'variancePercent': ?instance.variancePercent,
      'reworkCost': ?instance.reworkCost,
      'missingRates': instance.missingRates,
      'estComputedAt': ?instance.estComputedAt,
      'actComputedAt': ?instance.actComputedAt,
    };

Map<String, dynamic> _$CostVarianceParamsToJson(CostVarianceParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'sellerId': ?instance.sellerId,
      'technologyId': ?instance.technologyId,
      'limit': ?instance.limit,
    };
