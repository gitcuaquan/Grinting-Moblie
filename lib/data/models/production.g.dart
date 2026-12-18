// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionStep _$ProductionStepFromJson(Map<String, dynamic> json) =>
    ProductionStep(
      id: json['id'] as String,
      technologyId: json['technologyId'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
      usesMachine: json['usesMachine'] as bool,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$ProductionStepToJson(ProductionStep instance) =>
    <String, dynamic>{
      'id': instance.id,
      'technologyId': instance.technologyId,
      'code': instance.code,
      'name': instance.name,
      'sortOrder': instance.sortOrder,
      'usesMachine': instance.usesMachine,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

Map<String, dynamic> _$PickListParamsToJson(PickListParams instance) =>
    <String, dynamic>{'orderBy': ?instance.orderBy};

PickGroup _$PickGroupFromJson(Map<String, dynamic> json) => PickGroup(
  productVariantId: json['productVariantId'] as String,
  productName: json['productName'] as String,
  variantSku: json['variantSku'] as String?,
  detail: json['detail'] as String,
  waitingCount: (json['waitingCount'] as num).toInt(),
  stockQty: json['stockQty'] as num,
  isSufficient: json['isSufficient'] as bool,
  unitIds: (json['unitIds'] as List<dynamic>).map((e) => e as String).toList(),
  reworkCount: (json['reworkCount'] as num).toInt(),
  currentVariantSku: json['currentVariantSku'] as String?,
  items: (json['items'] as List<dynamic>)
      .map((e) => PickGroupItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PickGroupToJson(PickGroup instance) => <String, dynamic>{
  'productVariantId': instance.productVariantId,
  'productName': instance.productName,
  'variantSku': ?instance.variantSku,
  'detail': instance.detail,
  'waitingCount': instance.waitingCount,
  'stockQty': instance.stockQty,
  'isSufficient': instance.isSufficient,
  'unitIds': instance.unitIds,
  'reworkCount': instance.reworkCount,
  'currentVariantSku': ?instance.currentVariantSku,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

PickGroupItem _$PickGroupItemFromJson(Map<String, dynamic> json) =>
    PickGroupItem(
      orderItemId: json['orderItemId'] as String,
      waitingCount: (json['waitingCount'] as num).toInt(),
      unitCodes: (json['unitCodes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$PickGroupItemToJson(PickGroupItem instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'waitingCount': instance.waitingCount,
      'unitCodes': instance.unitCodes,
    };

PickOrder _$PickOrderFromJson(Map<String, dynamic> json) => PickOrder(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  totalUnits: (json['totalUnits'] as num).toInt(),
  hasRework: json['hasRework'] as bool,
  groups: (json['groups'] as List<dynamic>)
      .map((e) => PickGroup.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PickOrderToJson(PickOrder instance) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderNumber': ?instance.orderNumber,
  'totalUnits': instance.totalUnits,
  'hasRework': instance.hasRework,
  'groups': instance.groups.map((e) => e.toJson()).toList(),
};

PickedItem _$PickedItemFromJson(Map<String, dynamic> json) => PickedItem(
  orderItemId: json['orderItemId'] as String,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  unitsCreated: (json['unitsCreated'] as num).toInt(),
);

Map<String, dynamic> _$PickedItemToJson(PickedItem instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'unitsCreated': instance.unitsCreated,
    };

RejectedItem _$RejectedItemFromJson(Map<String, dynamic> json) => RejectedItem(
  orderItemId: json['orderItemId'] as String,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  errorCode: json['errorCode'] as String,
  message: json['message'] as String,
  missing: (json['missing'] as List<dynamic>).map((e) => e as String).toList(),
  missingText: (json['missingText'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$RejectedItemToJson(RejectedItem instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'errorCode': instance.errorCode,
      'message': instance.message,
      'missing': instance.missing,
      'missingText': instance.missingText,
    };

PickResult _$PickResultFromJson(Map<String, dynamic> json) => PickResult(
  picked: (json['picked'] as List<dynamic>)
      .map((e) => PickedItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  rejected: (json['rejected'] as List<dynamic>)
      .map((e) => RejectedItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PickResultToJson(PickResult instance) =>
    <String, dynamic>{
      'picked': instance.picked.map((e) => e.toJson()).toList(),
      'rejected': instance.rejected.map((e) => e.toJson()).toList(),
    };

UnpickedItem _$UnpickedItemFromJson(Map<String, dynamic> json) => UnpickedItem(
  orderItemId: json['orderItemId'] as String,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  unitsRemoved: (json['unitsRemoved'] as num).toInt(),
);

Map<String, dynamic> _$UnpickedItemToJson(UnpickedItem instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'unitsRemoved': instance.unitsRemoved,
    };

UnpickResult _$UnpickResultFromJson(Map<String, dynamic> json) => UnpickResult(
  unpicked: (json['unpicked'] as List<dynamic>)
      .map((e) => UnpickedItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  rejected: (json['rejected'] as List<dynamic>)
      .map((e) => RejectedItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UnpickResultToJson(UnpickResult instance) =>
    <String, dynamic>{
      'unpicked': instance.unpicked.map((e) => e.toJson()).toList(),
      'rejected': instance.rejected.map((e) => e.toJson()).toList(),
    };

IssueBlanksResult _$IssueBlanksResultFromJson(Map<String, dynamic> json) =>
    IssueBlanksResult(
      documentId: json['documentId'] as String,
      docCode: json['docCode'] as String,
      unitCodes: (json['unitCodes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$IssueBlanksResultToJson(IssueBlanksResult instance) =>
    <String, dynamic>{
      'documentId': instance.documentId,
      'docCode': instance.docCode,
      'unitCodes': instance.unitCodes,
    };

Map<String, dynamic> _$FloorParamsToJson(FloorParams instance) =>
    <String, dynamic>{'orderBy': ?instance.orderBy};

MachineWithSession _$MachineWithSessionFromJson(Map<String, dynamic> json) =>
    MachineWithSession(
      id: json['id'] as String,
      machineCode: json['machineCode'] as String,
      name: json['name'] as String,
      machineType: json['machineType'] as String,
      technologyId: json['technologyId'] as String?,
      status: json['status'] as String,
      sessionId: json['sessionId'] as String?,
      sessionUserId: json['sessionUserId'] as String?,
      sessionUserName: json['sessionUserName'] as String?,
      runningUnitId: json['runningUnitId'] as String?,
      runningUnitCode: json['runningUnitCode'] as String?,
      runningOrderCode: json['runningOrderCode'] as String?,
      runningProductName: json['runningProductName'] as String?,
      runningVariantSku: json['runningVariantSku'] as String?,
      runningStepId: json['runningStepId'] as String?,
      runningStepName: json['runningStepName'] as String?,
      runningStartedAt: json['runningStartedAt'] as String?,
      runningOperatorUserId: json['runningOperatorUserId'] as String?,
      runningPrintPosition: json['runningPrintPosition'] as String?,
      runningOperatorName: json['runningOperatorName'] as String?,
    );

Map<String, dynamic> _$MachineWithSessionToJson(MachineWithSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'machineCode': instance.machineCode,
      'name': instance.name,
      'machineType': instance.machineType,
      'technologyId': ?instance.technologyId,
      'status': instance.status,
      'sessionId': ?instance.sessionId,
      'sessionUserId': ?instance.sessionUserId,
      'sessionUserName': ?instance.sessionUserName,
      'runningUnitId': ?instance.runningUnitId,
      'runningUnitCode': ?instance.runningUnitCode,
      'runningOrderCode': ?instance.runningOrderCode,
      'runningProductName': ?instance.runningProductName,
      'runningVariantSku': ?instance.runningVariantSku,
      'runningStepId': ?instance.runningStepId,
      'runningStepName': ?instance.runningStepName,
      'runningStartedAt': ?instance.runningStartedAt,
      'runningOperatorUserId': ?instance.runningOperatorUserId,
      'runningPrintPosition': ?instance.runningPrintPosition,
      'runningOperatorName': ?instance.runningOperatorName,
    };

WorkableUnit _$WorkableUnitFromJson(Map<String, dynamic> json) => WorkableUnit(
  unitId: json['unitId'] as String,
  unitCode: json['unitCode'] as String,
  status: $enumDecode(
    _$WorkableUnitStatusEnumMap,
    json['status'],
    unknownValue: WorkableUnitStatus.unknown,
  ),
  orderCode: json['orderCode'] as String,
  snapProductName: json['snapProductName'] as String,
  snapVariantSku: json['snapVariantSku'] as String?,
  technologyId: json['technologyId'] as String,
  workflowSnapshot: json['workflowSnapshot'] == null
      ? null
      : WorkflowSnapshot.fromJson(
          json['workflowSnapshot'] as Map<String, dynamic>,
        ),
  inProgressStepId: json['inProgressStepId'] as String?,
  inProgressStepName: json['inProgressStepName'] as String?,
  inProgressUsesMachine: json['inProgressUsesMachine'] as bool?,
  inProgressMachineId: json['inProgressMachineId'] as String?,
  inProgressMachineCode: json['inProgressMachineCode'] as String?,
  inProgressMachineName: json['inProgressMachineName'] as String?,
  inProgressOperatorUserId: json['inProgressOperatorUserId'] as String?,
  inProgressOperatorName: json['inProgressOperatorName'] as String?,
  inProgressStartedAt: json['inProgressStartedAt'] as String?,
  nextStepId: json['nextStepId'] as String?,
  nextStepName: json['nextStepName'] as String?,
  nextUsesMachine: json['nextUsesMachine'] as bool?,
  nextPosition: json['nextPosition'] as String?,
  nextTechnologyId: json['nextTechnologyId'] as String?,
  inProgressPosition: json['inProgressPosition'] as String?,
  pausedAt: json['pausedAt'] as String?,
  pausedStepId: json['pausedStepId'] as String?,
  pausedStepName: json['pausedStepName'] as String?,
  pausedPosition: json['pausedPosition'] as String?,
  pausedOperatorUserId: json['pausedOperatorUserId'] as String?,
  pausedOperatorName: json['pausedOperatorName'] as String?,
  pausedMachineCode: json['pausedMachineCode'] as String?,
  designPositions: (json['designPositions'] as List<dynamic>)
      .map((e) => ProductionDesignPosition.fromJson(e as Map<String, dynamic>))
      .toList(),
  itemNote: json['itemNote'] as String?,
  orderNote: json['orderNote'] as String?,
  designNote: json['designNote'] as String?,
  reworkSeq: (json['reworkSeq'] as num).toInt(),
  failedUnitCode: json['failedUnitCode'] as String?,
  failureReasonLabel: json['failureReasonLabel'] as String?,
  failureNote: json['failureNote'] as String?,
  labelPrint: json['labelPrint'] == null
      ? null
      : LabelPrintSummary.fromJson(json['labelPrint'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WorkableUnitToJson(
  WorkableUnit instance,
) => <String, dynamic>{
  'unitId': instance.unitId,
  'unitCode': instance.unitCode,
  'status': _$WorkableUnitStatusEnumMap[instance.status]!,
  'orderCode': instance.orderCode,
  'snapProductName': instance.snapProductName,
  'snapVariantSku': ?instance.snapVariantSku,
  'technologyId': instance.technologyId,
  'workflowSnapshot': ?instance.workflowSnapshot?.toJson(),
  'inProgressStepId': ?instance.inProgressStepId,
  'inProgressStepName': ?instance.inProgressStepName,
  'inProgressUsesMachine': ?instance.inProgressUsesMachine,
  'inProgressMachineId': ?instance.inProgressMachineId,
  'inProgressMachineCode': ?instance.inProgressMachineCode,
  'inProgressMachineName': ?instance.inProgressMachineName,
  'inProgressOperatorUserId': ?instance.inProgressOperatorUserId,
  'inProgressOperatorName': ?instance.inProgressOperatorName,
  'inProgressStartedAt': ?instance.inProgressStartedAt,
  'nextStepId': ?instance.nextStepId,
  'nextStepName': ?instance.nextStepName,
  'nextUsesMachine': ?instance.nextUsesMachine,
  'nextPosition': ?instance.nextPosition,
  'nextTechnologyId': ?instance.nextTechnologyId,
  'inProgressPosition': ?instance.inProgressPosition,
  'pausedAt': ?instance.pausedAt,
  'pausedStepId': ?instance.pausedStepId,
  'pausedStepName': ?instance.pausedStepName,
  'pausedPosition': ?instance.pausedPosition,
  'pausedOperatorUserId': ?instance.pausedOperatorUserId,
  'pausedOperatorName': ?instance.pausedOperatorName,
  'pausedMachineCode': ?instance.pausedMachineCode,
  'designPositions': instance.designPositions.map((e) => e.toJson()).toList(),
  'itemNote': ?instance.itemNote,
  'orderNote': ?instance.orderNote,
  'designNote': ?instance.designNote,
  'reworkSeq': instance.reworkSeq,
  'failedUnitCode': ?instance.failedUnitCode,
  'failureReasonLabel': ?instance.failureReasonLabel,
  'failureNote': ?instance.failureNote,
  'labelPrint': ?instance.labelPrint?.toJson(),
};

const _$WorkableUnitStatusEnumMap = {
  WorkableUnitStatus.materialIssued: 'material_issued',
  WorkableUnitStatus.inProduction: 'in_production',
  WorkableUnitStatus.waiting: 'waiting',
  WorkableUnitStatus.unknown: '__unknown__',
};

ProductionDesignPosition _$ProductionDesignPositionFromJson(
  Map<String, dynamic> json,
) => ProductionDesignPosition(
  position: json['position'] as String,
  mockupUrl: json['mockupUrl'] as String?,
  mockupFullUrl: json['mockupFullUrl'] as String?,
  operatorPreviewUrl: json['operatorPreviewUrl'] as String?,
  machineType: $enumDecodeNullable(
    _$ProductionDesignPositionMachineTypeEnumMap,
    json['machineType'],
    unknownValue: ProductionDesignPositionMachineType.unknown,
  ),
  machineUrl: json['machineUrl'] as String?,
  fileExt: json['fileExt'] as String?,
  stitchCount: (json['stitchCount'] as num?)?.toInt(),
  colorCount: (json['colorCount'] as num?)?.toInt(),
  note: json['note'] as String?,
  technologyCode: json['technologyCode'] as String?,
);

Map<String, dynamic> _$ProductionDesignPositionToJson(
  ProductionDesignPosition instance,
) => <String, dynamic>{
  'position': instance.position,
  'mockupUrl': ?instance.mockupUrl,
  'mockupFullUrl': ?instance.mockupFullUrl,
  'operatorPreviewUrl': ?instance.operatorPreviewUrl,
  'machineType':
      ?_$ProductionDesignPositionMachineTypeEnumMap[instance.machineType],
  'machineUrl': ?instance.machineUrl,
  'fileExt': ?instance.fileExt,
  'stitchCount': ?instance.stitchCount,
  'colorCount': ?instance.colorCount,
  'note': ?instance.note,
  'technologyCode': ?instance.technologyCode,
};

const _$ProductionDesignPositionMachineTypeEnumMap = {
  ProductionDesignPositionMachineType.embroidery: 'embroidery',
  ProductionDesignPositionMachineType.design: 'design',
  ProductionDesignPositionMachineType.unknown: '__unknown__',
};

UnitChangedRef _$UnitChangedRefFromJson(Map<String, dynamic> json) =>
    UnitChangedRef(
      unitId: json['unitId'] as String,
      unitCode: json['unitCode'] as String,
    );

Map<String, dynamic> _$UnitChangedRefToJson(UnitChangedRef instance) =>
    <String, dynamic>{'unitId': instance.unitId, 'unitCode': instance.unitCode};

LabelPrintSummary _$LabelPrintSummaryFromJson(Map<String, dynamic> json) =>
    LabelPrintSummary(
      count: (json['count'] as num).toInt(),
      lastPrintedAt: json['lastPrintedAt'] as String,
      lastPrintedByName: json['lastPrintedByName'] as String?,
    );

Map<String, dynamic> _$LabelPrintSummaryToJson(LabelPrintSummary instance) =>
    <String, dynamic>{
      'count': instance.count,
      'lastPrintedAt': instance.lastPrintedAt,
      'lastPrintedByName': ?instance.lastPrintedByName,
    };

UnitLogEntry _$UnitLogEntryFromJson(Map<String, dynamic> json) => UnitLogEntry(
  at: json['at'] as String,
  kind: json['kind'] as String,
  title: json['title'] as String,
  detail: json['detail'] as String?,
  actorName: json['actorName'] as String?,
);

Map<String, dynamic> _$UnitLogEntryToJson(UnitLogEntry instance) =>
    <String, dynamic>{
      'at': instance.at,
      'kind': instance.kind,
      'title': instance.title,
      'detail': ?instance.detail,
      'actorName': ?instance.actorName,
    };

LabelPrintEntry _$LabelPrintEntryFromJson(Map<String, dynamic> json) =>
    LabelPrintEntry(
      printedAt: json['printedAt'] as String,
      printedByName: json['printedByName'] as String?,
    );

Map<String, dynamic> _$LabelPrintEntryToJson(LabelPrintEntry instance) =>
    <String, dynamic>{
      'printedAt': instance.printedAt,
      'printedByName': ?instance.printedByName,
    };

ProductionFloor _$ProductionFloorFromJson(Map<String, dynamic> json) =>
    ProductionFloor(
      machines: (json['machines'] as List<dynamic>)
          .map((e) => MachineWithSession.fromJson(e as Map<String, dynamic>))
          .toList(),
      units: (json['units'] as List<dynamic>)
          .map((e) => WorkableUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
      reworkWaiting: (json['reworkWaiting'] as List<dynamic>)
          .map((e) => WorkableUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductionFloorToJson(ProductionFloor instance) =>
    <String, dynamic>{
      'machines': instance.machines.map((e) => e.toJson()).toList(),
      'units': instance.units.map((e) => e.toJson()).toList(),
      'reworkWaiting': instance.reworkWaiting.map((e) => e.toJson()).toList(),
    };

ResolvedMachine _$ResolvedMachineFromJson(Map<String, dynamic> json) =>
    ResolvedMachine(
      id: json['id'] as String,
      machineCode: json['machineCode'] as String,
      name: json['name'] as String,
      machineType: json['machineType'] as String,
      technologyId: json['technologyId'] as String?,
      status: json['status'] as String,
      openSessionId: json['openSessionId'] as String?,
      openSessionUserId: json['openSessionUserId'] as String?,
      runningUnitId: json['runningUnitId'] as String?,
      runningUnitCode: json['runningUnitCode'] as String?,
      runningOrderCode: json['runningOrderCode'] as String?,
      runningProductName: json['runningProductName'] as String?,
      runningStepId: json['runningStepId'] as String?,
      runningStepName: json['runningStepName'] as String?,
      runningStartedAt: json['runningStartedAt'] as String?,
      runningOperatorUserId: json['runningOperatorUserId'] as String?,
      runningOperatorName: json['runningOperatorName'] as String?,
    );

Map<String, dynamic> _$ResolvedMachineToJson(ResolvedMachine instance) =>
    <String, dynamic>{
      'id': instance.id,
      'machineCode': instance.machineCode,
      'name': instance.name,
      'machineType': instance.machineType,
      'technologyId': ?instance.technologyId,
      'status': instance.status,
      'openSessionId': ?instance.openSessionId,
      'openSessionUserId': ?instance.openSessionUserId,
      'runningUnitId': ?instance.runningUnitId,
      'runningUnitCode': ?instance.runningUnitCode,
      'runningOrderCode': ?instance.runningOrderCode,
      'runningProductName': ?instance.runningProductName,
      'runningStepId': ?instance.runningStepId,
      'runningStepName': ?instance.runningStepName,
      'runningStartedAt': ?instance.runningStartedAt,
      'runningOperatorUserId': ?instance.runningOperatorUserId,
      'runningOperatorName': ?instance.runningOperatorName,
    };

UnitDesign _$UnitDesignFromJson(Map<String, dynamic> json) => UnitDesign(
  stitchCount: (json['stitchCount'] as num?)?.toInt(),
  colorCount: (json['colorCount'] as num?)?.toInt(),
  previewUrl: json['previewUrl'] as String?,
  embroideryFileUrl: json['embroideryFileUrl'] as String?,
);

Map<String, dynamic> _$UnitDesignToJson(UnitDesign instance) =>
    <String, dynamic>{
      'stitchCount': ?instance.stitchCount,
      'colorCount': ?instance.colorCount,
      'previewUrl': ?instance.previewUrl,
      'embroideryFileUrl': ?instance.embroideryFileUrl,
    };

UnitContext _$UnitContextFromJson(Map<String, dynamic> json) => UnitContext(
  unitId: json['unitId'] as String,
  unitCode: json['unitCode'] as String,
  status: json['status'] as String,
  orderCode: json['orderCode'] as String,
  snapProductName: json['snapProductName'] as String,
  snapVariantSku: json['snapVariantSku'] as String?,
  technologyId: json['technologyId'] as String,
  workflowSnapshot: json['workflowSnapshot'] == null
      ? null
      : WorkflowSnapshot.fromJson(
          json['workflowSnapshot'] as Map<String, dynamic>,
        ),
  inProgressStepId: json['inProgressStepId'] as String?,
  inProgressStepName: json['inProgressStepName'] as String?,
  inProgressUsesMachine: json['inProgressUsesMachine'] as bool?,
  inProgressMachineId: json['inProgressMachineId'] as String?,
  inProgressMachineCode: json['inProgressMachineCode'] as String?,
  inProgressMachineName: json['inProgressMachineName'] as String?,
  inProgressOperatorUserId: json['inProgressOperatorUserId'] as String?,
  inProgressOperatorName: json['inProgressOperatorName'] as String?,
  inProgressStartedAt: json['inProgressStartedAt'] as String?,
  nextStepId: json['nextStepId'] as String?,
  nextStepName: json['nextStepName'] as String?,
  nextUsesMachine: json['nextUsesMachine'] as bool?,
  nextPosition: json['nextPosition'] as String?,
  nextTechnologyId: json['nextTechnologyId'] as String?,
  inProgressPosition: json['inProgressPosition'] as String?,
  pausedAt: json['pausedAt'] as String?,
  pausedStepId: json['pausedStepId'] as String?,
  pausedStepName: json['pausedStepName'] as String?,
  pausedPosition: json['pausedPosition'] as String?,
  pausedOperatorUserId: json['pausedOperatorUserId'] as String?,
  pausedOperatorName: json['pausedOperatorName'] as String?,
  pausedMachineCode: json['pausedMachineCode'] as String?,
  designPositions: (json['designPositions'] as List<dynamic>)
      .map((e) => ProductionDesignPosition.fromJson(e as Map<String, dynamic>))
      .toList(),
  itemNote: json['itemNote'] as String?,
  orderNote: json['orderNote'] as String?,
  designNote: json['designNote'] as String?,
  reworkSeq: (json['reworkSeq'] as num).toInt(),
  failedUnitCode: json['failedUnitCode'] as String?,
  failureReasonLabel: json['failureReasonLabel'] as String?,
  failureNote: json['failureNote'] as String?,
  labelPrint: json['labelPrint'] == null
      ? null
      : LabelPrintSummary.fromJson(json['labelPrint'] as Map<String, dynamic>),
  orderItemId: json['orderItemId'] as String,
  orderCreatedAt: json['orderCreatedAt'] as String,
  snapColor: json['snapColor'] as String?,
  snapSize: json['snapSize'] as String?,
);

Map<String, dynamic> _$UnitContextToJson(
  UnitContext instance,
) => <String, dynamic>{
  'unitId': instance.unitId,
  'unitCode': instance.unitCode,
  'status': instance.status,
  'orderCode': instance.orderCode,
  'snapProductName': instance.snapProductName,
  'snapVariantSku': ?instance.snapVariantSku,
  'technologyId': instance.technologyId,
  'workflowSnapshot': ?instance.workflowSnapshot?.toJson(),
  'inProgressStepId': ?instance.inProgressStepId,
  'inProgressStepName': ?instance.inProgressStepName,
  'inProgressUsesMachine': ?instance.inProgressUsesMachine,
  'inProgressMachineId': ?instance.inProgressMachineId,
  'inProgressMachineCode': ?instance.inProgressMachineCode,
  'inProgressMachineName': ?instance.inProgressMachineName,
  'inProgressOperatorUserId': ?instance.inProgressOperatorUserId,
  'inProgressOperatorName': ?instance.inProgressOperatorName,
  'inProgressStartedAt': ?instance.inProgressStartedAt,
  'nextStepId': ?instance.nextStepId,
  'nextStepName': ?instance.nextStepName,
  'nextUsesMachine': ?instance.nextUsesMachine,
  'nextPosition': ?instance.nextPosition,
  'nextTechnologyId': ?instance.nextTechnologyId,
  'inProgressPosition': ?instance.inProgressPosition,
  'pausedAt': ?instance.pausedAt,
  'pausedStepId': ?instance.pausedStepId,
  'pausedStepName': ?instance.pausedStepName,
  'pausedPosition': ?instance.pausedPosition,
  'pausedOperatorUserId': ?instance.pausedOperatorUserId,
  'pausedOperatorName': ?instance.pausedOperatorName,
  'pausedMachineCode': ?instance.pausedMachineCode,
  'designPositions': instance.designPositions.map((e) => e.toJson()).toList(),
  'itemNote': ?instance.itemNote,
  'orderNote': ?instance.orderNote,
  'designNote': ?instance.designNote,
  'reworkSeq': instance.reworkSeq,
  'failedUnitCode': ?instance.failedUnitCode,
  'failureReasonLabel': ?instance.failureReasonLabel,
  'failureNote': ?instance.failureNote,
  'labelPrint': ?instance.labelPrint?.toJson(),
  'orderItemId': instance.orderItemId,
  'orderCreatedAt': instance.orderCreatedAt,
  'snapColor': ?instance.snapColor,
  'snapSize': ?instance.snapSize,
};

UnitLabelContext _$UnitLabelContextFromJson(Map<String, dynamic> json) =>
    UnitLabelContext(
      unitId: json['unitId'] as String,
      unitCode: json['unitCode'] as String,
      orderCode: json['orderCode'] as String,
      orderCreatedAt: json['orderCreatedAt'] as String,
      snapProductName: json['snapProductName'] as String,
      snapVariantSku: json['snapVariantSku'] as String?,
      workflowSnapshot: json['workflowSnapshot'] == null
          ? null
          : WorkflowSnapshot.fromJson(
              json['workflowSnapshot'] as Map<String, dynamic>,
            ),
      designPositions: (json['designPositions'] as List<dynamic>)
          .map(
            (e) => ProductionDesignPosition.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      itemNote: json['itemNote'] as String?,
      orderNote: json['orderNote'] as String?,
      designNote: json['designNote'] as String?,
      snapColor: json['snapColor'] as String?,
      snapSize: json['snapSize'] as String?,
      reworkSeq: (json['reworkSeq'] as num).toInt(),
      failedUnitCode: json['failedUnitCode'] as String?,
      failureReasonLabel: json['failureReasonLabel'] as String?,
    );

Map<String, dynamic> _$UnitLabelContextToJson(
  UnitLabelContext instance,
) => <String, dynamic>{
  'unitId': instance.unitId,
  'unitCode': instance.unitCode,
  'orderCode': instance.orderCode,
  'orderCreatedAt': instance.orderCreatedAt,
  'snapProductName': instance.snapProductName,
  'snapVariantSku': ?instance.snapVariantSku,
  'workflowSnapshot': ?instance.workflowSnapshot?.toJson(),
  'designPositions': instance.designPositions.map((e) => e.toJson()).toList(),
  'itemNote': ?instance.itemNote,
  'orderNote': ?instance.orderNote,
  'designNote': ?instance.designNote,
  'snapColor': ?instance.snapColor,
  'snapSize': ?instance.snapSize,
  'reworkSeq': instance.reworkSeq,
  'failedUnitCode': ?instance.failedUnitCode,
  'failureReasonLabel': ?instance.failureReasonLabel,
};

UnitLabel _$UnitLabelFromJson(Map<String, dynamic> json) => UnitLabel(
  unit: UnitLabelContext.fromJson(json['unit'] as Map<String, dynamic>),
  qrDataUrl: json['qrDataUrl'] as String,
);

Map<String, dynamic> _$UnitLabelToJson(UnitLabel instance) => <String, dynamic>{
  'unit': instance.unit.toJson(),
  'qrDataUrl': instance.qrDataUrl,
};

UnitProgressCell _$UnitProgressCellFromJson(Map<String, dynamic> json) =>
    UnitProgressCell(
      seq: (json['seq'] as num).toInt(),
      printPosition: json['printPosition'] as String,
      designId: json['designId'] as String?,
      stepId: json['stepId'] as String,
      stepCode: json['stepCode'] as String,
      stepName: json['stepName'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
      usesMachine: json['usesMachine'] as bool,
      state: $enumDecode(
        _$UnitProgressCellStateEnumMap,
        json['state'],
        unknownValue: UnitProgressCellState.unknown,
      ),
      startedAt: json['startedAt'] as String?,
      endedAt: json['endedAt'] as String?,
      machineCode: json['machineCode'] as String?,
      operatorName: json['operatorName'] as String?,
    );

Map<String, dynamic> _$UnitProgressCellToJson(UnitProgressCell instance) =>
    <String, dynamic>{
      'seq': instance.seq,
      'printPosition': instance.printPosition,
      'designId': ?instance.designId,
      'stepId': instance.stepId,
      'stepCode': instance.stepCode,
      'stepName': instance.stepName,
      'sortOrder': instance.sortOrder,
      'usesMachine': instance.usesMachine,
      'state': _$UnitProgressCellStateEnumMap[instance.state]!,
      'startedAt': ?instance.startedAt,
      'endedAt': ?instance.endedAt,
      'machineCode': ?instance.machineCode,
      'operatorName': ?instance.operatorName,
    };

const _$UnitProgressCellStateEnumMap = {
  UnitProgressCellState.pending: 'pending',
  UnitProgressCellState.running: 'running',
  UnitProgressCellState.done: 'done',
  UnitProgressCellState.unknown: '__unknown__',
};

ResolvedUnit _$ResolvedUnitFromJson(Map<String, dynamic> json) => ResolvedUnit(
  context: UnitContext.fromJson(json['context'] as Map<String, dynamic>),
  design: json['design'] == null
      ? null
      : UnitDesign.fromJson(json['design'] as Map<String, dynamic>),
  progress: (json['progress'] as List<dynamic>?)
      ?.map((e) => UnitProgressCell.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ResolvedUnitToJson(ResolvedUnit instance) =>
    <String, dynamic>{
      'context': instance.context.toJson(),
      'design': ?instance.design?.toJson(),
      'progress': ?instance.progress?.map((e) => e.toJson()).toList(),
    };

QuickFinishResult _$QuickFinishResultFromJson(Map<String, dynamic> json) =>
    QuickFinishResult(
      unitStatus: json['unitStatus'] as String,
      remainingPositions: (json['remainingPositions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      releasedMachines: (json['releasedMachines'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$QuickFinishResultToJson(QuickFinishResult instance) =>
    <String, dynamic>{
      'unitStatus': instance.unitStatus,
      'remainingPositions': instance.remainingPositions,
      'releasedMachines': instance.releasedMachines,
    };

OpenMachineSession _$OpenMachineSessionFromJson(Map<String, dynamic> json) =>
    OpenMachineSession(
      sessionId: json['sessionId'] as String,
      machineId: json['machineId'] as String,
      machineCode: json['machineCode'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$OpenMachineSessionToJson(OpenMachineSession instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'machineId': instance.machineId,
      'machineCode': instance.machineCode,
      'name': instance.name,
    };

StepScanResult _$StepScanResultFromJson(Map<String, dynamic> json) =>
    StepScanResult(
      action: json['action'] as String,
      nextStepId: json['nextStepId'] as String?,
      unitStatus: json['unitStatus'] as String,
      printPosition: json['printPosition'] as String?,
      designId: json['designId'] as String?,
    );

Map<String, dynamic> _$StepScanResultToJson(StepScanResult instance) =>
    <String, dynamic>{
      'action': instance.action,
      'nextStepId': ?instance.nextStepId,
      'unitStatus': instance.unitStatus,
      'printPosition': ?instance.printPosition,
      'designId': ?instance.designId,
    };

ProductionGateGap _$ProductionGateGapFromJson(Map<String, dynamic> json) =>
    ProductionGateGap(
      orderItemId: json['orderItemId'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      missing: (json['missing'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      missingText: (json['missingText'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ProductionGateGapToJson(ProductionGateGap instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'missing': instance.missing,
      'missingText': instance.missingText,
    };

PickMachineErrorData _$PickMachineErrorDataFromJson(
  Map<String, dynamic> json,
) => PickMachineErrorData(
  machines: (json['machines'] as List<dynamic>)
      .map((e) => OpenMachineSession.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PickMachineErrorDataToJson(
  PickMachineErrorData instance,
) => <String, dynamic>{
  'machines': instance.machines.map((e) => e.toJson()).toList(),
};

ExpressScanLine _$ExpressScanLineFromJson(Map<String, dynamic> json) =>
    ExpressScanLine(
      orderItemId: json['orderItemId'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      variantSku: json['variantSku'] as String,
      detail: json['detail'] as String,
      quantity: (json['quantity'] as num).toInt(),
      outcome: $enumDecode(
        _$ExpressLineOutcomeEnumMap,
        json['outcome'],
        unknownValue: ExpressLineOutcome.unknown,
      ),
      reasons: (json['reasons'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      docCode: json['docCode'] as String?,
    );

Map<String, dynamic> _$ExpressScanLineToJson(ExpressScanLine instance) =>
    <String, dynamic>{
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'detail': instance.detail,
      'quantity': instance.quantity,
      'outcome': _$ExpressLineOutcomeEnumMap[instance.outcome]!,
      'reasons': instance.reasons,
      'docCode': ?instance.docCode,
    };

const _$ExpressLineOutcomeEnumMap = {
  ExpressLineOutcome.processed: 'processed',
  ExpressLineOutcome.alreadyDone: 'already_done',
  ExpressLineOutcome.blocked: 'blocked',
  ExpressLineOutcome.cancelled: 'cancelled',
  ExpressLineOutcome.unknown: '__unknown__',
};

ExpressScanResult _$ExpressScanResultFromJson(Map<String, dynamic> json) =>
    ExpressScanResult(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderNumber: json['orderNumber'] as String,
      orderStatus: json['orderStatus'] as String,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => ExpressScanLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      labelCount: (json['labelCount'] as num).toInt(),
      labelLinks: (json['labelLinks'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      outsideLabel: json['outsideLabel'] == null
          ? null
          : OutsideLabel.fromJson(json['outsideLabel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExpressScanResultToJson(ExpressScanResult instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderNumber': instance.orderNumber,
      'orderStatus': instance.orderStatus,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
      'labelCount': instance.labelCount,
      'labelLinks': instance.labelLinks,
      'outsideLabel': ?instance.outsideLabel?.toJson(),
    };

ExpressShipResult _$ExpressShipResultFromJson(Map<String, dynamic> json) =>
    ExpressShipResult(
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      orderStatus: json['orderStatus'] as String,
      trackingNumber: json['trackingNumber'] as String?,
      labelCount: (json['labelCount'] as num).toInt(),
      labelLinks: (json['labelLinks'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ExpressShipResultToJson(ExpressShipResult instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderStatus': instance.orderStatus,
      'trackingNumber': ?instance.trackingNumber,
      'labelCount': instance.labelCount,
      'labelLinks': instance.labelLinks,
    };

ScanMockup _$ScanMockupFromJson(Map<String, dynamic> json) => ScanMockup(
  printPosition: json['printPosition'] as String,
  thumbUrl: json['thumbUrl'] as String,
  url: json['url'] as String,
);

Map<String, dynamic> _$ScanMockupToJson(ScanMockup instance) =>
    <String, dynamic>{
      'printPosition': instance.printPosition,
      'thumbUrl': instance.thumbUrl,
      'url': instance.url,
    };

ScanUnit _$ScanUnitFromJson(Map<String, dynamic> json) => ScanUnit(
  unitId: json['unitId'] as String,
  unitCode: json['unitCode'] as String,
  status: json['status'] as String,
  isEffective: json['isEffective'] as bool,
  reworkSeq: (json['reworkSeq'] as num).toInt(),
  isPacked: json['isPacked'] as bool,
  runningStepName: json['runningStepName'] as String?,
  runningPosition: json['runningPosition'] as String?,
  nextStepName: json['nextStepName'] as String?,
  nextPosition: json['nextPosition'] as String?,
);

Map<String, dynamic> _$ScanUnitToJson(ScanUnit instance) => <String, dynamic>{
  'unitId': instance.unitId,
  'unitCode': instance.unitCode,
  'status': instance.status,
  'isEffective': instance.isEffective,
  'reworkSeq': instance.reworkSeq,
  'isPacked': instance.isPacked,
  'runningStepName': ?instance.runningStepName,
  'runningPosition': ?instance.runningPosition,
  'nextStepName': ?instance.nextStepName,
  'nextPosition': ?instance.nextPosition,
};

ScanLine _$ScanLineFromJson(Map<String, dynamic> json) => ScanLine(
  orderItemId: json['orderItemId'] as String,
  lineSequence: (json['lineSequence'] as num).toInt(),
  itemCode: json['itemCode'] as String,
  status: json['status'] as String,
  holdKind: json['holdKind'] as String?,
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  variantSku: json['variantSku'] as String?,
  color: json['color'] as String?,
  size: json['size'] as String?,
  quantity: (json['quantity'] as num).toInt(),
  technologyName: json['technologyName'] as String?,
  itemNote: json['itemNote'] as String?,
  designNote: json['designNote'] as String?,
  mockups: (json['mockups'] as List<dynamic>)
      .map((e) => ScanMockup.fromJson(e as Map<String, dynamic>))
      .toList(),
  units: (json['units'] as List<dynamic>)
      .map((e) => ScanUnit.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ScanLineToJson(ScanLine instance) => <String, dynamic>{
  'orderItemId': instance.orderItemId,
  'lineSequence': instance.lineSequence,
  'itemCode': instance.itemCode,
  'status': instance.status,
  'holdKind': ?instance.holdKind,
  'productSku': instance.productSku,
  'productName': instance.productName,
  'variantSku': ?instance.variantSku,
  'color': ?instance.color,
  'size': ?instance.size,
  'quantity': instance.quantity,
  'technologyName': ?instance.technologyName,
  'itemNote': ?instance.itemNote,
  'designNote': ?instance.designNote,
  'mockups': instance.mockups.map((e) => e.toJson()).toList(),
  'units': instance.units.map((e) => e.toJson()).toList(),
};

ScanOrder _$ScanOrderFromJson(Map<String, dynamic> json) => ScanOrder(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderNumber: json['orderNumber'] as String?,
  status: json['status'] as String,
);

Map<String, dynamic> _$ScanOrderToJson(ScanOrder instance) => <String, dynamic>{
  'orderId': instance.orderId,
  'orderCode': instance.orderCode,
  'orderNumber': ?instance.orderNumber,
  'status': instance.status,
};

ScanResolutionOrder _$ScanResolutionOrderFromJson(Map<String, dynamic> json) =>
    ScanResolutionOrder(
      kind: json['kind'] as String? ?? 'order',
      code: json['code'] as String,
      order: ScanOrder.fromJson(json['order'] as Map<String, dynamic>),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => ScanLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ScanResolutionOrderToJson(
  ScanResolutionOrder instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'code': instance.code,
  'order': instance.order.toJson(),
  'lines': instance.lines.map((e) => e.toJson()).toList(),
};

ScanResolutionItem _$ScanResolutionItemFromJson(Map<String, dynamic> json) =>
    ScanResolutionItem(
      kind: json['kind'] as String? ?? 'item',
      code: json['code'] as String,
      order: ScanOrder.fromJson(json['order'] as Map<String, dynamic>),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => ScanLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      orderItemId: json['orderItemId'] as String,
    );

Map<String, dynamic> _$ScanResolutionItemToJson(ScanResolutionItem instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'code': instance.code,
      'order': instance.order.toJson(),
      'lines': instance.lines.map((e) => e.toJson()).toList(),
      'orderItemId': instance.orderItemId,
    };

ScanResolutionUnit _$ScanResolutionUnitFromJson(Map<String, dynamic> json) =>
    ScanResolutionUnit(
      kind: json['kind'] as String? ?? 'unit',
      code: json['code'] as String,
      order: ScanOrder.fromJson(json['order'] as Map<String, dynamic>),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => ScanLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      orderItemId: json['orderItemId'] as String,
      unitId: json['unitId'] as String,
    );

Map<String, dynamic> _$ScanResolutionUnitToJson(ScanResolutionUnit instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'code': instance.code,
      'order': instance.order.toJson(),
      'lines': instance.lines.map((e) => e.toJson()).toList(),
      'orderItemId': instance.orderItemId,
      'unitId': instance.unitId,
    };

ProductionErrorReportResult _$ProductionErrorReportResultFromJson(
  Map<String, dynamic> json,
) => ProductionErrorReportResult(
  reportId: json['reportId'] as String,
  reworkUnitId: json['reworkUnitId'] as String,
  reworkUnitCode: json['reworkUnitCode'] as String,
  releasedMachines: (json['releasedMachines'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ProductionErrorReportResultToJson(
  ProductionErrorReportResult instance,
) => <String, dynamic>{
  'reportId': instance.reportId,
  'reworkUnitId': instance.reworkUnitId,
  'reworkUnitCode': instance.reworkUnitCode,
  'releasedMachines': instance.releasedMachines,
};

const _$PickListOrderByEnumMap = {
  PickListOrderBy.orderCode: 'orderCode',
  PickListOrderBy.orderCreatedAt: 'orderCreatedAt',
  PickListOrderBy.productName: 'productName',
  PickListOrderBy.unitCode: 'unitCode',
};

const _$FloorOrderByEnumMap = {
  FloorOrderBy.orderCode: 'orderCode',
  FloorOrderBy.unitCode: 'unitCode',
  FloorOrderBy.status: 'status',
  FloorOrderBy.productName: 'productName',
};

const _$ScanResolutionKindEnumMap = {
  ScanResolutionKind.order: 'order',
  ScanResolutionKind.item: 'item',
  ScanResolutionKind.unit: 'unit',
  ScanResolutionKind.unknown: '__unknown__',
};
