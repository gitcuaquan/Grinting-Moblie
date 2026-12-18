// Port từ shared/schemas/product.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../gangsheet.dart';

part 'product_schema.g.dart';

/// Trần số tổ hợp biến thể của một mặt hàng — vượt là BE trả 400 `variant_count_exceeded`.
const int maxVariantsPerProduct = 5000;

/// Trần của cả hai endpoint bulk (sửa nhiều biến thể và bật/tắt nhiều biến thể).
const int maxBulkVariants = 500;

/// Option khai kèm lúc tạo mặt hàng hoặc thêm sau. `code` bỏ trống thì BE tự sinh từ `name`
/// ("Màu áo" → mau-ao); tên không dùng được thì 400 `option_code_undeducible`, lúc đó người
/// dùng phải tự đặt mã.
@JsonSerializable(createFactory: false)
class ProductOptionInput {
  const ProductOptionInput({
    this.code,
    required this.name,
    required this.values,
  });

  /// Tối đa 32 ký tự.
  final String? code;

  /// 1–100 ký tự.
  final String name;
  final List<String> values;

  Map<String, dynamic> toJson() => _$ProductOptionInputToJson(this);
}

@JsonSerializable(createFactory: false)
class ProductPrintPositionInput {
  const ProductPrintPositionInput({
    required this.printPosition,
    required this.technologyId,
    this.isOversizeDefault,
  });

  final String printPosition;

  /// uuid.
  final String technologyId;
  final bool? isOversizeDefault;

  Map<String, dynamic> toJson() => _$ProductPrintPositionInputToJson(this);
}

/// Khai file thiết kế cho một cặp vùng × công nghệ đã tồn tại. URL nhận cả đường dẫn tương
/// đối (tối đa 500 ký tự). Field `null` được gửi lên tường minh và xoá giá trị cũ, nên luôn
/// gửi lại đủ trạng thái cuối. Ràng "EMB bắt buộc số mũi" nằm ở BE.
@JsonSerializable(createFactory: false)
class UpdateProductPositionConfigInput {
  const UpdateProductPositionConfigInput({
    this.mockupUrl,
    this.productionFileUrl,
    this.stitchCount,
    this.colorCount,
    this.note,
    this.isOversizeDefault,
  });

  @JsonKey(includeIfNull: true)
  final String? mockupUrl;
  @JsonKey(includeIfNull: true)
  final String? productionFileUrl;

  /// > 0.
  @JsonKey(includeIfNull: true)
  final int? stitchCount;

  /// > 0.
  @JsonKey(includeIfNull: true)
  final int? colorCount;

  /// Tối đa 500 ký tự.
  @JsonKey(includeIfNull: true)
  final String? note;
  final bool? isOversizeDefault;

  Map<String, dynamic> toJson() =>
      _$UpdateProductPositionConfigInputToJson(this);
}

@JsonSerializable(createFactory: false)
class CreateProductInput {
  const CreateProductInput({
    required this.sku,
    required this.name,
    this.imageUrls,
    this.description,
    this.options,
    required this.categoryIds,
    this.printPositions,
  });

  /// 1–64 ký tự.
  final String sku;

  /// 1–200 ký tự.
  final String name;

  /// Phần tử đầu là ảnh đại diện, tối đa 20 ảnh (mỗi URL tối đa 500 ký tự).
  final List<String>? imageUrls;

  /// Tối đa 2000 ký tự.
  final String? description;
  final List<ProductOptionInput>? options;

  /// Phải chọn ít nhất một danh mục.
  final List<String> categoryIds;

  /// Gắn trong cùng transaction tạo mặt hàng — hỏng một cặp là không tạo gì.
  final List<ProductPrintPositionInput>? printPositions;

  Map<String, dynamic> toJson() => _$CreateProductInputToJson(this);
}

/// SKU/option/thư mục/vùng sản xuất không sửa qua endpoint này. `imageUrls` là danh sách cuối
/// cùng — thiếu ảnh nào là gỡ ảnh đó khỏi mặt hàng.
@JsonSerializable(createFactory: false)
class UpdateProductInput {
  const UpdateProductInput({
    required this.name,
    this.imageUrls,
    this.description,
  });

  final String name;
  final List<String>? imageUrls;
  final String? description;

  Map<String, dynamic> toJson() => _$UpdateProductInputToJson(this);
}

