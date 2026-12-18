// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarrierServiceCoverage _$CarrierServiceCoverageFromJson(
  Map<String, dynamic> json,
) => CarrierServiceCoverage(
  countryCode: json['countryCode'] as String,
  stateCode: json['stateCode'] as String?,
);

Map<String, dynamic> _$CarrierServiceCoverageToJson(
  CarrierServiceCoverage instance,
) => <String, dynamic>{
  'countryCode': instance.countryCode,
  'stateCode': ?instance.stateCode,
};

ShippingLine _$ShippingLineFromJson(Map<String, dynamic> json) => ShippingLine(
  id: json['id'] as String,
  carrierId: json['carrierId'] as String,
  carrierCode: json['carrierCode'] as String,
  carrierName: json['carrierName'] as String,
  carrierIsActive: json['carrierIsActive'] as bool,
  code: json['code'] as String,
  name: json['name'] as String,
  isActive: json['isActive'] as bool,
  priority: (json['priority'] as num).toInt(),
  provider: json['provider'] as String?,
  declaredPrice: (json['declaredPrice'] as num).toInt(),
  isPlatformShipping: json['isPlatformShipping'] as bool,
  coverage: (json['coverage'] as List<dynamic>)
      .map((e) => CarrierServiceCoverage.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$ShippingLineToJson(ShippingLine instance) =>
    <String, dynamic>{
      'id': instance.id,
      'carrierId': instance.carrierId,
      'carrierCode': instance.carrierCode,
      'carrierName': instance.carrierName,
      'carrierIsActive': instance.carrierIsActive,
      'code': instance.code,
      'name': instance.name,
      'isActive': instance.isActive,
      'priority': instance.priority,
      'provider': ?instance.provider,
      'declaredPrice': instance.declaredPrice,
      'isPlatformShipping': instance.isPlatformShipping,
      'coverage': instance.coverage.map((e) => e.toJson()).toList(),
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

Map<String, dynamic> _$ShippingLineParamsToJson(ShippingLineParams instance) =>
    <String, dynamic>{
      'isActive': ?instance.isActive,
      'carrierId': ?instance.carrierId,
    };

CarrierOriginAddress _$CarrierOriginAddressFromJson(
  Map<String, dynamic> json,
) => CarrierOriginAddress(
  address1: json['address1'] as String?,
  address2: json['address2'] as String?,
  city: json['city'] as String?,
  province: json['province'] as String?,
  postalCode: json['postalCode'] as String?,
  countryCode: json['countryCode'] as String?,
);

Map<String, dynamic> _$CarrierOriginAddressToJson(
  CarrierOriginAddress instance,
) => <String, dynamic>{
  'address1': ?instance.address1,
  'address2': ?instance.address2,
  'city': ?instance.city,
  'province': ?instance.province,
  'postalCode': ?instance.postalCode,
  'countryCode': ?instance.countryCode,
};

Carrier _$CarrierFromJson(Map<String, dynamic> json) => Carrier(
  id: json['id'] as String,
  workshopId: json['workshopId'] as String?,
  code: json['code'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  originAddress: CarrierOriginAddress.fromJson(
    json['originAddress'] as Map<String, dynamic>,
  ),
  isActive: json['isActive'] as bool,
  shippingLineCount: (json['shippingLineCount'] as num).toInt(),
  integrationAdapterKey: json['integrationAdapterKey'] as String?,
  integrationConfigured: json['integrationConfigured'] as bool,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$CarrierToJson(Carrier instance) => <String, dynamic>{
  'id': instance.id,
  'workshopId': ?instance.workshopId,
  'code': instance.code,
  'name': instance.name,
  'description': ?instance.description,
  'originAddress': instance.originAddress.toJson(),
  'isActive': instance.isActive,
  'shippingLineCount': instance.shippingLineCount,
  'integrationAdapterKey': ?instance.integrationAdapterKey,
  'integrationConfigured': instance.integrationConfigured,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

Map<String, dynamic> _$CarrierParamsToJson(CarrierParams instance) =>
    <String, dynamic>{'isActive': ?instance.isActive};

CarrierAdapterOptionCredentialField
_$CarrierAdapterOptionCredentialFieldFromJson(Map<String, dynamic> json) =>
    CarrierAdapterOptionCredentialField(
      key: json['key'] as String,
      label: json['label'] as String,
      type: $enumDecode(
        _$CarrierCredentialFieldTypeEnumMap,
        json['type'],
        unknownValue: CarrierCredentialFieldType.unknown,
      ),
      required: json['required'] as bool,
    );

Map<String, dynamic> _$CarrierAdapterOptionCredentialFieldToJson(
  CarrierAdapterOptionCredentialField instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'type': _$CarrierCredentialFieldTypeEnumMap[instance.type]!,
  'required': instance.required,
};

const _$CarrierCredentialFieldTypeEnumMap = {
  CarrierCredentialFieldType.text: 'text',
  CarrierCredentialFieldType.password: 'password',
  CarrierCredentialFieldType.unknown: '__unknown__',
};

CarrierAdapterOption _$CarrierAdapterOptionFromJson(
  Map<String, dynamic> json,
) => CarrierAdapterOption(
  key: json['key'] as String,
  displayName: json['displayName'] as String,
  credentialFields: (json['credentialFields'] as List<dynamic>)
      .map(
        (e) => CarrierAdapterOptionCredentialField.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
);

Map<String, dynamic> _$CarrierAdapterOptionToJson(
  CarrierAdapterOption instance,
) => <String, dynamic>{
  'key': instance.key,
  'displayName': instance.displayName,
  'credentialFields': instance.credentialFields.map((e) => e.toJson()).toList(),
};

CarrierIntegrationCredentialFieldView
_$CarrierIntegrationCredentialFieldViewFromJson(Map<String, dynamic> json) =>
    CarrierIntegrationCredentialFieldView(
      key: json['key'] as String,
      label: json['label'] as String,
      type: $enumDecode(
        _$CarrierCredentialFieldTypeEnumMap,
        json['type'],
        unknownValue: CarrierCredentialFieldType.unknown,
      ),
      required: json['required'] as bool,
      configured: json['configured'] as bool,
    );

Map<String, dynamic> _$CarrierIntegrationCredentialFieldViewToJson(
  CarrierIntegrationCredentialFieldView instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'type': _$CarrierCredentialFieldTypeEnumMap[instance.type]!,
  'required': instance.required,
  'configured': instance.configured,
};

CarrierIntegrationViewCapabilities _$CarrierIntegrationViewCapabilitiesFromJson(
  Map<String, dynamic> json,
) => CarrierIntegrationViewCapabilities(
  testConnection: json['testConnection'] as bool,
  createShipment: json['createShipment'] as bool,
  getLabel: json['getLabel'] as bool,
  trackShipment: json['trackShipment'] as bool,
);

Map<String, dynamic> _$CarrierIntegrationViewCapabilitiesToJson(
  CarrierIntegrationViewCapabilities instance,
) => <String, dynamic>{
  'testConnection': instance.testConnection,
  'createShipment': instance.createShipment,
  'getLabel': instance.getLabel,
  'trackShipment': instance.trackShipment,
};

CarrierIntegrationView _$CarrierIntegrationViewFromJson(
  Map<String, dynamic> json,
) => CarrierIntegrationView(
  carrierId: json['carrierId'] as String,
  adapterKey: json['adapterKey'] as String?,
  adapterName: json['adapterName'] as String?,
  configured: json['configured'] as bool,
  autoBuyLabel: json['autoBuyLabel'] as bool,
  capabilities: json['capabilities'] == null
      ? null
      : CarrierIntegrationViewCapabilities.fromJson(
          json['capabilities'] as Map<String, dynamic>,
        ),
  credentialFields: (json['credentialFields'] as List<dynamic>)
      .map(
        (e) => CarrierIntegrationCredentialFieldView.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
  lastTestedAt: json['lastTestedAt'] as String?,
  lastTestStatus: json['lastTestStatus'] as String?,
  lastTestCode: json['lastTestCode'] as String?,
  availableAdapters: (json['availableAdapters'] as List<dynamic>)
      .map((e) => CarrierAdapterOption.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CarrierIntegrationViewToJson(
  CarrierIntegrationView instance,
) => <String, dynamic>{
  'carrierId': instance.carrierId,
  'adapterKey': ?instance.adapterKey,
  'adapterName': ?instance.adapterName,
  'configured': instance.configured,
  'autoBuyLabel': instance.autoBuyLabel,
  'capabilities': ?instance.capabilities?.toJson(),
  'credentialFields': instance.credentialFields.map((e) => e.toJson()).toList(),
  'lastTestedAt': ?instance.lastTestedAt,
  'lastTestStatus': ?instance.lastTestStatus,
  'lastTestCode': ?instance.lastTestCode,
  'availableAdapters': instance.availableAdapters
      .map((e) => e.toJson())
      .toList(),
};

Map<String, dynamic> _$UpdateCarrierIntegrationInputToJson(
  UpdateCarrierIntegrationInput instance,
) => <String, dynamic>{
  'adapterKey': instance.adapterKey,
  'autoBuyLabel': ?instance.autoBuyLabel,
  'credentials': ?instance.credentials,
};

ResolvedServicePreview _$ResolvedServicePreviewFromJson(
  Map<String, dynamic> json,
) => ResolvedServicePreview(
  available: json['available'] as bool,
  service: json['service'] == null
      ? null
      : ShippingLine.fromJson(json['service'] as Map<String, dynamic>),
  reason: json['reason'] as String?,
  errorCode: json['errorCode'] as String?,
);

Map<String, dynamic> _$ResolvedServicePreviewToJson(
  ResolvedServicePreview instance,
) => <String, dynamic>{
  'available': instance.available,
  'service': ?instance.service?.toJson(),
  'reason': ?instance.reason,
  'errorCode': ?instance.errorCode,
};

Map<String, dynamic> _$ResolveServiceParamsToJson(
  ResolveServiceParams instance,
) => <String, dynamic>{
  'country': instance.country,
  'state': ?instance.state,
  'serviceCode': ?instance.serviceCode,
  'hasPlatformLabel': ?instance.hasPlatformLabel,
};

PackingQueueRow _$PackingQueueRowFromJson(Map<String, dynamic> json) =>
    PackingQueueRow(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String?,
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String?,
      shipName: json['shipName'] as String?,
      shipPhone: json['shipPhone'] as String?,
      shipAddress: json['shipAddress'] as String?,
      totalUnits: (json['totalUnits'] as num).toInt(),
      packedUnits: (json['packedUnits'] as num).toInt(),
      packageId: json['packageId'] as String?,
      packageCode: json['packageCode'] as String?,
      packageStatus: $enumDecodeNullable(
        _$PackageStatusEnumMap,
        json['packageStatus'],
        unknownValue: PackageStatus.unknown,
      ),
      orderCreatedAt: json['orderCreatedAt'] as String,
    );

Map<String, dynamic> _$PackingQueueRowToJson(PackingQueueRow instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'sellerId': instance.sellerId,
      'sellerName': ?instance.sellerName,
      'shipName': ?instance.shipName,
      'shipPhone': ?instance.shipPhone,
      'shipAddress': ?instance.shipAddress,
      'totalUnits': instance.totalUnits,
      'packedUnits': instance.packedUnits,
      'packageId': ?instance.packageId,
      'packageCode': ?instance.packageCode,
      'packageStatus': ?_$PackageStatusEnumMap[instance.packageStatus],
      'orderCreatedAt': instance.orderCreatedAt,
    };

const _$PackageStatusEnumMap = {
  PackageStatus.packing: 'packing',
  PackageStatus.packed: 'packed',
  PackageStatus.shipped: 'shipped',
  PackageStatus.unknown: '__unknown__',
};

GatheringOrderRow _$GatheringOrderRowFromJson(Map<String, dynamic> json) =>
    GatheringOrderRow(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String?,
      sellerName: json['sellerName'] as String?,
      orderStatus: json['orderStatus'] as String,
      totalUnits: (json['totalUnits'] as num).toInt(),
      passedUnits: (json['passedUnits'] as num).toInt(),
      orderCreatedAt: json['orderCreatedAt'] as String,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => GatheringLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GatheringOrderRowToJson(GatheringOrderRow instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'sellerName': ?instance.sellerName,
      'orderStatus': instance.orderStatus,
      'totalUnits': instance.totalUnits,
      'passedUnits': instance.passedUnits,
      'orderCreatedAt': instance.orderCreatedAt,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
    };

GatheringLine _$GatheringLineFromJson(Map<String, dynamic> json) =>
    GatheringLine(
      orderItemId: json['orderItemId'] as String,
      lineNo: (json['lineNo'] as num).toInt(),
      productName: json['productName'] as String,
      variantSku: json['variantSku'] as String,
      quantity: (json['quantity'] as num).toInt(),
      passedUnits: (json['passedUnits'] as num).toInt(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$GatheringLineToJson(GatheringLine instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'lineNo': instance.lineNo,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'quantity': instance.quantity,
      'passedUnits': instance.passedUnits,
      'status': instance.status,
    };

PackageUnit _$PackageUnitFromJson(Map<String, dynamic> json) => PackageUnit(
  unitId: json['unitId'] as String,
  unitCode: json['unitCode'] as String,
  qrPayload: json['qrPayload'] as String?,
  status: json['status'] as String,
  isPacked: json['isPacked'] as bool,
  productSku: json['productSku'] as String,
  variantSku: json['variantSku'] as String?,
  variantName: json['variantName'] as String?,
  variantWeight: json['variantWeight'] as num?,
);

Map<String, dynamic> _$PackageUnitToJson(PackageUnit instance) =>
    <String, dynamic>{
      'unitId': instance.unitId,
      'unitCode': instance.unitCode,
      'qrPayload': ?instance.qrPayload,
      'status': instance.status,
      'isPacked': instance.isPacked,
      'productSku': instance.productSku,
      'variantSku': ?instance.variantSku,
      'variantName': ?instance.variantName,
      'variantWeight': ?instance.variantWeight,
    };

PurchasedCarrierLabel _$PurchasedCarrierLabelFromJson(
  Map<String, dynamic> json,
) => PurchasedCarrierLabel(
  carrierName: json['carrierName'] as String,
  serviceName: json['serviceName'] as String?,
  trackingNumber: json['trackingNumber'] as String?,
);

Map<String, dynamic> _$PurchasedCarrierLabelToJson(
  PurchasedCarrierLabel instance,
) => <String, dynamic>{
  'carrierName': instance.carrierName,
  'serviceName': ?instance.serviceName,
  'trackingNumber': ?instance.trackingNumber,
};

PackageDetail _$PackageDetailFromJson(Map<String, dynamic> json) =>
    PackageDetail(
      id: json['id'] as String,
      packageCode: json['packageCode'] as String,
      status: $enumDecode(
        _$PackageStatusEnumMap,
        json['status'],
        unknownValue: PackageStatus.unknown,
      ),
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String?,
      orderStatus: json['orderStatus'] as String,
      shipName: json['shipName'] as String?,
      shipPhone: json['shipPhone'] as String?,
      shipAddress: json['shipAddress'] as String?,
      shipProvince: json['shipProvince'] as String?,
      shipCountryCode: json['shipCountryCode'] as String?,
      packedByName: json['packedByName'] as String?,
      packedAt: json['packedAt'] as String?,
      weightGrams: (json['weightGrams'] as num?)?.toInt(),
      lengthMm: (json['lengthMm'] as num?)?.toInt(),
      widthMm: (json['widthMm'] as num?)?.toInt(),
      heightMm: (json['heightMm'] as num?)?.toInt(),
      shippingLineCode: json['shippingLineCode'] as String?,
      units: (json['units'] as List<dynamic>)
          .map((e) => PackageUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
      remaining: (json['remaining'] as num).toInt(),
      suggestedWeightGrams: json['suggestedWeightGrams'] as num?,
      missingWeightUnits: (json['missingWeightUnits'] as List<dynamic>)
          .map((e) => PackageUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
      shipment: json['shipment'] == null
          ? null
          : Shipment.fromJson(json['shipment'] as Map<String, dynamic>),
      outsideLabel: json['outsideLabel'] == null
          ? null
          : OutsideLabel.fromJson(json['outsideLabel'] as Map<String, dynamic>),
      carrierLabel: json['carrierLabel'] == null
          ? null
          : PurchasedCarrierLabel.fromJson(
              json['carrierLabel'] as Map<String, dynamic>,
            ),
      labelCount: (json['labelCount'] as num).toInt(),
      labelLinks: (json['labelLinks'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$PackageDetailToJson(PackageDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'packageCode': instance.packageCode,
      'status': _$PackageStatusEnumMap[instance.status]!,
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'orderStatus': instance.orderStatus,
      'shipName': ?instance.shipName,
      'shipPhone': ?instance.shipPhone,
      'shipAddress': ?instance.shipAddress,
      'shipProvince': ?instance.shipProvince,
      'shipCountryCode': ?instance.shipCountryCode,
      'packedByName': ?instance.packedByName,
      'packedAt': ?instance.packedAt,
      'weightGrams': ?instance.weightGrams,
      'lengthMm': ?instance.lengthMm,
      'widthMm': ?instance.widthMm,
      'heightMm': ?instance.heightMm,
      'shippingLineCode': ?instance.shippingLineCode,
      'units': instance.units.map((e) => e.toJson()).toList(),
      'remaining': instance.remaining,
      'suggestedWeightGrams': ?instance.suggestedWeightGrams,
      'missingWeightUnits': instance.missingWeightUnits
          .map((e) => e.toJson())
          .toList(),
      'shipment': ?instance.shipment?.toJson(),
      'outsideLabel': ?instance.outsideLabel?.toJson(),
      'carrierLabel': ?instance.carrierLabel?.toJson(),
      'labelCount': instance.labelCount,
      'labelLinks': instance.labelLinks,
    };

OutsideLabel _$OutsideLabelFromJson(Map<String, dynamic> json) => OutsideLabel(
  carrierName: json['carrierName'] as String?,
  trackingNumber: json['trackingNumber'] as String?,
);

Map<String, dynamic> _$OutsideLabelToJson(OutsideLabel instance) =>
    <String, dynamic>{
      'carrierName': ?instance.carrierName,
      'trackingNumber': ?instance.trackingNumber,
    };

Map<String, dynamic> _$PackageSearchParamsToJson(
  PackageSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'status': ?_$PackageStatusEnumMap[instance.status],
  'orderId': ?instance.orderId,
  'shippingLineId': ?instance.shippingLineId,
  'keyword': ?instance.keyword,
  'packageCodes': ?instance.packageCodes,
  'orderBy': ?instance.orderBy,
};

PackageView _$PackageViewFromJson(Map<String, dynamic> json) => PackageView(
  id: json['id'] as String,
  packageCode: json['packageCode'] as String,
  status: $enumDecode(
    _$PackageStatusEnumMap,
    json['status'],
    unknownValue: PackageStatus.unknown,
  ),
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  orderStatus: json['orderStatus'] as String,
  shipName: json['shipName'] as String?,
  shipPhone: json['shipPhone'] as String?,
  shipAddress1: json['shipAddress1'] as String?,
  shipAddress2: json['shipAddress2'] as String?,
  shipProvince: json['shipProvince'] as String?,
  shipCity: json['shipCity'] as String?,
  shipCountryCode: json['shipCountryCode'] as String?,
  packedBy: json['packedBy'] as String?,
  packedByName: json['packedByName'] as String?,
  packedAt: json['packedAt'] as String?,
  weightGrams: (json['weightGrams'] as num?)?.toInt(),
  lengthMm: (json['lengthMm'] as num?)?.toInt(),
  widthMm: (json['widthMm'] as num?)?.toInt(),
  heightMm: (json['heightMm'] as num?)?.toInt(),
  shippingLineId: json['shippingLineId'] as String?,
);

Map<String, dynamic> _$PackageViewToJson(PackageView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'packageCode': instance.packageCode,
      'status': _$PackageStatusEnumMap[instance.status]!,
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'orderStatus': instance.orderStatus,
      'shipName': ?instance.shipName,
      'shipPhone': ?instance.shipPhone,
      'shipAddress1': ?instance.shipAddress1,
      'shipAddress2': ?instance.shipAddress2,
      'shipProvince': ?instance.shipProvince,
      'shipCity': ?instance.shipCity,
      'shipCountryCode': ?instance.shipCountryCode,
      'packedBy': ?instance.packedBy,
      'packedByName': ?instance.packedByName,
      'packedAt': ?instance.packedAt,
      'weightGrams': ?instance.weightGrams,
      'lengthMm': ?instance.lengthMm,
      'widthMm': ?instance.widthMm,
      'heightMm': ?instance.heightMm,
      'shippingLineId': ?instance.shippingLineId,
    };

Map<String, dynamic> _$ShipmentSearchParamsToJson(
  ShipmentSearchParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'status': ?_$ShipmentStatusEnumMap[instance.status],
  'carrierId': ?instance.carrierId,
  'shippingLineId': ?instance.shippingLineId,
  'orderId': ?instance.orderId,
  'hasTracking': ?instance.hasTracking,
  'keyword': ?instance.keyword,
  'trackingNumbers': ?instance.trackingNumbers,
  'orderBy': ?instance.orderBy,
};

const _$ShipmentStatusEnumMap = {
  ShipmentStatus.created: 'created',
  ShipmentStatus.inTransit: 'in_transit',
  ShipmentStatus.delivered: 'delivered',
  ShipmentStatus.failed: 'failed',
  ShipmentStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$CreatePackageInputToJson(CreatePackageInput instance) =>
    <String, dynamic>{'orderId': instance.orderId};

Map<String, dynamic> _$ScanUnitInputToJson(ScanUnitInput instance) =>
    <String, dynamic>{'unitId': instance.unitId};

ScanUnitResult _$ScanUnitResultFromJson(Map<String, dynamic> json) =>
    ScanUnitResult(
      unitCode: json['unitCode'] as String,
      remaining: (json['remaining'] as num).toInt(),
    );

Map<String, dynamic> _$ScanUnitResultToJson(ScanUnitResult instance) =>
    <String, dynamic>{
      'unitCode': instance.unitCode,
      'remaining': instance.remaining,
    };

ShipmentHistoryEntry _$ShipmentHistoryEntryFromJson(
  Map<String, dynamic> json,
) => ShipmentHistoryEntry(
  id: json['id'] as String,
  status: $enumDecode(
    _$ShipmentStatusEnumMap,
    json['status'],
    unknownValue: ShipmentStatus.unknown,
  ),
  occurredAt: json['occurredAt'] as String,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$ShipmentHistoryEntryToJson(
  ShipmentHistoryEntry instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': _$ShipmentStatusEnumMap[instance.status]!,
  'occurredAt': instance.occurredAt,
  'createdAt': instance.createdAt,
};

ShipmentSummary _$ShipmentSummaryFromJson(Map<String, dynamic> json) =>
    ShipmentSummary(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      packageId: json['packageId'] as String,
      packageCode: json['packageCode'] as String,
      carrierCode: json['carrierCode'] as String,
      carrierName: json['carrierName'] as String,
      shippingLineCode: json['shippingLineCode'] as String?,
      trackingNumber: json['trackingNumber'] as String?,
      trackingSource: $enumDecodeNullable(
        _$TrackingSourceEnumMap,
        json['trackingSource'],
        unknownValue: TrackingSource.unknown,
      ),
      trackingEnteredByName: json['trackingEnteredByName'] as String?,
      trackingEnteredAt: json['trackingEnteredAt'] as String?,
      labelS3Key: json['labelS3Key'] as String?,
      status: $enumDecode(
        _$ShipmentStatusEnumMap,
        json['status'],
        unknownValue: ShipmentStatus.unknown,
      ),
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$ShipmentSummaryToJson(ShipmentSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'packageId': instance.packageId,
      'packageCode': instance.packageCode,
      'carrierCode': instance.carrierCode,
      'carrierName': instance.carrierName,
      'shippingLineCode': ?instance.shippingLineCode,
      'trackingNumber': ?instance.trackingNumber,
      'trackingSource': ?_$TrackingSourceEnumMap[instance.trackingSource],
      'trackingEnteredByName': ?instance.trackingEnteredByName,
      'trackingEnteredAt': ?instance.trackingEnteredAt,
      'labelS3Key': ?instance.labelS3Key,
      'status': _$ShipmentStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt,
    };

const _$TrackingSourceEnumMap = {
  TrackingSource.api: 'api',
  TrackingSource.manual: 'manual',
  TrackingSource.imported: 'import',
  TrackingSource.unknown: '__unknown__',
};

Shipment _$ShipmentFromJson(Map<String, dynamic> json) => Shipment(
  id: json['id'] as String,
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  packageId: json['packageId'] as String,
  packageCode: json['packageCode'] as String,
  carrierCode: json['carrierCode'] as String,
  carrierName: json['carrierName'] as String,
  shippingLineCode: json['shippingLineCode'] as String?,
  trackingNumber: json['trackingNumber'] as String?,
  trackingSource: $enumDecodeNullable(
    _$TrackingSourceEnumMap,
    json['trackingSource'],
    unknownValue: TrackingSource.unknown,
  ),
  trackingEnteredByName: json['trackingEnteredByName'] as String?,
  trackingEnteredAt: json['trackingEnteredAt'] as String?,
  labelS3Key: json['labelS3Key'] as String?,
  status: $enumDecode(
    _$ShipmentStatusEnumMap,
    json['status'],
    unknownValue: ShipmentStatus.unknown,
  ),
  createdAt: json['createdAt'] as String,
  history: (json['history'] as List<dynamic>)
      .map((e) => ShipmentHistoryEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ShipmentToJson(Shipment instance) => <String, dynamic>{
  'id': instance.id,
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'packageId': instance.packageId,
  'packageCode': instance.packageCode,
  'carrierCode': instance.carrierCode,
  'carrierName': instance.carrierName,
  'shippingLineCode': ?instance.shippingLineCode,
  'trackingNumber': ?instance.trackingNumber,
  'trackingSource': ?_$TrackingSourceEnumMap[instance.trackingSource],
  'trackingEnteredByName': ?instance.trackingEnteredByName,
  'trackingEnteredAt': ?instance.trackingEnteredAt,
  'labelS3Key': ?instance.labelS3Key,
  'status': _$ShipmentStatusEnumMap[instance.status]!,
  'createdAt': instance.createdAt,
  'history': instance.history.map((e) => e.toJson()).toList(),
};

TrackingImportRow _$TrackingImportRowFromJson(Map<String, dynamic> json) =>
    TrackingImportRow(
      rowNumber: (json['rowNumber'] as num).toInt(),
      orderCode: json['orderCode'] as String,
      trackingNumber: json['trackingNumber'] as String,
      shipmentId: json['shipmentId'] as String?,
      carrierName: json['carrierName'] as String?,
      previousTrackingNumber: json['previousTrackingNumber'] as String?,
      action: $enumDecode(
        _$TrackingImportRowActionEnumMap,
        json['action'],
        unknownValue: TrackingImportRowAction.unknown,
      ),
      errors: (json['errors'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      warnings: (json['warnings'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$TrackingImportRowToJson(TrackingImportRow instance) =>
    <String, dynamic>{
      'rowNumber': instance.rowNumber,
      'orderCode': instance.orderCode,
      'trackingNumber': instance.trackingNumber,
      'shipmentId': ?instance.shipmentId,
      'carrierName': ?instance.carrierName,
      'previousTrackingNumber': ?instance.previousTrackingNumber,
      'action': _$TrackingImportRowActionEnumMap[instance.action]!,
      'errors': instance.errors,
      'warnings': instance.warnings,
    };

const _$TrackingImportRowActionEnumMap = {
  TrackingImportRowAction.update: 'update',
  TrackingImportRowAction.unchanged: 'unchanged',
  TrackingImportRowAction.error: 'error',
  TrackingImportRowAction.unknown: '__unknown__',
};

TrackingImportResult _$TrackingImportResultFromJson(
  Map<String, dynamic> json,
) => TrackingImportResult(
  fileName: json['fileName'] as String,
  totalRows: (json['totalRows'] as num).toInt(),
  updateCount: (json['updateCount'] as num).toInt(),
  unchangedCount: (json['unchangedCount'] as num).toInt(),
  errorCount: (json['errorCount'] as num).toInt(),
  warningCount: (json['warningCount'] as num).toInt(),
  committed: json['committed'] as bool,
  fileErrors: (json['fileErrors'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  rows: (json['rows'] as List<dynamic>)
      .map((e) => TrackingImportRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TrackingImportResultToJson(
  TrackingImportResult instance,
) => <String, dynamic>{
  'fileName': instance.fileName,
  'totalRows': instance.totalRows,
  'updateCount': instance.updateCount,
  'unchangedCount': instance.unchangedCount,
  'errorCount': instance.errorCount,
  'warningCount': instance.warningCount,
  'committed': instance.committed,
  'fileErrors': instance.fileErrors,
  'rows': instance.rows.map((e) => e.toJson()).toList(),
};

CarrierDispatchSummary _$CarrierDispatchSummaryFromJson(
  Map<String, dynamic> json,
) => CarrierDispatchSummary(
  orderId: json['orderId'] as String,
  carrierName: json['carrierName'] as String,
  serviceName: json['serviceName'] as String?,
  status: json['status'] as String?,
  trackingNumber: json['trackingNumber'] as String?,
  labelUrl: json['labelUrl'] as String?,
  errorMessage: json['errorMessage'] as String?,
  lastOutcome: $enumDecodeNullable(
    _$CarrierAttemptOutcomeEnumMap,
    json['lastOutcome'],
    unknownValue: CarrierAttemptOutcome.unknown,
  ),
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$CarrierDispatchSummaryToJson(
  CarrierDispatchSummary instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'carrierName': instance.carrierName,
  'serviceName': ?instance.serviceName,
  'status': ?instance.status,
  'trackingNumber': ?instance.trackingNumber,
  'labelUrl': ?instance.labelUrl,
  'errorMessage': ?instance.errorMessage,
  'lastOutcome': ?_$CarrierAttemptOutcomeEnumMap[instance.lastOutcome],
  'updatedAt': instance.updatedAt,
};

const _$CarrierAttemptOutcomeEnumMap = {
  CarrierAttemptOutcome.accepted: 'accepted',
  CarrierAttemptOutcome.rejected: 'rejected',
  CarrierAttemptOutcome.uncertain: 'uncertain',
  CarrierAttemptOutcome.preflightError: 'preflight_error',
  CarrierAttemptOutcome.unknown: '__unknown__',
};

CarrierDispatchAttempt _$CarrierDispatchAttemptFromJson(
  Map<String, dynamic> json,
) => CarrierDispatchAttempt(
  id: json['id'] as String,
  attemptId: json['attemptId'] as String,
  adapterKey: json['adapterKey'] as String,
  carrierName: json['carrierName'] as String?,
  actorName: json['actorName'] as String?,
  phase: json['phase'] as String,
  httpStatus: (json['httpStatus'] as num?)?.toInt(),
  requestPreview: json['requestPreview'] as Map<String, dynamic>?,
  requestTruncated: json['requestTruncated'] as bool,
  responsePreview: json['responsePreview'] as Map<String, dynamic>?,
  responseTruncated: json['responseTruncated'] as bool,
  outcome: json['outcome'] as String,
  errorCode: json['errorCode'] as String?,
  createdAt: json['createdAt'] as String,
  request: json['request'],
  response: json['response'],
);

Map<String, dynamic> _$CarrierDispatchAttemptToJson(
  CarrierDispatchAttempt instance,
) => <String, dynamic>{
  'id': instance.id,
  'attemptId': instance.attemptId,
  'adapterKey': instance.adapterKey,
  'carrierName': ?instance.carrierName,
  'actorName': ?instance.actorName,
  'phase': instance.phase,
  'httpStatus': ?instance.httpStatus,
  'requestPreview': ?instance.requestPreview,
  'requestTruncated': instance.requestTruncated,
  'responsePreview': ?instance.responsePreview,
  'responseTruncated': instance.responseTruncated,
  'outcome': instance.outcome,
  'errorCode': ?instance.errorCode,
  'createdAt': instance.createdAt,
  'request': ?instance.request,
  'response': ?instance.response,
};

ManualCarrierDispatchResult _$ManualCarrierDispatchResultFromJson(
  Map<String, dynamic> json,
) => ManualCarrierDispatchResult(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  status: json['status'] as String,
  carrierId: json['carrierId'] as String,
  carrierName: json['carrierName'] as String,
  shippingLineId: json['shippingLineId'] as String,
  serviceName: json['serviceName'] as String,
  trackingNumber: json['trackingNumber'] as String,
  previousStatus: json['previousStatus'] as String?,
  alreadyApplied: json['alreadyApplied'] as bool,
  lenfulTrackingQueued: json['lenfulTrackingQueued'] as bool,
);

Map<String, dynamic> _$ManualCarrierDispatchResultToJson(
  ManualCarrierDispatchResult instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'status': instance.status,
  'carrierId': instance.carrierId,
  'carrierName': instance.carrierName,
  'shippingLineId': instance.shippingLineId,
  'serviceName': instance.serviceName,
  'trackingNumber': instance.trackingNumber,
  'previousStatus': ?instance.previousStatus,
  'alreadyApplied': instance.alreadyApplied,
  'lenfulTrackingQueued': instance.lenfulTrackingQueued,
};

const _$PackageOrderByEnumMap = {
  PackageOrderBy.packageCode: 'packageCode',
  PackageOrderBy.packedAt: 'packedAt',
  PackageOrderBy.createdAt: 'createdAt',
  PackageOrderBy.orderCode: 'orderCode',
};

const _$ShipmentOrderByEnumMap = {
  ShipmentOrderBy.createdAt: 'createdAt',
  ShipmentOrderBy.status: 'status',
  ShipmentOrderBy.trackingNumber: 'trackingNumber',
  ShipmentOrderBy.orderCode: 'orderCode',
};
