// Port từ shared/types/inventory.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'inventory.g.dart';

/// Sổ cái ghi chung cho hai loại hàng; xem `itemKind` để biết đọc trường nào của dòng.
@JsonEnum(alwaysCreate: true)
enum InventoryItemKind {
  @JsonValue('product_variant')
  productVariant,
  material,
  @JsonValue('__unknown__')
  unknown,
}

/// Loại phiếu kho. Chuyển kho đã gỡ khỏi hệ thống (2026-09-18).
///
/// `reversal` (mã DP) là phiếu đảo: ghi ngược đúng từng bút toán của một phiếu đã ghi sổ —
/// chiều từng dòng đọc theo dấu `qtyDelta`, không theo loại phiếu.
///
/// `costAdjustment` (mã DG) đặt lại giá bình quân của toàn bộ hàng đang tồn: `qtyDelta = 0`,
/// phần giá trị tồn đổi nằm ở `valueDelta` của bút toán.
@JsonEnum(alwaysCreate: true)
enum InventoryDocType {
  @JsonValue('goods_receipt')
  goodsReceipt,
  @JsonValue('stock_out')
  stockOut,
  disposal,
  @JsonValue('count_adjustment')
  countAdjustment,
  reversal,
  @JsonValue('cost_adjustment')
  costAdjustment,
  @JsonValue('__unknown__')
  unknown,
}

/// Loại chênh lệch ghi trong biên bản kiểm đếm hàng nhập.
@JsonEnum(alwaysCreate: true)
enum InventoryDiscrepancyKind {
  shortage,
  surplus,
  damaged,
  substandard,
  @JsonValue('__unknown__')
  unknown,
}

/// Xuất kho **để làm gì** — quyết định khoản chi phí:
/// - `production`: cấp cho sản xuất, **loại duy nhất vào giá vốn hàng bán**
/// - `test`: chạy thử máy, canh màu; vào chi phí sản xuất chung
/// - `other`: mọi thứ còn lại
///
/// Đừng nhầm với `issueMode` của vật tư (*xuất bằng cách nào*). Huỷ **không** nằm ở đây —
/// gửi `disposal` vào đường xuất bị 400 `issue_purpose_invalid`.
@JsonEnum(alwaysCreate: true)
enum StockIssuePurpose {
  production,
  test,
  other,
  @JsonValue('__unknown__')
  unknown,
}

/// Huỷ vì lý do gì — hai khoản chi phí khác nhau:
/// - `rework`: QC trượt nên xuất phôi mới; vào **chi phí phế phẩm**, bắt buộc kèm `reworkUnitId`
/// - `warehouseLoss`: hàng hỏng/hết hạn trong kho; là **hao hụt kho**, cấm gửi `reworkUnitId`
@JsonEnum(alwaysCreate: true)
enum DisposalKind {
  rework,
  @JsonValue('warehouse_loss')
  warehouseLoss,
  @JsonValue('__unknown__')
  unknown,
}

/// Trần dòng của một phiếu kho — chặn sớm ở app thay vì để BE trả `too_many_lines`.
const int inventoryMaxLines = 500;

/// Cột sắp xếp tồn kho. Tham số `orderBy` nhận `field` hoặc `field:asc|desc` nên gửi dạng chuỗi.
@JsonEnum(alwaysCreate: true)
enum InventoryStockOrderBy { sku, name, productSku, qty, avgCost, value, asOf }

/// Một đơn đang giữ phôi của một biến thể: chiếc đã chốt, chưa xuất phôi. Cùng điều kiện với
/// `reservedQty` — dòng chờ xử lý/đã huỷ, đơn huỷ/hoàn tiền không bao giờ có mặt ở đây.
@JsonSerializable()
class VariantReservation {
  const VariantReservation({
    required this.orderId,
    required this.orderCode,
    required this.orderStatus,
    required this.itemStatus,
    required this.qty,
    required this.reservedAt,
  });

  factory VariantReservation.fromJson(Map<String, dynamic> json) =>
      _$VariantReservationFromJson(json);

  final String orderId;
  final String orderCode;
  final String orderStatus;
  final String itemStatus;

  /// Số phôi đơn đang giữ (= số chiếc chờ xuất phôi).
  final int qty;

  /// Lúc chốt sớm nhất — đơn giữ lâu nổi lên đầu.
  final String reservedAt;

  Map<String, dynamic> toJson() => _$VariantReservationToJson(this);
}

/// Một dòng tồn kho. Trường của loại hàng kia luôn `null`: `productSku`/`variantName` chỉ có
/// với phôi, `uom` chỉ có với vật tư.
///
/// `qty` âm là hợp lệ — backflush cho phép xuất quá tồn rồi cảnh báo.
///
/// `avgCost`/`value` là **tiền theo đơn vị nhỏ nhất của xưởng**.
@JsonSerializable()
class StockRow {
  const StockRow({
    required this.itemKind,
    required this.itemId,
    this.sku,
    this.name,
    this.productId,
    this.productSku,
    this.variantName,
    this.uom,
    required this.qty,
    required this.reservedQty,
    required this.availableQty,
    this.avgCost,
    this.value,
    this.asOf,
    this.isActive,
    required this.hasLedger,
  });

