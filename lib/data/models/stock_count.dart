// Port từ shared/types/stock-count.ts.
//
// Kiểm kê kho và chốt kỳ khoá sổ. Mở phiên là **khoá tạm xuất nhập cả xưởng** (WH-80): số sổ
// đã chụp rồi mà phiếu vẫn chạy tiếp thì số đếm và số sổ lệch mốc. Mỗi xưởng mỗi lúc chỉ một
// phiên chưa chốt.

import 'package:json_annotation/json_annotation.dart';

import 'inventory.dart';

part 'stock_count.g.dart';

/// BE lưu dạng chuỗi tự do; bốn giá trị đang dùng là `counting`, `review`, `closed`, `cancelled`.
typedef StockCountStatus = String;

/// Một phiên kiểm kê. `remainingLineCount` là số dòng chưa nhập số đếm — khác 0 thì chưa nộp được.
///
/// `adjustmentDocCode` chỉ có sau khi chốt và chỉ khi thật sự có chênh lệch phải ghi sổ.
@JsonSerializable()
class StockCount {
  const StockCount({
    required this.id,
    required this.period,
    this.countFrom,
    this.countTo,
    required this.status,
    this.openedByName,
    required this.openedAt,
    this.approvedByManagerName,
    this.approvedByAccountantName,
    required this.isAwaitingApproval,
    this.closedByName,
    this.closedAt,
    required this.lineCount,
    required this.countedLineCount,
    required this.varianceLineCount,
    required this.remainingLineCount,
    this.adjustmentDocCode,
  });

  factory StockCount.fromJson(Map<String, dynamic> json) =>
      _$StockCountFromJson(json);

  final String id;

  /// Kỳ kế toán `YYYY-MM`, BE suy từ tháng của `countTo`. Nhiều phiên cùng một kỳ là bình thường.
  final String period;

  /// Khoảng ngày đếm. `null` ở phiên lập trước khi có khoảng ngày (2026-09-18).
  final String? countFrom;
  final String? countTo;
  final StockCountStatus status;
  final String? openedByName;
  final String openedAt;

  /// Hai cột chữ ký của thời duyệt kép. Từ 2026-09-18 chỉ cần **một** người xác nhận: phiên mới
  /// để trống cả hai và người chốt đọc ở `closedByName`.
  final String? approvedByManagerName;
  final String? approvedByAccountantName;

  /// Đã nộp, đang chờ xác nhận chốt.
  final bool isAwaitingApproval;
  final String? closedByName;
  final String? closedAt;
  final int lineCount;
  final int countedLineCount;
  final int varianceLineCount;
  final int remainingLineCount;
  final String? adjustmentDocCode;

  Map<String, dynamic> toJson() => _$StockCountToJson(this);
}

/// Một dòng đếm. `bookQty` là số sổ chụp lúc mở phiên, `countedQty` là số đếm được, `variance`
/// là hiệu của hai số đó — `null` khi chưa nhập. Dòng lệch bắt buộc có `varianceReason` trước khi nộp.
@JsonSerializable()
class StockCountLine {
  const StockCountLine({
    required this.id,
    this.productVariantId,
    this.materialId,
    required this.itemKind,
    required this.itemSku,
    required this.itemName,
    this.uom,
    required this.bookQty,
    this.countedQty,
    this.variance,
    this.varianceReason,
  });

  factory StockCountLine.fromJson(Map<String, dynamic> json) =>
      _$StockCountLineFromJson(json);

  final String id;
  final String? productVariantId;
  final String? materialId;
  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemSku;
  final String itemName;
  final String? uom;
  final int bookQty;
  final int? countedQty;
  final int? variance;
  final String? varianceReason;

  Map<String, dynamic> toJson() => _$StockCountLineToJson(this);
}

@JsonSerializable()
class StockCountDetail {
  const StockCountDetail({required this.count, required this.lines});

  factory StockCountDetail.fromJson(Map<String, dynamic> json) =>
      _$StockCountDetailFromJson(json);

  final StockCount count;
  final List<StockCountLine> lines;

  Map<String, dynamic> toJson() => _$StockCountDetailToJson(this);
}

@JsonSerializable(createFactory: false)
class StockCountSearchParams {
  const StockCountSearchParams({this.status, this.limit});

  final StockCountStatus? status;
  final int? limit;

  Map<String, dynamic> toJson() => _$StockCountSearchParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class StockCountDetailParams {
  const StockCountDetailParams({this.onlyVariance});

  /// `true` = chỉ lấy dòng có chênh lệch, dùng cho màn duyệt.
  final bool? onlyVariance;

  Map<String, dynamic> toJson() => _$StockCountDetailParamsToJson(this);
}

/// Một dòng số đếm — dòng nào gửi thì ghi đè dòng đó.
@JsonSerializable(createFactory: false)
class StockCountEntryInput {
  const StockCountEntryInput({
    required this.lineId,
    required this.countedQty,
    this.reason,
  });

  final String lineId;
  final int countedQty;

  /// ≤255 ký tự. Bắt buộc với dòng lệch, nhưng cửa chặn thật nằm ở bước nộp.
  final String? reason;

  Map<String, dynamic> toJson() => _$StockCountEntryInputToJson(this);
}

/// Ghi số đếm theo lô — gửi được nhiều dòng một lần.
@JsonSerializable(createFactory: false)
class StockCountEntriesInput {
  const StockCountEntriesInput({required this.lines});

  final List<StockCountEntryInput> lines;

  Map<String, dynamic> toJson() => _$StockCountEntriesInputToJson(this);
}
