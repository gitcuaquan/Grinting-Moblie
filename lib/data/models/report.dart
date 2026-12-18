// Port từ shared/types/report.ts.
//
// Báo cáo vận hành. Các báo cáo dùng chung một khoảng thời gian và một khối `meta` nói rõ số
// đang đọc được tính trong phạm vi nào.
//
// Xuất file là **quyền riêng** (`Report.Export`), tách khỏi quyền xem: file rời khỏi hệ thống
// rồi thì không thu hồi, không log được ai mở, không áp được phạm vi xưởng nữa.
//
// Quy ước số: mọi trường `*Seconds` là giây; tổng giây và số đếm là `int`, còn trung bình /
// trung vị / p90, giờ (`*Hours`) và tỷ lệ (`*Percent`) là `double`.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'qc.dart';

part 'report.g.dart';

/// Năm báo cáo, đồng thời là mã đường xuất file `/reports/{kind}/export`. Dùng [value] khi
/// ghép đường dẫn.
@JsonEnum(alwaysCreate: true, valueField: 'value')
enum ReportKind {
  labor('labor'),
  machine('machine'),
  leadTime('lead-time'),
  workshop('workshop'),
  quality('quality');

  const ReportKind(this.value);

  final String value;
}

/// [isLimitedToSelf] bật khi người xem chỉ được thấy số của chính mình — con số trên màn
/// không phải toàn xưởng. [hasMoneyColumns] tắt thì mọi cột tiền là `null` vì thiếu quyền,
/// không phải vì chưa có dữ liệu.
@JsonSerializable()
class ReportMeta {
  const ReportMeta({
    required this.fromDate,
    required this.toDate,
    required this.timeZone,
    required this.currency,
    required this.hasMoneyColumns,
    required this.isLimitedToSelf,
  });

  factory ReportMeta.fromJson(Map<String, dynamic> json) =>
      _$ReportMetaFromJson(json);

  final String fromDate;
  final String toDate;
  final String timeZone;
  final String currency;
  final bool hasMoneyColumns;
  final bool isLimitedToSelf;

  Map<String, dynamic> toJson() => _$ReportMetaToJson(this);
}

@JsonSerializable(genericArgumentFactories: true)
class ReportPage<TRow> {
  const ReportPage({required this.meta, required this.items});

  factory ReportPage.fromJson(
    Map<String, dynamic> json,
    TRow Function(Object? json) fromJsonTRow,
  ) => _$ReportPageFromJson(json, fromJsonTRow);

  final ReportMeta meta;
  final List<TRow> items;

  Map<String, dynamic> toJson(Object? Function(TRow value) toJsonTRow) =>
      _$ReportPageToJson(this, toJsonTRow);
}

@JsonSerializable(createFactory: false)
class ReportRangeParams {
  const ReportRangeParams({this.fromDate, this.toDate});

  /// Chuỗi ISO; bỏ trống thì BE lấy khoảng mặc định của nó.
  final String? fromDate;
  final String? toDate;

  Map<String, dynamic> toJson() => _$ReportRangeParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class LeadTimeReportParams extends ReportRangeParams {
  const LeadTimeReportParams({super.fromDate, super.toDate, this.limit});

  final int? limit;

  @override
  Map<String, dynamic> toJson() => _$LeadTimeReportParamsToJson(this);
}

/// [allocatedHours] là giờ đã chia đều khi một người chạy nhiều bước song song, [rawHours]
/// là giờ cộng thô — hai số lệch nhau là chuyện bình thường, không phải lỗi dữ liệu.
@JsonSerializable()
class LaborPerformanceRow {
  const LaborPerformanceRow({
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    required this.stepCount,
    required this.unitCount,
    required this.allocatedHours,
    required this.rawHours,
    required this.avgStepSeconds,
    required this.inspectedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
    this.laborCost,
  });

  factory LaborPerformanceRow.fromJson(Map<String, dynamic> json) =>
      _$LaborPerformanceRowFromJson(json);

  final String userId;
  final String userFullName;
  final String userEmail;
  final int stepCount;
  final int unitCount;
  final double allocatedHours;
  final double rawHours;
  final double avgStepSeconds;
  final int inspectedUnitCount;
  final int failedUnitCount;
  final double? failureRatePercent;
  final Money? laborCost;

  Map<String, dynamic> toJson() => _$LaborPerformanceRowToJson(this);
}

/// [utilizationPercent] là giờ chạy trên giờ có người đứng máy; `null` khi chưa có giờ nào.
@JsonSerializable()
class MachinePerformanceRow {
  const MachinePerformanceRow({
    required this.machineId,
    required this.machineCode,
    this.machineName,
    this.technologyCode,
    required this.runningHours,
    required this.mannedHours,
    this.utilizationPercent,
    required this.unitCount,
    required this.abortedStepCount,
    required this.abortedHours,
    this.machineCost,
  });

  factory MachinePerformanceRow.fromJson(Map<String, dynamic> json) =>
      _$MachinePerformanceRowFromJson(json);

  final String machineId;
  final String machineCode;
  final String? machineName;
  final String? technologyCode;
  final double runningHours;
  final double mannedHours;
  final double? utilizationPercent;
  final int unitCount;
  final int abortedStepCount;
  final double abortedHours;
  final Money? machineCost;

  Map<String, dynamic> toJson() => _$MachinePerformanceRowToJson(this);
}

/// Mốc thời gian của một dòng đơn qua cả luồng, và số giờ chờ giữa từng chặng.
@JsonSerializable()
class LeadTimeRow {
  const LeadTimeRow({
    required this.orderId,
    required this.orderCode,
    required this.orderItemId,
    required this.productSku,
    required this.quantity,
    required this.status,
    required this.orderedAt,
    this.issuedAt,
    this.productionStartedAt,
    this.productionEndedAt,
    this.qcAt,
    this.packedAt,
    this.shippedAt,
    this.waitToIssueHours,
    this.waitToProductionHours,
    this.productionHours,
    this.waitToQcHours,
    this.waitToPackHours,
    this.waitToShipHours,
    this.totalHours,
  });

  factory LeadTimeRow.fromJson(Map<String, dynamic> json) =>
      _$LeadTimeRowFromJson(json);

  final String orderId;
  final String orderCode;
  final String orderItemId;
  final String productSku;
  final int quantity;

  /// Trạng thái dòng đơn (mã BE).
  final String status;
  final String orderedAt;
  final String? issuedAt;
  final String? productionStartedAt;
  final String? productionEndedAt;
  final String? qcAt;
  final String? packedAt;
  final String? shippedAt;
  final double? waitToIssueHours;
  final double? waitToProductionHours;
  final double? productionHours;
  final double? waitToQcHours;
  final double? waitToPackHours;
  final double? waitToShipHours;
  final double? totalHours;

  Map<String, dynamic> toJson() => _$LeadTimeRowToJson(this);
}

@JsonSerializable()
class LeadTimeStage {
  const LeadTimeStage({
    required this.stage,
    required this.itemCount,
    required this.avgHours,
    required this.maxHours,
  });

  factory LeadTimeStage.fromJson(Map<String, dynamic> json) =>
      _$LeadTimeStageFromJson(json);

  final String stage;
  final int itemCount;
  final double avgHours;
  final double maxHours;

  Map<String, dynamic> toJson() => _$LeadTimeStageToJson(this);
}

/// [bottleneck] là chặng BE chấm là nghẽn nhất trong khoảng đang xem.
@JsonSerializable()
class LeadTimeReport {
  const LeadTimeReport({
    required this.meta,
    required this.items,
    required this.stages,
    this.bottleneck,
  });

  factory LeadTimeReport.fromJson(Map<String, dynamic> json) =>
      _$LeadTimeReportFromJson(json);

  final ReportMeta meta;
  final List<LeadTimeRow> items;
  final List<LeadTimeStage> stages;
  final String? bottleneck;

  Map<String, dynamic> toJson() => _$LeadTimeReportToJson(this);
}

@JsonSerializable()
class CostByDay {
  const CostByDay({
    required this.day,
    required this.stockInValue,
    required this.stockOutValue,
    required this.costedItemCount,
    required this.missingRateItemCount,
    required this.actualCost,
    required this.sellingTotal,
  });