  factory StockRow.fromJson(Map<String, dynamic> json) =>
      _$StockRowFromJson(json);

  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;

  /// `null` khi mặt hàng đã bị xoá khỏi danh mục nhưng sổ cái vẫn còn dòng của nó.
  final String? sku;
  final String? name;

  /// Mặt hàng cha của biến thể, `null` với vật tư.
  final String? productId;
  final String? productSku;
  final String? variantName;
  final String? uom;
  final int qty;

  /// Phôi đã giữ chỗ cho chiếc đang chờ phôi. Vật tư luôn 0.
  /// `availableQty = qty − reservedQty`; âm là đã giữ chỗ vượt tồn.
  final int reservedQty;
  final int availableQty;

  /// `null` ở biến thể chưa từng phát sinh giao dịch.
  final Money? avgCost;
  final Money? value;
  final String? asOf;

  /// Chỉ có nghĩa với phôi: biến thể đang bật hay đã tắt.
  final bool? isActive;

  /// Phân biệt hai ca đều `qty = 0`: `false` là **chưa từng nhập**, `true` là **đã nhập rồi
  /// xuất hết**.
  final bool hasLedger;

  Map<String, dynamic> toJson() => _$StockRowToJson(this);
}

/// Một dòng bảng Nhập – Xuất – Tồn, tính từ sổ cái cho **khoảng ngày bất kỳ**.
///
/// `closingQty = openingQty + inQty − outQty`, `closingValue` cộng dồn tương tự, `avgCost` chia
/// ra từ hai số cuối kỳ.
@JsonSerializable()
class StockSummaryRow {
  const StockSummaryRow({
    required this.itemKind,
    required this.itemId,
    this.sku,
    this.name,
    this.variantName,
    this.uom,
    required this.openingQty,
    required this.openingValue,
    required this.inQty,
    required this.inValue,
    required this.outQty,
    required this.outValue,
    required this.closingQty,
    required this.avgCost,
    required this.closingValue,
  });

  factory StockSummaryRow.fromJson(Map<String, dynamic> json) =>
      _$StockSummaryRowFromJson(json);

  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;
  final String? sku;
  final String? name;
  final String? variantName;
  final String? uom;
  final int openingQty;
  final Money openingValue;
  final int inQty;
  final Money inValue;
  final int outQty;
  final Money outValue;
  final int closingQty;
  final Money avgCost;
  final Money closingValue;

  Map<String, dynamic> toJson() => _$StockSummaryRowToJson(this);
}

/// Tổng tiền của **cả bộ lọc** (mọi trang). Chân bảng phải đọc con số này, không cộng dòng
/// của trang đang xem.
@JsonSerializable()
class StockSummaryTotals {
  const StockSummaryTotals({
    required this.openingValue,
    required this.inValue,
    required this.outValue,
    required this.closingValue,
  });

  factory StockSummaryTotals.fromJson(Map<String, dynamic> json) =>
      _$StockSummaryTotalsFromJson(json);

  final Money openingValue;
  final Money inValue;
  final Money outValue;
  final Money closingValue;

  Map<String, dynamic> toJson() => _$StockSummaryTotalsToJson(this);
}

/// Trang Nhập – Xuất – Tồn kèm tổng của cả bộ lọc.
class StockSummaryPage extends PaginatedData<StockSummaryRow> {
  const StockSummaryPage({
    required super.items,
    required super.page,
    required super.pageSize,
    required super.totalCount,
    required super.totalPages,
    required this.totals,
  });

  factory StockSummaryPage.fromJson(Map<String, dynamic> json) {
    final base = PaginatedData.fromJson(json, StockSummaryRow.fromJson);
    return StockSummaryPage(
      items: base.items,
      page: base.page,
      pageSize: base.pageSize,
      totalCount: base.totalCount,
      totalPages: base.totalPages,
      totals: StockSummaryTotals.fromJson(
        json['totals'] as Map<String, dynamic>,
      ),
    );
  }

  final StockSummaryTotals totals;

  Map<String, dynamic> toJson() => {
    'items': items.map((e) => e.toJson()).toList(),
    'page': page,
    'pageSize': pageSize,
    'totalCount': totalCount,
    'totalPages': totalPages,
    'totals': totals.toJson(),
  };
}

@JsonSerializable(createFactory: false)
class StockSummaryParams extends PaginationParams {
  const StockSummaryParams({
    required String super.fromDate,
    required String super.toDate,
    super.page,
    super.pageSize,
    this.itemKind,
    this.keyword,
    this.onlyMoved,
  });

  final InventoryItemKind? itemKind;
  final String? keyword;

  /// `true` = ẩn mặt hàng không có bút toán nào trong kỳ (chỉ có tồn đầu kỳ).
  final bool? onlyMoved;

  @override
  Map<String, dynamic> toJson() => _$StockSummaryParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class StockSearchParams extends PaginationParams {
  const StockSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.itemKind,
    this.keyword,
    this.hasStock,
    this.orderBy,
  });

  final InventoryItemKind? itemKind;

  /// Khớp mã kho / mã hàng / tên.
  final String? keyword;

  /// `true` = tồn khác 0 (kể cả âm), `false` = đã về 0.
  final bool? hasStock;

  /// [InventoryStockOrderBy] dạng `field` hoặc `field:asc|desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$StockSearchParamsToJson(this);
}

