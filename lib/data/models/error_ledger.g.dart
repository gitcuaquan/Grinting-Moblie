// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_ledger.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorLedgerRow _$ErrorLedgerRowFromJson(Map<String, dynamic> json) =>
    ErrorLedgerRow(
      reportId: json['reportId'] as String,
      source: $enumDecode(
        _$ErrorSourceEnumMap,
        json['source'],
        unknownValue: ErrorSource.unknown,
      ),
      createdAt: json['createdAt'] as String,
      unitCode: json['unitCode'] as String?,
      reworkUnitCode: json['reworkUnitCode'] as String?,
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      productName: json['productName'] as String,
      variantSku: json['variantSku'] as String,
      printPosition: json['printPosition'] as String?,
      stepName: json['stepName'] as String?,
      machineCode: json['machineCode'] as String?,
      failureReasonId: json['failureReasonId'] as String?,
      failureReasonLabel: json['failureReasonLabel'] as String?,
      responsibleUserId: json['responsibleUserId'] as String?,
      responsibleName: json['responsibleName'] as String?,
      reporterName: json['reporterName'] as String?,
      note: json['note'] as String?,
      photoUrls: (json['photoUrls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      reviewStatus: $enumDecode(
        _$ErrorReviewStatusEnumMap,
        json['reviewStatus'],
        unknownValue: ErrorReviewStatus.unknown,
      ),
      reviewedByName: json['reviewedByName'] as String?,
      reviewedAt: json['reviewedAt'] as String?,
      reviewNote: json['reviewNote'] as String?,
      errorValue: json['errorValue'] as Money,
      isLocked: json['isLocked'] as bool,
    );

Map<String, dynamic> _$ErrorLedgerRowToJson(ErrorLedgerRow instance) =>
    <String, dynamic>{
      'reportId': instance.reportId,
      'source': _$ErrorSourceEnumMap[instance.source]!,
      'createdAt': instance.createdAt,
      'unitCode': ?instance.unitCode,
      'reworkUnitCode': ?instance.reworkUnitCode,
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'printPosition': ?instance.printPosition,
      'stepName': ?instance.stepName,
      'machineCode': ?instance.machineCode,
      'failureReasonId': ?instance.failureReasonId,
      'failureReasonLabel': ?instance.failureReasonLabel,
      'responsibleUserId': ?instance.responsibleUserId,
      'responsibleName': ?instance.responsibleName,
      'reporterName': ?instance.reporterName,
      'note': ?instance.note,
      'photoUrls': instance.photoUrls,
      'reviewStatus': _$ErrorReviewStatusEnumMap[instance.reviewStatus]!,
      'reviewedByName': ?instance.reviewedByName,
      'reviewedAt': ?instance.reviewedAt,
      'reviewNote': ?instance.reviewNote,
      'errorValue': instance.errorValue,
      'isLocked': instance.isLocked,
    };

const _$ErrorSourceEnumMap = {
  ErrorSource.production: 'production',
  ErrorSource.qc: 'qc',
  ErrorSource.afterShip: 'after_ship',
  ErrorSource.afterShipShipping: 'after_ship_shipping',
  ErrorSource.unknown: '__unknown__',
};

const _$ErrorReviewStatusEnumMap = {
  ErrorReviewStatus.pending: 'pending',
  ErrorReviewStatus.confirmed: 'confirmed',
  ErrorReviewStatus.waived: 'waived',
  ErrorReviewStatus.unknown: '__unknown__',
};

Map<String, dynamic> _$ErrorLedgerParamsToJson(
  ErrorLedgerParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'status': ?_$ErrorReviewStatusEnumMap[instance.status],
  'sources': ?instance.sources?.map((e) => _$ErrorSourceEnumMap[e]!).toList(),
  'responsibleId': ?instance.responsibleId,
};

ErrorPerson _$ErrorPersonFromJson(Map<String, dynamic> json) =>
    ErrorPerson(userId: json['userId'] as String, name: json['name'] as String);

Map<String, dynamic> _$ErrorPersonToJson(ErrorPerson instance) =>
    <String, dynamic>{'userId': instance.userId, 'name': instance.name};

ErrorCompensationLine _$ErrorCompensationLineFromJson(
  Map<String, dynamic> json,
) => ErrorCompensationLine(
  userId: json['userId'] as String,
  name: json['name'] as String,
  errorCount: (json['errorCount'] as num).toInt(),
  errorValue: json['errorValue'] as Money,
  sharePercent: (json['sharePercent'] as num).toDouble(),
  amount: json['amount'] as Money,
);

Map<String, dynamic> _$ErrorCompensationLineToJson(
  ErrorCompensationLine instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'name': instance.name,
  'errorCount': instance.errorCount,
  'errorValue': instance.errorValue,
  'sharePercent': instance.sharePercent,
  'amount': instance.amount,
};

ErrorCompensation _$ErrorCompensationFromJson(Map<String, dynamic> json) =>
    ErrorCompensation(
      period: json['period'] as String,
      allowanceRate: (json['allowanceRate'] as num).toDouble(),
      issuedValue: json['issuedValue'] as Money,
      errorValue: json['errorValue'] as Money,
      errorRate: (json['errorRate'] as num?)?.toDouble(),
      compensationValue: json['compensationValue'] as Money,
      pendingCount: (json['pendingCount'] as num).toInt(),
      unassignedCount: (json['unassignedCount'] as num).toInt(),
      isClosed: json['isClosed'] as bool,
      closedByName: json['closedByName'] as String?,
      closedAt: json['closedAt'] as String?,
      isEnded: json['isEnded'] as bool,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => ErrorCompensationLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ErrorCompensationToJson(ErrorCompensation instance) =>
    <String, dynamic>{
      'period': instance.period,
      'allowanceRate': instance.allowanceRate,
      'issuedValue': instance.issuedValue,
      'errorValue': instance.errorValue,
      'errorRate': ?instance.errorRate,
      'compensationValue': instance.compensationValue,
      'pendingCount': instance.pendingCount,
      'unassignedCount': instance.unassignedCount,
      'isClosed': instance.isClosed,
      'closedByName': ?instance.closedByName,
      'closedAt': ?instance.closedAt,
      'isEnded': instance.isEnded,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
    };