  factory CostByDay.fromJson(Map<String, dynamic> json) =>
      _$CostByDayFromJson(json);

  final String day;
  final Money stockInValue;
  final Money stockOutValue;
  final int costedItemCount;

  /// Số dòng chốt vốn trong ngày có giá vốn thực tính thiếu đơn giá (GAP-084).
  final int missingRateItemCount;
  final Money actualCost;

  /// Doanh thu của đúng các dòng chốt vốn trong ngày — cùng tập với [actualCost] nên trừ
  /// nhau ra lãi.
  final Money sellingTotal;

  Map<String, dynamic> toJson() => _$CostByDayToJson(this);
}

/// Tổng doanh thu / giá vốn của **kỳ trước cùng độ dài**, để màn tài chính so kỳ này với kỳ
/// trước.
@JsonSerializable()
class CostTotals {
  const CostTotals({
    required this.fromDate,
    required this.toDate,
    required this.costedItemCount,
    required this.missingRateItemCount,
    this.actualCost,
    this.sellingTotal,
  });

  factory CostTotals.fromJson(Map<String, dynamic> json) =>
      _$CostTotalsFromJson(json);

  final String fromDate;
  final String toDate;
  final int costedItemCount;

  /// Số dòng trong kỳ trước có giá vốn thực thiếu đơn giá — so sánh kỳ cũng chưa phải số
  /// cuối (GAP-084).
  final int missingRateItemCount;
  final Money? actualCost;
  final Money? sellingTotal;

  Map<String, dynamic> toJson() => _$CostTotalsToJson(this);
}

/// Chỉ số gộp của cả xưởng: hai con số QC thô và phần tiền (giá vốn thực, doanh thu, dòng
/// kho, giá trị tồn cuối khoảng). Phân tích chất lượng có báo cáo riêng — xem [QualityReport].
///
/// [failureRatePercent] = chiếc không đạt / chiếc đã kiểm — đo tỷ lệ KHÔNG ĐẠT, không đo tỷ
/// lệ phải làm lại.
///
/// Mọi trường tiền `null` khi tài khoản không có quyền xem tiền — `meta.hasMoneyColumns` nói
/// rõ đang ở trường hợp nào.
@JsonSerializable()
class WorkshopReport {
  const WorkshopReport({
    required this.meta,
    required this.inspectedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
    this.scrapCost,
    this.actualCost,
    this.sellingTotal,
    required this.costedItemCount,
    this.missingRateItemCount,
    this.stockInValue,
    this.stockOutValue,
    this.closingValue,
    required this.byDay,
    this.previous,
    this.costBasis,
  });

  factory WorkshopReport.fromJson(Map<String, dynamic> json) =>
      _$WorkshopReportFromJson(json);

  final ReportMeta meta;
  final int inspectedUnitCount;
  final int failedUnitCount;
  final double? failureRatePercent;
  final Money? scrapCost;
  final Money? actualCost;
  final Money? sellingTotal;
  final int costedItemCount;

  /// Số dòng chốt vốn của kỳ có giá vốn thực tính THIẾU đơn giá (phần thiếu cộng 0 —
  /// BR-RPT-019): giá vốn có thể thấp hơn, lãi gộp có thể cao hơn thực tế. `null` khi không
  /// có `Report.Financial`.
  final int? missingRateItemCount;
  final Money? stockInValue;
  final Money? stockOutValue;
  final Money? closingValue;
  final List<CostByDay> byDay;

  /// Kỳ liền trước, dài bằng kỳ đang xem. `null` khi tài khoản không xem được tiền.
  final CostTotals? previous;
  final String? costBasis;

  Map<String, dynamic> toJson() => _$WorkshopReportToJson(this);
}

// ─────────────────── Hiệu suất theo thời gian (drill-down) ───────────────────
//
// Ba khái niệm thời gian KHÁC NHAU, không được đọc lẫn:
// - Thời gian thao tác (labor): người bỏ ra bao lâu; chạy song song thì chia đều.
// - Giờ máy chạy (running): máy quay bao lâu.
// - Thời gian chu kỳ (cycle): một chiếc đi từ bước đầu tới bước cuối mất bao lâu.
// Chu kỳ **luôn ≥** thao tác vì có thời gian chờ giữa các bước.
// Mọi trường thời gian là **giây** để FE tự định dạng.

/// Một công đoạn trong bảng chi tiết của nhân viên hoặc của mặt hàng.
@JsonSerializable()
class StepTimeRow {
  const StepTimeRow({
    this.stepId,
    required this.stepName,
    required this.executionCount,
    required this.unitCount,
    required this.laborSeconds,
    required this.avgLaborSecondsPerExecution,
  });

  factory StepTimeRow.fromJson(Map<String, dynamic> json) =>
      _$StepTimeRowFromJson(json);

  final String? stepId;
  final String stepName;
  final int executionCount;
  final int unitCount;
  final int laborSeconds;

  /// Trung bình mỗi LƯỢT làm, không phải mỗi chiếc — một chiếc có thể qua cùng công đoạn
  /// nhiều lượt.
  final double avgLaborSecondsPerExecution;

  Map<String, dynamic> toJson() => _$StepTimeRowToJson(this);
}

/// Một máy trong bảng chi tiết của nhân viên.
@JsonSerializable()
class LaborMachineRow {
  const LaborMachineRow({
    required this.machineId,
    required this.machineCode,
    this.machineName,
    this.technologyCode,
    required this.mannedSeconds,
    required this.runningSeconds,
    required this.unitCount,
    required this.executionCount,
  });

  factory LaborMachineRow.fromJson(Map<String, dynamic> json) =>
      _$LaborMachineRowFromJson(json);

  final String machineId;
  final String machineCode;
  final String? machineName;
  final String? technologyCode;

  /// Người này đứng máy bao lâu (phiên máy), khác với giờ máy chạy ở cột bên.
  final int mannedSeconds;

  /// Giờ máy chạy sinh ra từ chính các bước của người này — KHÔNG phải toàn bộ giờ chạy của
  /// máy.
  final int runningSeconds;
  final int unitCount;
  final int executionCount;

  Map<String, dynamic> toJson() => _$LaborMachineRowToJson(this);
}

/// Một mặt hàng trong bảng chi tiết của nhân viên. Tên/SKU lấy từ snapshot của dòng đơn.
@JsonSerializable()
class LaborProductRow {
  const LaborProductRow({
    required this.productSku,
    required this.productName,
    required this.unitCount,
    required this.executionCount,
    required this.laborSeconds,
    required this.avgLaborSecondsPerUnit,
  });

  factory LaborProductRow.fromJson(Map<String, dynamic> json) =>
      _$LaborProductRowFromJson(json);

  final String productSku;
  final String productName;
  final int unitCount;
  final int executionCount;
  final int laborSeconds;
  final double avgLaborSecondsPerUnit;

  Map<String, dynamic> toJson() => _$LaborProductRowToJson(this);
}

/// Một **vùng** một nhân viên đã làm trên một chiếc: "A làm vùng Front của chiếc X mất 25
/// phút". Gộp mọi bước của vùng đó do người này làm. [isAborted] khi vùng dừng giữa chừng vì
/// báo lỗi / huỷ bước.
@JsonSerializable()
class LaborAreaRow {
  const LaborAreaRow({
    required this.unitCode,
    required this.orderCode,
    required this.productName,
    required this.reworkSeq,
    this.printPosition,
    required this.machineCodes,
    required this.startedAt,
    required this.endedAt,
    required this.laborSeconds,
    required this.isAborted,
  });

  factory LaborAreaRow.fromJson(Map<String, dynamic> json) =>
      _$LaborAreaRowFromJson(json);

  final String unitCode;
  final String orderCode;
  final String productName;
  final int reworkSeq;
  final String? printPosition;
  final List<String> machineCodes;
  final String startedAt;
  final String endedAt;
  final int laborSeconds;
  final bool isAborted;