/// Cột sắp xếp sổ cái. `orderBy` nhận `field` hoặc `field:asc|desc` nên gửi dạng chuỗi.
@JsonEnum(alwaysCreate: true)
enum LedgerOrderBy { crCode, docType }

/// Một dòng sổ cái. `qtyDelta` dương là nhập, âm là xuất; `balanceQtyAfter`/`avgCostAfter`
/// là số dư ngay sau giao dịch đó. Thứ tự ghi thật đọc theo `seq`, không phải `id`.
@JsonSerializable()
class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.seq,
    required this.createdAt,
    required this.qtyDelta,
    required this.unitCost,
    required this.balanceQtyAfter,
    required this.avgCostAfter,
    required this.valueDelta,
    required this.documentId,
    required this.docCode,
    required this.docType,
    this.reason,
    this.productionUnitId,
    this.unitCode,
    this.orderId,
    this.orderCode,
    this.supplierId,
    this.supplierCode,
    this.supplierName,
    this.supplierDocNo,
    this.attachmentKey,
    this.createdByName,
    this.reversalOfDocCode,
    this.reversedByDocCode,
  });

  factory LedgerEntry.fromJson(Map<String, dynamic> json) =>
      _$LedgerEntryFromJson(json);

  final String id;
  final int seq;
  final String createdAt;
  final int qtyDelta;
  final Money unitCost;
  final int balanceQtyAfter;
  final Money avgCostAfter;

  /// Giá trị tồn đổi mà không kèm số lượng — chỉ khác 0 ở bút toán điều chỉnh giá (và phiếu
  /// đảo của nó).
  final Money valueDelta;
  final String documentId;
  final String docCode;
  @JsonKey(unknownEnumValue: InventoryDocType.unknown)
  final InventoryDocType docType;
  final String? reason;

  /// Chỉ có ở phiếu xuất phôi và backflush — chiếc sản xuất mà bút toán này cấp cho.
  final String? productionUnitId;
  final String? unitCode;

  /// Đơn hàng của phiếu (xuất phôi, backflush, hoàn kho huỷ đơn, phiếu đảo của chúng).
  final String? orderId;
  final String? orderCode;

  /// Nguồn hàng của phiếu nhập; phiếu loại khác để `null`. `supplierName` là snapshot lúc lập
  /// phiếu; `supplierId`/`supplierCode` chỉ có ở phiếu chọn NCC từ danh mục.
  final String? supplierId;
  final String? supplierCode;
  final String? supplierName;
  final String? supplierDocNo;

  /// URL đầy đủ của chứng từ, không phải khoá S3.
  final String? attachmentKey;

  /// Người ghi bút toán.
  final String? createdByName;

  /// Bút toán thuộc phiếu đảo: mã phiếu gốc bị đảo.
  final String? reversalOfDocCode;

  /// Phiếu của bút toán này đã bị đảo: mã phiếu đảo.
  final String? reversedByDocCode;

  Map<String, dynamic> toJson() => _$LedgerEntryToJson(this);
}

/// Tổng của **cả kỳ** cho một mặt hàng — không phụ thuộc trang hay bộ lọc loại nghiệp vụ, nên
/// đối chiếu được với dòng Nhập – Xuất – Tồn.
///
/// `openingQty`/`closingQty` là số dư sổ cái **chụp sẵn**, nên
/// `openingQty + inQty − outQty = closingQty` là một phép kiểm thật.
@JsonSerializable()
class LedgerPeriodTotals {
  const LedgerPeriodTotals({
    required this.openingQty,
    required this.inQty,
    required this.outQty,
    required this.closingQty,
    required this.entryCount,
  });

  factory LedgerPeriodTotals.fromJson(Map<String, dynamic> json) =>
      _$LedgerPeriodTotalsFromJson(json);

  final int openingQty;
  final int inQty;
  final int outQty;
  final int closingQty;
  final int entryCount;

  Map<String, dynamic> toJson() => _$LedgerPeriodTotalsToJson(this);
}

/// Một trang sổ cái kèm tổng của cả kỳ.
class LedgerPage extends PaginatedData<LedgerEntry> {
  const LedgerPage({
    required super.items,
    required super.page,
    required super.pageSize,
    required super.totalCount,
    required super.totalPages,
    required this.periodTotals,
  });

  factory LedgerPage.fromJson(Map<String, dynamic> json) {
    final base = PaginatedData.fromJson(json, LedgerEntry.fromJson);
    return LedgerPage(
      items: base.items,
      page: base.page,
      pageSize: base.pageSize,
      totalCount: base.totalCount,
      totalPages: base.totalPages,
      periodTotals: LedgerPeriodTotals.fromJson(
        json['periodTotals'] as Map<String, dynamic>,
      ),
    );
  }

  final LedgerPeriodTotals periodTotals;

  Map<String, dynamic> toJson() => {
    'items': items.map((e) => e.toJson()).toList(),
    'page': page,
    'pageSize': pageSize,
    'totalCount': totalCount,
    'totalPages': totalPages,
    'periodTotals': periodTotals.toJson(),
  };
}

