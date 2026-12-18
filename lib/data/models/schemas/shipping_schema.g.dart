// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ShipPackageInputToJson(ShipPackageInput instance) =>
    <String, dynamic>{
      'shippingLineId': ?instance.shippingLineId,
      'weightGrams': ?instance.weightGrams,
      'lengthMm': ?instance.lengthMm,
      'widthMm': ?instance.widthMm,
      'heightMm': ?instance.heightMm,
    };

Map<String, dynamic> _$AddShipmentStatusInputToJson(
  AddShipmentStatusInput instance,
) => <String, dynamic>{
  'status': _$ShipmentStatusEnumMap[instance.status]!,
  'occurredAt': ?instance.occurredAt,
  'rawPayload': ?instance.rawPayload,
};

const _$ShipmentStatusEnumMap = {
  ShipmentStatus.created: 'created',
  ShipmentStatus.inTransit: 'in_transit',
  ShipmentStatus.delivered: 'delivered',
  ShipmentStatus.failed: 'failed',
  ShipmentStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$UpdateTrackingNumberInputToJson(
  UpdateTrackingNumberInput instance,
) => <String, dynamic>{'trackingNumber': instance.trackingNumber};

Map<String, dynamic> _$OriginAddressInputToJson(OriginAddressInput instance) =>
    <String, dynamic>{
      'address1': instance.address1,
      'address2': instance.address2,
      'city': instance.city,
      'province': instance.province,
      'postalCode': instance.postalCode,
      'countryCode': instance.countryCode,
    };

Map<String, dynamic> _$CreateCarrierInputToJson(CreateCarrierInput instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'description': ?instance.description,
      'originAddress': ?instance.originAddress?.toJson(),
      'isActive': ?instance.isActive,
    };

Map<String, dynamic> _$UpdateCarrierInputToJson(UpdateCarrierInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'originAddress': ?instance.originAddress?.toJson(),
      'isActive': instance.isActive,
    };

Map<String, dynamic> _$CoverageItemInputToJson(CoverageItemInput instance) =>
    <String, dynamic>{
      'countryCode': instance.countryCode,
      'stateCode': ?instance.stateCode,
    };

Map<String, dynamic> _$CreateShippingLineInputToJson(
  CreateShippingLineInput instance,
) => <String, dynamic>{
  'carrierId': instance.carrierId,
  'code': instance.code,
  'name': instance.name,
  'provider': ?instance.provider,
  'priority': instance.priority,
  'declaredPrice': instance.declaredPrice,
  'isPlatformShipping': ?instance.isPlatformShipping,
  'coverage': instance.coverage.map((e) => e.toJson()).toList(),
  'isActive': ?instance.isActive,
};

Map<String, dynamic> _$UpdateShippingLineInputToJson(
  UpdateShippingLineInput instance,
) => <String, dynamic>{
  'name': instance.name,
  'provider': instance.provider,
  'priority': instance.priority,
  'declaredPrice': instance.declaredPrice,
  'isPlatformShipping': ?instance.isPlatformShipping,
  'coverage': instance.coverage.map((e) => e.toJson()).toList(),
  'isActive': instance.isActive,
};

Map<String, dynamic> _$CancelOrderItemInputToJson(
  CancelOrderItemInput instance,
) => <String, dynamic>{'reason': ?instance.reason};

Map<String, dynamic> _$HoldOrderItemInputToJson(HoldOrderItemInput instance) =>
    <String, dynamic>{
      'kind': _$HoldOrderItemKindEnumMap[instance.kind]!,
      'reason': instance.reason,
    };

const _$HoldOrderItemKindEnumMap = {
  HoldOrderItemKind.hold: 'hold',
  HoldOrderItemKind.pause: 'pause',
};

Map<String, dynamic> _$RefundOrderItemInputToJson(
  RefundOrderItemInput instance,
) => <String, dynamic>{'amount': ?instance.amount, 'reason': instance.reason};

Map<String, dynamic> _$ManualTrackingInputToJson(
  ManualTrackingInput instance,
) => <String, dynamic>{
  'carrierName': instance.carrierName,
  'trackingNumber': instance.trackingNumber,
  'labelKey': instance.labelKey,
  'labelUrl': instance.labelUrl,
};
