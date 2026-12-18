// Port từ shared/types/supplier.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'inventory.dart';

part 'supplier.g.dart';

/// Nhà cung cấp của **một xưởng** — danh mục để gắn vào phiếu nhập và truy lịch sử hàng đã nhập.
/// Không phải mua hàng: không đơn đặt, không công nợ, không hạn mức.
///
/// `code` (NCC-000001) do hệ thống cấp, ổn định suốt đời. Đổi `name` **không** đổi phiếu cũ:
/// phiếu giữ snapshot tên lúc lập.
@JsonSerializable()
class Supplier {
  const Supplier({
    required this.id,
    required this.code,
    required this.name,
    this.taxCode,
    this.contactName,
    this.phone,
    this.email,
    this.address,
    this.note,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) =>
      _$SupplierFromJson(json);

  final String id;
  final String code;
  final String name;
  final String? taxCode;
  final String? contactName;
  final String? phone;
  final String? email;
  final String? address;
  final String? note;

  /// Ngừng dùng thì không chọn được cho phiếu mới; lịch sử cũ vẫn đọc đủ.
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$SupplierToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum SupplierOrderBy { code, name, createdAt, updatedAt }

@JsonSerializable(createFactory: false)
class SupplierSearchParams extends SearchParams {
  const SupplierSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    super.keyword,
    super.fields,
    this.orderBy,
    this.isActive,
  });

  // `keyword` (kế thừa) khớp mã NCC, tên, mã số thuế, điện thoại.

  final SupplierOrderBy? orderBy;
  final bool? isActive;

  @override
  Map<String, dynamic> toJson() => _$SupplierSearchParamsToJson(this);
}

/// Trạng thái phiếu nhập trong lịch sử NCC — đọc từ chính phiếu kho.
@JsonEnum(alwaysCreate: true)
enum SupplierReceiptStatus {
  draft,
  posted,
  cancelled,
  reversed,
  @JsonValue('__unknown__')
  unknown,
}

/// Một dòng hàng của một phiếu nhập gắn NCC. Tên NCC và số chứng từ là **snapshot trên phiếu**;
/// phiếu đã ghi sổ là số thực nhận, phiếu nháp là số dự kiến.
@JsonSerializable()
class SupplierReceiptLine {
  const SupplierReceiptLine({
    required this.lineId,
    required this.documentId,
    required this.docCode,
    required this.status,
    required this.occurredAt,
    this.supplierName,
    this.supplierDocNo,
    required this.itemKind,
    required this.itemId,
    required this.sku,
    required this.name,
    this.variantName,
    this.uom,
    required this.qty,
    required this.unitCost,
    required this.amount,
    this.createdByName,
    this.postedByName,
  });

  factory SupplierReceiptLine.fromJson(Map<String, dynamic> json) =>
      _$SupplierReceiptLineFromJson(json);

  final String lineId;
  final String documentId;
  final String docCode;
  @JsonKey(unknownEnumValue: SupplierReceiptStatus.unknown)
  final SupplierReceiptStatus status;

  /// Lúc ghi sổ; phiếu chưa ghi sổ thì là lúc lập.
  final String occurredAt;
  final String? supplierName;
  final String? supplierDocNo;
  @JsonKey(unknownEnumValue: InventoryItemKind.unknown)
  final InventoryItemKind itemKind;
  final String itemId;
  final String sku;
  final String name;
  final String? variantName;
  final String? uom;
  final int qty;
  final Money unitCost;

  /// round(qty × đơn giá) — cùng phép làm tròn của báo cáo Nhập – Xuất – Tồn.
  final Money amount;
  final String? createdByName;
  final String? postedByName;

  Map<String, dynamic> toJson() => _$SupplierReceiptLineToJson(this);
}

/// `fromDate`/`toDate`: mốc ISO, `toDate` KHÔNG bao gồm. Lọc theo thời điểm của dòng.
@JsonSerializable(createFactory: false)
class SupplierReceiptSearchParams extends PaginationParams {
  const SupplierReceiptSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
  });

  @override
  Map<String, dynamic> toJson() => _$SupplierReceiptSearchParamsToJson(this);
}