/// `itemKind` + `itemId` là bắt buộc — không có "sổ cái cả xưởng". `fromDate`/`toDate` phải là
/// **đúng cặp mốc** màn Nhập – Xuất – Tồn đang dùng thì tổng kỳ mới đối chiếu được.
@JsonSerializable(createFactory: false)
class LedgerSearchParams extends PaginationParams {
  const LedgerSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    required this.itemKind,
    required this.itemId,
    this.docType,
    this.keyword,
    this.orderBy,
  });

  final InventoryItemKind itemKind;
  final String itemId;
  final InventoryDocType? docType;

  /// Tìm trên toàn bộ sổ của mặt hàng: mã phiếu, mã đơn, mã chiếc, NCC, số chứng từ NCC.
  final String? keyword;

  /// [LedgerOrderBy] dạng `field` hoặc `field:asc|desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$LedgerSearchParamsToJson(this);
}

/// Chi tiết đi kèm lỗi `insufficient_stock` (payload của 422). `reserved`/`available` chỉ có ở
/// đường xuất qua engine; xuất phôi theo chiếc chỉ báo `onHand`.
@JsonSerializable()
class InsufficientStockDetail {
  const InsufficientStockDetail({
    required this.itemKind,
    required this.itemId,
    required this.requested,
    required this.onHand,
    this.reserved,
    this.available,
  });

  factory InsufficientStockDetail.fromJson(Map<String, dynamic> json) =>
      _$InsufficientStockDetailFromJson(json);

  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;
  final int requested;
  final int onHand;
  final int? reserved;
  final int? available;

  Map<String, dynamic> toJson() => _$InsufficientStockDetailToJson(this);
}

/// Đảo một phiếu đã ghi sổ — lý do bắt buộc.
@JsonSerializable(createFactory: false)
class ReverseStockDocumentInput {
  const ReverseStockDocumentInput({required this.reason});

  final String reason;

  Map<String, dynamic> toJson() => _$ReverseStockDocumentInputToJson(this);
}

/// Vấn đề toàn vẹn của một mặt hàng (chỉ báo, không tự sửa):
/// - `chainBreak`: số dư chụp sẵn ≠ số dư bút toán trước + biến động
/// - `balanceMismatch`: số dư hiện tại ≠ tổng mọi biến động
/// - `negativeBalance`: số dư âm
/// - `overReserved`: đã giữ chỗ nhiều hơn tồn
@JsonEnum(alwaysCreate: true)
enum StockReconciliationIssueKind {
  @JsonValue('chain_break')
  chainBreak,
  @JsonValue('balance_mismatch')
  balanceMismatch,
  @JsonValue('negative_balance')
  negativeBalance,
  @JsonValue('over_reserved')
  overReserved,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class StockReconciliationItem {
  const StockReconciliationItem({
    required this.itemKind,
    required this.itemId,
    this.sku,
    this.name,
    this.variantName,
    required this.issues,
    required this.ledgerBalance,
    required this.calculatedBalance,
    required this.reservedQty,
    required this.entryCount,
    this.firstBreakDocCode,
    this.firstBreakAt,
  });

  factory StockReconciliationItem.fromJson(Map<String, dynamic> json) =>
      _$StockReconciliationItemFromJson(json);

  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;
  final String? sku;
  final String? name;
  final String? variantName;
  @JsonKey(unknownEnumValue: StockReconciliationIssueKind.unknown)
  final List<StockReconciliationIssueKind> issues;

  /// Số dư chụp sẵn sau bút toán cuối.
  final int ledgerBalance;

  /// Tổng mọi biến động — số dư phải bằng con số này.
  final int calculatedBalance;
  final int reservedQty;
  final int entryCount;

  /// Bút toán đầu tiên làm đứt chuỗi số dư — chỗ bắt đầu điều tra.
  final String? firstBreakDocCode;
  final String? firstBreakAt;

  Map<String, dynamic> toJson() => _$StockReconciliationItemToJson(this);
}

@JsonSerializable()
class StockReconciliationReport {
  const StockReconciliationReport({
    required this.checkedAt,
    required this.itemCount,
    required this.items,
  });

  factory StockReconciliationReport.fromJson(Map<String, dynamic> json) =>
      _$StockReconciliationReportFromJson(json);

  final String checkedAt;

  /// Số mặt hàng đã soát (có sổ cái hoặc có giữ chỗ).
  final int itemCount;
  final List<StockReconciliationItem> items;

  Map<String, dynamic> toJson() => _$StockReconciliationReportToJson(this);
}

/// Mã phiếu cấp ngay lúc lập để dán lên lô hàng, VD `NK-HN-2608-0012`.
@JsonSerializable()
class InventoryDocumentRef {
  const InventoryDocumentRef({required this.documentId, required this.docCode});

  factory InventoryDocumentRef.fromJson(Map<String, dynamic> json) =>
      _$InventoryDocumentRefFromJson(json);

  final String documentId;
  final String docCode;

  Map<String, dynamic> toJson() => _$InventoryDocumentRefToJson(this);
}

/// Dòng phiếu nhập là [StockDocumentLine] nhìn từ đường `receipt-drafts`.
typedef ReceiptDraftLine = StockDocumentLine;

@JsonSerializable(createFactory: false)
class ReceiptDraftLineInput {
  const ReceiptDraftLineInput({
    required this.itemKind,
    required this.itemId,
    required this.qty,
    required this.unitCost,
  });

