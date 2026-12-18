// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'after_ship_claim_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$AfterShipClaimInputPhotoToJson(
  AfterShipClaimInputPhoto instance,
) => <String, dynamic>{'s3Key': instance.s3Key};

Map<String, dynamic> _$AfterShipClaimInputToJson(
  AfterShipClaimInput instance,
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

Map<String, dynamic> _$AfterShipRefundInputItemToJson(
  AfterShipRefundInputItem instance,
) => <String, dynamic>{'itemId': instance.itemId};

Map<String, dynamic> _$AfterShipRefundInputToJson(
  AfterShipRefundInput instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'claim': instance.claim.toJson(),
};