  Map<String, dynamic> toJson() => _$LaborAreaRowToJson(this);
}

/// Khối tổng quan đầu màn chi tiết nhân viên.
@JsonSerializable()
class LaborDetailSummary {
  const LaborDetailSummary({
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    required this.laborSeconds,
    required this.rawSeconds,
    required this.unitCount,
    required this.areaCount,
    required this.avgLaborSecondsPerArea,
    required this.machineCount,
    required this.inspectedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
    this.laborCost,
  });

  factory LaborDetailSummary.fromJson(Map<String, dynamic> json) =>
      _$LaborDetailSummaryFromJson(json);

  final String userId;
  final String userFullName;
  final String userEmail;
  final int laborSeconds;
  final int rawSeconds;
  final int unitCount;

  /// Số vùng (chiếc × vùng in) đã làm trong kỳ.
  final int areaCount;
  final double avgLaborSecondsPerArea;
  final int machineCount;
  final int inspectedUnitCount;
  final int failedUnitCount;
  final double? failureRatePercent;
  final Money? laborCost;

  Map<String, dynamic> toJson() => _$LaborDetailSummaryToJson(this);
}

/// Chi tiết một nhân viên: tổng quan + ba lát cắt (từng vùng đã làm, máy, mặt hàng).
@JsonSerializable()
class LaborDetailReport {
  const LaborDetailReport({
    required this.meta,
    required this.summary,
    required this.areas,
    required this.areaLimit,
    required this.machines,
    required this.products,
  });

  factory LaborDetailReport.fromJson(Map<String, dynamic> json) =>
      _$LaborDetailReportFromJson(json);

  final ReportMeta meta;
  final LaborDetailSummary summary;

  /// Các vùng mới nhất trong kỳ, tối đa [areaLimit] dòng; số tổng phía trên tính trên cả kỳ.
  final List<LaborAreaRow> areas;
  final int areaLimit;
  final List<LaborMachineRow> machines;
  final List<LaborProductRow> products;

  Map<String, dynamic> toJson() => _$LaborDetailReportToJson(this);
}

/// Một mặt hàng trong báo cáo thời gian sản xuất.
///
/// Chỉ tính trên **chiếc hợp lệ đã chạy xong bước** — đây là "thời gian làm ra một chiếc
/// đạt", nên bước bị huỷ không kéo con số này lên. Phần làm lại đứng riêng ở
/// [reworkUnitCount].
@JsonSerializable()
class ProductProductionBase {
  const ProductProductionBase({
    required this.productSku,
    required this.productName,
    required this.unitCount,
    required this.avgLaborSecondsPerUnit,
    required this.avgCycleSecondsPerUnit,
    required this.medianLaborSecondsPerUnit,
    required this.p90CycleSecondsPerUnit,
    required this.reworkUnitCount,
  });

  factory ProductProductionBase.fromJson(Map<String, dynamic> json) =>
      _$ProductProductionBaseFromJson(json);

  final String productSku;
  final String productName;
  final int unitCount;
  final double avgLaborSecondsPerUnit;
  final double avgCycleSecondsPerUnit;
  final double medianLaborSecondsPerUnit;
  final double p90CycleSecondsPerUnit;
  final int reworkUnitCount;

  Map<String, dynamic> toJson() => _$ProductProductionBaseToJson(this);
}

/// Phần định mức được service bù vào sau. `null` khi chưa khai: KHÔNG lấy thực tế làm định
/// mức để ra 100%.
@JsonSerializable()
class ProductProductionRow extends ProductProductionBase {
  const ProductProductionRow({
    required super.productSku,
    required super.productName,
    required super.unitCount,
    required super.avgLaborSecondsPerUnit,
    required super.avgCycleSecondsPerUnit,
    required super.medianLaborSecondsPerUnit,
    required super.p90CycleSecondsPerUnit,
    required super.reworkUnitCount,
    this.standardLaborSecondsPerUnit,
    this.varianceSecondsPerUnit,
    this.efficiencyPercent,
    this.standardCoveragePercent,
  });

  factory ProductProductionRow.fromJson(Map<String, dynamic> json) =>
      _$ProductProductionRowFromJson(json);

  final double? standardLaborSecondsPerUnit;

  /// Dương = chậm hơn định mức, âm = nhanh hơn.
  final double? varianceSecondsPerUnit;
  final double? efficiencyPercent;
  final double? standardCoveragePercent;

  @override
  Map<String, dynamic> toJson() => _$ProductProductionRowToJson(this);
}

/// Một công đoạn của mặt hàng, kèm tỷ trọng thời gian để thấy ngay chặng tốn nhất.
@JsonSerializable()
class ProductStepRow extends StepTimeRow {
  const ProductStepRow({
    super.stepId,
    required super.stepName,
    required super.executionCount,
    required super.unitCount,
    required super.laborSeconds,
    required super.avgLaborSecondsPerExecution,
    required this.avgLaborSecondsPerUnit,
    required this.shareOfLaborPercent,
  });

  factory ProductStepRow.fromJson(Map<String, dynamic> json) =>
      _$ProductStepRowFromJson(json);

  final double avgLaborSecondsPerUnit;
  final double shareOfLaborPercent;

  @override
  Map<String, dynamic> toJson() => _$ProductStepRowToJson(this);
}

@JsonSerializable()
class ProductStepReport {
  const ProductStepReport({
    required this.meta,
    required this.productSku,
    required this.productName,
    required this.unitCount,
    required this.steps,
  });

  factory ProductStepReport.fromJson(Map<String, dynamic> json) =>
      _$ProductStepReportFromJson(json);

  final ReportMeta meta;
  final String productSku;
  final String productName;
  final int unitCount;
  final List<ProductStepRow> steps;

  Map<String, dynamic> toJson() => _$ProductStepReportToJson(this);
}

// ─────────────────── Năng suất: giờ làm × định mức ───────────────────
//
// SÁU khái niệm thời gian, không được cộng/trộn với nhau: work time (có mặt), labor time
// (thao tác đã phân bổ), standard time (định mức), machine manned (người giữ máy), machine
// running (máy thực sự chạy), cycle time (một chiếc đi từ bước đầu tới bước cuối).

/// Một công đoạn kèm đối chiếu định mức. `null` ở cột định mức = chưa khai, KHÔNG phải bằng 0.
@JsonSerializable()
class StepStandardRow {
  const StepStandardRow({
    this.stepCode,
    required this.stepName,
    required this.executionCount,
    required this.unitCount,
    required this.laborSeconds,
    required this.avgLaborSecondsPerExecution,
    required this.standardCoveredExecutionCount,
    this.avgStandardSeconds,
    this.efficiencyPercent,
  });

  factory StepStandardRow.fromJson(Map<String, dynamic> json) =>
      _$StepStandardRowFromJson(json);

  final String? stepCode;
  final String stepName;
  final int executionCount;
  final int unitCount;
  final int laborSeconds;
  final double avgLaborSecondsPerExecution;

  /// Bao nhiêu lượt trong số trên đã có định mức — để đọc [efficiencyPercent] cho đúng mức
  /// tin cậy.
  final int standardCoveredExecutionCount;
  final double? avgStandardSeconds;
  final double? efficiencyPercent;

  Map<String, dynamic> toJson() => _$StepStandardRowToJson(this);
}

/// Phần định mức bù vào một dòng mặt hàng của báo cáo thời gian sản xuất.
@JsonSerializable()
class ProductStandardSummary {
  const ProductStandardSummary({
    this.standardLaborSecondsPerUnit,
    this.standardCoveragePercent,
    this.efficiencyPercent,
  });

  factory ProductStandardSummary.fromJson(Map<String, dynamic> json) =>
      _$ProductStandardSummaryFromJson(json);

  final double? standardLaborSecondsPerUnit;
  final double? standardCoveragePercent;
  final double? efficiencyPercent;

  Map<String, dynamic> toJson() => _$ProductStandardSummaryToJson(this);
}

/// Một nhân viên trong bảng năng suất.
///
/// `efficiencyPercent = standardEarnedSeconds / laborSeconds` — `null` khi chưa khai định
/// mức. Không kẹp trần 100%: làm nhanh hơn định mức thì phải thấy đúng 120%.
@JsonSerializable()
class WorkforceProductivityRow {
  const WorkforceProductivityRow({
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    required this.laborSeconds,
    required this.unitCount,
    required this.executionCount,
    required this.standardEarnedSeconds,
    this.standardCoveragePercent,
    this.efficiencyPercent,
    required this.mannedSeconds,
    this.laborCost,
    this.laborCostPerUnit,
  });