  final InventoryItemKind itemKind;
  final String itemId;
  final int qty;

  /// Giá thật trên hoá đơn — đi thẳng vào phép bình quân gia quyền.
  final Money unitCost;

  Map<String, dynamic> toJson() => _$ReceiptDraftLineInputToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateReceiptDraftInput {
  const CreateReceiptDraftInput({
    this.reason,
    this.supplierId,
    this.supplierName,
    this.supplierDocNo,
    this.attachmentKey,
    required this.lines,
  });

  final String? reason;

  /// NCC trong danh mục — nguồn chính. Có thì BE tự đọc NCC (cùng xưởng, đang dùng) và chụp tên
  /// làm snapshot; `supplierName` gửi kèm bị bỏ qua. Bỏ trống được (hoàn phôi dư, nhập nội bộ).
  final String? supplierId;

  /// Chỉ còn cho client cũ chưa chọn theo danh mục.
  final String? supplierName;
  final String? supplierDocNo;

  /// URL đầy đủ của ảnh/scan chứng từ (không phải khoá S3).
  final String? attachmentKey;
  final List<ReceiptDraftLineInput> lines;

  Map<String, dynamic> toJson() => _$CreateReceiptDraftInputToJson(this);
}

/// Cột sắp xếp phiếu kho. `orderBy` nhận `field` hoặc `field:asc|desc` nên gửi dạng chuỗi.
@JsonEnum(alwaysCreate: true)
enum ReceiptDraftOrderBy { docCode, postedAt, createdAt, updatedAt }

@JsonSerializable(createFactory: false)
class ReceiptDraftSearchParams extends PaginationParams {
  const ReceiptDraftSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.isPosted,
    this.docCodes,
    this.docType,
    this.keyword,
    this.orderBy,
  });

  /// `true` = đã ghi sổ, `false` = còn chờ đếm.
  final bool? isPosted;

  /// Khớp chính xác theo danh sách mã phiếu — xem [StockDocumentSearchParams.docCodes].
  final List<String>? docCodes;

  /// Chỉ nhận [InventoryDocType.goodsReceipt].
  final InventoryDocType? docType;

  /// Mã phiếu / diễn giải.
  final String? keyword;

  /// [ReceiptDraftOrderBy] dạng `field` hoặc `field:asc|desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$ReceiptDraftSearchParamsToJson(this);
}

/// Một phiếu kho. BE trả **cùng một DTO cho mọi loại phiếu**, nên ba trường phân loại chiều ra
/// đều nullable: `null` ở phiếu không rút hàng khỏi kho (phiếu nhập).
///
/// `postedAt = null` là còn nháp; có giá trị nghĩa là đã ghi sổ, không sửa được nữa.
@JsonSerializable()
class StockDocument {
  const StockDocument({
    required this.id,
    required this.docCode,
    required this.docType,
    this.reason,
    this.attachmentKey,
    this.postedAt,
    this.issuePurpose,
    this.disposalKind,
    this.reworkUnitId,
    this.createdBy,
    this.createdByName,
    this.postedBy,
    this.postedByName,
    this.cancelledBy,
    this.cancelledByName,
    this.cancelledAt,
    this.supplierId,
    this.supplierCode,
    this.supplierName,
    this.supplierDocNo,
    this.totalQty,
    this.lineCount,
    this.orderId,
    this.orderCode,
    this.reversalOfDocumentId,
    this.reversalOfDocCode,
    this.reversedByDocumentId,
    this.reversedByDocCode,
    required this.createdAt,
    this.updatedAt,
  });

  factory StockDocument.fromJson(Map<String, dynamic> json) =>
      _$StockDocumentFromJson(json);

  final String id;
  final String docCode;
  @JsonKey(unknownEnumValue: InventoryDocType.unknown)
  final InventoryDocType docType;
  final String? reason;

  /// URL đầy đủ của chứng từ, không phải khoá S3.
  final String? attachmentKey;
  final String? postedAt;

  /// Chỉ phiếu xuất mới có.
  @JsonKey(unknownEnumValue: StockIssuePurpose.unknown)
  final StockIssuePurpose? issuePurpose;

  /// Chỉ phiếu huỷ mới có, và chỉ `rework` mới kèm `reworkUnitId`.
  @JsonKey(unknownEnumValue: DisposalKind.unknown)
  final DisposalKind? disposalKind;
  final String? reworkUnitId;
  final String? createdBy;
  final String? createdByName;

  /// Người ghi sổ (duyệt). Phiếu ghi sổ ngay lúc lập thì trùng người lập.
  final String? postedBy;
  final String? postedByName;

  /// Chỉ nháp đã huỷ mới có.
  final String? cancelledBy;
  final String? cancelledByName;
  final String? cancelledAt;

  /// Chỉ phiếu nhập: NCC và số chứng từ của họ. `supplierName` là snapshot lúc lập;
  /// `supplierCode` đọc từ danh mục.
  final String? supplierId;
  final String? supplierCode;
  final String? supplierName;
  final String? supplierDocNo;

