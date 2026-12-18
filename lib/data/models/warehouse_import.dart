// Port từ shared/types/warehouse-import.ts.

import 'package:json_annotation/json_annotation.dart';

part 'warehouse_import.g.dart';

/// Loại phiếu đọc từ file Excel. Chỉ dùng khi gửi lên (field `kind` của form), nên mang sẵn
/// giá trị chuỗi ở [value].
@JsonEnum(alwaysCreate: true, valueField: 'value')
enum WarehouseImportKind {
  receiptDraft('receipt-draft'),
  issue('issue'),
  disposal('disposal');

  const WarehouseImportKind(this.value);

  final String value;
}

@JsonEnum(alwaysCreate: true)
enum WarehouseImportItemKind {
  @JsonValue('product_variant')
  productVariant,
  material,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class WarehouseImportPreviewLine {
  const WarehouseImportPreviewLine({
    required this.rowNumber,
    required this.sku,
    this.quantity,
    this.unitCostMinor,
    required this.itemKind,
    this.itemId,
    this.name,
    this.productId,
    this.productName,
    this.variantLabel,
    this.availableQty,
    required this.errors,
  });

  factory WarehouseImportPreviewLine.fromJson(Map<String, dynamic> json) =>
      _$WarehouseImportPreviewLineFromJson(json);

  final int rowNumber;
  final String sku;
  final int? quantity;

  /// Đơn giá theo đơn vị nhỏ nhất của tiền xưởng, dạng chuỗi số nguyên.
  final String? unitCostMinor;
  @JsonKey(unknownEnumValue: WarehouseImportItemKind.unknown)
  final WarehouseImportItemKind itemKind;
  final String? itemId;
  final String? name;
  final String? productId;
  final String? productName;
  final String? variantLabel;
  final int? availableQty;
  final List<String> errors;

  Map<String, dynamic> toJson() => _$WarehouseImportPreviewLineToJson(this);
}

@JsonSerializable()
class WarehouseImportPreview {
  const WarehouseImportPreview({
    required this.fileName,
    required this.totalRows,
    required this.validRows,
    required this.errorCount,
    required this.fileErrors,
    required this.currencyMinorUnits,
    required this.rows,
  });

  factory WarehouseImportPreview.fromJson(Map<String, dynamic> json) =>
      _$WarehouseImportPreviewFromJson(json);

  final String fileName;
  final int totalRows;
  final int validRows;
  final int errorCount;
  final List<String> fileErrors;
  final int currencyMinorUnits;
  final List<WarehouseImportPreviewLine> rows;

  Map<String, dynamic> toJson() => _$WarehouseImportPreviewToJson(this);
}
