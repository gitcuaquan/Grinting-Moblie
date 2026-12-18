// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QcQueueMockup _$QcQueueMockupFromJson(Map<String, dynamic> json) =>
    QcQueueMockup(
      printPosition: json['printPosition'] as String,
      thumbUrl: json['thumbUrl'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$QcQueueMockupToJson(QcQueueMockup instance) =>
    <String, dynamic>{
      'printPosition': instance.printPosition,
      'thumbUrl': instance.thumbUrl,
      'url': instance.url,
    };

QcQueueRun _$QcQueueRunFromJson(Map<String, dynamic> json) => QcQueueRun(
  stepName: json['stepName'] as String,
  printPosition: json['printPosition'] as String,
  operatorName: json['operatorName'] as String?,
  machineCode: json['machineCode'] as String?,
  startedAt: json['startedAt'] as String?,
  endedAt: json['endedAt'] as String?,
);

Map<String, dynamic> _$QcQueueRunToJson(QcQueueRun instance) =>
    <String, dynamic>{
      'stepName': instance.stepName,
      'printPosition': instance.printPosition,
      'operatorName': ?instance.operatorName,
      'machineCode': ?instance.machineCode,
      'startedAt': ?instance.startedAt,
      'endedAt': ?instance.endedAt,
    };

QcQueueRow _$QcQueueRowFromJson(Map<String, dynamic> json) => QcQueueRow(
  unitId: json['unitId'] as String,
  unitCode: json['unitCode'] as String,
  qrPayload: json['qrPayload'] as String?,
  reworkSeq: (json['reworkSeq'] as num).toInt(),
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  orderItemId: json['orderItemId'] as String,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  variantSku: json['variantSku'] as String,
  mockupUrl: json['mockupUrl'] as String?,
  mockups: (json['mockups'] as List<dynamic>)
      .map((e) => QcQueueMockup.fromJson(e as Map<String, dynamic>))
      .toList(),
  technologyId: json['technologyId'] as String,
  technologyCode: json['technologyCode'] as String,
  technologyName: json['technologyName'] as String,
  waitingSince: json['waitingSince'] as String,
  runs: (json['runs'] as List<dynamic>)
      .map((e) => QcQueueRun.fromJson(e as Map<String, dynamic>))
      .toList(),
  lastFailure: json['lastFailure'] == null
      ? null
      : QcQueueLastFailure.fromJson(
          json['lastFailure'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$QcQueueRowToJson(QcQueueRow instance) =>
    <String, dynamic>{
      'unitId': instance.unitId,
      'unitCode': instance.unitCode,
      'qrPayload': ?instance.qrPayload,
      'reworkSeq': instance.reworkSeq,
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'mockupUrl': ?instance.mockupUrl,
      'mockups': instance.mockups.map((e) => e.toJson()).toList(),
      'technologyId': instance.technologyId,
      'technologyCode': instance.technologyCode,
      'technologyName': instance.technologyName,
      'waitingSince': instance.waitingSince,
      'runs': instance.runs.map((e) => e.toJson()).toList(),
      'lastFailure': ?instance.lastFailure?.toJson(),
    };

QcQueueLastFailure _$QcQueueLastFailureFromJson(Map<String, dynamic> json) =>
    QcQueueLastFailure(
      inspectorName: json['inspectorName'] as String?,
      inspectedAt: json['inspectedAt'] as String,
      reasonLabel: json['reasonLabel'] as String?,
    );

Map<String, dynamic> _$QcQueueLastFailureToJson(QcQueueLastFailure instance) =>
    <String, dynamic>{
      'inspectorName': ?instance.inspectorName,
      'inspectedAt': instance.inspectedAt,
      'reasonLabel': ?instance.reasonLabel,
    };

Map<String, dynamic> _$QcQueueParamsToJson(QcQueueParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
      'page': ?instance.page,
      'pageSize': ?instance.pageSize,
      'orderBy': ?instance.orderBy,
      'unitCode': ?instance.unitCode,
    };

QcPhoto _$QcPhotoFromJson(Map<String, dynamic> json) => QcPhoto(
  id: json['id'] as String,
  s3Key: json['s3Key'] as String,
  url: json['url'] as String,
  kind: $enumDecode(
    _$QcPhotoKindEnumMap,
    json['kind'],
    unknownValue: QcPhotoKind.unknown,
  ),
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$QcPhotoToJson(QcPhoto instance) => <String, dynamic>{
  'id': instance.id,
  's3Key': instance.s3Key,
  'url': instance.url,
  'kind': _$QcPhotoKindEnumMap[instance.kind]!,
  'createdAt': instance.createdAt,
};

const _$QcPhotoKindEnumMap = {
  QcPhotoKind.product: 'product',
  QcPhotoKind.defect: 'defect',
  QcPhotoKind.unknown: '__unknown__',
};

QcInspection _$QcInspectionFromJson(Map<String, dynamic> json) => QcInspection(
  id: json['id'] as String,
  unitId: json['unitId'] as String,
  unitCode: json['unitCode'] as String,
  inspectorUserId: json['inspectorUserId'] as String,
  inspectorName: json['inspectorName'] as String?,
  result: $enumDecode(
    _$QcResultEnumMap,
    json['result'],
    unknownValue: QcResult.unknown,
  ),
  failureReasonId: json['failureReasonId'] as String?,
  failureReasonCode: json['failureReasonCode'] as String?,
  failureReasonLabel: json['failureReasonLabel'] as String?,
  failureCategory: $enumDecodeNullable(
    _$QcFailureCategoryEnumMap,
    json['failureCategory'],
    unknownValue: QcFailureCategory.unknown,
  ),
  note: json['note'] as String?,
  inspectedAt: json['inspectedAt'] as String,
  photos: (json['photos'] as List<dynamic>)
      .map((e) => QcPhoto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$QcInspectionToJson(QcInspection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'unitId': instance.unitId,
      'unitCode': instance.unitCode,
      'inspectorUserId': instance.inspectorUserId,
      'inspectorName': ?instance.inspectorName,
      'result': _$QcResultEnumMap[instance.result]!,
      'failureReasonId': ?instance.failureReasonId,
      'failureReasonCode': ?instance.failureReasonCode,
      'failureReasonLabel': ?instance.failureReasonLabel,
      'failureCategory': ?_$QcFailureCategoryEnumMap[instance.failureCategory],
      'note': ?instance.note,
      'inspectedAt': instance.inspectedAt,
      'photos': instance.photos.map((e) => e.toJson()).toList(),
    };

const _$QcResultEnumMap = {
  QcResult.pass: 'pass',
  QcResult.fail: 'fail',
  QcResult.unknown: '__unknown__',
};

const _$QcFailureCategoryEnumMap = {
  QcFailureCategory.productionFault: 'production_fault',
  QcFailureCategory.machineFault: 'machine_fault',
  QcFailureCategory.designFault: 'design_fault',
  QcFailureCategory.materialFault: 'material_fault',
  QcFailureCategory.unknown: '__unknown__',
};

Map<String, dynamic> _$QcPhotoInputToJson(QcPhotoInput instance) =>
    <String, dynamic>{
      's3Key': instance.s3Key,
      'kind': ?_$QcPhotoKindEnumMap[instance.kind],
    };

Map<String, dynamic> _$QcPassInputToJson(QcPassInput instance) =>
    <String, dynamic>{
      'unitId': instance.unitId,
      'photos': instance.photos.map((e) => e.toJson()).toList(),
      'note': ?instance.note,
    };

Map<String, dynamic> _$QcFailInputToJson(QcFailInput instance) =>
    <String, dynamic>{
      'unitId': instance.unitId,
      'failureReasonId': ?instance.failureReasonId,
      'note': ?instance.note,
      'printPosition': ?instance.printPosition,
      'photos': instance.photos.map((e) => e.toJson()).toList(),
    };

QcFailResult _$QcFailResultFromJson(Map<String, dynamic> json) => QcFailResult(
  reworkUnitId: json['reworkUnitId'] as String,
  reworkUnitCode: json['reworkUnitCode'] as String,
  nextStep: json['nextStep'] as String,
);

Map<String, dynamic> _$QcFailResultToJson(QcFailResult instance) =>
    <String, dynamic>{
      'reworkUnitId': instance.reworkUnitId,
      'reworkUnitCode': instance.reworkUnitCode,
      'nextStep': instance.nextStep,
    };

QcOrderProgress _$QcOrderProgressFromJson(Map<String, dynamic> json) =>
    QcOrderProgress(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String?,
      status: json['status'] as String,
      totalUnits: (json['totalUnits'] as num).toInt(),
      passedUnits: (json['passedUnits'] as num).toInt(),
      waitingQcUnits: (json['waitingQcUnits'] as num).toInt(),
      reworkUnits: (json['reworkUnits'] as num).toInt(),
      scrappedUnits: (json['scrappedUnits'] as num).toInt(),
      isReadyToPack: json['isReadyToPack'] as bool,
      orderCreatedAt: json['orderCreatedAt'] as String,
    );

Map<String, dynamic> _$QcOrderProgressToJson(QcOrderProgress instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': ?instance.orderNumber,
      'status': instance.status,
      'totalUnits': instance.totalUnits,
      'passedUnits': instance.passedUnits,
      'waitingQcUnits': instance.waitingQcUnits,
      'reworkUnits': instance.reworkUnits,
      'scrappedUnits': instance.scrappedUnits,
      'isReadyToPack': instance.isReadyToPack,
      'orderCreatedAt': instance.orderCreatedAt,
    };

Map<String, dynamic> _$QcOrderProgressParamsToJson(
  QcOrderProgressParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
  'readyOnly': ?instance.readyOnly,
};

QcFailureReasonTechnology _$QcFailureReasonTechnologyFromJson(
  Map<String, dynamic> json,
) => QcFailureReasonTechnology(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$QcFailureReasonTechnologyToJson(
  QcFailureReasonTechnology instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
};

QcFailureReason _$QcFailureReasonFromJson(Map<String, dynamic> json) =>
    QcFailureReason(
      id: json['id'] as String,
      workshopId: json['workshopId'] as String?,
      isShared: json['isShared'] as bool,
      code: json['code'] as String,
      label: json['label'] as String,
      category: $enumDecode(
        _$QcFailureCategoryEnumMap,
        json['category'],
        unknownValue: QcFailureCategory.unknown,
      ),
      usages: (json['usages'] as List<dynamic>)
          .map(
            (e) => $enumDecode(
              _$FailureReasonUsageEnumMap,
              e,
              unknownValue: FailureReasonUsage.unknown,
            ),
          )
          .toList(),
      description: json['description'] as String?,
      isActive: json['isActive'] as bool,
      technologyIds: (json['technologyIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      technologies: (json['technologies'] as List<dynamic>)
          .map(
            (e) =>
                QcFailureReasonTechnology.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      usageCount: (json['usageCount'] as num).toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$QcFailureReasonToJson(QcFailureReason instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workshopId': ?instance.workshopId,
      'isShared': instance.isShared,
      'code': instance.code,
      'label': instance.label,
      'category': _$QcFailureCategoryEnumMap[instance.category]!,
      'usages': instance.usages
          .map((e) => _$FailureReasonUsageEnumMap[e]!)
          .toList(),
      'description': ?instance.description,
      'isActive': instance.isActive,
      'technologyIds': instance.technologyIds,
      'technologies': instance.technologies.map((e) => e.toJson()).toList(),
      'usageCount': instance.usageCount,
      'createdAt': ?instance.createdAt,
      'updatedAt': ?instance.updatedAt,
    };

const _$FailureReasonUsageEnumMap = {
  FailureReasonUsage.qc: 'qc',
  FailureReasonUsage.line: 'line',
  FailureReasonUsage.unknown: '__unknown__',
};

Map<String, dynamic> _$QcFailureReasonParamsToJson(
  QcFailureReasonParams instance,
) => <String, dynamic>{
  'category': ?_$QcFailureCategoryEnumMap[instance.category],
  'usage': ?_$FailureReasonUsageEnumMap[instance.usage],
  'isActive': ?instance.isActive,
  'technologyId': ?instance.technologyId,
  'orderBy': ?instance.orderBy,
};

Map<String, dynamic> _$CreateQcFailureReasonInputToJson(
  CreateQcFailureReasonInput instance,
) => <String, dynamic>{
  'code': instance.code,
  'label': instance.label,
  'category': _$QcFailureCategoryEnumMap[instance.category]!,
  'usages': instance.usages
      .map((e) => _$FailureReasonUsageEnumMap[e]!)
      .toList(),
  'description': ?instance.description,
  'technologyIds': instance.technologyIds,
  'isActive': ?instance.isActive,
};

Map<String, dynamic> _$UpdateQcFailureReasonInputToJson(
  UpdateQcFailureReasonInput instance,
) => <String, dynamic>{
  'label': instance.label,
  'category': _$QcFailureCategoryEnumMap[instance.category]!,
  'usages': instance.usages
      .map((e) => _$FailureReasonUsageEnumMap[e]!)
      .toList(),
  'description': instance.description,
  'technologyIds': instance.technologyIds,
  'isActive': instance.isActive,
};

const _$QcQueueOrderByEnumMap = {
  QcQueueOrderBy.unitCode: 'unitCode',
  QcQueueOrderBy.orderCode: 'orderCode',
  QcQueueOrderBy.productName: 'productName',
  QcQueueOrderBy.updatedAt: 'updatedAt',
};