  /// Tổng số lượng trên mọi dòng phiếu (giá trị tuyệt đối — chiều đọc theo `docType`).
  final int? totalQty;
  final int? lineCount;

  /// Đơn hàng phiếu phục vụ — xuất phôi, backflush, hoàn kho huỷ đơn.
  final String? orderId;
  final String? orderCode;

  /// Phiếu đảo: phiếu gốc mà nó đảo.
  final String? reversalOfDocumentId;
  final String? reversalOfDocCode;

  /// Phiếu gốc đã bị đảo: phiếu đảo của nó. Có giá trị thì không đảo lần nữa được.
  final String? reversedByDocumentId;
  final String? reversedByDocCode;
  final String createdAt;
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$StockDocumentToJson(this);
}

/// Phiếu nhập chính là [StockDocument] nhìn từ đường `receipt-drafts`.
typedef ReceiptDraft = StockDocument;

typedef StockDocumentOrderBy = ReceiptDraftOrderBy;

/// Tra cứu **mọi** phiếu kho. `docType`/`issuePurpose` gõ sai trả 400 kèm danh sách giá trị
/// hợp lệ, không im lặng bỏ qua bộ lọc.
@JsonSerializable(createFactory: false)
class StockDocumentSearchParams extends PaginationParams {
  const StockDocumentSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.docType,
    this.docCodes,
    this.issuePurpose,
    this.isPosted,
    this.orderId,
    this.keyword,
    this.orderBy,
  });

  final InventoryDocType? docType;

  /// Lọc theo **danh sách mã phiếu**, khớp chính xác (không phân biệt hoa thường). Quá trần
  /// số mã thì BE trả 400 — tìm gần đúng thì dùng `keyword`.
  final List<String>? docCodes;
  final StockIssuePurpose? issuePurpose;

  /// `true` = đã ghi sổ, `false` = còn nháp.
  final bool? isPosted;
  final String? orderId;

  /// Mã phiếu / diễn giải.
  final String? keyword;

  /// [StockDocumentOrderBy] dạng `field` hoặc `field:asc|desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$StockDocumentSearchParamsToJson(this);
}

/// `id` của dòng chính là `lineId` phải gửi lại khi kiểm đếm phiếu nhập.
@JsonSerializable()
class StockDocumentLine {
  const StockDocumentLine({
    required this.id,
    required this.itemKind,
    required this.itemId,
    required this.sku,
    required this.name,
    this.variantName,
    this.uom,
    required this.qty,
    required this.unitCost,
    this.prevUnitCost,
    this.unitCode,
  });

  factory StockDocumentLine.fromJson(Map<String, dynamic> json) =>
      _$StockDocumentLineFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;
  final String sku;
  final String name;
  final String? variantName;
  final String? uom;
  final int qty;
  final Money unitCost;

  /// Phiếu điều chỉnh giá: giá bình quân trước phiếu (`unitCost` là giá mới, `qty` là tồn lúc đó).
  final Money? prevUnitCost;

  /// Có với phiếu xuất phôi cho sản xuất (mỗi dòng đúng một chiếc), dùng in lại tem `U:`.
  final String? unitCode;

  Map<String, dynamic> toJson() => _$StockDocumentLineToJson(this);
}

@JsonSerializable()
class ReceiptDiscrepancy {
  const ReceiptDiscrepancy({
    required this.id,
    required this.itemKind,
    required this.itemId,
    required this.sku,
    required this.name,
    required this.kind,
    required this.qty,
    this.note,
    required this.createdAt,
  });

  factory ReceiptDiscrepancy.fromJson(Map<String, dynamic> json) =>
      _$ReceiptDiscrepancyFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;
  final String sku;
  final String name;
  @JsonKey(unknownEnumValue: InventoryDiscrepancyKind.unknown)
  final InventoryDiscrepancyKind kind;
  final int qty;
  final String? note;
  final String createdAt;

  Map<String, dynamic> toJson() => _$ReceiptDiscrepancyToJson(this);
}

/// Nội dung một phiếu kho (mọi loại): đầu phiếu, dòng hàng, biên bản lệch.
///
/// `discrepancies` chỉ có nội dung ở phiếu hàng vào kho; loại khác trả mảng rỗng.
@JsonSerializable()
class StockDocumentDetail {
  const StockDocumentDetail({
    required this.document,
    required this.lines,
    required this.discrepancies,
  });

  factory StockDocumentDetail.fromJson(Map<String, dynamic> json) =>
      _$StockDocumentDetailFromJson(json);

  final StockDocument document;
  final List<StockDocumentLine> lines;
  final List<ReceiptDiscrepancy> discrepancies;

  Map<String, dynamic> toJson() => _$StockDocumentDetailToJson(this);
}

@JsonSerializable(createFactory: false)
class PostReceiptLineInput {
  const PostReceiptLineInput({required this.lineId, required this.receivedQty});

  final String lineId;
  final int receivedQty;

  Map<String, dynamic> toJson() => _$PostReceiptLineInputToJson(this);
}

@JsonSerializable(createFactory: false)
class PostReceiptDiscrepancyInput {
  const PostReceiptDiscrepancyInput({
    required this.itemKind,
    required this.itemId,
    required this.kind,
    required this.qty,
    this.note,
  });

