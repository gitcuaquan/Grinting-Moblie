// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labor_rate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MachineRate _$MachineRateFromJson(Map<String, dynamic> json) => MachineRate(
  id: json['id'] as String,
  technologyId: json['technologyId'] as String?,
  technologyCode: json['technologyCode'] as String?,
  technologyName: json['technologyName'] as String?,
  unitPrice: json['unitPrice'] as Money,
  effectiveFrom: json['effectiveFrom'] as String,
  effectiveTo: json['effectiveTo'] as String?,
);

Map<String, dynamic> _$MachineRateToJson(MachineRate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'technologyId': ?instance.technologyId,
      'technologyCode': ?instance.technologyCode,
      'technologyName': ?instance.technologyName,
      'unitPrice': instance.unitPrice,
      'effectiveFrom': instance.effectiveFrom,
      'effectiveTo': ?instance.effectiveTo,
    };

UserLaborRate _$UserLaborRateFromJson(Map<String, dynamic> json) =>
    UserLaborRate(
      id: json['id'] as String,
      userId: json['userId'] as String,
      userFullName: json['userFullName'] as String,
      userEmail: json['userEmail'] as String,
      unitPrice: json['unitPrice'] as Money,
      effectiveFrom: json['effectiveFrom'] as String,
      effectiveTo: json['effectiveTo'] as String?,
    );

Map<String, dynamic> _$UserLaborRateToJson(UserLaborRate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userFullName': instance.userFullName,
      'userEmail': instance.userEmail,
      'unitPrice': instance.unitPrice,
      'effectiveFrom': instance.effectiveFrom,
      'effectiveTo': ?instance.effectiveTo,
    };

UserLaborRateSummary _$UserLaborRateSummaryFromJson(
  Map<String, dynamic> json,
) => UserLaborRateSummary(
  userId: json['userId'] as String,
  userFullName: json['userFullName'] as String,
  userEmail: json['userEmail'] as String,
  unitPrice: json['unitPrice'] as Money?,
  effectiveFrom: json['effectiveFrom'] as String?,
  effectiveTo: json['effectiveTo'] as String?,
  hasProductionGap: json['hasProductionGap'] as bool,
);

Map<String, dynamic> _$UserLaborRateSummaryToJson(
  UserLaborRateSummary instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userFullName': instance.userFullName,
  'userEmail': instance.userEmail,
  'unitPrice': ?instance.unitPrice,
  'effectiveFrom': ?instance.effectiveFrom,
  'effectiveTo': ?instance.effectiveTo,
  'hasProductionGap': instance.hasProductionGap,
};

LaborRateGap _$LaborRateGapFromJson(Map<String, dynamic> json) => LaborRateGap(
  userId: json['userId'] as String,
  userFullName: json['userFullName'] as String,
  userEmail: json['userEmail'] as String,
  stepCount: (json['stepCount'] as num).toInt(),
  allocatedHours: (json['allocatedHours'] as num).toDouble(),
  firstStepAt: json['firstStepAt'] as String,
  lastStepAt: json['lastStepAt'] as String,
);

Map<String, dynamic> _$LaborRateGapToJson(LaborRateGap instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userFullName': instance.userFullName,
      'userEmail': instance.userEmail,
      'stepCount': instance.stepCount,
      'allocatedHours': instance.allocatedHours,
      'firstStepAt': instance.firstStepAt,
      'lastStepAt': instance.lastStepAt,
    };

Map<String, dynamic> _$MachineRateParamsToJson(MachineRateParams instance) =>
    <String, dynamic>{
      'technologyId': ?instance.technologyId,
      'includeHistory': ?instance.includeHistory,
      'asOf': ?instance.asOf,
      'defaultOnly': ?instance.defaultOnly,
    };

Map<String, dynamic> _$UserLaborRateParamsToJson(
  UserLaborRateParams instance,
) => <String, dynamic>{
  'userId': ?instance.userId,
  'keyword': ?instance.keyword,
  'status': ?_$UserLaborRateParamsStatusEnumMap[instance.status],
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};

const _$UserLaborRateParamsStatusEnumMap = {
  UserLaborRateParamsStatus.all: 'all',
  UserLaborRateParamsStatus.rated: 'rated',
  UserLaborRateParamsStatus.missing: 'missing',
};

Map<String, dynamic> _$LaborRateGapParamsToJson(LaborRateGapParams instance) =>
    <String, dynamic>{'limit': ?instance.limit};

LaborRateGapPage _$LaborRateGapPageFromJson(Map<String, dynamic> json) =>
    LaborRateGapPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => LaborRateGap.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: (json['totalCount'] as num).toInt(),
      hasMore: json['hasMore'] as bool,
    );

Map<String, dynamic> _$LaborRateGapPageToJson(LaborRateGapPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'totalCount': instance.totalCount,
      'hasMore': instance.hasMore,
    };

Map<String, dynamic> _$LaborRateHistoryParamsToJson(
  LaborRateHistoryParams instance,
) => <String, dynamic>{
  'kind': _$LaborRateHistoryKindEnumMap[instance.kind]!,
  'technologyId': ?instance.technologyId,
  'userId': ?instance.userId,
  'defaultOnly': ?instance.defaultOnly,
};

const _$LaborRateHistoryKindEnumMap = {
  LaborRateHistoryKind.machine: 'machine',
  LaborRateHistoryKind.user: 'user',
};