  factory WorkforceProductivityRow.fromJson(Map<String, dynamic> json) =>
      _$WorkforceProductivityRowFromJson(json);

  final String userId;
  final String userFullName;
  final String userEmail;
  final int laborSeconds;
  final int unitCount;
  final int executionCount;
  final int standardEarnedSeconds;
  final double? standardCoveragePercent;
  final double? efficiencyPercent;
  final int mannedSeconds;
  final Money? laborCost;
  final Money? laborCostPerUnit;

  Map<String, dynamic> toJson() => _$WorkforceProductivityRowToJson(this);
}

/// Một ngày trong chuỗi xu hướng năng suất.
@JsonSerializable()
class ProductivityTrendPoint {
  const ProductivityTrendPoint({
    required this.day,
    required this.laborSeconds,
    required this.standardEarnedSeconds,
    this.efficiencyPercent,
    required this.unitCount,
  });

  factory ProductivityTrendPoint.fromJson(Map<String, dynamic> json) =>
      _$ProductivityTrendPointFromJson(json);

  /// Ngày nghiệp vụ của xưởng, `YYYY-MM-DD`.
  final String day;
  final int laborSeconds;
  final int standardEarnedSeconds;
  final double? efficiencyPercent;
  final int unitCount;

  Map<String, dynamic> toJson() => _$ProductivityTrendPointToJson(this);
}

// ─────────────────── Tổng quan năng suất người và máy ───────────────────

/// Một ngày làm việc của một nhân viên. Chỉ có ngày thật sự có bước kết thúc — ngày nghỉ
/// không có dòng.
@JsonSerializable()
class ProductivityOverviewWorkerDay {
  const ProductivityOverviewWorkerDay({
    required this.day,
    required this.unitCount,
    required this.laborSeconds,
  });

  factory ProductivityOverviewWorkerDay.fromJson(Map<String, dynamic> json) =>
      _$ProductivityOverviewWorkerDayFromJson(json);

  /// Ngày nghiệp vụ của xưởng, `YYYY-MM-DD`.
  final String day;
  final int unitCount;
  final int laborSeconds;

  Map<String, dynamic> toJson() => _$ProductivityOverviewWorkerDayToJson(this);
}

/// Ngày làm việc trong bảng tổng quan, kèm giờ chuẩn / giờ thực — xem
/// [ProductivityOverviewWorker.standardSeconds].
@JsonSerializable()
class ProductivityOverviewWorkerStandardDay
    extends ProductivityOverviewWorkerDay {
  const ProductivityOverviewWorkerStandardDay({
    required super.day,
    required super.unitCount,
    required super.laborSeconds,
    required this.standardSeconds,
    required this.measuredSeconds,
  });

  factory ProductivityOverviewWorkerStandardDay.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductivityOverviewWorkerStandardDayFromJson(json);

  final int standardSeconds;
  final int measuredSeconds;

  @override
  Map<String, dynamic> toJson() =>
      _$ProductivityOverviewWorkerStandardDayToJson(this);
}

/// Số kỳ liền trước của một nhân viên trong bảng tổng quan.
@JsonSerializable()
class ProductivityOverviewWorkerPrevious {
  const ProductivityOverviewWorkerPrevious({
    required this.unitCount,
    required this.laborSeconds,
    required this.standardSeconds,
    required this.measuredSeconds,
  });

  factory ProductivityOverviewWorkerPrevious.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductivityOverviewWorkerPreviousFromJson(json);

  final int unitCount;
  final int laborSeconds;
  final int standardSeconds;
  final int measuredSeconds;

  Map<String, dynamic> toJson() =>
      _$ProductivityOverviewWorkerPreviousToJson(this);
}

/// Một nhân viên trong khối tổng quan năng suất. Không có trường tiền.
///
/// [technologyCode]/[technologyName] là công nghệ người đó dành NHIỀU giờ thao tác nhất
/// trong kỳ — dùng để so tốc độ trong nhóm cùng công nghệ; `null` khi không bước nào quy
/// được về một công nghệ.
@JsonSerializable()
class ProductivityOverviewWorker {
  const ProductivityOverviewWorker({
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    this.technologyCode,
    this.technologyName,
    required this.unitCount,
    required this.laborSeconds,
    required this.mannedSeconds,
    required this.shiftCount,
    required this.shiftSeconds,
    required this.inspectedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
    required this.standardSeconds,
    required this.measuredSeconds,
    this.previous,
    required this.daily,
  });

  factory ProductivityOverviewWorker.fromJson(Map<String, dynamic> json) =>
      _$ProductivityOverviewWorkerFromJson(json);

  final String userId;
  final String userFullName;
  final String userEmail;
  final String? technologyCode;
  final String? technologyName;
  final int unitCount;
  final int laborSeconds;
  final int mannedSeconds;

  /// Số ca người này CÓ LÀM trong kỳ (suy từ thao tác quét: có mặt trong khung giờ ca đủ
  /// ngưỡng tối thiểu).
  final int shiftCount;

  /// Tổng giờ chuẩn của các ca đã làm (giây) — mẫu số của "tỷ lệ làm việc". Ca đang diễn ra
  /// chỉ tính tới hiện tại.
  final int shiftSeconds;
  final int inspectedUnitCount;
  final int failedUnitCount;

  /// `null` khi chưa chiếc nào của người này được QC kiểm.
  final double? failureRatePercent;

  /// Giờ chuẩn của các việc người này làm xong: mỗi việc tính bằng TRUNG VỊ giờ thực cả
  /// xưởng cho việc cùng loại (cùng công đoạn, mặt hàng, vị trí, dải mũi thêu).
  /// `standardSeconds ÷ measuredSeconds` là tốc độ so với mức chuẩn.
  final int standardSeconds;

  /// Giờ thực của chính những việc tính trong [standardSeconds].
  final int measuredSeconds;

  /// Kỳ liền trước, dài bằng kỳ đang xem. `null` khi kỳ trước người này không làm bước nào.
  final ProductivityOverviewWorkerPrevious? previous;
  final List<ProductivityOverviewWorkerStandardDay> daily;

  Map<String, dynamic> toJson() => _$ProductivityOverviewWorkerToJson(this);
}

@JsonSerializable()
class ProductivityOverviewMachineDaily {
  const ProductivityOverviewMachineDaily({
    required this.day,
    required this.runningSeconds,
  });

  factory ProductivityOverviewMachineDaily.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductivityOverviewMachineDailyFromJson(json);

  final String day;
  final int runningSeconds;

  Map<String, dynamic> toJson() =>
      _$ProductivityOverviewMachineDailyToJson(this);
}

/// Một máy trong khối tổng quan năng suất: số của kỳ này, tỷ lệ khai thác kỳ trước và giờ
/// chạy theo ngày.
///
/// [runningHours], [abortedHours] và [daily] là giờ máy THẬT SỰ BẬN: đã gộp các bước chồng
/// nhau và loại bước bất thường, nhưng KHÔNG cắt theo ca. Vì vậy [utilizationPercent] có thể
/// vượt 100%. Số bước bị loại nằm ở [excludedStepCount] / [excludedHours].
@JsonSerializable()
class ProductivityOverviewMachine {
  const ProductivityOverviewMachine({
    required this.machineId,
    required this.machineCode,
    this.machineName,
    this.technologyCode,
    required this.runningHours,
    required this.excludedStepCount,
    required this.excludedHours,
    required this.mannedHours,
    required this.plannedHours,
    this.utilizationPercent,
    required this.unitCount,
    required this.abortedStepCount,
    required this.abortedHours,
    this.previousUtilizationPercent,
    required this.daily,
  });

  factory ProductivityOverviewMachine.fromJson(Map<String, dynamic> json) =>
      _$ProductivityOverviewMachineFromJson(json);