  final InventoryItemKind itemKind;
  final String itemId;
  final InventoryDiscrepancyKind kind;
  final int qty;
  final String? note;

  Map<String, dynamic> toJson() => _$PostReceiptDiscrepancyInputToJson(this);
}

/// Ghi sổ phiếu nhập. Ba luật BE bắt buộc:
/// 1. Phải gửi **đủ mọi dòng** — không nhận được gì thì gửi `receivedQty: 0`.
/// 2. Thừa không vào kho: số ghi sổ là phần nhỏ hơn giữa thực nhận và dự kiến.
/// 3. Lệch bao nhiêu cũng phải có biên bản, thiếu hay thừa đều vậy.
@JsonSerializable(createFactory: false)
class PostReceiptDraftInput {
  const PostReceiptDraftInput({required this.lines, this.discrepancies});

  final List<PostReceiptLineInput> lines;
  final List<PostReceiptDiscrepancyInput>? discrepancies;

  Map<String, dynamic> toJson() => _$PostReceiptDraftInputToJson(this);
}

@JsonSerializable(createFactory: false)
class StockIssueLineInput {
  const StockIssueLineInput({
    required this.itemKind,
    required this.itemId,
    required this.qty,
  });

  final InventoryItemKind itemKind;
  final String itemId;
  final int qty;

  Map<String, dynamic> toJson() => _$StockIssueLineInputToJson(this);
}

/// Xuất kho lấy giá bình quân hiện tại nên không có `unitCost`. `reason` và `issuePurpose`
/// bắt buộc — thiếu `issuePurpose` là 400 `issue_purpose_required`.
@JsonSerializable(createFactory: false)
class CreateStockIssueInput {
  const CreateStockIssueInput({
    required this.reason,
    required this.issuePurpose,
    required this.lines,
  });

  final String reason;
  final StockIssuePurpose issuePurpose;
  final List<StockIssueLineInput> lines;

  Map<String, dynamic> toJson() => _$CreateStockIssueInputToJson(this);
}

@JsonSerializable(createFactory: false)
class CostAdjustmentLineInput {
  const CostAdjustmentLineInput({
    required this.itemKind,
    required this.itemId,
    required this.unitCost,
  });

  final InventoryItemKind itemKind;
  final String itemId;

  /// Giá bình quân mới, theo đơn vị nhỏ nhất của tiền xưởng. Áp cho toàn bộ số đang tồn.
  final Money unitCost;

  Map<String, dynamic> toJson() => _$CostAdjustmentLineInputToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateCostAdjustmentInput {
  const CreateCostAdjustmentInput({required this.reason, required this.lines});

  final String reason;
  final List<CostAdjustmentLineInput> lines;

  Map<String, dynamic> toJson() => _$CreateCostAdjustmentInputToJson(this);
}

/// Huỷ / hao hụt. `reworkUnitId` **bắt buộc** khi `disposalKind = rework`
/// (400 `rework_unit_required`) và **cấm gửi** khi `warehouseLoss` (400 `rework_unit_not_allowed`).
@JsonSerializable(createFactory: false)
class CreateDisposalInput {
  const CreateDisposalInput({
    required this.reason,
    required this.disposalKind,
    this.reworkUnitId,
    required this.lines,
  });

  final String reason;
  final DisposalKind disposalKind;
  final String? reworkUnitId;
  final List<StockIssueLineInput> lines;

  Map<String, dynamic> toJson() => _$CreateDisposalInputToJson(this);
}

// ───────────────────────────── Xuất dữ liệu phiếu kho ─────────────────────────────

/// Một bút toán sổ cái trong file xuất — **nguồn giống hệt bảng Nhập Xuất Tồn**, nên cộng các
/// dòng theo mặt hàng phải ra đúng cột nhập/xuất của bảng tổng.
@JsonSerializable()
class StockExportDetailRow {
  const StockExportDetailRow({
    required this.occurredAt,
    required this.docCode,
    required this.docType,
    this.issuePurpose,
    this.disposalKind,
    this.reason,
    this.supplierCode,
    this.supplierName,
    this.supplierDocNo,
    this.attachmentUrl,
    required this.itemKind,
    required this.itemId,
    required this.sku,
    required this.name,
    this.variantName,
    this.uom,
    required this.qtyIn,
    required this.qtyOut,
    required this.balanceAfter,
    required this.unitCost,
    required this.amount,
    this.createdByName,
    required this.docCreatedAt,
    this.postedByName,
  });

  factory StockExportDetailRow.fromJson(Map<String, dynamic> json) =>
      _$StockExportDetailRowFromJson(json);

  final String occurredAt;
  final String docCode;
  @JsonKey(unknownEnumValue: InventoryDocType.unknown)
  final InventoryDocType docType;
  @JsonKey(unknownEnumValue: StockIssuePurpose.unknown)
  final StockIssuePurpose? issuePurpose;
  @JsonKey(unknownEnumValue: DisposalKind.unknown)
  final DisposalKind? disposalKind;
  final String? reason;

  /// Mã NCC trong danh mục (phiếu cũ không gắn NCC thì `null`); tên là snapshot trên phiếu.
  final String? supplierCode;
  final String? supplierName;
  final String? supplierDocNo;
  final String? attachmentUrl;
  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;
  final String sku;
  final String name;
  final String? variantName;
  final String? uom;
  final int qtyIn;
  final int qtyOut;

