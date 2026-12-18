// Port từ shared/types/pricing.ts.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'order.dart';
import 'technology.dart';

part 'pricing.g.dart';

/// Hệ số chia của đơn giá driver, **không phải nhãn**: `per100Stitches` với đơn giá 55đ và
/// 3.000 mũi ra `55 × 3000 / 100 = 1.650đ`. Gửi sai đơn vị là tiền lệch gấp trăm lần, nên BE
/// chặn thẳng (422 `driver_unit_invalid`).
@JsonEnum(alwaysCreate: true)
enum DriverUnit {
  stitch,
  @JsonValue('per_stitch')
  perStitch,
  @JsonValue('per_100_stitches')
  per100Stitches,
  @JsonValue('per_1000_stitches')
  per1000Stitches,
  @JsonValue('print_area')
  printArea,
  @JsonValue('per_area')
  perArea,
  @JsonValue('per_color')
  perColor,
  @JsonValue('per_position')
  perPosition,
  @JsonValue('__unknown__')
  unknown,
}

@JsonSerializable()
class PriceListVersion {
  const PriceListVersion({
    required this.id,
    required this.sellerId,
    required this.version,
    required this.effectiveFrom,
    this.effectiveTo,
    required this.isActive,
    required this.createdAt,
  });

  factory PriceListVersion.fromJson(Map<String, dynamic> json) =>
      _$PriceListVersionFromJson(json);

  final String id;
  final String sellerId;
  final int version;
  final String effectiveFrom;
  final String? effectiveTo;
  final bool isActive;
  final String createdAt;

  Map<String, dynamic> toJson() => _$PriceListVersionToJson(this);
}

@JsonSerializable()
class PriceListBlank {
  const PriceListBlank({
    required this.productVariantId,
    required this.variantSku,
    required this.variantName,
    required this.productSku,
    required this.productName,
    required this.unitPrice,
  });

  factory PriceListBlank.fromJson(Map<String, dynamic> json) =>
      _$PriceListBlankFromJson(json);

  final String productVariantId;
  final String variantSku;
  final String variantName;
  final String productSku;
  final String productName;
  final Money unitPrice;

  Map<String, dynamic> toJson() => _$PriceListBlankToJson(this);
}

@JsonSerializable()
class PriceListDriverRate {
  const PriceListDriverRate({
    required this.technologyId,
    required this.technologyCode,
    required this.technologyName,
    this.driverKind,
    required this.unitPrice,
    this.unitPriceSecond,
    this.driverUnit,
  });

  factory PriceListDriverRate.fromJson(Map<String, dynamic> json) =>
      _$PriceListDriverRateFromJson(json);

  final String technologyId;
  final String technologyCode;
  final String technologyName;
  final String? driverKind;
  final Money unitPrice;

  /// `null` ở bảng giá lưu trước khi có bậc giá thứ hai — đừng suy ra từ `unitPrice`.
  final Money? unitPriceSecond;
  @JsonKey(unknownEnumValue: DriverUnit.unknown)
  final DriverUnit? driverUnit;

  Map<String, dynamic> toJson() => _$PriceListDriverRateToJson(this);
}

@JsonSerializable()
class PriceListDifficulty {
  const PriceListDifficulty({required this.level, required this.surcharge});

  factory PriceListDifficulty.fromJson(Map<String, dynamic> json) =>
      _$PriceListDifficultyFromJson(json);

  @JsonKey(unknownEnumValue: OrderDifficultyLevel.unknown)
  final OrderDifficultyLevel level;
  final Money surcharge;

  Map<String, dynamic> toJson() => _$PriceListDifficultyToJson(this);
}

@JsonSerializable()
class PriceListOption {
  const PriceListOption({
    required this.materialId,
    required this.materialSku,
    required this.materialName,
    required this.uom,
    required this.surcharge,
  });

  factory PriceListOption.fromJson(Map<String, dynamic> json) =>
      _$PriceListOptionFromJson(json);

  final String materialId;
  final String materialSku;
  final String materialName;
  final String uom;
  final Money surcharge;