  final String machineId;
  final String machineCode;
  final String? machineName;
  final String? technologyCode;
  final double runningHours;
  final int excludedStepCount;
  final double excludedHours;
  final double mannedHours;

  /// Giờ ca chuẩn của máy trong kỳ (lịch ca của xưởng, đã trừ giờ nghỉ; chỉ tính phần kỳ đã
  /// trôi qua).
  final double plannedHours;

  /// Giờ chạy ÷ giờ ca chuẩn. `null` khi kỳ chưa có giờ ca nào.
  final double? utilizationPercent;
  final int unitCount;
  final int abortedStepCount;
  final double abortedHours;

  /// Cùng công thức, trên kỳ liền trước.
  final double? previousUtilizationPercent;
  final List<ProductivityOverviewMachineDaily> daily;

  Map<String, dynamic> toJson() => _$ProductivityOverviewMachineToJson(this);
}

/// Số gộp cả xưởng của một kỳ — đếm chiếc KHÁC NHAU, không cộng dồn theo người.
@JsonSerializable()
class ProductivityOverviewTotals {
  const ProductivityOverviewTotals({
    required this.unitCount,
    required this.laborSeconds,
    required this.mannedSeconds,
    required this.shiftSeconds,
    this.failureRatePercent,
    required this.machineRunningHours,
    required this.machineMannedHours,
    required this.machinePlannedHours,
  });

  factory ProductivityOverviewTotals.fromJson(Map<String, dynamic> json) =>
      _$ProductivityOverviewTotalsFromJson(json);

  final int unitCount;
  final int laborSeconds;
  final int mannedSeconds;

  /// Tổng giờ chuẩn của mọi ca mà nhân công đã làm trong kỳ (giây).
  final int shiftSeconds;
  final double? failureRatePercent;
  final double machineRunningHours;
  final double machineMannedHours;

  /// Tổng giờ ca chuẩn của các máy CÓ chạy trong kỳ — mẫu số của "Khai thác máy" cả xưởng.
  final double machinePlannedHours;

  Map<String, dynamic> toJson() => _$ProductivityOverviewTotalsToJson(this);
}

/// Khoảng thời gian của kỳ liền trước (dài bằng kỳ đang xem).
@JsonSerializable()
class ReportPreviousPeriod {
  const ReportPreviousPeriod({required this.fromDate, required this.toDate});

  factory ReportPreviousPeriod.fromJson(Map<String, dynamic> json) =>
      _$ReportPreviousPeriodFromJson(json);

  final String fromDate;
  final String toDate;

  Map<String, dynamic> toJson() => _$ReportPreviousPeriodToJson(this);
}

@JsonSerializable()
class ProductivityOverviewReport {
  const ProductivityOverviewReport({
    required this.meta,
    required this.previousPeriod,
    required this.totals,
    required this.previousTotals,
    required this.workers,
    required this.machines,
  });

  factory ProductivityOverviewReport.fromJson(Map<String, dynamic> json) =>
      _$ProductivityOverviewReportFromJson(json);

  final ReportMeta meta;
  final ReportPreviousPeriod previousPeriod;
  final ProductivityOverviewTotals totals;
  final ProductivityOverviewTotals previousTotals;
  final List<ProductivityOverviewWorker> workers;
  final List<ProductivityOverviewMachine> machines;

  Map<String, dynamic> toJson() => _$ProductivityOverviewReportToJson(this);
}

// ─────────────── Báo cáo chi tiết một nhân viên / một máy (khối năng suất) ───────────────

/// Chênh lệch của một con số so với kỳ liền trước, đã dựng sẵn để hiển thị.
/// [isUp] là HƯỚNG đổi, [isGood] là tốt/xấu — hai thứ không trùng nhau (tỷ lệ lỗi tăng là
/// xấu). `isGood = null`: số chỉ để biết, tăng hay giảm đều không tô màu.
@JsonSerializable()
class ProductivityDelta {
  const ProductivityDelta({
    required this.text,
    required this.isUp,
    this.isGood,
  });

  factory ProductivityDelta.fromJson(Map<String, dynamic> json) =>
      _$ProductivityDeltaFromJson(json);

  final String text;
  final bool isUp;
  final bool? isGood;

  Map<String, dynamic> toJson() => _$ProductivityDeltaToJson(this);
}

/// Số của một nhân viên trong một kỳ. Thời gian mỗi chiếc tính THEO TỪNG CHIẾC rồi lấy
/// trung vị / phân vị 90.
@JsonSerializable()
class ProductivityWorkerPeriod {
  const ProductivityWorkerPeriod({
    required this.unitCount,
    required this.areaCount,
    required this.laborSeconds,
    required this.mannedSeconds,
    required this.shiftCount,
    required this.shiftSeconds,
    required this.machineCount,
    required this.inspectedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
    this.medianSecondsPerUnit,
    this.p90SecondsPerUnit,
  });

  factory ProductivityWorkerPeriod.fromJson(Map<String, dynamic> json) =>
      _$ProductivityWorkerPeriodFromJson(json);

  final int unitCount;
  final int areaCount;
  final int laborSeconds;
  final int mannedSeconds;

  /// Số ca người này CÓ LÀM trong kỳ.
  final int shiftCount;

  /// Tổng giờ chuẩn của các ca đã làm (giây) — mẫu số của "tỷ lệ làm việc".
  final int shiftSeconds;
  final int machineCount;
  final int inspectedUnitCount;
  final int failedUnitCount;
  final double? failureRatePercent;

  /// `null` khi kỳ đó người này không làm chiếc nào.
  final double? medianSecondsPerUnit;
  final double? p90SecondsPerUnit;

  Map<String, dynamic> toJson() => _$ProductivityWorkerPeriodToJson(this);
}

/// Một khoảng của biểu đồ phân bố thời gian mỗi chiếc: `[fromSeconds, toSeconds)`;
/// `toSeconds = null` là "trở lên".
@JsonSerializable()
class UnitTimeBucket {
  const UnitTimeBucket({
    required this.fromSeconds,
    this.toSeconds,
    required this.unitCount,
  });

  factory UnitTimeBucket.fromJson(Map<String, dynamic> json) =>
      _$UnitTimeBucketFromJson(json);

  final int fromSeconds;
  final int? toSeconds;
  final int unitCount;

  Map<String, dynamic> toJson() => _$UnitTimeBucketToJson(this);
}

/// Một mặt hàng nhân viên đã làm, đặt cạnh mức của NHỮNG NGƯỜI KHÁC trên cùng mặt hàng.
/// `others*` là `null` khi không ai khác làm mặt hàng đó, hoặc khi người xem chỉ được thấy
/// số của chính mình.
@JsonSerializable()
class ProductivityWorkerProductRow {
  const ProductivityWorkerProductRow({
    required this.productSku,
    required this.productName,
    required this.unitCount,
    required this.laborSeconds,
    required this.medianSecondsPerUnit,
    this.othersUnitCount,
    this.othersMedianSecondsPerUnit,
  });

  factory ProductivityWorkerProductRow.fromJson(Map<String, dynamic> json) =>
      _$ProductivityWorkerProductRowFromJson(json);

  final String productSku;
  final String productName;
  final int unitCount;
  final int laborSeconds;
  final double medianSecondsPerUnit;
  final int? othersUnitCount;
  final double? othersMedianSecondsPerUnit;

  Map<String, dynamic> toJson() => _$ProductivityWorkerProductRowToJson(this);
}

@JsonSerializable()
class FailureReasonCount {
  const FailureReasonCount({
    required this.reasonLabel,
    required this.failedUnitCount,
  });

  factory FailureReasonCount.fromJson(Map<String, dynamic> json) =>
      _$FailureReasonCountFromJson(json);

  final String reasonLabel;
  final int failedUnitCount;

  Map<String, dynamic> toJson() => _$FailureReasonCountToJson(this);
}

@JsonSerializable()
class ProductivityWorkerDetail {
  const ProductivityWorkerDetail({
    required this.meta,
    required this.previousPeriod,
    required this.userId,
    required this.userFullName,
    required this.userEmail,
    required this.current,
    required this.previous,
    required this.daily,
    required this.unitTimeBuckets,
    required this.products,
    required this.machines,
    required this.failureReasons,
    required this.longestAreas,
    required this.longestAreaLimit,
  });