  /// Tồn của mặt hàng ngay sau bút toán này — sổ cái chụp sẵn.
  final int balanceAfter;
  final Money unitCost;
  final Money amount;
  final String? createdByName;
  final String docCreatedAt;
  final String? postedByName;

  Map<String, dynamic> toJson() => _$StockExportDetailRowToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum StockExportIssueKind {
  @JsonValue('receipt_discrepancy')
  receiptDiscrepancy,
  @JsonValue('draft_cancelled')
  draftCancelled,
  @JsonValue('__unknown__')
  unknown,
}

/// Sai lệch không nằm trong sổ cái: chênh lệch lúc kiểm đếm hàng nhập, phiếu nháp bị huỷ.
@JsonSerializable()
class StockExportIssueRow {
  const StockExportIssueRow({
    required this.kind,
    required this.occurredAt,
    required this.docCode,
    this.detail,
    this.sku,
    this.name,
    this.qty,
    this.note,
    this.createdByName,
    this.actionByName,
  });

  factory StockExportIssueRow.fromJson(Map<String, dynamic> json) =>
      _$StockExportIssueRowFromJson(json);

  @JsonKey(unknownEnumValue: StockExportIssueKind.unknown)
  final StockExportIssueKind kind;
  final String occurredAt;
  final String docCode;

  /// Loại chênh lệch kiểm đếm (`shortage`…); trống với phiếu nháp bị huỷ.
  @JsonKey(unknownEnumValue: InventoryDiscrepancyKind.unknown)
  final InventoryDiscrepancyKind? detail;
  final String? sku;
  final String? name;
  final int? qty;
  final String? note;
  final String? createdByName;

  /// Người ghi sổ (với chênh lệch kiểm đếm) hoặc người huỷ (với phiếu nháp).
  final String? actionByName;

  Map<String, dynamic> toJson() => _$StockExportIssueRowToJson(this);
}

/// Một dòng của luồng NDJSON xuất phiếu kho:
/// `meta` → `summary` → nhiều `detail` → `issues` → `done` (hoặc `error`).
sealed class StockExportChunk {
  const StockExportChunk();

  factory StockExportChunk.fromJson(Map<String, dynamic> json) {
    return switch (json['type']) {
      'meta' => StockExportMetaChunk.fromJson(json),
      'summary' => StockExportSummaryChunk.fromJson(json),
      'detail' => StockExportDetailChunk.fromJson(json),
      'issues' => StockExportIssuesChunk.fromJson(json),
      'error' => StockExportErrorChunk.fromJson(json),
      'done' => const StockExportDoneChunk(),
      _ => StockExportUnknownChunk(json),
    };
  }

  Map<String, dynamic> toJson();
}

@JsonSerializable()
class StockExportMetaChunk extends StockExportChunk {
  const StockExportMetaChunk({required this.totalEntries});

  factory StockExportMetaChunk.fromJson(Map<String, dynamic> json) =>
      _$StockExportMetaChunkFromJson(json);

  final int totalEntries;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'meta',
    ..._$StockExportMetaChunkToJson(this),
  };
}

@JsonSerializable()
class StockExportSummaryChunk extends StockExportChunk {
  const StockExportSummaryChunk({required this.rows});

  factory StockExportSummaryChunk.fromJson(Map<String, dynamic> json) =>
      _$StockExportSummaryChunkFromJson(json);

  final List<StockSummaryRow> rows;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'summary',
    ..._$StockExportSummaryChunkToJson(this),
  };
}

@JsonSerializable()
class StockExportDetailChunk extends StockExportChunk {
  const StockExportDetailChunk({required this.rows});

  factory StockExportDetailChunk.fromJson(Map<String, dynamic> json) =>
      _$StockExportDetailChunkFromJson(json);

  final List<StockExportDetailRow> rows;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'detail',
    ..._$StockExportDetailChunkToJson(this),
  };
}

@JsonSerializable()
class StockExportIssuesChunk extends StockExportChunk {
  const StockExportIssuesChunk({required this.rows});

  factory StockExportIssuesChunk.fromJson(Map<String, dynamic> json) =>
      _$StockExportIssuesChunkFromJson(json);

  final List<StockExportIssueRow> rows;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'issues',
    ..._$StockExportIssuesChunkToJson(this),
  };
}

@JsonSerializable()
class StockExportErrorChunk extends StockExportChunk {
  const StockExportErrorChunk({required this.message});

  factory StockExportErrorChunk.fromJson(Map<String, dynamic> json) =>
      _$StockExportErrorChunkFromJson(json);

  final String message;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'error',
    ..._$StockExportErrorChunkToJson(this),
  };
}

class StockExportDoneChunk extends StockExportChunk {
  const StockExportDoneChunk();

  @override
  Map<String, dynamic> toJson() => {'type': 'done'};
}

/// Dòng có `type` app chưa biết — giữ nguyên JSON, không throw.
class StockExportUnknownChunk extends StockExportChunk {
  const StockExportUnknownChunk(this.raw);

  final Map<String, dynamic> raw;

  @override
  Map<String, dynamic> toJson() => raw;
}