  Map<String, dynamic> toJson() => _$PriceListOptionToJson(this);
}

/// Giá một vùng in của một mặt hàng, khoá theo `Mặt hàng × Vùng in` (KHÔNG có chiều công
/// nghệ): `giá một chiếc = giá phôi + Σ giá vùng in`.
@JsonSerializable()
class PriceListPosition {
  const PriceListPosition({
    required this.productId,
    required this.productSku,
    required this.productName,
    required this.printPosition,
    required this.unitPrice,
  });

  factory PriceListPosition.fromJson(Map<String, dynamic> json) =>
      _$PriceListPositionFromJson(json);

  final String productId;
  final String productSku;
  final String productName;
  final String printPosition;
  final Money unitPrice;

  Map<String, dynamic> toJson() => _$PriceListPositionToJson(this);
}

/// `list = null` kèm các nhóm rỗng nghĩa là seller **chưa có bảng giá ở xưởng này** — câu trả
/// lời hợp lệ, không phải 404.
@JsonSerializable()
class PriceList {
  const PriceList({
    this.list,
    required this.blanks,
    required this.driverRates,
    required this.difficulty,
    required this.options,
    required this.positions,
  });

  factory PriceList.fromJson(Map<String, dynamic> json) =>
      _$PriceListFromJson(json);

  final PriceListVersion? list;
  final List<PriceListBlank> blanks;
  final List<PriceListDriverRate> driverRates;
  final List<PriceListDifficulty> difficulty;
  final List<PriceListOption> options;
  final List<PriceListPosition> positions;

  Map<String, dynamic> toJson() => _$PriceListToJson(this);
}

@JsonSerializable(createFactory: false)
class SavePriceListInputBlank {
  const SavePriceListInputBlank({
    required this.productVariantId,
    required this.unitPrice,
  });

  final String productVariantId;
  final Money unitPrice;

  Map<String, dynamic> toJson() => _$SavePriceListInputBlankToJson(this);
}

@JsonSerializable(createFactory: false)
class SavePriceListInputDriverRate {
  const SavePriceListInputDriverRate({
    required this.technologyId,
    required this.unitPrice,
    this.unitPriceSecond,
    required this.driverUnit,
  });

  final String technologyId;
  final Money unitPrice;

  /// Bỏ trống thì BE lấy bằng `unitPrice`; không ép bậc hai phải rẻ hơn.
  final Money? unitPriceSecond;
  final DriverUnit driverUnit;

  Map<String, dynamic> toJson() => _$SavePriceListInputDriverRateToJson(this);
}

@JsonSerializable(createFactory: false)
class SavePriceListInputDifficulty {
  const SavePriceListInputDifficulty({
    required this.level,
    required this.surcharge,
  });

  final OrderDifficultyLevel level;
  final Money surcharge;

  Map<String, dynamic> toJson() => _$SavePriceListInputDifficultyToJson(this);
}

@JsonSerializable(createFactory: false)
class SavePriceListInputOption {
  const SavePriceListInputOption({
    required this.materialId,
    required this.surcharge,
  });

  final String materialId;
  final Money surcharge;

  Map<String, dynamic> toJson() => _$SavePriceListInputOptionToJson(this);
}

/// Giá vùng in theo `Mặt hàng × Vùng in` — nguồn giá vùng in duy nhất khi chốt giá đơn.
@JsonSerializable(createFactory: false)
class SavePriceListInputPosition {
  const SavePriceListInputPosition({
    required this.productId,
    required this.printPosition,
    required this.unitPrice,
  });

  final String productId;
  final String printPosition;
  final Money unitPrice;

  Map<String, dynamic> toJson() => _$SavePriceListInputPositionToJson(this);
}

/// Gửi **toàn bộ** nội dung bảng giá, không gửi phần thay đổi. Mỗi lần lưu ra một phiên bản
/// mới, bản đang chạy tự hạ xuống trong cùng transaction. Bảng rỗng hoàn toàn là hợp lệ.
@JsonSerializable(createFactory: false)
class SavePriceListInput {
  const SavePriceListInput({
    required this.blanks,
    required this.driverRates,
    required this.difficulty,
    required this.options,
    required this.positions,
  });

