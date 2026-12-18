// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$PickItemsInputToJson(PickItemsInput instance) =>
    <String, dynamic>{'orderItemIds': instance.orderItemIds};

Map<String, dynamic> _$IssueBlanksInputToJson(IssueBlanksInput instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'reason': ?instance.reason,
    };

Map<String, dynamic> _$IssueBlanksInputItemToJson(
  IssueBlanksInputItem instance,
) => <String, dynamic>{
  'orderItemId': instance.orderItemId,
  'quantity': instance.quantity,
};

Map<String, dynamic> _$MachineCheckinInputToJson(
  MachineCheckinInput instance,
) => <String, dynamic>{'machineId': instance.machineId};

Map<String, dynamic> _$MachineCheckoutInputToJson(
  MachineCheckoutInput instance,
) => <String, dynamic>{'sessionId': instance.sessionId};

Map<String, dynamic> _$StepScanInputToJson(
  StepScanInput instance,
) => <String, dynamic>{
  'unitId': instance.unitId,
  'stepId': instance.stepId,
  'machineId': ?instance.machineId,
  'expectedAction': ?_$StepScanExpectedActionEnumMap[instance.expectedAction],
  'advanceNext': ?instance.advanceNext,
  'printPosition': ?instance.printPosition,
};

const _$StepScanExpectedActionEnumMap = {
  StepScanExpectedAction.start: 'start',
  StepScanExpectedAction.end: 'end',
};

Map<String, dynamic> _$QuickFinishInputToJson(QuickFinishInput instance) =>
    <String, dynamic>{'unitId': instance.unitId};

Map<String, dynamic> _$ProductionErrorReportInputToJson(
  ProductionErrorReportInput instance,
) => <String, dynamic>{
  'unitId': instance.unitId,
  'failureReasonId': instance.failureReasonId,
  'note': ?instance.note,
  'photos': instance.photos.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$ProductionErrorReportInputPhotoToJson(
  ProductionErrorReportInputPhoto instance,
) => <String, dynamic>{'s3Key': instance.s3Key};

Map<String, dynamic> _$StepAbortInputToJson(StepAbortInput instance) =>
    <String, dynamic>{
      'reason': instance.reason,
      'unitId': instance.unitId,
      'stepId': instance.stepId,
    };

Map<String, dynamic> _$StepPauseInputToJson(StepPauseInput instance) =>
    <String, dynamic>{'unitId': instance.unitId, 'stepId': instance.stepId};

Map<String, dynamic> _$RecordLabelPrintsInputToJson(
  RecordLabelPrintsInput instance,
) => <String, dynamic>{'unitIds': instance.unitIds};

Map<String, dynamic> _$ExpressScanInputToJson(ExpressScanInput instance) =>
    <String, dynamic>{'code': instance.code};

Map<String, dynamic> _$ScanResolveQueryToJson(ScanResolveQuery instance) =>
    <String, dynamic>{'code': instance.code};

Map<String, dynamic> _$ExpressShipInputToJson(ExpressShipInput instance) =>
    <String, dynamic>{
      'shippingLineId': instance.shippingLineId,
      'weightGrams': ?instance.weightGrams,
    };