@JsonSerializable(createFactory: false)
class SetProductCategoriesInput {
  const SetProductCategoriesInput({required this.categoryIds});

  /// Phải chọn ít nhất một danh mục.
  final List<String> categoryIds;

  Map<String, dynamic> toJson() => _$SetProductCategoriesInputToJson(this);
}

/// Cùng hình dạng với option khai kèm lúc tạo mặt hàng.
typedef CreateProductOptionInput = ProductOptionInput;

@JsonSerializable(createFactory: false)
class AddProductOptionValueInput {
  const AddProductOptionValueInput({required this.value});

  /// 1–100 ký tự.
  final String value;

  Map<String, dynamic> toJson() => _$AddProductOptionValueInputToJson(this);
}

/// Gửi trạng thái cuối cùng: mã kho và 4 số đo bỏ trống (`null`) là XOÁ giá trị cũ, nên luôn
/// gửi lại đủ. `variantSku` null/rỗng = gỡ mã kho. Số đo đã gửi thì phải > 0.
///
/// Các trường GangSheet thì ngược lại: không gửi = giữ nguyên (`null` ở đây bị bỏ khỏi body).
@JsonSerializable(createFactory: false)
class UpdateProductVariantInput {
  const UpdateProductVariantInput({
    this.variantSku,
    this.weight,
    this.length,
    this.width,
    this.height,
    this.gangsheetWidthPx,
    this.gangsheetHeightPx,
    this.gangsheetConfigSource,
    this.gangsheetRuleCode,
    this.isOversizeDefault,
  });

  /// Tối đa 64 ký tự.
  @JsonKey(includeIfNull: true)
  final String? variantSku;
  @JsonKey(includeIfNull: true)
  final double? weight;
  @JsonKey(includeIfNull: true)
  final double? length;
  @JsonKey(includeIfNull: true)
  final double? width;
  @JsonKey(includeIfNull: true)
  final double? height;

  /// Kích thước nền khi dựng GangSheet (pixel, số nguyên dương). KHÔNG phải số đo vật lý.
  final int? gangsheetWidthPx;
  final int? gangsheetHeightPx;
  final GangSheetConfigSource? gangsheetConfigSource;

  /// Nhóm rule GangSheet, tối đa 64 ký tự. Web trim và viết HOA trước khi gửi; rỗng → `null`.
  final String? gangsheetRuleCode;

  /// Đã bỏ, chỉ giữ tương thích API.
  final bool? isOversizeDefault;

  Map<String, dynamic> toJson() => _$UpdateProductVariantInputToJson(this);
}

/// Một dòng của [UpdateProductVariantsInput].
@JsonSerializable(createFactory: false)
class UpdateProductVariantsInputItem extends UpdateProductVariantInput {
  const UpdateProductVariantsInputItem({
    required this.variantId,
    super.variantSku,
    super.weight,
    super.length,
    super.width,
    super.height,
    super.gangsheetWidthPx,
    super.gangsheetHeightPx,
    super.gangsheetConfigSource,
    super.gangsheetRuleCode,
    super.isOversizeDefault,
  });

  final String variantId;

  @override
  Map<String, dynamic> toJson() => _$UpdateProductVariantsInputItemToJson(this);
}

@JsonSerializable(createFactory: false)
class UpdateProductVariantsInput {
  const UpdateProductVariantsInput({required this.items});

  /// 1–[maxBulkVariants] dòng.
  final List<UpdateProductVariantsInputItem> items;

  Map<String, dynamic> toJson() => _$UpdateProductVariantsInputToJson(this);
}

@JsonSerializable(createFactory: false)
class SetProductVariantsStatusInput {
  const SetProductVariantsStatusInput({
    required this.variantIds,
    required this.isActive,
  });

  /// 1–[maxBulkVariants] id.
  final List<String> variantIds;
  final bool isActive;

  Map<String, dynamic> toJson() => _$SetProductVariantsStatusInputToJson(this);
}

@JsonSerializable(createFactory: false)
class SetProductsStatusInput {
  const SetProductsStatusInput({
    required this.productIds,
    required this.isActive,
  });

  /// Cần ít nhất một mặt hàng.
  final List<String> productIds;
  final bool isActive;

  Map<String, dynamic> toJson() => _$SetProductsStatusInputToJson(this);
}