  factory ProductivityWorkerDetail.fromJson(Map<String, dynamic> json) =>
      _$ProductivityWorkerDetailFromJson(json);

  final ReportMeta meta;
  final ReportPreviousPeriod previousPeriod;
  final String userId;
  final String userFullName;
  final String userEmail;
  final ProductivityWorkerPeriod current;
  final ProductivityWorkerPeriod previous;
  final List<ProductivityOverviewWorkerDay> daily;
  final List<UnitTimeBucket> unitTimeBuckets;
  final List<ProductivityWorkerProductRow> products;
  final List<LaborMachineRow> machines;
  final List<FailureReasonCount> failureReasons;

  /// Các vùng tốn thời gian nhất trong kỳ, tối đa [longestAreaLimit] dòng — chỗ lộ ra lần
  /// quên quét kết thúc.
  final List<LaborAreaRow> longestAreas;
  final int longestAreaLimit;

  Map<String, dynamic> toJson() => _$ProductivityWorkerDetailToJson(this);
}

/// Số của một máy trong một kỳ. Không có trường tiền.
/// [utilizationPercent] = giờ chạy ÷ giờ ca chuẩn ([plannedHours]) — cùng định nghĩa với bảng
/// tổng quan. Vượt 100% là máy chạy vượt công suất ca. `null` khi kỳ chưa có giờ ca nào.
@JsonSerializable()
class ProductivityMachinePeriod {
  const ProductivityMachinePeriod({
    required this.runningHours,
    required this.excludedStepCount,
    required this.excludedHours,
    required this.mannedHours,
    required this.plannedHours,
    this.utilizationPercent,
    required this.unitCount,
    required this.abortedStepCount,
    required this.abortedHours,
  });

  factory ProductivityMachinePeriod.fromJson(Map<String, dynamic> json) =>
      _$ProductivityMachinePeriodFromJson(json);

  /// Giờ máy bận thật (tính cả ngoài khung ca), đã gộp bước chồng nhau và loại bước bất
  /// thường.
  final double runningHours;

  /// Bước bất thường (vắt qua ngày hoặc dài quá ngưỡng) đã bị loại khỏi giờ chạy.
  final int excludedStepCount;

  /// Thời lượng ghi nhận của các bước bị loại.
  final double excludedHours;
  final double mannedHours;
  final double plannedHours;
  final double? utilizationPercent;
  final int unitCount;
  final int abortedStepCount;
  final double abortedHours;

  Map<String, dynamic> toJson() => _$ProductivityMachinePeriodToJson(this);
}

@JsonSerializable()
class ProductivityMachineDay {
  const ProductivityMachineDay({
    required this.day,
    required this.runningSeconds,
    required this.abortedSeconds,
    required this.unitCount,
  });

  factory ProductivityMachineDay.fromJson(Map<String, dynamic> json) =>
      _$ProductivityMachineDayFromJson(json);

  final String day;
  final int runningSeconds;
  final int abortedSeconds;
  final int unitCount;

  Map<String, dynamic> toJson() => _$ProductivityMachineDayToJson(this);
}

/// Một người đã vận hành máy trong kỳ: giờ máy chạy do các bước của họ và giờ họ đăng ký
/// đứng máy.
@JsonSerializable()
class ProductivityMachineOperatorRow {
  const ProductivityMachineOperatorRow({
    required this.userId,
    required this.userFullName,
    required this.runningSeconds,
    required this.mannedSeconds,
    required this.unitCount,
    required this.executionCount,
    required this.abortedStepCount,
  });

  factory ProductivityMachineOperatorRow.fromJson(Map<String, dynamic> json) =>
      _$ProductivityMachineOperatorRowFromJson(json);

  final String userId;
  final String userFullName;
  final int runningSeconds;
  final int mannedSeconds;
  final int unitCount;
  final int executionCount;
  final int abortedStepCount;

  Map<String, dynamic> toJson() => _$ProductivityMachineOperatorRowToJson(this);
}

@JsonSerializable()
class ProductivityMachineProductRow {
  const ProductivityMachineProductRow({
    required this.productSku,
    required this.productName,
    required this.unitCount,
    required this.runningSeconds,
  });

  factory ProductivityMachineProductRow.fromJson(Map<String, dynamic> json) =>
      _$ProductivityMachineProductRowFromJson(json);

  final String productSku;
  final String productName;
  final int unitCount;
  final int runningSeconds;

  Map<String, dynamic> toJson() => _$ProductivityMachineProductRowToJson(this);
}

@JsonSerializable()
class ProductivityAbortedStepRow {
  const ProductivityAbortedStepRow({
    required this.executionId,
    required this.endedAt,
    required this.operatorFullName,
    required this.unitCode,
    required this.orderCode,
    required this.productName,
    this.stepName,
    required this.durationSeconds,
    this.abortReason,
  });

  factory ProductivityAbortedStepRow.fromJson(Map<String, dynamic> json) =>
      _$ProductivityAbortedStepRowFromJson(json);

  final String executionId;
  final String endedAt;
  final String operatorFullName;
  final String unitCode;
  final String orderCode;
  final String productName;
  final String? stepName;
  final int durationSeconds;
  final String? abortReason;

  Map<String, dynamic> toJson() => _$ProductivityAbortedStepRowToJson(this);
}

@JsonSerializable()
class ProductivityMachineDetail {
  const ProductivityMachineDetail({
    required this.meta,
    required this.previousPeriod,
    required this.machineId,
    required this.machineCode,
    this.machineName,
    this.technologyCode,
    required this.current,
    this.previous,
    required this.daily,
    required this.operators,
    required this.products,
    required this.abortedSteps,
    required this.abortedStepLimit,
  });

  factory ProductivityMachineDetail.fromJson(Map<String, dynamic> json) =>
      _$ProductivityMachineDetailFromJson(json);

  final ReportMeta meta;
  final ReportPreviousPeriod previousPeriod;
  final String machineId;
  final String machineCode;
  final String? machineName;
  final String? technologyCode;
  final ProductivityMachinePeriod current;

  /// `null` khi kỳ trước máy chưa được khai.
  final ProductivityMachinePeriod? previous;
  final List<ProductivityMachineDay> daily;
  final List<ProductivityMachineOperatorRow> operators;
  final List<ProductivityMachineProductRow> products;

  /// Các bước bị huỷ mới nhất, tối đa [abortedStepLimit] dòng.
  final List<ProductivityAbortedStepRow> abortedSteps;
  final int abortedStepLimit;

  Map<String, dynamic> toJson() => _$ProductivityMachineDetailToJson(this);
}

/// Một bản định mức thời gian. Đổi định mức là đóng bản cũ + mở bản mới, không ghi đè.
@JsonSerializable()
class TimeStandard {
  const TimeStandard({
    required this.id,
    required this.productSku,
    required this.stepCode,
    required this.standardSeconds,
    required this.effectiveFrom,
    this.effectiveTo,
    this.note,
  });

  factory TimeStandard.fromJson(Map<String, dynamic> json) =>
      _$TimeStandardFromJson(json);

  final String id;
  final String productSku;
  final String stepCode;
  final int standardSeconds;
  final String effectiveFrom;
  final String? effectiveTo;
  final String? note;

  Map<String, dynamic> toJson() => _$TimeStandardToJson(this);
}

/// Thực tế lịch sử để quản lý tham khảo khi đặt định mức. Hệ thống KHÔNG tự cập nhật định
/// mức.
@JsonSerializable()
class TimeStandardReference {
  const TimeStandardReference({
    required this.stepCode,
    required this.stepName,
    required this.medianSeconds,
    required this.averageSeconds,
    required this.p90Seconds,
    required this.sampleCount,
  });

  factory TimeStandardReference.fromJson(Map<String, dynamic> json) =>
      _$TimeStandardReferenceFromJson(json);

  final String stepCode;
  final String stepName;
  final double medianSeconds;
  final double averageSeconds;
  final double p90Seconds;
  final int sampleCount;

