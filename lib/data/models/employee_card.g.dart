// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeCard _$EmployeeCardFromJson(Map<String, dynamic> json) => EmployeeCard(
  id: json['id'] as String,
  userId: json['userId'] as String,
  workshopId: json['workshopId'] as String,
  cardCode: json['cardCode'] as String,
  qrPayload: json['qrPayload'] as String,
  status: $enumDecode(
    _$EmployeeCardStatusEnumMap,
    json['status'],
    unknownValue: EmployeeCardStatus.unknown,
  ),
  replacesCardId: json['replacesCardId'] as String?,
  revokeReason: json['revokeReason'] as String?,
  issuedAt: json['issuedAt'] as String,
  revokedAt: json['revokedAt'] as String?,
);

Map<String, dynamic> _$EmployeeCardToJson(EmployeeCard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'workshopId': instance.workshopId,
      'cardCode': instance.cardCode,
      'qrPayload': instance.qrPayload,
      'status': _$EmployeeCardStatusEnumMap[instance.status]!,
      'replacesCardId': ?instance.replacesCardId,
      'revokeReason': ?instance.revokeReason,
      'issuedAt': instance.issuedAt,
      'revokedAt': ?instance.revokedAt,
    };

const _$EmployeeCardStatusEnumMap = {
  EmployeeCardStatus.active: 'active',
  EmployeeCardStatus.lost: 'lost',
  EmployeeCardStatus.revoked: 'revoked',
  EmployeeCardStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$EmployeeCardSearchParamsToJson(
  EmployeeCardSearchParams instance,
) => <String, dynamic>{
  'status': ?_$EmployeeCardStatusEnumMap[instance.status],
  'orderBy': ?instance.orderBy,
  'fields': ?instance.fields,
};

EmployeeCardScanResult _$EmployeeCardScanResultFromJson(
  Map<String, dynamic> json,
) => EmployeeCardScanResult(
  userId: json['userId'] as String,
  fullName: json['fullName'] as String,
  cardCode: json['cardCode'] as String,
  workshopId: json['workshopId'] as String,
);

Map<String, dynamic> _$EmployeeCardScanResultToJson(
  EmployeeCardScanResult instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'fullName': instance.fullName,
  'cardCode': instance.cardCode,
  'workshopId': instance.workshopId,
};

const _$EmployeeCardOrderByEnumMap = {
  EmployeeCardOrderBy.cardCode: 'cardCode',
  EmployeeCardOrderBy.status: 'status',
  EmployeeCardOrderBy.issuedAt: 'issuedAt',
  EmployeeCardOrderBy.revokedAt: 'revokedAt',
};
