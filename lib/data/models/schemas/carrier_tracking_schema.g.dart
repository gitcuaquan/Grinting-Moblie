// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carrier_tracking_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CarrierTrackingRefreshInputToJson(
  CarrierTrackingRefreshInput instance,
) => <String, dynamic>{'orderIds': instance.orderIds};

Map<String, dynamic> _$CarrierTrackingManualStatusInputToJson(
  CarrierTrackingManualStatusInput instance,
) => <String, dynamic>{
  'orderIds': instance.orderIds,
  'status': _$CarrierTrackingManualStatusEnumMap[instance.status],
  'note': ?instance.note,
};

const _$CarrierTrackingManualStatusEnumMap = {
  CarrierTrackingManualStatus.labelCreated: 'label_created',
  CarrierTrackingManualStatus.inWarehouse: 'in_warehouse',
  CarrierTrackingManualStatus.inTransit: 'in_transit',
  CarrierTrackingManualStatus.outForDelivery: 'out_for_delivery',
  CarrierTrackingManualStatus.delivered: 'delivered',
  CarrierTrackingManualStatus.exception: 'exception',
};
