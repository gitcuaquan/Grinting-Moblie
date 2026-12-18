// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportMeta _$ReportMetaFromJson(Map<String, dynamic> json) => ReportMeta(
  fromDate: json['fromDate'] as String,
  toDate: json['toDate'] as String,
  timeZone: json['timeZone'] as String,
  currency: json['currency'] as String,
  hasMoneyColumns: json['hasMoneyColumns'] as bool,
  isLimitedToSelf: json['isLimitedToSelf'] as bool,
);

Map<String, dynamic> _$ReportMetaToJson(ReportMeta instance) =>
    <String, dynamic>{
      'fromDate': instance.fromDate,
      'toDate': instance.toDate,
      'timeZone': instance.timeZone,
      'currency': instance.currency,
      'hasMoneyColumns': instance.hasMoneyColumns,
      'isLimitedToSelf': instance.isLimitedToSelf,
    };

ReportPage<TRow> _$ReportPageFromJson<TRow>(
  Map<String, dynamic> json,
  TRow Function(Object? json) fromJsonTRow,
) => ReportPage<TRow>(
  meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
  items: (json['items'] as List<dynamic>).map(fromJsonTRow).toList(),
);

Map<String, dynamic> _$ReportPageToJson<TRow>(
  ReportPage<TRow> instance,
  Object? Function(TRow value) toJsonTRow,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'items': instance.items.map(toJsonTRow).toList(),
};

Map<String, dynamic> _$ReportRangeParamsToJson(ReportRangeParams instance) =>
    <String, dynamic>{
      'fromDate': ?instance.fromDate,
      'toDate': ?instance.toDate,
    };

Map<String, dynamic> _$LeadTimeReportParamsToJson(
  LeadTimeReportParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'limit': ?instance.limit,
};

LaborPerformanceRow _$LaborPerformanceRowFromJson(Map<String, dynamic> json) =>
    LaborPerformanceRow(
      userId: json['userId'] as String,
      userFullName: json['userFullName'] as String,
      userEmail: json['userEmail'] as String,
      stepCount: (json['stepCount'] as num).toInt(),
      unitCount: (json['unitCount'] as num).toInt(),
      allocatedHours: (json['allocatedHours'] as num).toDouble(),
      rawHours: (json['rawHours'] as num).toDouble(),
      avgStepSeconds: (json['avgStepSeconds'] as num).toDouble(),
      inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
      failedUnitCount: (json['failedUnitCount'] as num).toInt(),
      failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
      laborCost: json['laborCost'] as Money?,
    );

Map<String, dynamic> _$LaborPerformanceRowToJson(
  LaborPerformanceRow instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userFullName': instance.userFullName,
  'userEmail': instance.userEmail,
  'stepCount': instance.stepCount,
  'unitCount': instance.unitCount,
  'allocatedHours': instance.allocatedHours,
  'rawHours': instance.rawHours,
  'avgStepSeconds': instance.avgStepSeconds,
  'inspectedUnitCount': instance.inspectedUnitCount,
  'failedUnitCount': instance.failedUnitCount,
  'failureRatePercent': ?instance.failureRatePercent,
  'laborCost': ?instance.laborCost,
};

MachinePerformanceRow _$MachinePerformanceRowFromJson(
  Map<String, dynamic> json,
) => MachinePerformanceRow(
  machineId: json['machineId'] as String,
  machineCode: json['machineCode'] as String,
  machineName: json['machineName'] as String?,
  technologyCode: json['technologyCode'] as String?,
  runningHours: (json['runningHours'] as num).toDouble(),
  mannedHours: (json['mannedHours'] as num).toDouble(),
  utilizationPercent: (json['utilizationPercent'] as num?)?.toDouble(),
  unitCount: (json['unitCount'] as num).toInt(),
  abortedStepCount: (json['abortedStepCount'] as num).toInt(),
  abortedHours: (json['abortedHours'] as num).toDouble(),
  machineCost: json['machineCost'] as Money?,
);

Map<String, dynamic> _$MachinePerformanceRowToJson(
  MachinePerformanceRow instance,
) => <String, dynamic>{
  'machineId': instance.machineId,
  'machineCode': instance.machineCode,
  'machineName': ?instance.machineName,
  'technologyCode': ?instance.technologyCode,
  'runningHours': instance.runningHours,
  'mannedHours': instance.mannedHours,
  'utilizationPercent': ?instance.utilizationPercent,
  'unitCount': instance.unitCount,
  'abortedStepCount': instance.abortedStepCount,
  'abortedHours': instance.abortedHours,
  'machineCost': ?instance.machineCost,
};

LeadTimeRow _$LeadTimeRowFromJson(Map<String, dynamic> json) => LeadTimeRow(
  orderId: json['orderId'] as String,
  orderCode: json['orderCode'] as String,
  orderItemId: json['orderItemId'] as String,
  productSku: json['productSku'] as String,
  quantity: (json['quantity'] as num).toInt(),
  status: json['status'] as String,
  orderedAt: json['orderedAt'] as String,
  issuedAt: json['issuedAt'] as String?,
  productionStartedAt: json['productionStartedAt'] as String?,
  productionEndedAt: json['productionEndedAt'] as String?,
  qcAt: json['qcAt'] as String?,
  packedAt: json['packedAt'] as String?,
  shippedAt: json['shippedAt'] as String?,
  waitToIssueHours: (json['waitToIssueHours'] as num?)?.toDouble(),
  waitToProductionHours: (json['waitToProductionHours'] as num?)?.toDouble(),
  productionHours: (json['productionHours'] as num?)?.toDouble(),
  waitToQcHours: (json['waitToQcHours'] as num?)?.toDouble(),
  waitToPackHours: (json['waitToPackHours'] as num?)?.toDouble(),
  waitToShipHours: (json['waitToShipHours'] as num?)?.toDouble(),
  totalHours: (json['totalHours'] as num?)?.toDouble(),
);

Map<String, dynamic> _$LeadTimeRowToJson(LeadTimeRow instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'orderItemId': instance.orderItemId,
      'productSku': instance.productSku,
      'quantity': instance.quantity,
      'status': instance.status,
      'orderedAt': instance.orderedAt,
      'issuedAt': ?instance.issuedAt,
      'productionStartedAt': ?instance.productionStartedAt,
      'productionEndedAt': ?instance.productionEndedAt,
      'qcAt': ?instance.qcAt,
      'packedAt': ?instance.packedAt,
      'shippedAt': ?instance.shippedAt,
      'waitToIssueHours': ?instance.waitToIssueHours,
      'waitToProductionHours': ?instance.waitToProductionHours,
      'productionHours': ?instance.productionHours,
      'waitToQcHours': ?instance.waitToQcHours,
      'waitToPackHours': ?instance.waitToPackHours,
      'waitToShipHours': ?instance.waitToShipHours,
      'totalHours': ?instance.totalHours,
    };

LeadTimeStage _$LeadTimeStageFromJson(Map<String, dynamic> json) =>
    LeadTimeStage(
      stage: json['stage'] as String,
      itemCount: (json['itemCount'] as num).toInt(),
      avgHours: (json['avgHours'] as num).toDouble(),
      maxHours: (json['maxHours'] as num).toDouble(),
    );

Map<String, dynamic> _$LeadTimeStageToJson(LeadTimeStage instance) =>
    <String, dynamic>{
      'stage': instance.stage,
      'itemCount': instance.itemCount,
      'avgHours': instance.avgHours,
      'maxHours': instance.maxHours,
    };

LeadTimeReport _$LeadTimeReportFromJson(Map<String, dynamic> json) =>
    LeadTimeReport(
      meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>)
          .map((e) => LeadTimeRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      stages: (json['stages'] as List<dynamic>)
          .map((e) => LeadTimeStage.fromJson(e as Map<String, dynamic>))
          .toList(),
      bottleneck: json['bottleneck'] as String?,
    );

Map<String, dynamic> _$LeadTimeReportToJson(LeadTimeReport instance) =>
    <String, dynamic>{
      'meta': instance.meta.toJson(),
      'items': instance.items.map((e) => e.toJson()).toList(),
      'stages': instance.stages.map((e) => e.toJson()).toList(),
      'bottleneck': ?instance.bottleneck,
    };

CostByDay _$CostByDayFromJson(Map<String, dynamic> json) => CostByDay(
  day: json['day'] as String,
  stockInValue: json['stockInValue'] as Money,
  stockOutValue: json['stockOutValue'] as Money,
  costedItemCount: (json['costedItemCount'] as num).toInt(),
  missingRateItemCount: (json['missingRateItemCount'] as num).toInt(),
  actualCost: json['actualCost'] as Money,
  sellingTotal: json['sellingTotal'] as Money,
);

Map<String, dynamic> _$CostByDayToJson(CostByDay instance) => <String, dynamic>{
  'day': instance.day,
  'stockInValue': instance.stockInValue,
  'stockOutValue': instance.stockOutValue,
  'costedItemCount': instance.costedItemCount,
  'missingRateItemCount': instance.missingRateItemCount,
  'actualCost': instance.actualCost,
  'sellingTotal': instance.sellingTotal,
};

