// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receivable_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ReceivableEntryInputToJson(
  ReceivableEntryInput instance,
) => <String, dynamic>{
  'entryType': _$ReceivableManualEntryTypeEnumMap[instance.entryType]!,
  'amount': instance.amount,
  'occurredOn': instance.occurredOn,
  'note': ?instance.note,
};

const _$ReceivableManualEntryTypeEnumMap = {
  ReceivableManualEntryType.openingBalance: 'opening_balance',
  ReceivableManualEntryType.payment: 'payment',
  ReceivableManualEntryType.payout: 'payout',
  ReceivableManualEntryType.adjustment: 'adjustment',
};
