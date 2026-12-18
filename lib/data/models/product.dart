// Port từ shared/types/product.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'category.dart';
import 'gangsheet.dart';
import 'technology.dart';

part 'product.g.dart';

@JsonEnum(alwaysCreate: true)
enum ProductSortField { sku, name, isActive, createdAt, updatedAt }

/// `field` hoặc `field:asc|desc` với field thuộc [ProductSortField]. BE nhận tối đa 3 vế
/// ngăn dấu phẩy, mặc định `createdAt:desc`.
typedef ProductOrderBy = String;

@JsonEnum(alwaysCreate: true)
enum ProductDetailInclude { options, variants, categories }

@JsonEnum(alwaysCreate: true)
enum ProductOptionSortField { code, name, sortOrder, createdAt, updatedAt }

/// `field` hoặc `field:asc|desc` với field thuộc [ProductOptionSortField]. Mặc định
/// `sortOrder,createdAt`.
typedef ProductOptionOrderBy = String;

/// Không sắp theo `optionValues` được (cột jsonb) — muốn xếp theo giá trị option thì xếp
/// theo `name`.
@JsonEnum(alwaysCreate: true)
enum ProductVariantSortField {
  name,
  variantSku,
  isActive,
  weight,
  createdAt,
  updatedAt,
}

/// `field` hoặc `field:asc|desc` với field thuộc [ProductVariantSortField]. Mặc định
/// `createdAt`.
typedef ProductVariantOrderBy = String;