CostTotals _$CostTotalsFromJson(Map<String, dynamic> json) => CostTotals(
  fromDate: json['fromDate'] as String,
  toDate: json['toDate'] as String,
  costedItemCount: (json['costedItemCount'] as num).toInt(),
  missingRateItemCount: (json['missingRateItemCount'] as num).toInt(),
  actualCost: json['actualCost'] as Money?,
  sellingTotal: json['sellingTotal'] as Money?,
);

Map<String, dynamic> _$CostTotalsToJson(CostTotals instance) =>
    <String, dynamic>{
      'fromDate': instance.fromDate,
      'toDate': instance.toDate,
      'costedItemCount': instance.costedItemCount,
      'missingRateItemCount': instance.missingRateItemCount,
      'actualCost': ?instance.actualCost,
      'sellingTotal': ?instance.sellingTotal,
    };

WorkshopReport _$WorkshopReportFromJson(Map<String, dynamic> json) =>
    WorkshopReport(
      meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
      inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
      failedUnitCount: (json['failedUnitCount'] as num).toInt(),
      failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
      scrapCost: json['scrapCost'] as Money?,
      actualCost: json['actualCost'] as Money?,
      sellingTotal: json['sellingTotal'] as Money?,
      costedItemCount: (json['costedItemCount'] as num).toInt(),
      missingRateItemCount: (json['missingRateItemCount'] as num?)?.toInt(),
      stockInValue: json['stockInValue'] as Money?,
      stockOutValue: json['stockOutValue'] as Money?,
      closingValue: json['closingValue'] as Money?,
      byDay: (json['byDay'] as List<dynamic>)
          .map((e) => CostByDay.fromJson(e as Map<String, dynamic>))
          .toList(),
      previous: json['previous'] == null
          ? null
          : CostTotals.fromJson(json['previous'] as Map<String, dynamic>),
      costBasis: json['costBasis'] as String?,
    );

Map<String, dynamic> _$WorkshopReportToJson(WorkshopReport instance) =>
    <String, dynamic>{
      'meta': instance.meta.toJson(),
      'inspectedUnitCount': instance.inspectedUnitCount,
      'failedUnitCount': instance.failedUnitCount,
      'failureRatePercent': ?instance.failureRatePercent,
      'scrapCost': ?instance.scrapCost,
      'actualCost': ?instance.actualCost,
      'sellingTotal': ?instance.sellingTotal,
      'costedItemCount': instance.costedItemCount,
      'missingRateItemCount': ?instance.missingRateItemCount,
      'stockInValue': ?instance.stockInValue,
      'stockOutValue': ?instance.stockOutValue,
      'closingValue': ?instance.closingValue,
      'byDay': instance.byDay.map((e) => e.toJson()).toList(),
      'previous': ?instance.previous?.toJson(),
      'costBasis': ?instance.costBasis,
    };

StepTimeRow _$StepTimeRowFromJson(Map<String, dynamic> json) => StepTimeRow(
  stepId: json['stepId'] as String?,
  stepName: json['stepName'] as String,
  executionCount: (json['executionCount'] as num).toInt(),
  unitCount: (json['unitCount'] as num).toInt(),
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  avgLaborSecondsPerExecution: (json['avgLaborSecondsPerExecution'] as num)
      .toDouble(),
);

Map<String, dynamic> _$StepTimeRowToJson(StepTimeRow instance) =>
    <String, dynamic>{
      'stepId': ?instance.stepId,
      'stepName': instance.stepName,
      'executionCount': instance.executionCount,
      'unitCount': instance.unitCount,
      'laborSeconds': instance.laborSeconds,
      'avgLaborSecondsPerExecution': instance.avgLaborSecondsPerExecution,
    };

LaborMachineRow _$LaborMachineRowFromJson(Map<String, dynamic> json) =>
    LaborMachineRow(
      machineId: json['machineId'] as String,
      machineCode: json['machineCode'] as String,
      machineName: json['machineName'] as String?,
      technologyCode: json['technologyCode'] as String?,
      mannedSeconds: (json['mannedSeconds'] as num).toInt(),
      runningSeconds: (json['runningSeconds'] as num).toInt(),
      unitCount: (json['unitCount'] as num).toInt(),
      executionCount: (json['executionCount'] as num).toInt(),
    );

Map<String, dynamic> _$LaborMachineRowToJson(LaborMachineRow instance) =>
    <String, dynamic>{
      'machineId': instance.machineId,
      'machineCode': instance.machineCode,
      'machineName': ?instance.machineName,
      'technologyCode': ?instance.technologyCode,
      'mannedSeconds': instance.mannedSeconds,
      'runningSeconds': instance.runningSeconds,
      'unitCount': instance.unitCount,
      'executionCount': instance.executionCount,
    };

LaborProductRow _$LaborProductRowFromJson(Map<String, dynamic> json) =>
    LaborProductRow(
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      unitCount: (json['unitCount'] as num).toInt(),
      executionCount: (json['executionCount'] as num).toInt(),
      laborSeconds: (json['laborSeconds'] as num).toInt(),
      avgLaborSecondsPerUnit: (json['avgLaborSecondsPerUnit'] as num)
          .toDouble(),
    );

Map<String, dynamic> _$LaborProductRowToJson(LaborProductRow instance) =>
    <String, dynamic>{
      'productSku': instance.productSku,
      'productName': instance.productName,
      'unitCount': instance.unitCount,
      'executionCount': instance.executionCount,
      'laborSeconds': instance.laborSeconds,
      'avgLaborSecondsPerUnit': instance.avgLaborSecondsPerUnit,
    };

