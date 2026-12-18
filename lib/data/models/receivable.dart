// Port từ shared/types/receivable.ts.
//
// Công nợ khách theo xưởng — sổ chỉ thêm. `amount` có dấu: dương là khách nợ thêm, âm là giảm
// nợ. Số dư dương = khách còn nợ xưởng, âm = xưởng đang nợ khách.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'receivable.g.dart';

@JsonEnum(alwaysCreate: true)
enum ReceivableEntryType {
  @JsonValue('opening_balance')
  openingBalance,
  @JsonValue('item_charge')
  itemCharge,
  @JsonValue('item_uncharge')
  itemUncharge,
  @JsonValue('item_refund')
  itemRefund,
  payment,
  payout,
  adjustment,
  @JsonValue('__unknown__')
  unknown,
}

/// Loại kế toán ghi tay; dòng đơn do hệ thống tự ghi.
@JsonEnum(alwaysCreate: true)
enum ReceivableManualEntryType {
  @JsonValue('opening_balance')
  openingBalance,
  payment,
  payout,
  adjustment,
}

/// Bộ lọc số dư của bảng công nợ: `debt` khách còn nợ; `credit` xưởng cần trả khách.
@JsonEnum(alwaysCreate: true)
enum ReceivableListParamsBalance { debt, credit, all }

/// Một khách trong bảng công nợ của xưởng. Tổng các khoản tính trong khoảng ngày đang xem; số
/// dư tính đến cuối khoảng.
@JsonSerializable()
class ReceivableSellerRow {
  const ReceivableSellerRow({
    required this.sellerId,
    required this.sellerName,
    this.sellerEmail,
    required this.openingBalance,
    required this.charged,
    required this.refunded,
    required this.paid,
    required this.paidOut,
    required this.adjusted,
    required this.closingBalance,
    this.lastEntryOn,
  });

  factory ReceivableSellerRow.fromJson(Map<String, dynamic> json) =>
      _$ReceivableSellerRowFromJson(json);

  final String sellerId;
  final String sellerName;
  final String? sellerEmail;
  final Money openingBalance;
  final Money charged;
  final Money refunded;
  final Money paid;

  /// Xưởng đã chuyển trả khách trong kỳ.
  final Money paidOut;
  final Money adjusted;
  final Money closingBalance;
  final String? lastEntryOn;

  Map<String, dynamic> toJson() => _$ReceivableSellerRowToJson(this);
}

@JsonSerializable(createFactory: false)
class ReceivableListParams {
  const ReceivableListParams({
    this.fromDate,
    this.toDate,
    this.keyword,
    this.balance,
    this.page,
    this.pageSize,
  });

  /// Ngày dạng `YYYY-MM-DD`.
  final String? fromDate;

  /// Ngày dạng `YYYY-MM-DD`.
  final String? toDate;
  final String? keyword;
  final ReceivableListParamsBalance? balance;
  final int? page;
  final int? pageSize;

  Map<String, dynamic> toJson() => _$ReceivableListParamsToJson(this);
}

@JsonSerializable()
class ReceivableListTotals {
  const ReceivableListTotals({
    required this.openingBalance,
    required this.charged,
    required this.refunded,
    required this.paid,
    required this.receivable,
    required this.payable,
  });

  factory ReceivableListTotals.fromJson(Map<String, dynamic> json) =>
      _$ReceivableListTotalsFromJson(json);

  final Money openingBalance;
  final Money charged;
  final Money refunded;
  final Money paid;

  /// Tổng số dư dương — khách còn nợ xưởng.
  final Money receivable;

  /// Tổng số dư âm (đổi dấu) — xưởng cần trả khách.
  final Money payable;

  Map<String, dynamic> toJson() => _$ReceivableListTotalsToJson(this);
}

/// Trang bảng công nợ (`PaginatedData<ReceivableSellerRow>`) kèm tổng.
@JsonSerializable()
class ReceivableList {
  const ReceivableList({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.totalPages,
    required this.totals,
  });

  factory ReceivableList.fromJson(Map<String, dynamic> json) =>
      _$ReceivableListFromJson(json);

  final List<ReceivableSellerRow> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final int totalPages;
  final ReceivableListTotals totals;

  bool get hasNextPage => page < totalPages;

  Map<String, dynamic> toJson() => _$ReceivableListToJson(this);
}

@JsonSerializable()
class ReceivableEntry {
  const ReceivableEntry({
    required this.id,
    required this.entryType,
    required this.amount,
    required this.balanceAfter,
    required this.occurredOn,
    this.orderId,
    this.orderCode,
    this.itemCode,
    this.productName,
    this.variantSku,
    this.quantity,
    this.note,
    this.createdByName,
    required this.createdAt,
  });

  factory ReceivableEntry.fromJson(Map<String, dynamic> json) =>
      _$ReceivableEntryFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: ReceivableEntryType.unknown)
  final ReceivableEntryType entryType;

  /// Có dấu: dương là khách nợ thêm, âm là giảm nợ.
  final Money amount;

  /// Số dư ngay sau dòng này — theo thứ tự ngày rồi thời điểm ghi.
  final Money balanceAfter;
  final String occurredOn;
  final String? orderId;
  final String? orderCode;
  final String? itemCode;
  final String? productName;
  final String? variantSku;
  final int? quantity;
  final String? note;
  final String? createdByName;
  final String createdAt;

  Map<String, dynamic> toJson() => _$ReceivableEntryToJson(this);
}

@JsonSerializable(createFactory: false)
class ReceivableEntryParams {
  const ReceivableEntryParams({
    this.fromDate,
    this.toDate,
    this.page,
    this.pageSize,
  });

  /// Ngày dạng `YYYY-MM-DD`.
  final String? fromDate;

  /// Ngày dạng `YYYY-MM-DD`.
  final String? toDate;
  final int? page;
  final int? pageSize;

  Map<String, dynamic> toJson() => _$ReceivableEntryParamsToJson(this);
}

/// Sổ giao dịch của một khách (`PaginatedData<ReceivableEntry>`) kèm số dư đầu/cuối khoảng.
@JsonSerializable()
class ReceivableStatement {
  const ReceivableStatement({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.totalPages,
    required this.sellerId,
    required this.sellerName,
    required this.openingBalance,
    required this.increase,
    required this.decrease,
    required this.closingBalance,
    required this.hasOpeningEntry,
  });

  factory ReceivableStatement.fromJson(Map<String, dynamic> json) =>
      _$ReceivableStatementFromJson(json);

  final List<ReceivableEntry> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final int totalPages;
  final String sellerId;
  final String sellerName;

  /// Số dư trước ngày đầu khoảng.
  final Money openingBalance;
  final Money increase;
  final Money decrease;
  final Money closingBalance;
  final bool hasOpeningEntry;

  bool get hasNextPage => page < totalPages;

  Map<String, dynamic> toJson() => _$ReceivableStatementToJson(this);
}
