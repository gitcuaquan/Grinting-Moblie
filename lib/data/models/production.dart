// Port từ shared/types/production.ts.
//
// Bỏ qua các type chỉ dùng phía UI, không đi qua API: `ScanLogLevel`, `ScanLogEntry`
// (nhật ký quét ở trạm, có `Date`) và `ScanResolveOutcome` (trạng thái một lượt tra ở màn).

import 'package:json_annotation/json_annotation.dart';

import 'shipping.dart';
import 'workflow.dart';

part 'production.g.dart';

/// Bước sản xuất legacy — workflow snapshot là nguồn chính của đơn mới.
@JsonSerializable()
class ProductionStep {
  const ProductionStep({
    required this.id,
    required this.technologyId,
    required this.code,
    required this.name,
    required this.sortOrder,
    required this.usesMachine,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductionStep.fromJson(Map<String, dynamic> json) =>
      _$ProductionStepFromJson(json);

  final String id;
  final String technologyId;
  final String code;
  final String name;
  final int sortOrder;
  final bool usesMachine;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$ProductionStepToJson(this);
}

// #region Xuất phôi — màn của thủ kho (Inventory.View / Inventory.StockOut)

@JsonEnum(alwaysCreate: true)
enum PickListOrderBy { orderCode, orderCreatedAt, productName, unitCode }

@JsonSerializable(createFactory: false)
class PickListParams {
  const PickListParams({this.orderBy});

  /// `SortExpression<PickListOrderBy>`: tên cột (`orderCode` · `orderCreatedAt` ·
  /// `productName` · `unitCode`), có thể kèm `:asc` / `:desc`.
  final String? orderBy;

  Map<String, dynamic> toJson() => _$PickListParamsToJson(this);
}

/// Một nhóm phôi cần xuất trong một đơn, gộp theo biến thể — thủ kho lấy hàng theo biến
/// thể chứ không theo từng unit.
@JsonSerializable()
class PickGroup {
  const PickGroup({
    required this.productVariantId,
    required this.productName,
    this.variantSku,
    required this.detail,
    required this.waitingCount,
    required this.stockQty,
    required this.isSufficient,
    required this.unitIds,
    required this.reworkCount,
    this.currentVariantSku,
    required this.items,
  });

  factory PickGroup.fromJson(Map<String, dynamic> json) =>
      _$PickGroupFromJson(json);

  final String productVariantId;
  final String productName;
  final String? variantSku;

  /// Màu và cỡ BE ghép sẵn ("Đen · M"), "—" khi biến thể không có màu/cỡ.
  final String detail;
  final int waitingCount;
  final num stockQty;

  /// Tồn không đủ cho `waitingCount` — màn hình phải cảnh báo trước khi xuất.
  final bool isSufficient;

  /// Đúng tập unit phải gửi lại khi bấm xuất, không tự dựng lại từ `waitingCount`.
  final List<String> unitIds;
  final int reworkCount;

  /// Mã kho hiện tại của biến thể — chuỗi in trên tem kệ `P:{mã}`. `variantSku` là mã lúc tạo đơn.
  final String? currentVariantSku;

  /// Nhóm tách theo dòng đơn — một đơn có thể có hai dòng cùng biến thể. Xuất phôi đi theo
  /// `orderItemId + quantity`, nên đây là đủ để lập phiếu mà không phải gọi chi tiết đơn.
  final List<PickGroupItem> items;

  Map<String, dynamic> toJson() => _$PickGroupToJson(this);
}

@JsonSerializable()
class PickGroupItem {
  const PickGroupItem({
    required this.orderItemId,
    required this.waitingCount,
    required this.unitCodes,
  });

  factory PickGroupItem.fromJson(Map<String, dynamic> json) =>
      _$PickGroupItemFromJson(json);

  final String orderItemId;
  final int waitingCount;

  /// Mã chiếc đang chờ phôi của dòng, theo số thứ tự — BE xuất các chiếc đầu danh sách trước.
  final List<String> unitCodes;

  Map<String, dynamic> toJson() => _$PickGroupItemToJson(this);
}

/// Phôi cần xuất của một đơn. Một phiếu xuất chỉ phục vụ một đơn, không trộn đơn.
@JsonSerializable()
class PickOrder {
  const PickOrder({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.totalUnits,
    required this.hasRework,
    required this.groups,
  });

  factory PickOrder.fromJson(Map<String, dynamic> json) =>
      _$PickOrderFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final int totalUnits;

  /// Đơn có hàng làm lại → bắt buộc nhập lý do trước khi xuất.
  final bool hasRework;
  final List<PickGroup> groups;

  Map<String, dynamic> toJson() => _$PickOrderToJson(this);
}

/// Một dòng đơn **chốt được**. `unitsCreated` là số chiếc vừa sinh, cũng là số tem QR phải in
/// cho dòng đó — chiếc chỉ ra đời ở bước chốt, không phải lúc tạo đơn.
@JsonSerializable()
class PickedItem {
  const PickedItem({
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.unitsCreated,
  });

  factory PickedItem.fromJson(Map<String, dynamic> json) =>
      _$PickedItemFromJson(json);

  final String orderItemId;
  final String productSku;
  final String productName;
  final int unitsCreated;

  Map<String, dynamic> toJson() => _$PickedItemToJson(this);
}

/// Một dòng đơn **bị từ chối**. Đây là **dữ liệu, không phải exception**: BE trả 200 kèm danh
/// sách này. Chỉ khi không dòng nào chốt được mới ra 422.
///
/// `missing`/`missingText` dùng đúng bộ mã của cửa chặn vào sản xuất (`production_gate_unmet`),
/// nên câu tiếng Việt bày thẳng ra được.
@JsonSerializable()
class RejectedItem {
  const RejectedItem({
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.errorCode,
    required this.message,
    required this.missing,
    required this.missingText,
  });

  factory RejectedItem.fromJson(Map<String, dynamic> json) =>
      _$RejectedItemFromJson(json);

  final String orderItemId;
  final String productSku;
  final String productName;

  /// `item_not_pending` · `already_picked` · `item_cancelled` · `blanks_already_issued` ·
  /// `already_in_production`…
  final String errorCode;
  final String message;
  final List<String> missing;
  final List<String> missingText;

  Map<String, dynamic> toJson() => _$RejectedItemToJson(this);
}

/// Kết quả **một phần**: phải đọc cả hai mảng, đừng chỉ nhìn `picked`.
@JsonSerializable()
class PickResult {
  const PickResult({required this.picked, required this.rejected});

  factory PickResult.fromJson(Map<String, dynamic> json) =>
      _$PickResultFromJson(json);

  final List<PickedItem> picked;
  final List<RejectedItem> rejected;

  Map<String, dynamic> toJson() => _$PickResultToJson(this);
}

/// Một dòng gỡ chốt được; `unitsRemoved` là số chiếc bị xoá mềm — tem đã in của chúng bỏ đi.
@JsonSerializable()
class UnpickedItem {
  const UnpickedItem({
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.unitsRemoved,
  });

  factory UnpickedItem.fromJson(Map<String, dynamic> json) =>
      _$UnpickedItemFromJson(json);

  final String orderItemId;
  final String productSku;
  final String productName;
  final int unitsRemoved;

  Map<String, dynamic> toJson() => _$UnpickedItemToJson(this);
}

@JsonSerializable()
class UnpickResult {
  const UnpickResult({required this.unpicked, required this.rejected});

  factory UnpickResult.fromJson(Map<String, dynamic> json) =>
      _$UnpickResultFromJson(json);

  final List<UnpickedItem> unpicked;
  final List<RejectedItem> rejected;

  Map<String, dynamic> toJson() => _$UnpickResultToJson(this);
}

/// Phiếu xuất phôi vừa lập.
@JsonSerializable()
class IssueBlanksResult {
  const IssueBlanksResult({
    required this.documentId,
    required this.docCode,
    required this.unitCodes,
  });

  factory IssueBlanksResult.fromJson(Map<String, dynamic> json) =>
      _$IssueBlanksResultFromJson(json);

  final String documentId;
  final String docCode;

  /// Danh tính chiếc THỰC SỰ đã xuất, lấy từ dòng phiếu kho trong cùng transaction.
  final List<String> unitCodes;

  Map<String, dynamic> toJson() => _$IssueBlanksResultToJson(this);
}
// #endregion

// #region Chuyền sản xuất (Production.View / Production.Execute)

@JsonEnum(alwaysCreate: true)
enum FloorOrderBy { orderCode, unitCode, status, productName }

@JsonSerializable(createFactory: false)
class FloorParams {
  const FloorParams({this.orderBy});

  /// `SortExpression<FloorOrderBy>`: `orderCode` · `unitCode` · `status` · `productName`,
  /// có thể kèm `:asc` / `:desc`.
  final String? orderBy;

  Map<String, dynamic> toJson() => _$FloorParamsToJson(this);
}

/// Máy của xưởng kèm **phiên đang mở** và **việc đang chạy** — hai chuyện khác nhau:
///
/// - `session*` = ai đang giữ máy. Quét thẻ vào máy là mở phiên, chưa chắc đã bắt tay làm gì.
/// - `running*` = máy đang dở việc gì. Có phiên mà chưa có việc là chuyện thường.
///
/// Vì vậy **`sessionId == null` không còn nghĩa là "máy rảnh"**.
///
/// `runningOperatorUserId` **có thể khác** `sessionUserId`: người giữ máy và người quét bước
/// không bắt buộc là một — đừng gộp hai tên làm một khi hiển thị.
@JsonSerializable()
class MachineWithSession {
  const MachineWithSession({
    required this.id,
    required this.machineCode,
    required this.name,
    required this.machineType,
    this.technologyId,
    required this.status,
    this.sessionId,
    this.sessionUserId,
    this.sessionUserName,
    this.runningUnitId,
    this.runningUnitCode,
    this.runningOrderCode,
    this.runningProductName,
    this.runningVariantSku,
    this.runningStepId,
    this.runningStepName,
    this.runningStartedAt,
    this.runningOperatorUserId,
    this.runningPrintPosition,
    this.runningOperatorName,
  });

  factory MachineWithSession.fromJson(Map<String, dynamic> json) =>
      _$MachineWithSessionFromJson(json);

  final String id;

  /// Mã in trên tem QR — nội dung tem là `M:` cộng mã này.
  final String machineCode;
  final String name;
  final String machineType;

  /// Null với trạm thao tác không gắn công nghệ nào.
  final String? technologyId;
  final String status;
  final String? sessionId;
  final String? sessionUserId;
  final String? sessionUserName;
  final String? runningUnitId;
  final String? runningUnitCode;
  final String? runningOrderCode;
  final String? runningProductName;
  final String? runningVariantSku;
  final String? runningStepId;
  final String? runningStepName;

  /// Mốc **bắt đầu**, không phải số phút đã trôi — màn hình tự đếm lên bằng đồng hồ client.
  final String? runningStartedAt;
  final String? runningOperatorUserId;
  final String? runningPrintPosition;
  final String? runningOperatorName;

  Map<String, dynamic> toJson() => _$MachineWithSessionToJson(this);
}

/// Trạng thái unit mà `/floor` trả về. `waiting` chỉ gặp ở `ProductionFloor.reworkWaiting` —
/// chiếc làm lại chưa xuất phôi.
@JsonEnum(alwaysCreate: true)
enum WorkableUnitStatus {
  @JsonValue('material_issued')
  materialIssued,
  @JsonValue('in_production')
  inProduction,
  waiting,
  @JsonValue('__unknown__')
  unknown,
}

/// Unit đang làm được, kèm bước đang chạy và bước kế tiếp.
/// `inProgressStepId` null → unit đang rảnh, việc tiếp theo là `nextStep*`.
@JsonSerializable()
class WorkableUnit {
  const WorkableUnit({
    required this.unitId,
    required this.unitCode,
    required this.status,
    required this.orderCode,
    required this.snapProductName,
    this.snapVariantSku,
    required this.technologyId,
    this.workflowSnapshot,
    this.inProgressStepId,
    this.inProgressStepName,
    this.inProgressUsesMachine,
    this.inProgressMachineId,
    this.inProgressMachineCode,
    this.inProgressMachineName,
    this.inProgressOperatorUserId,
    this.inProgressOperatorName,
    this.inProgressStartedAt,
    this.nextStepId,
    this.nextStepName,
    this.nextUsesMachine,
    this.nextPosition,
    this.nextTechnologyId,
    this.inProgressPosition,
    this.pausedAt,
    this.pausedStepId,
    this.pausedStepName,
    this.pausedPosition,
    this.pausedOperatorUserId,
    this.pausedOperatorName,
    this.pausedMachineCode,
    required this.designPositions,
    this.itemNote,
    this.orderNote,
    this.designNote,
    required this.reworkSeq,
    this.failedUnitCode,
    this.failureReasonLabel,
    this.failureNote,
    this.labelPrint,
  });

  factory WorkableUnit.fromJson(Map<String, dynamic> json) =>
      _$WorkableUnitFromJson(json);

  final String unitId;
  final String unitCode;
  @JsonKey(unknownEnumValue: WorkableUnitStatus.unknown)
  final WorkableUnitStatus status;
  final String orderCode;

  /// Tên/mã chụp lúc tạo đơn, không trỏ động về danh mục.
  final String snapProductName;
  final String? snapVariantSku;
  final String technologyId;

  /// Quy trình bất biến chụp cùng dòng đơn; null chỉ với dữ liệu legacy.
  final WorkflowSnapshot? workflowSnapshot;
  final String? inProgressStepId;
  final String? inProgressStepName;
  final bool? inProgressUsesMachine;

  /// Máy đang chạy bước dở. **Null trong khi `inProgressStepId` có giá trị không phải lỗi**:
  /// bước làm tay không gắn máy — phân biệt bằng `inProgressUsesMachine`.
  final String? inProgressMachineId;
  final String? inProgressMachineCode;
  final String? inProgressMachineName;

  /// Người quét bước, có thể khác người đang giữ máy.
  final String? inProgressOperatorUserId;
  final String? inProgressOperatorName;

  /// Mốc bắt đầu bước, để màn hình tự đếm lên.
  final String? inProgressStartedAt;
  final String? nextStepId;
  final String? nextStepName;
  final bool? nextUsesMachine;

  /// Vùng in của ô kế tiếp — chiếc nhiều vùng chạy hết bộ bước cho từng vùng (Front xong mới
  /// sang Back). `null` với chiếc chưa khai vùng hoặc đã xong mọi ô.
  final String? nextPosition;

  /// Công nghệ của vùng sắp chạy (một chiếc có thể trộn công nghệ). Máy chọn cho ô kế phải đúng
  /// công nghệ này. `null` khi đã xong mọi ô.
  final String? nextTechnologyId;

  /// Vùng in của bước đang chạy dở; `null` khi không có bước nào đang chạy.
  final String? inProgressPosition;

  /// Bước đang tạm dừng (chỉ có khi hiện không có bước in_progress và chưa chạy lại/xong sau
  /// lần pause).
  final String? pausedAt;
  final String? pausedStepId;
  final String? pausedStepName;
  final String? pausedPosition;
  final String? pausedOperatorUserId;
  final String? pausedOperatorName;
  final String? pausedMachineCode;

  /// Vùng in dòng đơn đã khai, kèm ảnh mockup của vùng.
  final List<ProductionDesignPosition> designPositions;

  /// Ghi chú dòng đơn dặn thợ chạy chuyền; `null` khi không có.
  final String? itemNote;

  /// Ghi chú của cả đơn — in trên tem sản xuất cạnh ghi chú dòng.
  final String? orderNote;

  /// Ghi chú thiết kế của dòng — đơn V1 ghi ghi chú item vào đây; in trên tem cùng `itemNote`.
  final String? designNote;

  /// Lần làm lại: 0 là chiếc làm lần đầu, n là chiếc sinh ra sau lần QC trượt thứ n.
  final int reworkSeq;

  /// Chiếc làm lại: chiếc trượt QC sinh ra nó và lý do trượt gần nhất.
  final String? failedUnitCode;
  final String? failureReasonLabel;
  final String? failureNote;

  /// Số lần đã in tem chiếc này và lần in gần nhất; `null` là chưa in lần nào. Chỉ `/floor` trả.
  final LabelPrintSummary? labelPrint;

  Map<String, dynamic> toJson() => _$WorkableUnitToJson(this);
}

/// Loại file chạy máy của một vùng in.
@JsonEnum(alwaysCreate: true)
enum ProductionDesignPositionMachineType {
  embroidery,
  design,
  @JsonValue('__unknown__')
  unknown,
}

/// Một vùng in chiếc phải làm, kèm mockup và file chạy máy mới nhất của vùng đó.
@JsonSerializable()
class ProductionDesignPosition {
  const ProductionDesignPosition({
    required this.position,
    this.mockupUrl,
    this.mockupFullUrl,
    this.operatorPreviewUrl,
    this.machineType,
    this.machineUrl,
    this.fileExt,
    this.stitchCount,
    this.colorCount,
    this.note,
    this.technologyCode,
  });

  factory ProductionDesignPosition.fromJson(Map<String, dynamic> json) =>
      _$ProductionDesignPositionFromJson(json);

  final String position;
  final String? mockupUrl;

  /// Ảnh gốc của mockup — `mockupUrl` có thể là ảnh thu nhỏ.
  final String? mockupFullUrl;

  /// Ảnh chụp của file design chạy máy ở vùng này.
  final String? operatorPreviewUrl;

  /// `null` là vùng chưa có file chạy máy.
  @JsonKey(unknownEnumValue: ProductionDesignPositionMachineType.unknown)
  final ProductionDesignPositionMachineType? machineType;
  final String? machineUrl;
  final String? fileExt;
  final int? stitchCount;
  final int? colorCount;
  final String? note;

  /// Công nghệ của vùng.
  final String? technologyCode;

  Map<String, dynamic> toJson() => _$ProductionDesignPositionToJson(this);
}

/// Một chiếc vừa đổi — tin duy nhất của kênh WebSocket `/ws/production`.
@JsonSerializable()
class UnitChangedRef {
  const UnitChangedRef({required this.unitId, required this.unitCode});

  factory UnitChangedRef.fromJson(Map<String, dynamic> json) =>
      _$UnitChangedRefFromJson(json);

  final String unitId;
  final String unitCode;

  Map<String, dynamic> toJson() => _$UnitChangedRefToJson(this);
}

@JsonSerializable()
class LabelPrintSummary {
  const LabelPrintSummary({
    required this.count,
    required this.lastPrintedAt,
    this.lastPrintedByName,
  });

  factory LabelPrintSummary.fromJson(Map<String, dynamic> json) =>
      _$LabelPrintSummaryFromJson(json);

  final int count;
  final String lastPrintedAt;
  final String? lastPrintedByName;

  Map<String, dynamic> toJson() => _$LabelPrintSummaryToJson(this);
}

/// Một việc trong nhật ký của một chiếc. `kind` là mã nguồn việc (`created`, `issue`, `return`,
/// `step_start`, `step_done`, `step_aborted`, `step_paused`, `qc_pass`, `qc_fail`, `packed`,
/// `deleted`, `label_print`, `audit`); `title`/`detail` BE viết sẵn cho người đọc.
@JsonSerializable()
class UnitLogEntry {
  const UnitLogEntry({
    required this.at,
    required this.kind,
    required this.title,
    this.detail,
    this.actorName,
  });

  factory UnitLogEntry.fromJson(Map<String, dynamic> json) =>
      _$UnitLogEntryFromJson(json);

  final String at;
  final String kind;
  final String title;
  final String? detail;
  final String? actorName;

  Map<String, dynamic> toJson() => _$UnitLogEntryToJson(this);
}

/// Một lượt in tem trong lịch sử của một chiếc.
@JsonSerializable()
class LabelPrintEntry {
  const LabelPrintEntry({required this.printedAt, this.printedByName});

  factory LabelPrintEntry.fromJson(Map<String, dynamic> json) =>
      _$LabelPrintEntryFromJson(json);

  final String printedAt;
  final String? printedByName;

  Map<String, dynamic> toJson() => _$LabelPrintEntryToJson(this);
}

/// Toàn cảnh chuyền của xưởng đang chọn.
@JsonSerializable()
class ProductionFloor {
  const ProductionFloor({
    required this.machines,
    required this.units,
    required this.reworkWaiting,
  });

  factory ProductionFloor.fromJson(Map<String, dynamic> json) =>
      _$ProductionFloorFromJson(json);

  final List<MachineWithSession> machines;
  final List<WorkableUnit> units;

  /// Chiếc làm lại (sinh ra khi QC trượt) đang chờ xuất phôi — chưa lên chuyền nên không có
  /// trong `units`. `status` luôn là `waiting`.
  final List<WorkableUnit> reworkWaiting;

  Map<String, dynamic> toJson() => _$ProductionFloorToJson(this);
}

/// Máy tra được từ tem QR, kèm việc đang chạy trên máy đó.
///
/// Khác `MachineWithSession` ở tên hai trường phiên (`openSession*`) và không có
/// `runningVariantSku`.
@JsonSerializable()
class ResolvedMachine {
  const ResolvedMachine({
    required this.id,
    required this.machineCode,
    required this.name,
    required this.machineType,
    this.technologyId,
    required this.status,
    this.openSessionId,
    this.openSessionUserId,
    this.runningUnitId,
    this.runningUnitCode,
    this.runningOrderCode,
    this.runningProductName,
    this.runningStepId,
    this.runningStepName,
    this.runningStartedAt,
    this.runningOperatorUserId,
    this.runningOperatorName,
  });

  factory ResolvedMachine.fromJson(Map<String, dynamic> json) =>
      _$ResolvedMachineFromJson(json);

  final String id;
  final String machineCode;
  final String name;
  final String machineType;
  final String? technologyId;
  final String status;
  final String? openSessionId;
  final String? openSessionUserId;
  final String? runningUnitId;
  final String? runningUnitCode;
  final String? runningOrderCode;
  final String? runningProductName;
  final String? runningStepId;
  final String? runningStepName;
  final String? runningStartedAt;
  final String? runningOperatorUserId;
  final String? runningOperatorName;

  Map<String, dynamic> toJson() => _$ResolvedMachineToJson(this);
}

/// Bản thiết kế gắn với dòng đơn — phần thợ đối chiếu trước khi làm.
@JsonSerializable()
class UnitDesign {
  const UnitDesign({
    this.stitchCount,
    this.colorCount,
    this.previewUrl,
    this.embroideryFileUrl,
  });

  factory UnitDesign.fromJson(Map<String, dynamic> json) =>
      _$UnitDesignFromJson(json);

  final int? stitchCount;
  final int? colorCount;

  /// Ưu tiên ảnh thu nhỏ, BE tự lùi về ảnh gốc khi không có.
  final String? previewUrl;

  /// File thêu để nạp vào máy.
  final String? embroideryFileUrl;

  Map<String, dynamic> toJson() => _$UnitDesignToJson(this);
}

/// Chiếc tra theo tem QR. Khác `/floor` ở chỗ endpoint này trả **mọi** chiếc chứ không riêng
/// chiếc đang làm được — chạy hết bộ bước là `produced`, trượt kiểm tra là `qc_failed` — nên
/// `status` là chuỗi rộng hơn `WorkableUnitStatus`.
@JsonSerializable()
class UnitContext {
  const UnitContext({
    required this.unitId,
    required this.unitCode,
    required this.status,
    required this.orderCode,
    required this.snapProductName,
    this.snapVariantSku,
    required this.technologyId,
    this.workflowSnapshot,
    this.inProgressStepId,
    this.inProgressStepName,
    this.inProgressUsesMachine,
    this.inProgressMachineId,
    this.inProgressMachineCode,
    this.inProgressMachineName,
    this.inProgressOperatorUserId,
    this.inProgressOperatorName,
    this.inProgressStartedAt,
    this.nextStepId,
    this.nextStepName,
    this.nextUsesMachine,
    this.nextPosition,
    this.nextTechnologyId,
    this.inProgressPosition,
    this.pausedAt,
    this.pausedStepId,
    this.pausedStepName,
    this.pausedPosition,
    this.pausedOperatorUserId,
    this.pausedOperatorName,
    this.pausedMachineCode,
    required this.designPositions,
    this.itemNote,
    this.orderNote,
    this.designNote,
    required this.reworkSeq,
    this.failedUnitCode,
    this.failureReasonLabel,
    this.failureNote,
    this.labelPrint,
    required this.orderItemId,
    required this.orderCreatedAt,
    this.snapColor,
    this.snapSize,
  });

  factory UnitContext.fromJson(Map<String, dynamic> json) =>
      _$UnitContextFromJson(json);

  final String unitId;
  final String unitCode;

  /// VD `material_issued` · `in_production` · `produced` · `qc_failed`…
  final String status;
  final String orderCode;
  final String snapProductName;
  final String? snapVariantSku;
  final String technologyId;
  final WorkflowSnapshot? workflowSnapshot;
  final String? inProgressStepId;
  final String? inProgressStepName;
  final bool? inProgressUsesMachine;
  final String? inProgressMachineId;
  final String? inProgressMachineCode;
  final String? inProgressMachineName;
  final String? inProgressOperatorUserId;
  final String? inProgressOperatorName;
  final String? inProgressStartedAt;
  final String? nextStepId;
  final String? nextStepName;
  final bool? nextUsesMachine;
  final String? nextPosition;
  final String? nextTechnologyId;
  final String? inProgressPosition;
  final String? pausedAt;
  final String? pausedStepId;
  final String? pausedStepName;
  final String? pausedPosition;
  final String? pausedOperatorUserId;
  final String? pausedOperatorName;
  final String? pausedMachineCode;
  final List<ProductionDesignPosition> designPositions;
  final String? itemNote;
  final String? orderNote;
  final String? designNote;
  final int reworkSeq;
  final String? failedUnitCode;
  final String? failureReasonLabel;
  final String? failureNote;
  final LabelPrintSummary? labelPrint;
  final String orderItemId;

  /// Ngày tạo đơn — in ở góc tem sản xuất.
  final String orderCreatedAt;

  /// Màu / size phôi chụp lúc tạo đơn — chỉ tra theo tem trả, `/floor` không có.
  final String? snapColor;
  final String? snapSize;

  Map<String, dynamic> toJson() => _$UnitContextToJson(this);
}

/// Dữ liệu tối thiểu để in tem, không tiết lộ trạng thái máy / nhật ký sản xuất cho thủ kho.
@JsonSerializable()
class UnitLabelContext {
  const UnitLabelContext({
    required this.unitId,
    required this.unitCode,
    required this.orderCode,
    required this.orderCreatedAt,
    required this.snapProductName,
    this.snapVariantSku,
    this.workflowSnapshot,
    required this.designPositions,
    this.itemNote,
    this.orderNote,
    this.designNote,
    this.snapColor,
    this.snapSize,
    required this.reworkSeq,
    this.failedUnitCode,
    this.failureReasonLabel,
  });

  factory UnitLabelContext.fromJson(Map<String, dynamic> json) =>
      _$UnitLabelContextFromJson(json);

  final String unitId;
  final String unitCode;
  final String orderCode;
  final String orderCreatedAt;
  final String snapProductName;
  final String? snapVariantSku;
  final WorkflowSnapshot? workflowSnapshot;
  final List<ProductionDesignPosition> designPositions;
  final String? itemNote;
  final String? orderNote;
  final String? designNote;
  final String? snapColor;
  final String? snapSize;
  final int reworkSeq;
  final String? failedUnitCode;
  final String? failureReasonLabel;

  Map<String, dynamic> toJson() => _$UnitLabelContextToJson(this);
}

/// Một tem sản xuất chuẩn A6: chiếc đã tra đủ ngữ cảnh + ảnh QR `U:{mã}` sinh sẵn.
@JsonSerializable()
class UnitLabel {
  const UnitLabel({required this.unit, required this.qrDataUrl});

  factory UnitLabel.fromJson(Map<String, dynamic> json) =>
      _$UnitLabelFromJson(json);

  final UnitLabelContext unit;
  final String qrDataUrl;

  Map<String, dynamic> toJson() => _$UnitLabelToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum UnitProgressCellState {
  pending,
  running,
  done,
  @JsonValue('__unknown__')
  unknown,
}

/// Một ô của ma trận bước × vùng in: vùng nào, bước nào, đã tới đâu, máy nào, ai làm. Xếp sẵn
/// theo vùng rồi theo bước — đúng thứ tự chuyền chạy.
@JsonSerializable()
class UnitProgressCell {
  const UnitProgressCell({
    required this.seq,
    required this.printPosition,
    this.designId,
    required this.stepId,
    required this.stepCode,
    required this.stepName,
    required this.sortOrder,
    required this.usesMachine,
    required this.state,
    this.startedAt,
    this.endedAt,
    this.machineCode,
    this.operatorName,
  });

  factory UnitProgressCell.fromJson(Map<String, dynamic> json) =>
      _$UnitProgressCellFromJson(json);

  final int seq;
  final String printPosition;
  final String? designId;
  final String stepId;
  final String stepCode;
  final String stepName;
  final int sortOrder;
  final bool usesMachine;
  @JsonKey(unknownEnumValue: UnitProgressCellState.unknown)
  final UnitProgressCellState state;
  final String? startedAt;
  final String? endedAt;
  final String? machineCode;
  final String? operatorName;

  Map<String, dynamic> toJson() => _$UnitProgressCellToJson(this);
}

/// Unit tra được từ tem QR. `design` null khi dòng đơn chưa gắn thiết kế.
@JsonSerializable()
class ResolvedUnit {
  const ResolvedUnit({required this.context, this.design, this.progress});

  factory ResolvedUnit.fromJson(Map<String, dynamic> json) =>
      _$ResolvedUnitFromJson(json);

  final UnitContext context;
  final UnitDesign? design;

  /// Ma trận bước × vùng in — đủ mọi bước đã làm, đang làm, sẽ làm.
  final List<UnitProgressCell>? progress;

  Map<String, dynamic> toJson() => _$ResolvedUnitToJson(this);
}

/// Kết quả hoàn thành nhanh một vùng của chiếc (`POST /production/quick-finishes`).
@JsonSerializable()
class QuickFinishResult {
  const QuickFinishResult({
    required this.unitStatus,
    required this.remainingPositions,
    required this.releasedMachines,
  });

  factory QuickFinishResult.fromJson(Map<String, dynamic> json) =>
      _$QuickFinishResultFromJson(json);

  /// `waiting_for_qc` khi hết vùng; `in_production` khi còn vùng khác chưa làm.
  final String unitStatus;

  /// Vùng còn chưa xong, theo thứ tự khai. Rỗng khi chiếc đã sang chờ QC.
  final List<String> remainingPositions;

  /// Mã các máy vừa tự trả vì không còn chạy chiếc nào.
  final List<String> releasedMachines;

  Map<String, dynamic> toJson() => _$QuickFinishResultToJson(this);
}

/// Một phiên máy đang mở của chính người thao tác — BE trả kèm lỗi `pick_machine`.
@JsonSerializable()
class OpenMachineSession {
  const OpenMachineSession({
    required this.sessionId,
    required this.machineId,
    required this.machineCode,
    required this.name,
  });

  factory OpenMachineSession.fromJson(Map<String, dynamic> json) =>
      _$OpenMachineSessionFromJson(json);

  final String sessionId;
  final String machineId;
  final String machineCode;
  final String name;

  Map<String, dynamic> toJson() => _$OpenMachineSessionToJson(this);
}

/// Kết quả một lần quét bước. `action == 'start'` là bắt đầu bước, giá trị còn lại là kết thúc
/// bước. `unitStatus` do DB suy ra — FE không tự đặt trạng thái unit.
@JsonSerializable()
class StepScanResult {
  const StepScanResult({
    required this.action,
    this.nextStepId,
    required this.unitStatus,
    this.printPosition,
    this.designId,
  });

  factory StepScanResult.fromJson(Map<String, dynamic> json) =>
      _$StepScanResultFromJson(json);

  final String action;

  /// Khi vừa hoàn tất bước trước và mở bước tiếp theo trong một lần quét.
  final String? nextStepId;
  final String unitStatus;

  /// Vùng in của lượt vừa quét.
  final String? printPosition;
  final String? designId;

  Map<String, dynamic> toJson() => _$StepScanResultToJson(this);
}

/// Một dòng trong payload lỗi 422 `production_gate_unmet`. `missing` là mã để rẽ nhánh
/// (VD `stitch_count:Back`), `missingText` là câu tiếng Việt BE dựng sẵn để hiển thị thẳng.
@JsonSerializable()
class ProductionGateGap {
  const ProductionGateGap({
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.missing,
    required this.missingText,
  });

  factory ProductionGateGap.fromJson(Map<String, dynamic> json) =>
      _$ProductionGateGapFromJson(json);

  final String orderItemId;
  final String productSku;
  final String productName;
  final List<String> missing;
  final List<String> missingText;

  Map<String, dynamic> toJson() => _$ProductionGateGapToJson(this);
}

/// Payload đi kèm lỗi 422 `production_gate_unmet` (đọc ở `ApiException.data`) — cửa chặn vào
/// sản xuất nằm ngay ở bước xuất phôi. `message` của lỗi đã gộp sẵn tất cả các dòng.
typedef ProductionGateErrorData = List<ProductionGateGap>;

/// Payload đi kèm lỗi 422 `pick_machine`: các máy cùng công nghệ đang mở để chọn.
@JsonSerializable()
class PickMachineErrorData {
  const PickMachineErrorData({required this.machines});

  factory PickMachineErrorData.fromJson(Map<String, dynamic> json) =>
      _$PickMachineErrorDataFromJson(json);

  final List<OpenMachineSession> machines;

  Map<String, dynamic> toJson() => _$PickMachineErrorDataToJson(this);
}

// ── Trạm Xuất Nhanh ──────────────────────────────────────────────────────

/// Kết quả một dòng đơn sau lượt quét nhanh:
/// - `processed` vừa xuất phôi, ghi xong bước và QC đạt trong lượt này
/// - `already_done` đã xong từ trước (Chờ giao / Đã bàn giao), lượt này không đụng tới
/// - `blocked` bị chặn, giữ nguyên trạng thái — lý do ở `reasons`
/// - `cancelled` dòng đã huỷ, không tính
@JsonEnum(alwaysCreate: true)
enum ExpressLineOutcome {
  processed,
  @JsonValue('already_done')
  alreadyDone,
  blocked,
  cancelled,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class ExpressScanLine {
  const ExpressScanLine({
    required this.orderItemId,
    required this.productSku,
    required this.productName,
    required this.variantSku,
    required this.detail,
    required this.quantity,
    required this.outcome,
    required this.reasons,
    this.docCode,
  });

  factory ExpressScanLine.fromJson(Map<String, dynamic> json) =>
      _$ExpressScanLineFromJson(json);

  final String orderItemId;
  final String productSku;
  final String productName;
  final String variantSku;
  final String detail;
  final int quantity;
  @JsonKey(unknownEnumValue: ExpressLineOutcome.unknown)
  final ExpressLineOutcome outcome;
  final List<String> reasons;

  /// Mã phiếu xuất kho vừa lập cho dòng này, nếu lượt quét có xuất phôi.
  final String? docCode;

  Map<String, dynamic> toJson() => _$ExpressScanLineToJson(this);
}

@JsonSerializable()
class ExpressScanResult {
  const ExpressScanResult({
    required this.orderId,
    required this.orderCode,
    required this.orderNumber,
    required this.orderStatus,
    required this.lines,
    required this.labelCount,
    required this.labelLinks,
    this.outsideLabel,
  });

  factory ExpressScanResult.fromJson(Map<String, dynamic> json) =>
      _$ExpressScanResultFromJson(json);

  final String orderId;
  final String orderCode;
  final String orderNumber;
  final String orderStatus;
  final List<ExpressScanLine> lines;

  /// Số nhãn vận chuyển đã có; in qua `ProductionService.getExpressLabel`.
  final int labelCount;

  /// Link nhãn nhập tay không in được (không phải ảnh/PDF) — mở ngoài để xem.
  final List<String> labelLinks;

  /// Nhãn khách tự mua chưa dùng — có thì bàn giao không chọn dịch vụ.
  final OutsideLabel? outsideLabel;

  Map<String, dynamic> toJson() => _$ExpressScanResultToJson(this);
}

@JsonSerializable()
class ExpressShipResult {
  const ExpressShipResult({
    required this.orderId,
    required this.orderCode,
    required this.orderStatus,
    this.trackingNumber,
    required this.labelCount,
    required this.labelLinks,
  });

  factory ExpressShipResult.fromJson(Map<String, dynamic> json) =>
      _$ExpressShipResultFromJson(json);

  final String orderId;
  final String orderCode;
  final String orderStatus;
  final String? trackingNumber;
  final int labelCount;
  final List<String> labelLinks;

  Map<String, dynamic> toJson() => _$ExpressShipResultToJson(this);
}
// #endregion

// #region Quét mã đa năng (GET /production/scan-resolve)

/// Một lần quét mã **chỉ để tra**: mã đơn, mã dòng in trên GangSheet (`{mã đơn}.{số dòng}`),
/// mã chiếc hoặc tem `U:`. Không bao giờ ghi gì.
@JsonEnum(alwaysCreate: true)
enum ScanResolutionKind {
  order,
  item,
  unit,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class ScanMockup {
  const ScanMockup({
    required this.printPosition,
    required this.thumbUrl,
    required this.url,
  });

  factory ScanMockup.fromJson(Map<String, dynamic> json) =>
      _$ScanMockupFromJson(json);

  final String printPosition;
  final String thumbUrl;
  final String url;

  Map<String, dynamic> toJson() => _$ScanMockupToJson(this);
}

/// Một chiếc của dòng — kể cả chiếc đã huỷ / đã thay bằng chiếc làm lại (`isEffective = false`).
@JsonSerializable()
class ScanUnit {
  const ScanUnit({
    required this.unitId,
    required this.unitCode,
    required this.status,
    required this.isEffective,
    required this.reworkSeq,
    required this.isPacked,
    this.runningStepName,
    this.runningPosition,
    this.nextStepName,
    this.nextPosition,
  });

  factory ScanUnit.fromJson(Map<String, dynamic> json) =>
      _$ScanUnitFromJson(json);

  final String unitId;
  final String unitCode;
  final String status;
  final bool isEffective;

  /// 0 là chiếc làm lần đầu.
  final int reworkSeq;
  final bool isPacked;
  final String? runningStepName;
  final String? runningPosition;
  final String? nextStepName;
  final String? nextPosition;

  Map<String, dynamic> toJson() => _$ScanUnitToJson(this);
}

@JsonSerializable()
class ScanLine {
  const ScanLine({
    required this.orderItemId,
    required this.lineSequence,
    required this.itemCode,
    required this.status,
    this.holdKind,
    required this.productSku,
    required this.productName,
    this.variantSku,
    this.color,
    this.size,
    required this.quantity,
    this.technologyName,
    this.itemNote,
    this.designNote,
    required this.mockups,
    required this.units,
  });

  factory ScanLine.fromJson(Map<String, dynamic> json) =>
      _$ScanLineFromJson(json);

  final String orderItemId;
  final int lineSequence;

  /// Mã dòng sản xuất — đúng chuỗi in trên footer + barcode GangSheet.
  final String itemCode;
  final String status;

  /// `hold` / `pause` khi dòng đang bị giữ; null là không giữ.
  final String? holdKind;
  final String productSku;
  final String productName;
  final String? variantSku;
  final String? color;
  final String? size;
  final int quantity;
  final String? technologyName;
  final String? itemNote;
  final String? designNote;
  final List<ScanMockup> mockups;
  final List<ScanUnit> units;

  Map<String, dynamic> toJson() => _$ScanLineToJson(this);
}

@JsonSerializable()
class ScanOrder {
  const ScanOrder({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.status,
  });

  factory ScanOrder.fromJson(Map<String, dynamic> json) =>
      _$ScanOrderFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String status;

  Map<String, dynamic> toJson() => _$ScanOrderToJson(this);
}

/// Kết quả tra mã quét, phân biệt theo `kind`.
///
/// Mọi nhánh có `code` (mã đúng như đã khớp trong DB, đã bỏ tiền tố `U:`, đã chuẩn hoá
/// hoa/thường), `order` và `lines` (quét mã đơn: mọi dòng còn hiệu lực; quét mã dòng / mã
/// chiếc: đúng dòng đó).
sealed class ScanResolution {
  const ScanResolution();

  factory ScanResolution.fromJson(Map<String, dynamic> json) {
    switch (json['kind']) {
      case 'order':
        return ScanResolutionOrder.fromJson(json);
      case 'item':
        return ScanResolutionItem.fromJson(json);
      case 'unit':
        return ScanResolutionUnit.fromJson(json);
      default:
        return UnknownScanResolution(json);
    }
  }

  Map<String, dynamic> toJson();
}

/// Quét trúng mã đơn.
@JsonSerializable()
class ScanResolutionOrder extends ScanResolution {
  const ScanResolutionOrder({
    this.kind = 'order',
    required this.code,
    required this.order,
    required this.lines,
  });

  factory ScanResolutionOrder.fromJson(Map<String, dynamic> json) =>
      _$ScanResolutionOrderFromJson(json);

  final String kind;
  final String code;
  final ScanOrder order;
  final List<ScanLine> lines;

  @override
  Map<String, dynamic> toJson() => _$ScanResolutionOrderToJson(this);
}

/// Quét trúng mã dòng (in trên GangSheet).
@JsonSerializable()
class ScanResolutionItem extends ScanResolution {
  const ScanResolutionItem({
    this.kind = 'item',
    required this.code,
    required this.order,
    required this.lines,
    required this.orderItemId,
  });

  factory ScanResolutionItem.fromJson(Map<String, dynamic> json) =>
      _$ScanResolutionItemFromJson(json);

  final String kind;
  final String code;
  final ScanOrder order;
  final List<ScanLine> lines;
  final String orderItemId;

  @override
  Map<String, dynamic> toJson() => _$ScanResolutionItemToJson(this);
}

/// Quét trúng mã chiếc hoặc tem `U:`.
@JsonSerializable()
class ScanResolutionUnit extends ScanResolution {
  const ScanResolutionUnit({
    this.kind = 'unit',
    required this.code,
    required this.order,
    required this.lines,
    required this.orderItemId,
    required this.unitId,
  });

  factory ScanResolutionUnit.fromJson(Map<String, dynamic> json) =>
      _$ScanResolutionUnitFromJson(json);

  final String kind;
  final String code;
  final ScanOrder order;
  final List<ScanLine> lines;
  final String orderItemId;
  final String unitId;

  @override
  Map<String, dynamic> toJson() => _$ScanResolutionUnitToJson(this);
}

/// `kind` lạ (BE thêm loại mới): giữ nguyên JSON gốc.
class UnknownScanResolution extends ScanResolution {
  const UnknownScanResolution(this.raw);

  final Map<String, dynamic> raw;

  @override
  Map<String, dynamic> toJson() => raw;
}
// #endregion

/// Kết quả báo lỗi sản xuất (`POST /production/error-reports`): chiếc hỏng đã huỷ, sinh chiếc
/// làm lại.
@JsonSerializable()
class ProductionErrorReportResult {
  const ProductionErrorReportResult({
    required this.reportId,
    required this.reworkUnitId,
    required this.reworkUnitCode,
    required this.releasedMachines,
  });

  factory ProductionErrorReportResult.fromJson(Map<String, dynamic> json) =>
      _$ProductionErrorReportResultFromJson(json);

  final String reportId;
  final String reworkUnitId;
  final String reworkUnitCode;

  /// Mã các máy vừa trả: chiếc lỗi rời máy nên máy được check-out như khi hoàn thành chiếc.
  final List<String> releasedMachines;

  Map<String, dynamic> toJson() => _$ProductionErrorReportResultToJson(this);
}