LaborAreaRow _$LaborAreaRowFromJson(Map<String, dynamic> json) => LaborAreaRow(
  unitCode: json['unitCode'] as String,
  orderCode: json['orderCode'] as String,
  productName: json['productName'] as String,
  reworkSeq: (json['reworkSeq'] as num).toInt(),
  printPosition: json['printPosition'] as String?,
  machineCodes: (json['machineCodes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  startedAt: json['startedAt'] as String,
  endedAt: json['endedAt'] as String,
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  isAborted: json['isAborted'] as bool,
);

Map<String, dynamic> _$LaborAreaRowToJson(LaborAreaRow instance) =>
    <String, dynamic>{
      'unitCode': instance.unitCode,
      'orderCode': instance.orderCode,
      'productName': instance.productName,
      'reworkSeq': instance.reworkSeq,
      'printPosition': ?instance.printPosition,
      'machineCodes': instance.machineCodes,
      'startedAt': instance.startedAt,
      'endedAt': instance.endedAt,
      'laborSeconds': instance.laborSeconds,
      'isAborted': instance.isAborted,
    };

LaborDetailSummary _$LaborDetailSummaryFromJson(Map<String, dynamic> json) =>
    LaborDetailSummary(
      userId: json['userId'] as String,
      userFullName: json['userFullName'] as String,
      userEmail: json['userEmail'] as String,
      laborSeconds: (json['laborSeconds'] as num).toInt(),
      rawSeconds: (json['rawSeconds'] as num).toInt(),
      unitCount: (json['unitCount'] as num).toInt(),
      areaCount: (json['areaCount'] as num).toInt(),
      avgLaborSecondsPerArea: (json['avgLaborSecondsPerArea'] as num)
          .toDouble(),
      machineCount: (json['machineCount'] as num).toInt(),
      inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
      failedUnitCount: (json['failedUnitCount'] as num).toInt(),
      failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
      laborCost: json['laborCost'] as Money?,
    );

Map<String, dynamic> _$LaborDetailSummaryToJson(LaborDetailSummary instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userFullName': instance.userFullName,
      'userEmail': instance.userEmail,
      'laborSeconds': instance.laborSeconds,
      'rawSeconds': instance.rawSeconds,
      'unitCount': instance.unitCount,
      'areaCount': instance.areaCount,
      'avgLaborSecondsPerArea': instance.avgLaborSecondsPerArea,
      'machineCount': instance.machineCount,
      'inspectedUnitCount': instance.inspectedUnitCount,
      'failedUnitCount': instance.failedUnitCount,
      'failureRatePercent': ?instance.failureRatePercent,
      'laborCost': ?instance.laborCost,
    };

LaborDetailReport _$LaborDetailReportFromJson(Map<String, dynamic> json) =>
    LaborDetailReport(
      meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
      summary: LaborDetailSummary.fromJson(
        json['summary'] as Map<String, dynamic>,
      ),
      areas: (json['areas'] as List<dynamic>)
          .map((e) => LaborAreaRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      areaLimit: (json['areaLimit'] as num).toInt(),
      machines: (json['machines'] as List<dynamic>)
          .map((e) => LaborMachineRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      products: (json['products'] as List<dynamic>)
          .map((e) => LaborProductRow.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LaborDetailReportToJson(LaborDetailReport instance) =>
    <String, dynamic>{
      'meta': instance.meta.toJson(),
      'summary': instance.summary.toJson(),
      'areas': instance.areas.map((e) => e.toJson()).toList(),
      'areaLimit': instance.areaLimit,
      'machines': instance.machines.map((e) => e.toJson()).toList(),
      'products': instance.products.map((e) => e.toJson()).toList(),
    };

ProductProductionBase _$ProductProductionBaseFromJson(
  Map<String, dynamic> json,
) => ProductProductionBase(
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  unitCount: (json['unitCount'] as num).toInt(),
  avgLaborSecondsPerUnit: (json['avgLaborSecondsPerUnit'] as num).toDouble(),
  avgCycleSecondsPerUnit: (json['avgCycleSecondsPerUnit'] as num).toDouble(),
  medianLaborSecondsPerUnit: (json['medianLaborSecondsPerUnit'] as num)
      .toDouble(),
  p90CycleSecondsPerUnit: (json['p90CycleSecondsPerUnit'] as num).toDouble(),
  reworkUnitCount: (json['reworkUnitCount'] as num).toInt(),
);

Map<String, dynamic> _$ProductProductionBaseToJson(
  ProductProductionBase instance,
) => <String, dynamic>{
  'productSku': instance.productSku,
  'productName': instance.productName,
  'unitCount': instance.unitCount,
  'avgLaborSecondsPerUnit': instance.avgLaborSecondsPerUnit,
  'avgCycleSecondsPerUnit': instance.avgCycleSecondsPerUnit,
  'medianLaborSecondsPerUnit': instance.medianLaborSecondsPerUnit,
  'p90CycleSecondsPerUnit': instance.p90CycleSecondsPerUnit,
  'reworkUnitCount': instance.reworkUnitCount,
};

ProductProductionRow _$ProductProductionRowFromJson(
  Map<String, dynamic> json,
) => ProductProductionRow(
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  unitCount: (json['unitCount'] as num).toInt(),
  avgLaborSecondsPerUnit: (json['avgLaborSecondsPerUnit'] as num).toDouble(),
  avgCycleSecondsPerUnit: (json['avgCycleSecondsPerUnit'] as num).toDouble(),
  medianLaborSecondsPerUnit: (json['medianLaborSecondsPerUnit'] as num)
      .toDouble(),
  p90CycleSecondsPerUnit: (json['p90CycleSecondsPerUnit'] as num).toDouble(),
  reworkUnitCount: (json['reworkUnitCount'] as num).toInt(),
  standardLaborSecondsPerUnit: (json['standardLaborSecondsPerUnit'] as num?)
      ?.toDouble(),
  varianceSecondsPerUnit: (json['varianceSecondsPerUnit'] as num?)?.toDouble(),
  efficiencyPercent: (json['efficiencyPercent'] as num?)?.toDouble(),
  standardCoveragePercent: (json['standardCoveragePercent'] as num?)
      ?.toDouble(),
);

Map<String, dynamic> _$ProductProductionRowToJson(
  ProductProductionRow instance,
) => <String, dynamic>{
  'productSku': instance.productSku,
  'productName': instance.productName,
  'unitCount': instance.unitCount,
  'avgLaborSecondsPerUnit': instance.avgLaborSecondsPerUnit,
  'avgCycleSecondsPerUnit': instance.avgCycleSecondsPerUnit,
  'medianLaborSecondsPerUnit': instance.medianLaborSecondsPerUnit,
  'p90CycleSecondsPerUnit': instance.p90CycleSecondsPerUnit,
  'reworkUnitCount': instance.reworkUnitCount,
  'standardLaborSecondsPerUnit': ?instance.standardLaborSecondsPerUnit,
  'varianceSecondsPerUnit': ?instance.varianceSecondsPerUnit,
  'efficiencyPercent': ?instance.efficiencyPercent,
  'standardCoveragePercent': ?instance.standardCoveragePercent,
};

ProductStepRow _$ProductStepRowFromJson(Map<String, dynamic> json) =>
    ProductStepRow(
      stepId: json['stepId'] as String?,
      stepName: json['stepName'] as String,
      executionCount: (json['executionCount'] as num).toInt(),
      unitCount: (json['unitCount'] as num).toInt(),
      laborSeconds: (json['laborSeconds'] as num).toInt(),
      avgLaborSecondsPerExecution: (json['avgLaborSecondsPerExecution'] as num)
          .toDouble(),
      avgLaborSecondsPerUnit: (json['avgLaborSecondsPerUnit'] as num)
          .toDouble(),
      shareOfLaborPercent: (json['shareOfLaborPercent'] as num).toDouble(),
    );

Map<String, dynamic> _$ProductStepRowToJson(ProductStepRow instance) =>
    <String, dynamic>{
      'stepId': ?instance.stepId,
      'stepName': instance.stepName,
      'executionCount': instance.executionCount,
      'unitCount': instance.unitCount,
      'laborSeconds': instance.laborSeconds,
      'avgLaborSecondsPerExecution': instance.avgLaborSecondsPerExecution,
      'avgLaborSecondsPerUnit': instance.avgLaborSecondsPerUnit,
      'shareOfLaborPercent': instance.shareOfLaborPercent,
    };

ProductStepReport _$ProductStepReportFromJson(Map<String, dynamic> json) =>
    ProductStepReport(
      meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      unitCount: (json['unitCount'] as num).toInt(),
      steps: (json['steps'] as List<dynamic>)
          .map((e) => ProductStepRow.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductStepReportToJson(ProductStepReport instance) =>
    <String, dynamic>{
      'meta': instance.meta.toJson(),
      'productSku': instance.productSku,
      'productName': instance.productName,
      'unitCount': instance.unitCount,
      'steps': instance.steps.map((e) => e.toJson()).toList(),
    };

StepStandardRow _$StepStandardRowFromJson(Map<String, dynamic> json) =>
    StepStandardRow(
      stepCode: json['stepCode'] as String?,
      stepName: json['stepName'] as String,
      executionCount: (json['executionCount'] as num).toInt(),
      unitCount: (json['unitCount'] as num).toInt(),
      laborSeconds: (json['laborSeconds'] as num).toInt(),
      avgLaborSecondsPerExecution: (json['avgLaborSecondsPerExecution'] as num)
          .toDouble(),
      standardCoveredExecutionCount:
          (json['standardCoveredExecutionCount'] as num).toInt(),
      avgStandardSeconds: (json['avgStandardSeconds'] as num?)?.toDouble(),
      efficiencyPercent: (json['efficiencyPercent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$StepStandardRowToJson(StepStandardRow instance) =>
    <String, dynamic>{
      'stepCode': ?instance.stepCode,
      'stepName': instance.stepName,
      'executionCount': instance.executionCount,
      'unitCount': instance.unitCount,
      'laborSeconds': instance.laborSeconds,
      'avgLaborSecondsPerExecution': instance.avgLaborSecondsPerExecution,
      'standardCoveredExecutionCount': instance.standardCoveredExecutionCount,
      'avgStandardSeconds': ?instance.avgStandardSeconds,
      'efficiencyPercent': ?instance.efficiencyPercent,
    };

ProductStandardSummary _$ProductStandardSummaryFromJson(
  Map<String, dynamic> json,
) => ProductStandardSummary(
  standardLaborSecondsPerUnit: (json['standardLaborSecondsPerUnit'] as num?)
      ?.toDouble(),
  standardCoveragePercent: (json['standardCoveragePercent'] as num?)
      ?.toDouble(),
  efficiencyPercent: (json['efficiencyPercent'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ProductStandardSummaryToJson(
  ProductStandardSummary instance,
) => <String, dynamic>{
  'standardLaborSecondsPerUnit': ?instance.standardLaborSecondsPerUnit,
  'standardCoveragePercent': ?instance.standardCoveragePercent,
  'efficiencyPercent': ?instance.efficiencyPercent,
};

WorkforceProductivityRow _$WorkforceProductivityRowFromJson(
  Map<String, dynamic> json,
) => WorkforceProductivityRow(
  userId: json['userId'] as String,
  userFullName: json['userFullName'] as String,
  userEmail: json['userEmail'] as String,
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  unitCount: (json['unitCount'] as num).toInt(),
  executionCount: (json['executionCount'] as num).toInt(),
  standardEarnedSeconds: (json['standardEarnedSeconds'] as num).toInt(),
  standardCoveragePercent: (json['standardCoveragePercent'] as num?)
      ?.toDouble(),
  efficiencyPercent: (json['efficiencyPercent'] as num?)?.toDouble(),
  mannedSeconds: (json['mannedSeconds'] as num).toInt(),
  laborCost: json['laborCost'] as Money?,
  laborCostPerUnit: json['laborCostPerUnit'] as Money?,
);

Map<String, dynamic> _$WorkforceProductivityRowToJson(
  WorkforceProductivityRow instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userFullName': instance.userFullName,
  'userEmail': instance.userEmail,
  'laborSeconds': instance.laborSeconds,
  'unitCount': instance.unitCount,
  'executionCount': instance.executionCount,
  'standardEarnedSeconds': instance.standardEarnedSeconds,
  'standardCoveragePercent': ?instance.standardCoveragePercent,
  'efficiencyPercent': ?instance.efficiencyPercent,
  'mannedSeconds': instance.mannedSeconds,
  'laborCost': ?instance.laborCost,
  'laborCostPerUnit': ?instance.laborCostPerUnit,
};

ProductivityTrendPoint _$ProductivityTrendPointFromJson(
  Map<String, dynamic> json,
) => ProductivityTrendPoint(
  day: json['day'] as String,
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  standardEarnedSeconds: (json['standardEarnedSeconds'] as num).toInt(),
  efficiencyPercent: (json['efficiencyPercent'] as num?)?.toDouble(),
  unitCount: (json['unitCount'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityTrendPointToJson(
  ProductivityTrendPoint instance,
) => <String, dynamic>{
  'day': instance.day,
  'laborSeconds': instance.laborSeconds,
  'standardEarnedSeconds': instance.standardEarnedSeconds,
  'efficiencyPercent': ?instance.efficiencyPercent,
  'unitCount': instance.unitCount,
};

ProductivityOverviewWorkerDay _$ProductivityOverviewWorkerDayFromJson(
  Map<String, dynamic> json,
) => ProductivityOverviewWorkerDay(
  day: json['day'] as String,
  unitCount: (json['unitCount'] as num).toInt(),
  laborSeconds: (json['laborSeconds'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityOverviewWorkerDayToJson(
  ProductivityOverviewWorkerDay instance,
) => <String, dynamic>{
  'day': instance.day,
  'unitCount': instance.unitCount,
  'laborSeconds': instance.laborSeconds,
};

ProductivityOverviewWorkerStandardDay
_$ProductivityOverviewWorkerStandardDayFromJson(Map<String, dynamic> json) =>
    ProductivityOverviewWorkerStandardDay(
      day: json['day'] as String,
      unitCount: (json['unitCount'] as num).toInt(),
      laborSeconds: (json['laborSeconds'] as num).toInt(),
      standardSeconds: (json['standardSeconds'] as num).toInt(),
      measuredSeconds: (json['measuredSeconds'] as num).toInt(),
    );

Map<String, dynamic> _$ProductivityOverviewWorkerStandardDayToJson(
  ProductivityOverviewWorkerStandardDay instance,
) => <String, dynamic>{
  'day': instance.day,
  'unitCount': instance.unitCount,
  'laborSeconds': instance.laborSeconds,
  'standardSeconds': instance.standardSeconds,
  'measuredSeconds': instance.measuredSeconds,
};

ProductivityOverviewWorkerPrevious _$ProductivityOverviewWorkerPreviousFromJson(
  Map<String, dynamic> json,
) => ProductivityOverviewWorkerPrevious(
  unitCount: (json['unitCount'] as num).toInt(),
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  standardSeconds: (json['standardSeconds'] as num).toInt(),
  measuredSeconds: (json['measuredSeconds'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityOverviewWorkerPreviousToJson(
  ProductivityOverviewWorkerPrevious instance,
) => <String, dynamic>{
  'unitCount': instance.unitCount,
  'laborSeconds': instance.laborSeconds,
  'standardSeconds': instance.standardSeconds,
  'measuredSeconds': instance.measuredSeconds,
};

ProductivityOverviewWorker _$ProductivityOverviewWorkerFromJson(
  Map<String, dynamic> json,
) => ProductivityOverviewWorker(
  userId: json['userId'] as String,
  userFullName: json['userFullName'] as String,
  userEmail: json['userEmail'] as String,
  technologyCode: json['technologyCode'] as String?,
  technologyName: json['technologyName'] as String?,
  unitCount: (json['unitCount'] as num).toInt(),
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  mannedSeconds: (json['mannedSeconds'] as num).toInt(),
  shiftCount: (json['shiftCount'] as num).toInt(),
  shiftSeconds: (json['shiftSeconds'] as num).toInt(),
  inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
  failedUnitCount: (json['failedUnitCount'] as num).toInt(),
  failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
  standardSeconds: (json['standardSeconds'] as num).toInt(),
  measuredSeconds: (json['measuredSeconds'] as num).toInt(),
  previous: json['previous'] == null
      ? null
      : ProductivityOverviewWorkerPrevious.fromJson(
          json['previous'] as Map<String, dynamic>,
        ),
  daily: (json['daily'] as List<dynamic>)
      .map(
        (e) => ProductivityOverviewWorkerStandardDay.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
);

Map<String, dynamic> _$ProductivityOverviewWorkerToJson(
  ProductivityOverviewWorker instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userFullName': instance.userFullName,
  'userEmail': instance.userEmail,
  'technologyCode': ?instance.technologyCode,
  'technologyName': ?instance.technologyName,
  'unitCount': instance.unitCount,
  'laborSeconds': instance.laborSeconds,
  'mannedSeconds': instance.mannedSeconds,
  'shiftCount': instance.shiftCount,
  'shiftSeconds': instance.shiftSeconds,
  'inspectedUnitCount': instance.inspectedUnitCount,
  'failedUnitCount': instance.failedUnitCount,
  'failureRatePercent': ?instance.failureRatePercent,
  'standardSeconds': instance.standardSeconds,
  'measuredSeconds': instance.measuredSeconds,
  'previous': ?instance.previous?.toJson(),
  'daily': instance.daily.map((e) => e.toJson()).toList(),
};

ProductivityOverviewMachineDaily _$ProductivityOverviewMachineDailyFromJson(
  Map<String, dynamic> json,
) => ProductivityOverviewMachineDaily(
  day: json['day'] as String,
  runningSeconds: (json['runningSeconds'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityOverviewMachineDailyToJson(
  ProductivityOverviewMachineDaily instance,
) => <String, dynamic>{
  'day': instance.day,
  'runningSeconds': instance.runningSeconds,
};

ProductivityOverviewMachine _$ProductivityOverviewMachineFromJson(
  Map<String, dynamic> json,
) => ProductivityOverviewMachine(
  machineId: json['machineId'] as String,
  machineCode: json['machineCode'] as String,
  machineName: json['machineName'] as String?,
  technologyCode: json['technologyCode'] as String?,
  runningHours: (json['runningHours'] as num).toDouble(),
  excludedStepCount: (json['excludedStepCount'] as num).toInt(),
  excludedHours: (json['excludedHours'] as num).toDouble(),
  mannedHours: (json['mannedHours'] as num).toDouble(),
  plannedHours: (json['plannedHours'] as num).toDouble(),
  utilizationPercent: (json['utilizationPercent'] as num?)?.toDouble(),
  unitCount: (json['unitCount'] as num).toInt(),
  abortedStepCount: (json['abortedStepCount'] as num).toInt(),
  abortedHours: (json['abortedHours'] as num).toDouble(),
  previousUtilizationPercent: (json['previousUtilizationPercent'] as num?)
      ?.toDouble(),
  daily: (json['daily'] as List<dynamic>)
      .map(
        (e) => ProductivityOverviewMachineDaily.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList(),
);

Map<String, dynamic> _$ProductivityOverviewMachineToJson(
  ProductivityOverviewMachine instance,
) => <String, dynamic>{
  'machineId': instance.machineId,
  'machineCode': instance.machineCode,
  'machineName': ?instance.machineName,
  'technologyCode': ?instance.technologyCode,
  'runningHours': instance.runningHours,
  'excludedStepCount': instance.excludedStepCount,
  'excludedHours': instance.excludedHours,
  'mannedHours': instance.mannedHours,
  'plannedHours': instance.plannedHours,
  'utilizationPercent': ?instance.utilizationPercent,
  'unitCount': instance.unitCount,
  'abortedStepCount': instance.abortedStepCount,
  'abortedHours': instance.abortedHours,
  'previousUtilizationPercent': ?instance.previousUtilizationPercent,
  'daily': instance.daily.map((e) => e.toJson()).toList(),
};

ProductivityOverviewTotals _$ProductivityOverviewTotalsFromJson(
  Map<String, dynamic> json,
) => ProductivityOverviewTotals(
  unitCount: (json['unitCount'] as num).toInt(),
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  mannedSeconds: (json['mannedSeconds'] as num).toInt(),
  shiftSeconds: (json['shiftSeconds'] as num).toInt(),
  failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
  machineRunningHours: (json['machineRunningHours'] as num).toDouble(),
  machineMannedHours: (json['machineMannedHours'] as num).toDouble(),
  machinePlannedHours: (json['machinePlannedHours'] as num).toDouble(),
);

Map<String, dynamic> _$ProductivityOverviewTotalsToJson(
  ProductivityOverviewTotals instance,
) => <String, dynamic>{
  'unitCount': instance.unitCount,
  'laborSeconds': instance.laborSeconds,
  'mannedSeconds': instance.mannedSeconds,
  'shiftSeconds': instance.shiftSeconds,
  'failureRatePercent': ?instance.failureRatePercent,
  'machineRunningHours': instance.machineRunningHours,
  'machineMannedHours': instance.machineMannedHours,
  'machinePlannedHours': instance.machinePlannedHours,
};

ReportPreviousPeriod _$ReportPreviousPeriodFromJson(
  Map<String, dynamic> json,
) => ReportPreviousPeriod(
  fromDate: json['fromDate'] as String,
  toDate: json['toDate'] as String,
);

Map<String, dynamic> _$ReportPreviousPeriodToJson(
  ReportPreviousPeriod instance,
) => <String, dynamic>{
  'fromDate': instance.fromDate,
  'toDate': instance.toDate,
};

ProductivityOverviewReport _$ProductivityOverviewReportFromJson(
  Map<String, dynamic> json,
) => ProductivityOverviewReport(
  meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
  previousPeriod: ReportPreviousPeriod.fromJson(
    json['previousPeriod'] as Map<String, dynamic>,
  ),
  totals: ProductivityOverviewTotals.fromJson(
    json['totals'] as Map<String, dynamic>,
  ),
  previousTotals: ProductivityOverviewTotals.fromJson(
    json['previousTotals'] as Map<String, dynamic>,
  ),
  workers: (json['workers'] as List<dynamic>)
      .map(
        (e) => ProductivityOverviewWorker.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  machines: (json['machines'] as List<dynamic>)
      .map(
        (e) => ProductivityOverviewMachine.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$ProductivityOverviewReportToJson(
  ProductivityOverviewReport instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'previousPeriod': instance.previousPeriod.toJson(),
  'totals': instance.totals.toJson(),
  'previousTotals': instance.previousTotals.toJson(),
  'workers': instance.workers.map((e) => e.toJson()).toList(),
  'machines': instance.machines.map((e) => e.toJson()).toList(),
};

ProductivityDelta _$ProductivityDeltaFromJson(Map<String, dynamic> json) =>
    ProductivityDelta(
      text: json['text'] as String,
      isUp: json['isUp'] as bool,
      isGood: json['isGood'] as bool?,
    );

Map<String, dynamic> _$ProductivityDeltaToJson(ProductivityDelta instance) =>
    <String, dynamic>{
      'text': instance.text,
      'isUp': instance.isUp,
      'isGood': ?instance.isGood,
    };

ProductivityWorkerPeriod _$ProductivityWorkerPeriodFromJson(
  Map<String, dynamic> json,
) => ProductivityWorkerPeriod(
  unitCount: (json['unitCount'] as num).toInt(),
  areaCount: (json['areaCount'] as num).toInt(),
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  mannedSeconds: (json['mannedSeconds'] as num).toInt(),
  shiftCount: (json['shiftCount'] as num).toInt(),
  shiftSeconds: (json['shiftSeconds'] as num).toInt(),
  machineCount: (json['machineCount'] as num).toInt(),
  inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
  failedUnitCount: (json['failedUnitCount'] as num).toInt(),
  failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
  medianSecondsPerUnit: (json['medianSecondsPerUnit'] as num?)?.toDouble(),
  p90SecondsPerUnit: (json['p90SecondsPerUnit'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ProductivityWorkerPeriodToJson(
  ProductivityWorkerPeriod instance,
) => <String, dynamic>{
  'unitCount': instance.unitCount,
  'areaCount': instance.areaCount,
  'laborSeconds': instance.laborSeconds,
  'mannedSeconds': instance.mannedSeconds,
  'shiftCount': instance.shiftCount,
  'shiftSeconds': instance.shiftSeconds,
  'machineCount': instance.machineCount,
  'inspectedUnitCount': instance.inspectedUnitCount,
  'failedUnitCount': instance.failedUnitCount,
  'failureRatePercent': ?instance.failureRatePercent,
  'medianSecondsPerUnit': ?instance.medianSecondsPerUnit,
  'p90SecondsPerUnit': ?instance.p90SecondsPerUnit,
};

UnitTimeBucket _$UnitTimeBucketFromJson(Map<String, dynamic> json) =>
    UnitTimeBucket(
      fromSeconds: (json['fromSeconds'] as num).toInt(),
      toSeconds: (json['toSeconds'] as num?)?.toInt(),
      unitCount: (json['unitCount'] as num).toInt(),
    );

Map<String, dynamic> _$UnitTimeBucketToJson(UnitTimeBucket instance) =>
    <String, dynamic>{
      'fromSeconds': instance.fromSeconds,
      'toSeconds': ?instance.toSeconds,
      'unitCount': instance.unitCount,
    };

ProductivityWorkerProductRow _$ProductivityWorkerProductRowFromJson(
  Map<String, dynamic> json,
) => ProductivityWorkerProductRow(
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  unitCount: (json['unitCount'] as num).toInt(),
  laborSeconds: (json['laborSeconds'] as num).toInt(),
  medianSecondsPerUnit: (json['medianSecondsPerUnit'] as num).toDouble(),
  othersUnitCount: (json['othersUnitCount'] as num?)?.toInt(),
  othersMedianSecondsPerUnit: (json['othersMedianSecondsPerUnit'] as num?)
      ?.toDouble(),
);

Map<String, dynamic> _$ProductivityWorkerProductRowToJson(
  ProductivityWorkerProductRow instance,
) => <String, dynamic>{
  'productSku': instance.productSku,
  'productName': instance.productName,
  'unitCount': instance.unitCount,
  'laborSeconds': instance.laborSeconds,
  'medianSecondsPerUnit': instance.medianSecondsPerUnit,
  'othersUnitCount': ?instance.othersUnitCount,
  'othersMedianSecondsPerUnit': ?instance.othersMedianSecondsPerUnit,
};

FailureReasonCount _$FailureReasonCountFromJson(Map<String, dynamic> json) =>
    FailureReasonCount(
      reasonLabel: json['reasonLabel'] as String,
      failedUnitCount: (json['failedUnitCount'] as num).toInt(),
    );

Map<String, dynamic> _$FailureReasonCountToJson(FailureReasonCount instance) =>
    <String, dynamic>{
      'reasonLabel': instance.reasonLabel,
      'failedUnitCount': instance.failedUnitCount,
    };

ProductivityWorkerDetail _$ProductivityWorkerDetailFromJson(
  Map<String, dynamic> json,
) => ProductivityWorkerDetail(
  meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
  previousPeriod: ReportPreviousPeriod.fromJson(
    json['previousPeriod'] as Map<String, dynamic>,
  ),
  userId: json['userId'] as String,
  userFullName: json['userFullName'] as String,
  userEmail: json['userEmail'] as String,
  current: ProductivityWorkerPeriod.fromJson(
    json['current'] as Map<String, dynamic>,
  ),
  previous: ProductivityWorkerPeriod.fromJson(
    json['previous'] as Map<String, dynamic>,
  ),
  daily: (json['daily'] as List<dynamic>)
      .map(
        (e) =>
            ProductivityOverviewWorkerDay.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  unitTimeBuckets: (json['unitTimeBuckets'] as List<dynamic>)
      .map((e) => UnitTimeBucket.fromJson(e as Map<String, dynamic>))
      .toList(),
  products: (json['products'] as List<dynamic>)
      .map(
        (e) => ProductivityWorkerProductRow.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  machines: (json['machines'] as List<dynamic>)
      .map((e) => LaborMachineRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  failureReasons: (json['failureReasons'] as List<dynamic>)
      .map((e) => FailureReasonCount.fromJson(e as Map<String, dynamic>))
      .toList(),
  longestAreas: (json['longestAreas'] as List<dynamic>)
      .map((e) => LaborAreaRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  longestAreaLimit: (json['longestAreaLimit'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityWorkerDetailToJson(
  ProductivityWorkerDetail instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'previousPeriod': instance.previousPeriod.toJson(),
  'userId': instance.userId,
  'userFullName': instance.userFullName,
  'userEmail': instance.userEmail,
  'current': instance.current.toJson(),
  'previous': instance.previous.toJson(),
  'daily': instance.daily.map((e) => e.toJson()).toList(),
  'unitTimeBuckets': instance.unitTimeBuckets.map((e) => e.toJson()).toList(),
  'products': instance.products.map((e) => e.toJson()).toList(),
  'machines': instance.machines.map((e) => e.toJson()).toList(),
  'failureReasons': instance.failureReasons.map((e) => e.toJson()).toList(),
  'longestAreas': instance.longestAreas.map((e) => e.toJson()).toList(),
  'longestAreaLimit': instance.longestAreaLimit,
};

ProductivityMachinePeriod _$ProductivityMachinePeriodFromJson(
  Map<String, dynamic> json,
) => ProductivityMachinePeriod(
  runningHours: (json['runningHours'] as num).toDouble(),
  excludedStepCount: (json['excludedStepCount'] as num).toInt(),
  excludedHours: (json['excludedHours'] as num).toDouble(),
  mannedHours: (json['mannedHours'] as num).toDouble(),
  plannedHours: (json['plannedHours'] as num).toDouble(),
  utilizationPercent: (json['utilizationPercent'] as num?)?.toDouble(),
  unitCount: (json['unitCount'] as num).toInt(),
  abortedStepCount: (json['abortedStepCount'] as num).toInt(),
  abortedHours: (json['abortedHours'] as num).toDouble(),
);

Map<String, dynamic> _$ProductivityMachinePeriodToJson(
  ProductivityMachinePeriod instance,
) => <String, dynamic>{
  'runningHours': instance.runningHours,
  'excludedStepCount': instance.excludedStepCount,
  'excludedHours': instance.excludedHours,
  'mannedHours': instance.mannedHours,
  'plannedHours': instance.plannedHours,
  'utilizationPercent': ?instance.utilizationPercent,
  'unitCount': instance.unitCount,
  'abortedStepCount': instance.abortedStepCount,
  'abortedHours': instance.abortedHours,
};

ProductivityMachineDay _$ProductivityMachineDayFromJson(
  Map<String, dynamic> json,
) => ProductivityMachineDay(
  day: json['day'] as String,
  runningSeconds: (json['runningSeconds'] as num).toInt(),
  abortedSeconds: (json['abortedSeconds'] as num).toInt(),
  unitCount: (json['unitCount'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityMachineDayToJson(
  ProductivityMachineDay instance,
) => <String, dynamic>{
  'day': instance.day,
  'runningSeconds': instance.runningSeconds,
  'abortedSeconds': instance.abortedSeconds,
  'unitCount': instance.unitCount,
};

ProductivityMachineOperatorRow _$ProductivityMachineOperatorRowFromJson(
  Map<String, dynamic> json,
) => ProductivityMachineOperatorRow(
  userId: json['userId'] as String,
  userFullName: json['userFullName'] as String,
  runningSeconds: (json['runningSeconds'] as num).toInt(),
  mannedSeconds: (json['mannedSeconds'] as num).toInt(),
  unitCount: (json['unitCount'] as num).toInt(),
  executionCount: (json['executionCount'] as num).toInt(),
  abortedStepCount: (json['abortedStepCount'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityMachineOperatorRowToJson(
  ProductivityMachineOperatorRow instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userFullName': instance.userFullName,
  'runningSeconds': instance.runningSeconds,
  'mannedSeconds': instance.mannedSeconds,
  'unitCount': instance.unitCount,
  'executionCount': instance.executionCount,
  'abortedStepCount': instance.abortedStepCount,
};

ProductivityMachineProductRow _$ProductivityMachineProductRowFromJson(
  Map<String, dynamic> json,
) => ProductivityMachineProductRow(
  productSku: json['productSku'] as String,
  productName: json['productName'] as String,
  unitCount: (json['unitCount'] as num).toInt(),
  runningSeconds: (json['runningSeconds'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityMachineProductRowToJson(
  ProductivityMachineProductRow instance,
) => <String, dynamic>{
  'productSku': instance.productSku,
  'productName': instance.productName,
  'unitCount': instance.unitCount,
  'runningSeconds': instance.runningSeconds,
};

ProductivityAbortedStepRow _$ProductivityAbortedStepRowFromJson(
  Map<String, dynamic> json,
) => ProductivityAbortedStepRow(
  executionId: json['executionId'] as String,
  endedAt: json['endedAt'] as String,
  operatorFullName: json['operatorFullName'] as String,
  unitCode: json['unitCode'] as String,
  orderCode: json['orderCode'] as String,
  productName: json['productName'] as String,
  stepName: json['stepName'] as String?,
  durationSeconds: (json['durationSeconds'] as num).toInt(),
  abortReason: json['abortReason'] as String?,
);

Map<String, dynamic> _$ProductivityAbortedStepRowToJson(
  ProductivityAbortedStepRow instance,
) => <String, dynamic>{
  'executionId': instance.executionId,
  'endedAt': instance.endedAt,
  'operatorFullName': instance.operatorFullName,
  'unitCode': instance.unitCode,
  'orderCode': instance.orderCode,
  'productName': instance.productName,
  'stepName': ?instance.stepName,
  'durationSeconds': instance.durationSeconds,
  'abortReason': ?instance.abortReason,
};

ProductivityMachineDetail _$ProductivityMachineDetailFromJson(
  Map<String, dynamic> json,
) => ProductivityMachineDetail(
  meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
  previousPeriod: ReportPreviousPeriod.fromJson(
    json['previousPeriod'] as Map<String, dynamic>,
  ),
  machineId: json['machineId'] as String,
  machineCode: json['machineCode'] as String,
  machineName: json['machineName'] as String?,
  technologyCode: json['technologyCode'] as String?,
  current: ProductivityMachinePeriod.fromJson(
    json['current'] as Map<String, dynamic>,
  ),
  previous: json['previous'] == null
      ? null
      : ProductivityMachinePeriod.fromJson(
          json['previous'] as Map<String, dynamic>,
        ),
  daily: (json['daily'] as List<dynamic>)
      .map((e) => ProductivityMachineDay.fromJson(e as Map<String, dynamic>))
      .toList(),
  operators: (json['operators'] as List<dynamic>)
      .map(
        (e) =>
            ProductivityMachineOperatorRow.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  products: (json['products'] as List<dynamic>)
      .map(
        (e) =>
            ProductivityMachineProductRow.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  abortedSteps: (json['abortedSteps'] as List<dynamic>)
      .map(
        (e) => ProductivityAbortedStepRow.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  abortedStepLimit: (json['abortedStepLimit'] as num).toInt(),
);

Map<String, dynamic> _$ProductivityMachineDetailToJson(
  ProductivityMachineDetail instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'previousPeriod': instance.previousPeriod.toJson(),
  'machineId': instance.machineId,
  'machineCode': instance.machineCode,
  'machineName': ?instance.machineName,
  'technologyCode': ?instance.technologyCode,
  'current': instance.current.toJson(),
  'previous': ?instance.previous?.toJson(),
  'daily': instance.daily.map((e) => e.toJson()).toList(),
  'operators': instance.operators.map((e) => e.toJson()).toList(),
  'products': instance.products.map((e) => e.toJson()).toList(),
  'abortedSteps': instance.abortedSteps.map((e) => e.toJson()).toList(),
  'abortedStepLimit': instance.abortedStepLimit,
};

TimeStandard _$TimeStandardFromJson(Map<String, dynamic> json) => TimeStandard(
  id: json['id'] as String,
  productSku: json['productSku'] as String,
  stepCode: json['stepCode'] as String,
  standardSeconds: (json['standardSeconds'] as num).toInt(),
  effectiveFrom: json['effectiveFrom'] as String,
  effectiveTo: json['effectiveTo'] as String?,
  note: json['note'] as String?,
);

Map<String, dynamic> _$TimeStandardToJson(TimeStandard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productSku': instance.productSku,
      'stepCode': instance.stepCode,
      'standardSeconds': instance.standardSeconds,
      'effectiveFrom': instance.effectiveFrom,
      'effectiveTo': ?instance.effectiveTo,
      'note': ?instance.note,
    };

TimeStandardReference _$TimeStandardReferenceFromJson(
  Map<String, dynamic> json,
) => TimeStandardReference(
  stepCode: json['stepCode'] as String,
  stepName: json['stepName'] as String,
  medianSeconds: (json['medianSeconds'] as num).toDouble(),
  averageSeconds: (json['averageSeconds'] as num).toDouble(),
  p90Seconds: (json['p90Seconds'] as num).toDouble(),
  sampleCount: (json['sampleCount'] as num).toInt(),
);

Map<String, dynamic> _$TimeStandardReferenceToJson(
  TimeStandardReference instance,
) => <String, dynamic>{
  'stepCode': instance.stepCode,
  'stepName': instance.stepName,
  'medianSeconds': instance.medianSeconds,
  'averageSeconds': instance.averageSeconds,
  'p90Seconds': instance.p90Seconds,
  'sampleCount': instance.sampleCount,
};

TimeStandardReport _$TimeStandardReportFromJson(Map<String, dynamic> json) =>
    TimeStandardReport(
      productSku: json['productSku'] as String,
      standards: (json['standards'] as List<dynamic>)
          .map((e) => TimeStandard.fromJson(e as Map<String, dynamic>))
          .toList(),
      references: (json['references'] as List<dynamic>)
          .map((e) => TimeStandardReference.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TimeStandardReportToJson(TimeStandardReport instance) =>
    <String, dynamic>{
      'productSku': instance.productSku,
      'standards': instance.standards.map((e) => e.toJson()).toList(),
      'references': instance.references.map((e) => e.toJson()).toList(),
    };

QualitySummary _$QualitySummaryFromJson(Map<String, dynamic> json) =>
    QualitySummary(
      inspectionCount: (json['inspectionCount'] as num).toInt(),
      inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
      passedUnitCount: (json['passedUnitCount'] as num).toInt(),
      failedUnitCount: (json['failedUnitCount'] as num).toInt(),
      failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
      reworkUnitCount: (json['reworkUnitCount'] as num).toInt(),
      reworkCost: json['reworkCost'] as Money?,
    );

Map<String, dynamic> _$QualitySummaryToJson(QualitySummary instance) =>
    <String, dynamic>{
      'inspectionCount': instance.inspectionCount,
      'inspectedUnitCount': instance.inspectedUnitCount,
      'passedUnitCount': instance.passedUnitCount,
      'failedUnitCount': instance.failedUnitCount,
      'failureRatePercent': ?instance.failureRatePercent,
      'reworkUnitCount': instance.reworkUnitCount,
      'reworkCost': ?instance.reworkCost,
    };

QualityTrendPoint _$QualityTrendPointFromJson(Map<String, dynamic> json) =>
    QualityTrendPoint(
      day: json['day'] as String,
      inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
      passedUnitCount: (json['passedUnitCount'] as num).toInt(),
      failedUnitCount: (json['failedUnitCount'] as num).toInt(),
      failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$QualityTrendPointToJson(QualityTrendPoint instance) =>
    <String, dynamic>{
      'day': instance.day,
      'inspectedUnitCount': instance.inspectedUnitCount,
      'passedUnitCount': instance.passedUnitCount,
      'failedUnitCount': instance.failedUnitCount,
      'failureRatePercent': ?instance.failureRatePercent,
    };

QualityReasonStat _$QualityReasonStatFromJson(Map<String, dynamic> json) =>
    QualityReasonStat(
      reasonCode: json['reasonCode'] as String?,
      reasonLabel: json['reasonLabel'] as String,
      category: $enumDecodeNullable(
        _$QcFailureCategoryEnumMap,
        json['category'],
        unknownValue: QcFailureCategory.unknown,
      ),
      failedCount: (json['failedCount'] as num).toInt(),
      sharePercent: (json['sharePercent'] as num).toDouble(),
    );

Map<String, dynamic> _$QualityReasonStatToJson(QualityReasonStat instance) =>
    <String, dynamic>{
      'reasonCode': ?instance.reasonCode,
      'reasonLabel': instance.reasonLabel,
      'category': ?_$QcFailureCategoryEnumMap[instance.category],
      'failedCount': instance.failedCount,
      'sharePercent': instance.sharePercent,
    };

const _$QcFailureCategoryEnumMap = {
  QcFailureCategory.productionFault: 'production_fault',
  QcFailureCategory.machineFault: 'machine_fault',
  QcFailureCategory.designFault: 'design_fault',
  QcFailureCategory.materialFault: 'material_fault',
  QcFailureCategory.unknown: '__unknown__',
};

QualityCategoryStat _$QualityCategoryStatFromJson(Map<String, dynamic> json) =>
    QualityCategoryStat(
      category: $enumDecodeNullable(
        _$QcFailureCategoryEnumMap,
        json['category'],
        unknownValue: QcFailureCategory.unknown,
      ),
      failedCount: (json['failedCount'] as num).toInt(),
      sharePercent: (json['sharePercent'] as num).toDouble(),
    );

Map<String, dynamic> _$QualityCategoryStatToJson(
  QualityCategoryStat instance,
) => <String, dynamic>{
  'category': ?_$QcFailureCategoryEnumMap[instance.category],
  'failedCount': instance.failedCount,
  'sharePercent': instance.sharePercent,
};

QualityTechnologyStat _$QualityTechnologyStatFromJson(
  Map<String, dynamic> json,
) => QualityTechnologyStat(
  technologyId: json['technologyId'] as String,
  technologyCode: json['technologyCode'] as String,
  technologyName: json['technologyName'] as String,
  inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
  failedUnitCount: (json['failedUnitCount'] as num).toInt(),
  failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
);

Map<String, dynamic> _$QualityTechnologyStatToJson(
  QualityTechnologyStat instance,
) => <String, dynamic>{
  'technologyId': instance.technologyId,
  'technologyCode': instance.technologyCode,
  'technologyName': instance.technologyName,
  'inspectedUnitCount': instance.inspectedUnitCount,
  'failedUnitCount': instance.failedUnitCount,
  'failureRatePercent': ?instance.failureRatePercent,
};

QualityProductStat _$QualityProductStatFromJson(Map<String, dynamic> json) =>
    QualityProductStat(
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      inspectedUnitCount: (json['inspectedUnitCount'] as num).toInt(),
      failedUnitCount: (json['failedUnitCount'] as num).toInt(),
      failureRatePercent: (json['failureRatePercent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$QualityProductStatToJson(QualityProductStat instance) =>
    <String, dynamic>{
      'productSku': instance.productSku,
      'productName': instance.productName,
      'inspectedUnitCount': instance.inspectedUnitCount,
      'failedUnitCount': instance.failedUnitCount,
      'failureRatePercent': ?instance.failureRatePercent,
    };

QualityInspectorStat _$QualityInspectorStatFromJson(
  Map<String, dynamic> json,
) => QualityInspectorStat(
  inspectorUserId: json['inspectorUserId'] as String,
  inspectorName: json['inspectorName'] as String?,
  inspectionCount: (json['inspectionCount'] as num).toInt(),
  passedCount: (json['passedCount'] as num).toInt(),
  failedCount: (json['failedCount'] as num).toInt(),
);

Map<String, dynamic> _$QualityInspectorStatToJson(
  QualityInspectorStat instance,
) => <String, dynamic>{
  'inspectorUserId': instance.inspectorUserId,
  'inspectorName': ?instance.inspectorName,
  'inspectionCount': instance.inspectionCount,
  'passedCount': instance.passedCount,
  'failedCount': instance.failedCount,
};

QualityFailureRow _$QualityFailureRowFromJson(Map<String, dynamic> json) =>
    QualityFailureRow(
      inspectionId: json['inspectionId'] as String,
      inspectedAt: json['inspectedAt'] as String,
      unitId: json['unitId'] as String,
      unitCode: json['unitCode'] as String,
      reworkSeq: (json['reworkSeq'] as num).toInt(),
      orderId: json['orderId'] as String,
      orderCode: json['orderCode'] as String,
      productSku: json['productSku'] as String,
      productName: json['productName'] as String,
      variantSku: json['variantSku'] as String,
      technologyCode: json['technologyCode'] as String?,
      technologyName: json['technologyName'] as String?,
      failureReasonCode: json['failureReasonCode'] as String?,
      failureReasonLabel: json['failureReasonLabel'] as String?,
      failureCategory: $enumDecodeNullable(
        _$QcFailureCategoryEnumMap,
        json['failureCategory'],
        unknownValue: QcFailureCategory.unknown,
      ),
      inspectorName: json['inspectorName'] as String?,
      note: json['note'] as String?,
      photoUrls: (json['photoUrls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$QualityFailureRowToJson(QualityFailureRow instance) =>
    <String, dynamic>{
      'inspectionId': instance.inspectionId,
      'inspectedAt': instance.inspectedAt,
      'unitId': instance.unitId,
      'unitCode': instance.unitCode,
      'reworkSeq': instance.reworkSeq,
      'orderId': instance.orderId,
      'orderCode': instance.orderCode,
      'productSku': instance.productSku,
      'productName': instance.productName,
      'variantSku': instance.variantSku,
      'technologyCode': ?instance.technologyCode,
      'technologyName': ?instance.technologyName,
      'failureReasonCode': ?instance.failureReasonCode,
      'failureReasonLabel': ?instance.failureReasonLabel,
      'failureCategory': ?_$QcFailureCategoryEnumMap[instance.failureCategory],
      'inspectorName': ?instance.inspectorName,
      'note': ?instance.note,
      'photoUrls': instance.photoUrls,
    };

QualityReport _$QualityReportFromJson(Map<String, dynamic> json) =>
    QualityReport(
      meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
      summary: QualitySummary.fromJson(json['summary'] as Map<String, dynamic>),
      trend: (json['trend'] as List<dynamic>)
          .map((e) => QualityTrendPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      reasons: (json['reasons'] as List<dynamic>)
          .map((e) => QualityReasonStat.fromJson(e as Map<String, dynamic>))
          .toList(),
      categories: (json['categories'] as List<dynamic>)
          .map((e) => QualityCategoryStat.fromJson(e as Map<String, dynamic>))
          .toList(),
      technologies: (json['technologies'] as List<dynamic>)
          .map((e) => QualityTechnologyStat.fromJson(e as Map<String, dynamic>))
          .toList(),
      products: (json['products'] as List<dynamic>)
          .map((e) => QualityProductStat.fromJson(e as Map<String, dynamic>))
          .toList(),
      inspectors: (json['inspectors'] as List<dynamic>)
          .map((e) => QualityInspectorStat.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QualityReportToJson(QualityReport instance) =>
    <String, dynamic>{
      'meta': instance.meta.toJson(),
      'summary': instance.summary.toJson(),
      'trend': instance.trend.map((e) => e.toJson()).toList(),
      'reasons': instance.reasons.map((e) => e.toJson()).toList(),
      'categories': instance.categories.map((e) => e.toJson()).toList(),
      'technologies': instance.technologies.map((e) => e.toJson()).toList(),
      'products': instance.products.map((e) => e.toJson()).toList(),
      'inspectors': instance.inspectors.map((e) => e.toJson()).toList(),
    };

QualityFailurePage _$QualityFailurePageFromJson(Map<String, dynamic> json) =>
    QualityFailurePage(
      meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
      failures: _qualityFailuresFromJson(json['failures']),
    );

Map<String, dynamic> _$QualityFailurePageToJson(QualityFailurePage instance) =>
    <String, dynamic>{
      'meta': instance.meta.toJson(),
      'failures': _qualityFailuresToJson(instance.failures),
    };

Map<String, dynamic> _$QualityFailureParamsToJson(
  QualityFailureParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'page': ?instance.page,
  'pageSize': ?instance.pageSize,
};

FinancialOverviewCategoryCost _$FinancialOverviewCategoryCostFromJson(
  Map<String, dynamic> json,
) => FinancialOverviewCategoryCost(
  category: $enumDecode(
    _$FinancialOverviewCostCategoryEnumMap,
    json['category'],
    unknownValue: FinancialOverviewCostCategory.unknown,
  ),
  label: json['label'] as String,
  amount: json['amount'] as Money?,
);

Map<String, dynamic> _$FinancialOverviewCategoryCostToJson(
  FinancialOverviewCategoryCost instance,
) => <String, dynamic>{
  'category': _$FinancialOverviewCostCategoryEnumMap[instance.category]!,
  'label': instance.label,
  'amount': ?instance.amount,
};

const _$FinancialOverviewCostCategoryEnumMap = {
  FinancialOverviewCostCategory.blank: 'blank',
  FinancialOverviewCostCategory.material: 'material',
  FinancialOverviewCostCategory.machine: 'machine',
  FinancialOverviewCostCategory.labor: 'labor',
  FinancialOverviewCostCategory.rework: 'rework',
  FinancialOverviewCostCategory.unknown: '__unknown__',
};

FinancialOverviewQcLoss _$FinancialOverviewQcLossFromJson(
  Map<String, dynamic> json,
) => FinancialOverviewQcLoss(
  errorReportCount: (json['errorReportCount'] as num).toInt(),
  confirmedErrorCount: (json['confirmedErrorCount'] as num).toInt(),
  qcFailedCount: (json['qcFailedCount'] as num).toInt(),
  reworkUnitCount: (json['reworkUnitCount'] as num).toInt(),
  errorLedgerLoss: json['errorLedgerLoss'] as Money?,
  confirmedErrorLoss: json['confirmedErrorLoss'] as Money?,
  reworkActualCost: json['reworkActualCost'] as Money?,
);

Map<String, dynamic> _$FinancialOverviewQcLossToJson(
  FinancialOverviewQcLoss instance,
) => <String, dynamic>{
  'errorReportCount': instance.errorReportCount,
  'confirmedErrorCount': instance.confirmedErrorCount,
  'qcFailedCount': instance.qcFailedCount,
  'reworkUnitCount': instance.reworkUnitCount,
  'errorLedgerLoss': ?instance.errorLedgerLoss,
  'confirmedErrorLoss': ?instance.confirmedErrorLoss,
  'reworkActualCost': ?instance.reworkActualCost,
};

FinancialOverviewReport _$FinancialOverviewReportFromJson(
  Map<String, dynamic> json,
) => FinancialOverviewReport(
  meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
  orderCount: (json['orderCount'] as num).toInt(),
  ordersSellingTotal: json['ordersSellingTotal'] as Money?,
  estimatedOrderRevenue: json['estimatedOrderRevenue'] as Money?,
  costedItemCount: (json['costedItemCount'] as num).toInt(),
  missingRateItemCount: (json['missingRateItemCount'] as num?)?.toInt(),
  totalProductionCost: json['totalProductionCost'] as Money?,
  stockOutProductionValue: json['stockOutProductionValue'] as Money?,
  stockInValue: json['stockInValue'] as Money?,
  costBreakdown: (json['costBreakdown'] as List<dynamic>)
      .map(
        (e) =>
            FinancialOverviewCategoryCost.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  qcLoss: FinancialOverviewQcLoss.fromJson(
    json['qcLoss'] as Map<String, dynamic>,
  ),
  note: json['note'] as String,
);

Map<String, dynamic> _$FinancialOverviewReportToJson(
  FinancialOverviewReport instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'orderCount': instance.orderCount,
  'ordersSellingTotal': ?instance.ordersSellingTotal,
  'estimatedOrderRevenue': ?instance.estimatedOrderRevenue,
  'costedItemCount': instance.costedItemCount,
  'missingRateItemCount': ?instance.missingRateItemCount,
  'totalProductionCost': ?instance.totalProductionCost,
  'stockOutProductionValue': ?instance.stockOutProductionValue,
  'stockInValue': ?instance.stockInValue,
  'costBreakdown': instance.costBreakdown.map((e) => e.toJson()).toList(),
  'qcLoss': instance.qcLoss.toJson(),
  'note': instance.note,
};

TopBlankConsumptionRow _$TopBlankConsumptionRowFromJson(
  Map<String, dynamic> json,
) => TopBlankConsumptionRow(
  productVariantId: json['productVariantId'] as String,
  sku: json['sku'] as String,
  name: json['name'] as String,
  consumedQty: (json['consumedQty'] as num).toInt(),
  avgDailyConsumption: (json['avgDailyConsumption'] as num).toDouble(),
  ledgerQty: (json['ledgerQty'] as num).toInt(),
  reservedQty: (json['reservedQty'] as num).toInt(),
  available: (json['available'] as num).toInt(),
  remaining: (json['remaining'] as num).toInt(),
  shortage: (json['shortage'] as num).toInt(),
  daysOfCover: (json['daysOfCover'] as num?)?.toDouble(),
  riskLevel: $enumDecode(
    _$BlankConsumptionRiskLevelEnumMap,
    json['riskLevel'],
    unknownValue: BlankConsumptionRiskLevel.unknown,
  ),
);

Map<String, dynamic> _$TopBlankConsumptionRowToJson(
  TopBlankConsumptionRow instance,
) => <String, dynamic>{
  'productVariantId': instance.productVariantId,
  'sku': instance.sku,
  'name': instance.name,
  'consumedQty': instance.consumedQty,
  'avgDailyConsumption': instance.avgDailyConsumption,
  'ledgerQty': instance.ledgerQty,
  'reservedQty': instance.reservedQty,
  'available': instance.available,
  'remaining': instance.remaining,
  'shortage': instance.shortage,
  'daysOfCover': ?instance.daysOfCover,
  'riskLevel': _$BlankConsumptionRiskLevelEnumMap[instance.riskLevel]!,
};

const _$BlankConsumptionRiskLevelEnumMap = {
  BlankConsumptionRiskLevel.critical: 'critical',
  BlankConsumptionRiskLevel.warning: 'warning',
  BlankConsumptionRiskLevel.safe: 'safe',
  BlankConsumptionRiskLevel.unknown: '__unknown__',
};

Map<String, dynamic> _$TopBlanksConsumptionParamsToJson(
  TopBlanksConsumptionParams instance,
) => <String, dynamic>{
  'fromDate': ?instance.fromDate,
  'toDate': ?instance.toDate,
  'days': ?instance.days,
  'limit': ?instance.limit,
  'sort': ?_$TopBlanksSortModeEnumMap[instance.sort],
};

const _$TopBlanksSortModeEnumMap = {
  TopBlanksSortMode.risk: 'risk',
  TopBlanksSortMode.consumption: 'consumption',
  TopBlanksSortMode.unknown: '__unknown__',
};

TopBlanksConsumptionReportSummary _$TopBlanksConsumptionReportSummaryFromJson(
  Map<String, dynamic> json,
) => TopBlanksConsumptionReportSummary(
  totalConsumedBlanks: (json['totalConsumedBlanks'] as num).toInt(),
  totalConsumedQty: (json['totalConsumedQty'] as num).toInt(),
  criticalCount: (json['criticalCount'] as num).toInt(),
  warningCount: (json['warningCount'] as num).toInt(),
  safeCount: (json['safeCount'] as num).toInt(),
);

Map<String, dynamic> _$TopBlanksConsumptionReportSummaryToJson(
  TopBlanksConsumptionReportSummary instance,
) => <String, dynamic>{
  'totalConsumedBlanks': instance.totalConsumedBlanks,
  'totalConsumedQty': instance.totalConsumedQty,
  'criticalCount': instance.criticalCount,
  'warningCount': instance.warningCount,
  'safeCount': instance.safeCount,
};

TopBlanksConsumptionReport _$TopBlanksConsumptionReportFromJson(
  Map<String, dynamic> json,
) => TopBlanksConsumptionReport(
  meta: ReportMeta.fromJson(json['meta'] as Map<String, dynamic>),
  days: (json['days'] as num).toInt(),
  sort: $enumDecode(
    _$TopBlanksSortModeEnumMap,
    json['sort'],
    unknownValue: TopBlanksSortMode.unknown,
  ),
  limit: (json['limit'] as num).toInt(),
  summary: TopBlanksConsumptionReportSummary.fromJson(
    json['summary'] as Map<String, dynamic>,
  ),
  items: (json['items'] as List<dynamic>)
      .map((e) => TopBlankConsumptionRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TopBlanksConsumptionReportToJson(
  TopBlanksConsumptionReport instance,
) => <String, dynamic>{
  'meta': instance.meta.toJson(),
  'days': instance.days,
  'sort': _$TopBlanksSortModeEnumMap[instance.sort]!,
  'limit': instance.limit,
  'summary': instance.summary.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
};

const _$ReportKindEnumMap = {
  ReportKind.labor: 'labor',
  ReportKind.machine: 'machine',
  ReportKind.leadTime: 'lead-time',
  ReportKind.workshop: 'workshop',
  ReportKind.quality: 'quality',
};