  Map<String, dynamic> toJson() => _$TimeStandardReferenceToJson(this);
}

@JsonSerializable()
class TimeStandardReport {
  const TimeStandardReport({
    required this.productSku,
    required this.standards,
    required this.references,
  });

  factory TimeStandardReport.fromJson(Map<String, dynamic> json) =>
      _$TimeStandardReportFromJson(json);

  final String productSku;
  final List<TimeStandard> standards;
  final List<TimeStandardReference> references;

  Map<String, dynamic> toJson() => _$TimeStandardReportToJson(this);
}

// ─────────────────── CHẤT LƯỢNG (`/reports/quality`) ───────────────────

/// Báo cáo chất lượng đọc thẳng từ `qc_inspections`.
///
/// Ba con số dễ bị lẫn:
/// - [inspectionCount] — số **lượt** kiểm.
/// - [inspectedUnitCount] — số **chiếc** đã qua kiểm (đếm phân biệt theo chiếc).
/// - [reworkUnitCount] — trong số chiếc đã kiểm, bao nhiêu chiếc **bản thân là hàng làm
///   lại** (`rework_seq > 0`). KHÔNG phải số chiếc hỏng.
@JsonSerializable()
class QualitySummary {
  const QualitySummary({
    required this.inspectionCount,
    required this.inspectedUnitCount,
    required this.passedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
    required this.reworkUnitCount,
    this.reworkCost,
  });

  factory QualitySummary.fromJson(Map<String, dynamic> json) =>
      _$QualitySummaryFromJson(json);

  final int inspectionCount;
  final int inspectedUnitCount;
  final int passedUnitCount;
  final int failedUnitCount;

  /// `null` khi chưa kiểm chiếc nào — không phải 0%.
  final double? failureRatePercent;
  final int reworkUnitCount;

  /// Phôi + giờ máy + giờ công đã đổ vào những chiếc bị loại bỏ. Đây là **tập con của giá
  /// vốn thực**, không phải khoản cộng thêm. `null` khi thiếu quyền xem tiền.
  final Money? reworkCost;

  Map<String, dynamic> toJson() => _$QualitySummaryToJson(this);
}

/// Một ngày nghiệp vụ theo giờ xưởng. Ngày không có lượt kiểm nào vẫn trả về, với số 0.
@JsonSerializable()
class QualityTrendPoint {
  const QualityTrendPoint({
    required this.day,
    required this.inspectedUnitCount,
    required this.passedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
  });

  factory QualityTrendPoint.fromJson(Map<String, dynamic> json) =>
      _$QualityTrendPointFromJson(json);

  final String day;
  final int inspectedUnitCount;
  final int passedUnitCount;
  final int failedUnitCount;
  final double? failureRatePercent;

  Map<String, dynamic> toJson() => _$QualityTrendPointToJson(this);
}

/// Nguyên nhân đọc từ **snapshot** trên chính lần kiểm, không đọc động từ master.
/// `reasonCode = null` là nhóm "chưa xác định" — lỗi có thật, chỉ là chưa ai gán nguyên nhân.
@JsonSerializable()
class QualityReasonStat {
  const QualityReasonStat({
    this.reasonCode,
    required this.reasonLabel,
    this.category,
    required this.failedCount,
    required this.sharePercent,
  });

  factory QualityReasonStat.fromJson(Map<String, dynamic> json) =>
      _$QualityReasonStatFromJson(json);

  final String? reasonCode;
  final String reasonLabel;
  @JsonKey(unknownEnumValue: QcFailureCategory.unknown)
  final QcFailureCategory? category;
  final int failedCount;

  /// Tỷ trọng trên TỔNG số lỗi của kỳ, kể cả phần không lọt vào top.
  final double sharePercent;

  Map<String, dynamic> toJson() => _$QualityReasonStatToJson(this);
}

@JsonSerializable()
class QualityCategoryStat {
  const QualityCategoryStat({
    this.category,
    required this.failedCount,
    required this.sharePercent,
  });

  factory QualityCategoryStat.fromJson(Map<String, dynamic> json) =>
      _$QualityCategoryStatFromJson(json);

  @JsonKey(unknownEnumValue: QcFailureCategory.unknown)
  final QcFailureCategory? category;
  final int failedCount;
  final double sharePercent;

  Map<String, dynamic> toJson() => _$QualityCategoryStatToJson(this);
}

/// Kèm cả số lỗi lẫn tỷ lệ lỗi: công nghệ chạy nhiều tự nhiên có nhiều lỗi hơn.
@JsonSerializable()
class QualityTechnologyStat {
  const QualityTechnologyStat({
    required this.technologyId,
    required this.technologyCode,
    required this.technologyName,
    required this.inspectedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
  });

  factory QualityTechnologyStat.fromJson(Map<String, dynamic> json) =>
      _$QualityTechnologyStatFromJson(json);

  final String technologyId;
  final String technologyCode;
  final String technologyName;
  final int inspectedUnitCount;
  final int failedUnitCount;
  final double? failureRatePercent;

  Map<String, dynamic> toJson() => _$QualityTechnologyStatToJson(this);
}

@JsonSerializable()
class QualityProductStat {
  const QualityProductStat({
    required this.productSku,
    required this.productName,
    required this.inspectedUnitCount,
    required this.failedUnitCount,
    this.failureRatePercent,
  });

  factory QualityProductStat.fromJson(Map<String, dynamic> json) =>
      _$QualityProductStatFromJson(json);

  final String productSku;
  final String productName;
  final int inspectedUnitCount;
  final int failedUnitCount;
  final double? failureRatePercent;

  Map<String, dynamic> toJson() => _$QualityProductStatToJson(this);
}

/// Khối lượng kiểm của từng người, phục vụ **truy vết** — ai đã ghi nhận kết luận nào.
/// KHÔNG phải thước đo chất lượng của người kiểm.
@JsonSerializable()
class QualityInspectorStat {
  const QualityInspectorStat({
    required this.inspectorUserId,
    this.inspectorName,
    required this.inspectionCount,
    required this.passedCount,
    required this.failedCount,
  });

  factory QualityInspectorStat.fromJson(Map<String, dynamic> json) =>
      _$QualityInspectorStatFromJson(json);

  final String inspectorUserId;
  final String? inspectorName;
  final int inspectionCount;
  final int passedCount;
  final int failedCount;

  Map<String, dynamic> toJson() => _$QualityInspectorStatToJson(this);
}

/// Một lần kiểm không đạt, đủ đường truy ngược về chiếc, đơn, mặt hàng và ảnh lỗi.
@JsonSerializable()
class QualityFailureRow {
  const QualityFailureRow({
    required this.inspectionId,
    required this.inspectedAt,
    required this.unitId,
    required this.unitCode,
    required this.reworkSeq,
    required this.orderId,
    required this.orderCode,
    required this.productSku,
    required this.productName,
    required this.variantSku,
    this.technologyCode,
    this.technologyName,
    this.failureReasonCode,
    this.failureReasonLabel,
    this.failureCategory,
    this.inspectorName,
    this.note,
    required this.photoUrls,
  });

  factory QualityFailureRow.fromJson(Map<String, dynamic> json) =>
      _$QualityFailureRowFromJson(json);

  final String inspectionId;
  final String inspectedAt;
  final String unitId;
  final String unitCode;

  /// 0 là hàng làm lần đầu; ≥1 là lần làm lại thứ mấy.
  final int reworkSeq;
  final String orderId;
  final String orderCode;
  final String productSku;
  final String productName;
  final String variantSku;
  final String? technologyCode;
  final String? technologyName;
  final String? failureReasonCode;
  final String? failureReasonLabel;
  @JsonKey(unknownEnumValue: QcFailureCategory.unknown)
  final QcFailureCategory? failureCategory;
  final String? inspectorName;
  final String? note;

  /// Chỉ ảnh của TRANG đang xem, nạp gộp một lượt.
  final List<String> photoUrls;

  Map<String, dynamic> toJson() => _$QualityFailureRowToJson(this);
}

/// Phần aggregate của màn chất lượng. Bảng chi tiết đi đường riêng vì có phân trang.
@JsonSerializable()
class QualityReport {
  const QualityReport({
    required this.meta,
    required this.summary,
    required this.trend,
    required this.reasons,
    required this.categories,
    required this.technologies,
    required this.products,
    required this.inspectors,
  });