  final List<SavePriceListInputBlank> blanks;
  final List<SavePriceListInputDriverRate> driverRates;
  final List<SavePriceListInputDifficulty> difficulty;
  final List<SavePriceListInputOption> options;
  final List<SavePriceListInputPosition> positions;

  Map<String, dynamic> toJson() => _$SavePriceListInputToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum PositionRateOrderBy {
  productSku,
  printPosition,
  technologyCode,
  effectiveFrom,
  processingPriceFirst,
  normCostPriceFirst,
}

/// Bốn con số tiền cho bộ ba Mặt hàng × Vị trí sản xuất × Công nghệ ở cấp xưởng.
///
/// `processingPrice*` là **tiền bán** (giá gia công niêm yết), `normCostPrice*` là **tiền chi
/// phí** — nguồn của giá vốn ước tính, không phải `base_cost` của biến thể.
/// `effectiveTo = null` là bản đang hiệu lực.
@JsonSerializable()
class PositionRate {
  const PositionRate({
    required this.id,
    required this.productId,
    required this.productSku,
    required this.productName,
    required this.printPosition,
    required this.technologyId,
    required this.technologyCode,
    required this.technologyName,
    this.driverKind,
    required this.processingPriceFirst,
    required this.processingPriceSecond,
    required this.normCostPriceFirst,
    required this.normCostPriceSecond,
    required this.effectiveFrom,
    this.effectiveTo,
    this.createdBy,
    required this.createdAt,
  });

  factory PositionRate.fromJson(Map<String, dynamic> json) =>
      _$PositionRateFromJson(json);

  final String id;
  final String productId;
  final String productSku;
  final String productName;
  final String printPosition;
  final String technologyId;
  final String technologyCode;
  final String technologyName;
  @JsonKey(unknownEnumValue: TechnologyDriverKind.unknown)
  final TechnologyDriverKind? driverKind;
  final Money processingPriceFirst;
  final Money processingPriceSecond;
  final Money normCostPriceFirst;
  final Money normCostPriceSecond;
  final String effectiveFrom;
  final String? effectiveTo;
  final String? createdBy;
  final String createdAt;

  Map<String, dynamic> toJson() => _$PositionRateToJson(this);
}

@JsonSerializable(createFactory: false)
class PositionRateSearchParams extends PaginationParams {
  const PositionRateSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.productId,
    this.printPosition,
    this.technologyId,
    this.asOf,
    this.orderBy,
  });

  final String? productId;
  final String? printPosition;
  final String? technologyId;

  /// Chỉ lấy bản còn hiệu lực tại mốc này. Bỏ trống thì trả cả bản đã đóng (cần cho đối
  /// soát).
  final String? asOf;

  /// `field` hoặc `field:asc|desc` với field thuộc [PositionRateOrderBy].
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$PositionRateSearchParamsToJson(this);
}

/// Không có endpoint sửa một bản giá — đổi giá luôn là mở bản mới. `effectiveFrom` bỏ trống
/// là ngay bây giờ, và phải sau mốc bắt đầu của bản đang chạy.
@JsonSerializable(createFactory: false)
class CreatePositionRateInput {
  const CreatePositionRateInput({
    required this.productId,
    required this.printPosition,
    required this.technologyId,
    required this.processingPriceFirst,
    required this.processingPriceSecond,
    required this.normCostPriceFirst,
    required this.normCostPriceSecond,
    this.effectiveFrom,
  });

  final String productId;
  final String printPosition;
  final String technologyId;
  final Money processingPriceFirst;
  final Money processingPriceSecond;
  final Money normCostPriceFirst;
  final Money normCostPriceSecond;
  final String? effectiveFrom;

  Map<String, dynamic> toJson() => _$CreatePositionRateInputToJson(this);
}
