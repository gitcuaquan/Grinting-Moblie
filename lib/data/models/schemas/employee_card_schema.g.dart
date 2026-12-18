// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_card_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$IssueEmployeeCardInputToJson(
  IssueEmployeeCardInput instance,
) => <String, dynamic>{'userId': instance.userId};

Map<String, dynamic> _$RevokeEmployeeCardInputToJson(
  RevokeEmployeeCardInput instance,
) => <String, dynamic>{
  'status': _$EmployeeCardStatusEnumMap[instance.status]!,
  'reason': instance.reason,
};

const _$EmployeeCardStatusEnumMap = {
  EmployeeCardStatus.active: 'active',
  EmployeeCardStatus.lost: 'lost',
  EmployeeCardStatus.revoked: 'revoked',
  EmployeeCardStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$ReissueEmployeeCardInputToJson(
  ReissueEmployeeCardInput instance,
) => <String, dynamic>{'reason': instance.reason};

Map<String, dynamic> _$ScanEmployeeCardInputToJson(
  ScanEmployeeCardInput instance,
) => <String, dynamic>{'qrPayload': instance.qrPayload};