  factory QualityReport.fromJson(Map<String, dynamic> json) =>
      _$QualityReportFromJson(json);

  final ReportMeta meta;
  final QualitySummary summary;
  final List<QualityTrendPoint> trend;
  final List<QualityReasonStat> reasons;
  final List<QualityCategoryStat> categories;
  final List<QualityTechnologyStat> technologies;
  final List<QualityProductStat> products;
  final List<QualityInspectorStat> inspectors;

  Map<String, dynamic> toJson() => _$QualityReportToJson(this);
}

PaginatedData<QualityFailureRow> _qualityFailuresFromJson(Object? json) =>
    PaginatedData.fromJson(json, QualityFailureRow.fromJson);

Map<String, dynamic> _qualityFailuresToJson(
  PaginatedData<QualityFailureRow> page,
) => {
  'items': page.items.map((e) => e.toJson()).toList(),
  'page': page.page,
  'pageSize': page.pageSize,
  'totalCount': page.totalCount,
  'totalPages': page.totalPages,
};

@JsonSerializable()
class QualityFailurePage {
  const QualityFailurePage({required this.meta, required this.failures});

  factory QualityFailurePage.fromJson(Map<String, dynamic> json) =>
      _$QualityFailurePageFromJson(json);

  final ReportMeta meta;
  @JsonKey(fromJson: _qualityFailuresFromJson, toJson: _qualityFailuresToJson)
  final PaginatedData<QualityFailureRow> failures;

  Map<String, dynamic> toJson() => _$QualityFailurePageToJson(this);
}

@JsonSerializable(createFactory: false)
class QualityFailureParams extends ReportRangeParams {
  const QualityFailureParams({
    super.fromDate,
    super.toDate,
    this.page,
    this.pageSize,
  });

  final int? page;
  final int? pageSize;

  @override
  Map<String, dynamic> toJson() => _$QualityFailureParamsToJson(this);
}

// ─────────────── TỔNG QUAN TÀI CHÍNH & TOP PHÔI TIÊU THỤ ───────────────

@JsonEnum(alwaysCreate: true)
enum FinancialOverviewCostCategory {
  blank,
  material,
  machine,
  labor,
  rework,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class FinancialOverviewCategoryCost {
  const FinancialOverviewCategoryCost({
    required this.category,
    required this.label,
    this.amount,
  });

  factory FinancialOverviewCategoryCost.fromJson(Map<String, dynamic> json) =>
      _$FinancialOverviewCategoryCostFromJson(json);

  @JsonKey(unknownEnumValue: FinancialOverviewCostCategory.unknown)
  final FinancialOverviewCostCategory category;
  final String label;
  final Money? amount;

  Map<String, dynamic> toJson() => _$FinancialOverviewCategoryCostToJson(this);
}

@JsonSerializable()
class FinancialOverviewQcLoss {
  const FinancialOverviewQcLoss({
    required this.errorReportCount,
    required this.confirmedErrorCount,
    required this.qcFailedCount,
    required this.reworkUnitCount,
    this.errorLedgerLoss,
    this.confirmedErrorLoss,
    this.reworkActualCost,
  });

  factory FinancialOverviewQcLoss.fromJson(Map<String, dynamic> json) =>
      _$FinancialOverviewQcLossFromJson(json);

  final int errorReportCount;
  final int confirmedErrorCount;
  final int qcFailedCount;
  final int reworkUnitCount;
  final Money? errorLedgerLoss;
  final Money? confirmedErrorLoss;
  final Money? reworkActualCost;

  Map<String, dynamic> toJson() => _$FinancialOverviewQcLossToJson(this);
}

@JsonSerializable()
class FinancialOverviewReport {
  const FinancialOverviewReport({
    required this.meta,
    required this.orderCount,
    this.ordersSellingTotal,
    this.estimatedOrderRevenue,
    required this.costedItemCount,
    this.missingRateItemCount,
    this.totalProductionCost,
    this.stockOutProductionValue,
    this.stockInValue,
    required this.costBreakdown,
    required this.qcLoss,
    required this.note,
  });

  factory FinancialOverviewReport.fromJson(Map<String, dynamic> json) =>
      _$FinancialOverviewReportFromJson(json);

  final ReportMeta meta;
  final int orderCount;
  final Money? ordersSellingTotal;
  final Money? estimatedOrderRevenue;
  final int costedItemCount;
  final int? missingRateItemCount;
  final Money? totalProductionCost;
  final Money? stockOutProductionValue;
  final Money? stockInValue;
  final List<FinancialOverviewCategoryCost> costBreakdown;
  final FinancialOverviewQcLoss qcLoss;
  final String note;

  Map<String, dynamic> toJson() => _$FinancialOverviewReportToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum BlankConsumptionRiskLevel {
  critical,
  warning,
  safe,
  @JsonValue('__unknown__')
  unknown,
}

/// Cách xếp top phôi. Xuất hiện cả trong response nên có `unknown`.
@JsonEnum(alwaysCreate: true)
enum TopBlanksSortMode {
  risk,
  consumption,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class TopBlankConsumptionRow {
  const TopBlankConsumptionRow({
    required this.productVariantId,
    required this.sku,
    required this.name,
    required this.consumedQty,
    required this.avgDailyConsumption,
    required this.ledgerQty,
    required this.reservedQty,
    required this.available,
    required this.remaining,
    required this.shortage,
    this.daysOfCover,
    required this.riskLevel,
  });

  factory TopBlankConsumptionRow.fromJson(Map<String, dynamic> json) =>
      _$TopBlankConsumptionRowFromJson(json);

  final String productVariantId;
  final String sku;
  final String name;
  final int consumedQty;
  final double avgDailyConsumption;
  final int ledgerQty;
  final int reservedQty;
  final int available;
  final int remaining;
  final int shortage;
  final double? daysOfCover;
  @JsonKey(unknownEnumValue: BlankConsumptionRiskLevel.unknown)
  final BlankConsumptionRiskLevel riskLevel;

  Map<String, dynamic> toJson() => _$TopBlankConsumptionRowToJson(this);
}

@JsonSerializable(createFactory: false)
class TopBlanksConsumptionParams extends ReportRangeParams {
  const TopBlanksConsumptionParams({
    super.fromDate,
    super.toDate,
    this.days,
    this.limit,
    this.sort,
  });

  final int? days;
  final int? limit;
  final TopBlanksSortMode? sort;

  @override
  Map<String, dynamic> toJson() => _$TopBlanksConsumptionParamsToJson(this);
}

@JsonSerializable()
class TopBlanksConsumptionReportSummary {
  const TopBlanksConsumptionReportSummary({
    required this.totalConsumedBlanks,
    required this.totalConsumedQty,
    required this.criticalCount,
    required this.warningCount,
    required this.safeCount,
  });

  factory TopBlanksConsumptionReportSummary.fromJson(
    Map<String, dynamic> json,
  ) => _$TopBlanksConsumptionReportSummaryFromJson(json);

  final int totalConsumedBlanks;
  final int totalConsumedQty;
  final int criticalCount;
  final int warningCount;
  final int safeCount;

  Map<String, dynamic> toJson() =>
      _$TopBlanksConsumptionReportSummaryToJson(this);
}

@JsonSerializable()
class TopBlanksConsumptionReport {
  const TopBlanksConsumptionReport({
    required this.meta,
    required this.days,
    required this.sort,
    required this.limit,
    required this.summary,
    required this.items,
  });

  factory TopBlanksConsumptionReport.fromJson(Map<String, dynamic> json) =>
      _$TopBlanksConsumptionReportFromJson(json);

  final ReportMeta meta;
  final int days;
  @JsonKey(unknownEnumValue: TopBlanksSortMode.unknown)
  final TopBlanksSortMode sort;
  final int limit;
  final TopBlanksConsumptionReportSummary summary;
  final List<TopBlankConsumptionRow> items;

  Map<String, dynamic> toJson() => _$TopBlanksConsumptionReportToJson(this);
}
