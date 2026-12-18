// Port từ shared/schemas/pricing.schema.ts.
//
// Đây là state của **form bảng giá seller**, không phải payload gửi đi (payload là
// `SavePriceListInput` ở pricing.dart). Hai thứ lệch nhau có chủ đích:
// - Form giữ thêm mã, tên và `driverKind` để vẽ dòng và lọc đơn vị tính; payload chỉ có id.
// - Tiền trong form là **số người gõ** (900,5), payload là đơn vị nhỏ nhất (`Money`). Đổi ở
//   trang, vì chỉ trang biết tiền tệ của xưởng.
//
// Ô tiền của dòng mới bắt đầu **trống** (`null`) chứ không phải 0: để sẵn 0 là lưu nhầm giá 0đ
// mà không ai thấy. Không âm; mỗi nhóm tối đa [maxPriceListLinesPerGroup] dòng.

import 'package:json_annotation/json_annotation.dart';

import '../order.dart';
import '../pricing.dart';

part 'pricing_schema.g.dart';

/// Trần mỗi nhóm dòng của BE.
const int maxPriceListLinesPerGroup = 2000;

@JsonSerializable(createFactory: false)
class PriceListBlankForm {
  const PriceListBlankForm({
    required this.productVariantId,
    required this.sku,
    required this.name,
    this.unitPrice,
  });

  final String productVariantId;
  final String sku;
  final String name;

  /// Bắt buộc khi submit ("Nhập giá").
  final double? unitPrice;

  Map<String, dynamic> toJson() => _$PriceListBlankFormToJson(this);
}

@JsonSerializable(createFactory: false)
class PriceListDriverRateForm {
  const PriceListDriverRateForm({
    required this.technologyId,
    required this.technologyName,
    this.driverKind,
    this.unitPrice,
    this.unitPriceSecond,
    this.driverUnit,
  });

  final String technologyId;
  final String technologyName;

  /// Chỉ để lọc đơn vị tính — không đi vào payload.
  final String? driverKind;

  /// Bắt buộc khi submit.
  final double? unitPrice;

  /// Bỏ trống thì BE lấy bằng giá chiếc 1.
  final double? unitPriceSecond;

  /// Bắt buộc khi submit ("Chọn đơn vị tính").
  final DriverUnit? driverUnit;

  Map<String, dynamic> toJson() => _$PriceListDriverRateFormToJson(this);
}

/// Dòng phụ thu theo độ khó (zod `PriceListDifficultyFormSchema`, web không export type).
@JsonSerializable(createFactory: false)
class PriceListDifficultyForm {
  const PriceListDifficultyForm({required this.level, this.surcharge});

  final OrderDifficultyLevel level;

  /// Bỏ trống là bậc này không có phụ thu — trang không gửi dòng đó.
  final double? surcharge;

  Map<String, dynamic> toJson() => _$PriceListDifficultyFormToJson(this);
}

@JsonSerializable(createFactory: false)
class PriceListOptionForm {
  const PriceListOptionForm({
    required this.materialId,
    required this.sku,
    required this.name,
    this.surcharge,
  });

  final String materialId;
  final String sku;
  final String name;

  /// Bắt buộc khi submit.
  final double? surcharge;

  Map<String, dynamic> toJson() => _$PriceListOptionFormToJson(this);
}

/// Giá vùng in theo `Mặt hàng × Vùng in`. `productName`/`sku` chỉ để vẽ dòng.
@JsonSerializable(createFactory: false)
class PriceListPositionForm {
  const PriceListPositionForm({
    required this.productId,
    required this.printPosition,
    required this.sku,
    required this.productName,
    this.unitPrice,
  });

  final String productId;
  final String printPosition;
  final String sku;
  final String productName;

  /// Bắt buộc khi submit.
  final double? unitPrice;

  Map<String, dynamic> toJson() => _$PriceListPositionFormToJson(this);
}

/// State của cả form bảng giá. Tên ô trùng path BE trả khi 400 (`blanks.0.unitPrice`).
@JsonSerializable(createFactory: false)
class PriceListFormState {
  const PriceListFormState({
    required this.blanks,
    required this.driverRates,
    required this.difficulty,
    required this.options,
    required this.positions,
  });

  final List<PriceListBlankForm> blanks;
  final List<PriceListDriverRateForm> driverRates;
  final List<PriceListDifficultyForm> difficulty;
  final List<PriceListOptionForm> options;
  final List<PriceListPositionForm> positions;

  Map<String, dynamic> toJson() => _$PriceListFormStateToJson(this);
}

// ---------------------------------------------------------------------------
// Kết quả form sau khi kiểm hợp lệ: các ô bắt buộc đã chắc chắn có số.
// ---------------------------------------------------------------------------

@JsonSerializable(createFactory: false)
class PriceListBlankFormOutput {
  const PriceListBlankFormOutput({
    required this.productVariantId,
    required this.sku,
    required this.name,
    required this.unitPrice,
  });

  final String productVariantId;
  final String sku;
  final String name;
  final double unitPrice;

  Map<String, dynamic> toJson() => _$PriceListBlankFormOutputToJson(this);
}

@JsonSerializable(createFactory: false)
class PriceListDriverRateFormOutput {
  const PriceListDriverRateFormOutput({
    required this.technologyId,
    required this.technologyName,
    this.driverKind,
    required this.unitPrice,
    this.unitPriceSecond,
    required this.driverUnit,
  });

  final String technologyId;
  final String technologyName;
  final String? driverKind;
  final double unitPrice;
  final double? unitPriceSecond;
  final DriverUnit driverUnit;

  Map<String, dynamic> toJson() => _$PriceListDriverRateFormOutputToJson(this);
}

@JsonSerializable(createFactory: false)
class PriceListOptionFormOutput {
  const PriceListOptionFormOutput({
    required this.materialId,
    required this.sku,
    required this.name,
    required this.surcharge,
  });

  final String materialId;
  final String sku;
  final String name;
  final double surcharge;

  Map<String, dynamic> toJson() => _$PriceListOptionFormOutputToJson(this);
}

@JsonSerializable(createFactory: false)
class PriceListPositionFormOutput {
  const PriceListPositionFormOutput({
    required this.productId,
    required this.printPosition,
    required this.sku,
    required this.productName,
    required this.unitPrice,
  });

  final String productId;
  final String printPosition;
  final String sku;
  final String productName;
  final double unitPrice;

  Map<String, dynamic> toJson() => _$PriceListPositionFormOutputToJson(this);
}

@JsonSerializable(createFactory: false)
class PriceListFormOutput {
  const PriceListFormOutput({
    required this.blanks,
    required this.driverRates,
    required this.difficulty,
    required this.options,
    required this.positions,
  });

  final List<PriceListBlankFormOutput> blanks;
  final List<PriceListDriverRateFormOutput> driverRates;

  /// Phụ thu độ khó vẫn có thể trống ở output.
  final List<PriceListDifficultyForm> difficulty;
  final List<PriceListOptionFormOutput> options;
  final List<PriceListPositionFormOutput> positions;

  Map<String, dynamic> toJson() => _$PriceListFormOutputToJson(this);
}