@JsonSerializable()
class ProductResponse {
  const ProductResponse({
    required this.id,
    required this.sku,
    required this.name,
    required this.slugName,
    required this.imageUrls,
    this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductResponseFromJson(json);

  final String id;
  final String sku;
  final String name;

  /// BE tự sinh từ `name`, duy nhất trong xưởng (trùng thì nối -2, -3…). FE không gửi lên.
  final String slugName;

  /// Phần tử đầu là ảnh đại diện, tối đa 20 ảnh.
  final List<String> imageUrls;
  final String? description;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$ProductResponseToJson(this);
}

@JsonSerializable()
class ProductOptionResponse {
  const ProductOptionResponse({
    required this.id,
    required this.code,
    required this.name,
    required this.sortOrder,
    required this.values,
  });

  factory ProductOptionResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductOptionResponseFromJson(json);

  final String id;

  /// Bỏ trống lúc tạo thì BE tự sinh từ `name` ("Màu áo" → mau-ao).
  final String code;
  final String name;
  final int sortOrder;

  /// Giá trị không có id riêng, thứ tự mảng = thứ tự hiển thị.
  final List<String> values;

  Map<String, dynamic> toJson() => _$ProductOptionResponseToJson(this);
}

@JsonSerializable()
class ProductVariantResponse {
  const ProductVariantResponse({
    required this.id,
    required this.productId,
    this.name,
    this.variantSku,
    required this.skuLocked,
    required this.qrPayload,
    required this.isActive,
    required this.isOversizeDefault,
    required this.optionValues,
    this.weight,
    this.length,
    this.width,
    this.height,
    this.gangsheetWidthPx,
    this.gangsheetHeightPx,
    required this.gangsheetConfigSource,
    this.gangsheetRuleCode,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductVariantResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantResponseFromJson(json);

  final String id;
  final String productId;

  /// Nhãn ghép từ giá trị các option, VD "M/Đen"; `null` khi mặt hàng chưa khai option nào.
  final String? name;

  /// `null` = chưa gán mã kho, khi đó `qrPayload` là chuỗi rỗng.
  final String? variantSku;

  /// Mã kho đã khoá: có phiếu nhập kho đã ghi sổ chứa biến thể này. Không cho đổi hay gỡ
  /// nữa — BE chặn `variant_sku_locked`.
  final bool skuLocked;
  final String qrPayload;
  final bool isActive;

  /// Đã bỏ (chỉ giữ tương thích): đơn lấy mặc định oversize từ
  /// `ProductPrintPosition.isOversizeDefault`.
  final bool isOversizeDefault;

  /// Map mã option → giá trị. Muốn hiện nhãn tiếng Việt thì tra trong danh sách option.
  final Map<String, String> optionValues;
  final double? weight;
  final double? length;
  final double? width;
  final double? height;

  /// Kích thước nền khi dựng GangSheet (pixel). `null` = chưa khai; KHÔNG phải kích thước
  /// vật lý sản phẩm.
  final int? gangsheetWidthPx;
  final int? gangsheetHeightPx;

  /// `legacy` giữ hành vi V1; `recommended`/`custom` là cấu hình người dùng chọn.
  @JsonKey(unknownEnumValue: GangSheetConfigSource.unknown)
  final GangSheetConfigSource gangsheetConfigSource;

  /// NHÓM rule GangSheet (G5000/G18500/TC1400…) — nguồn chính xác định family, không phải
  /// SKU đầy đủ.
  final String? gangsheetRuleCode;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$ProductVariantResponseToJson(this);
}

/// Tồn của một biến thể ở xưởng đang chọn, đọc từ sổ cái kho. `avgCost`/`value` là tiền theo
/// đơn vị nhỏ nhất của xưởng.
@JsonSerializable()
class VariantStock {
  const VariantStock({
    required this.qty,
    required this.reservedQty,
    required this.availableQty,
    this.avgCost,
    this.value,
    this.asOf,
    required this.hasLedger,
  });

  factory VariantStock.fromJson(Map<String, dynamic> json) =>
      _$VariantStockFromJson(json);

  final int qty;

  /// Phôi đã giữ chỗ cho chiếc đang chờ phôi. `availableQty = qty − reservedQty` là trần của
  /// mọi lượt xuất tay.
  final int reservedQty;
  final int availableQty;

  /// `null` ở biến thể chưa từng phát sinh giao dịch.
  final Money? avgCost;
  final Money? value;
  final String? asOf;

  /// Phân biệt hai ca đều `qty = 0`: `false` là chưa từng nhập, `true` là đã nhập rồi xuất
  /// hết. Hai ca xử lý khác nhau nên đừng gộp.
  final bool hasLedger;

  Map<String, dynamic> toJson() => _$VariantStockToJson(this);
}

@JsonSerializable()
class ProductVariantWithStock extends ProductVariantResponse {
  const ProductVariantWithStock({
    required super.id,
    required super.productId,
    super.name,
    super.variantSku,
    required super.skuLocked,
    required super.qrPayload,
    required super.isActive,
    required super.isOversizeDefault,
    required super.optionValues,
    super.weight,
    super.length,
    super.width,
    super.height,
    super.gangsheetWidthPx,
    super.gangsheetHeightPx,
    required super.gangsheetConfigSource,
    super.gangsheetRuleCode,
    required super.createdAt,
    required super.updatedAt,
    this.stock,
  });

  factory ProductVariantWithStock.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantWithStockFromJson(json);

  /// `null` = người xem không được xem tồn (thiếu `Inventory.View` hoặc là seller).
  final VariantStock? stock;

  @override
  Map<String, dynamic> toJson() => _$ProductVariantWithStockToJson(this);
}

@JsonSerializable()
class ProductDetailResponse extends ProductResponse {
  const ProductDetailResponse({
    required super.id,
    required super.sku,
    required super.name,
    required super.slugName,
    required super.imageUrls,
    super.description,
    required super.isActive,
    required super.createdAt,
    required super.updatedAt,
    this.options,
    this.variants,
    this.categories,
  });

  factory ProductDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailResponseFromJson(json);

  // `null` = không xin phần đó qua `include`; `[]` = có xin nhưng chưa khai gì.
  final List<ProductOptionResponse>? options;
  final List<ProductVariantWithStock>? variants;
  final List<Category>? categories;

  @override
  Map<String, dynamic> toJson() => _$ProductDetailResponseToJson(this);
}

@JsonSerializable(createFactory: false)
class ProductSearchParams extends SearchParams {
  const ProductSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    super.keyword,
    super.fields,
    this.orderBy,
    this.categoryId,
    this.isActive,
  });

  final ProductOrderBy? orderBy;
  final String? categoryId;
  final bool? isActive;

  @override
  Map<String, dynamic> toJson() => _$ProductSearchParamsToJson(this);
}

/// Một cặp vùng sản xuất × công nghệ đã khai ở cấp mặt hàng — biến thể kế thừa. Chỉ là danh
/// mục, không mang giá (giá nằm ở `/position-rates`).
@JsonSerializable()
class ProductPrintPosition {
  const ProductPrintPosition({
    required this.id,
    required this.printPosition,
    required this.technologyId,
    required this.technologyCode,
    required this.technologyName,
    this.driverKind,
    required this.isEnabledInWorkshop,
    required this.isOversizeDefault,
    required this.sortOrder,
    this.mockupUrl,
    this.productionFileUrl,
    this.stitchCount,
    this.colorCount,
    this.note,
    this.isInUse,
  });

  factory ProductPrintPosition.fromJson(Map<String, dynamic> json) =>
      _$ProductPrintPositionFromJson(json);

  final String id;
  final String printPosition;
  final String technologyId;
  final String technologyCode;
  final String technologyName;
  @JsonKey(unknownEnumValue: TechnologyDriverKind.unknown)
  final TechnologyDriverKind? driverKind;

  /// Năng lực thực thi nội bộ của xưởng cho công nghệ này, KHÔNG quyết định mặt hàng có được
  /// gán công nghệ hay không. Với cặp đã khai gần như luôn `true`. Đừng dùng để chặn chọn
  /// công nghệ.
  final bool isEnabledInWorkshop;

  /// Mặc định Oversize cho thiết kế sản xuất của đúng vùng × công nghệ.
  final bool isOversizeDefault;
  final int sortOrder;

  /// File thiết kế khai sẵn ở cấp mặt hàng để đơn kế thừa. `null` = chưa khai.
  /// `stitch*` chỉ có nghĩa khi tech = EMB.
  final String? mockupUrl;
  final String? productionFileUrl;
  final int? stitchCount;
  final int? colorCount;
  final String? note;

  /// Đã có chiếc sản xuất chạy theo đúng cặp này — không gỡ, không đổi công nghệ được.
  /// Chỉ `GET /products/:id/print-positions` trả về.
  final bool? isInUse;

  Map<String, dynamic> toJson() => _$ProductPrintPositionToJson(this);
}

/// Mặt hàng đã đủ điều kiện lên đơn chưa. BE chỉ chặn thật lúc tạo đơn — cái này để màn
/// khai báo nói trước cho người dùng.
@JsonSerializable()
class ProductOrderReadiness {
  const ProductOrderReadiness({
    required this.isReady,
    required this.positionCount,
    required this.enabledTechnologyCount,
    this.missingReason,
    this.missingMessage,
  });

  factory ProductOrderReadiness.fromJson(Map<String, dynamic> json) =>
      _$ProductOrderReadinessFromJson(json);

  final bool isReady;
  final int positionCount;

  /// Chỉ tiêu nội bộ. `isReady` đi theo `positionCount > 0`, KHÔNG theo con số này.
  final int enabledTechnologyCount;

  /// `product_no_print_position` khi chưa khai vùng sản xuất nào.
  final String? missingReason;
  final String? missingMessage;

  Map<String, dynamic> toJson() => _$ProductOrderReadinessToJson(this);
}
