// Port từ shared/schemas/shipping.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../api.dart';
import '../shipping.dart';
import 'common_schema.dart';

part 'shipping_schema.g.dart';

/// Bàn giao kiện cho hãng. Trọng lượng tính bằng **gam**, kích thước tính bằng **milimet**,
/// đều là số nguyên > 0; null = ô đang trống (chưa khai, khác với khai số 0).
///
/// Bỏ trống [weightGrams] thì BE lấy tổng trọng lượng khai ở biến thể; số gửi lên luôn thắng
/// số suy ra. Ba cạnh không tự tính được, chỉ nhập khi hãng bắt khai.
@JsonSerializable(createFactory: false)
class ShipPackageInput {
  const ShipPackageInput({
    this.shippingLineId,
    this.weightGrams,
    this.lengthMm,
    this.widthMm,
    this.heightMm,
  });

  /// Bỏ trống chỉ khi đơn tự có nhãn / mã theo dõi gửi kèm — BE báo `shipping_line_required`
  /// nếu không có.
  final String? shippingLineId;
  final int? weightGrams;
  final int? lengthMm;
  final int? widthMm;
  final int? heightMm;

  Map<String, dynamic> toJson() => _$ShipPackageInputToJson(this);
}

/// Ghi một mốc trạng thái mới. Mốc mới không ghi đè mốc cũ, kể cả khi hai nguồn nói khác
/// nhau — [rawPayload] giữ nguyên bản tin thô của hãng để đối chiếu khi lệch.
@JsonSerializable(createFactory: false)
class AddShipmentStatusInput {
  const AddShipmentStatusInput({
    required this.status,
    this.occurredAt,
    this.rawPayload,
  });

  /// Không gửi `unknown`.
  final ShipmentStatus status;

  /// Bỏ trống thì BE lấy đúng lúc gọi. Phải là ISO 8601 có múi giờ.
  final String? occurredAt;

  /// Chuỗi JSON hợp lệ (lưu vào cột jsonb).
  final String? rawPayload;

  Map<String, dynamic> toJson() => _$AddShipmentStatusInputToJson(this);
}

@JsonSerializable(createFactory: false)
class UpdateTrackingNumberInput {
  const UpdateTrackingNumberInput({required this.trackingNumber});

  /// 1–128 ký tự.
  final String trackingNumber;

  Map<String, dynamic> toJson() => _$UpdateTrackingNumberInputToJson(this);
}

/// Địa chỉ gửi hàng của hãng — từng trường rời, đều tuỳ chọn. Gửi `null` để xoá.
@JsonSerializable(createFactory: false)
class OriginAddressInput {
  const OriginAddressInput({
    this.address1,
    this.address2,
    this.city,
    this.province,
    this.postalCode,
    this.countryCode,
  });

  /// Tối đa 255 ký tự.
  @JsonKey(includeIfNull: true)
  final String? address1;

  /// Tối đa 255 ký tự.
  @JsonKey(includeIfNull: true)
  final String? address2;

  /// Tối đa 128 ký tự.
  @JsonKey(includeIfNull: true)
  final String? city;

  /// Tối đa 128 ký tự.
  @JsonKey(includeIfNull: true)
  final String? province;

  /// Tối đa 32 ký tự.
  @JsonKey(includeIfNull: true)
  final String? postalCode;

  /// Mã quốc gia ISO-2.
  @JsonKey(includeIfNull: true)
  final String? countryCode;

  Map<String, dynamic> toJson() => _$OriginAddressInputToJson(this);
}

/// Tạo hãng. Mã kỹ thuật: chữ/số/gạch, 1–64 ký tự; BE tự trim + upper trước khi lưu.
@JsonSerializable(createFactory: false)
class CreateCarrierInput {
  const CreateCarrierInput({
    required this.code,
    required this.name,
    this.description,
    this.originAddress,
    this.isActive,
  });

  final String code;

  /// 1–255 ký tự.
  final String name;

  /// Tối đa 1000 ký tự.
  final String? description;
  final OriginAddressInput? originAddress;
  final bool? isActive;

  Map<String, dynamic> toJson() => _$CreateCarrierInputToJson(this);
}

/// Sửa hãng. `code` bất biến sau khi tạo — không nhận trong payload sửa.
@JsonSerializable(createFactory: false)
class UpdateCarrierInput {
  const UpdateCarrierInput({
    required this.name,
    this.description,
    this.originAddress,
    required this.isActive,
  });

  final String name;

  /// Gửi `null` để xoá mô tả.
  @JsonKey(includeIfNull: true)
  final String? description;
  final OriginAddressInput? originAddress;
  final bool isActive;

  Map<String, dynamic> toJson() => _$UpdateCarrierInputToJson(this);
}

typedef SetActiveInput = SetActiveStatusInput;

/// Phủ: quốc gia ISO-2 (bắt buộc), bang/tỉnh (tuỳ chọn — bỏ trống = cả nước).
@JsonSerializable(createFactory: false)
class CoverageItemInput {
  const CoverageItemInput({required this.countryCode, this.stateCode});

  final String countryCode;

  /// 1–16 ký tự.
  final String? stateCode;

  Map<String, dynamic> toJson() => _$CoverageItemInputToJson(this);
}

/// Tạo dịch vụ vận chuyển (tuyến).
@JsonSerializable(createFactory: false)
class CreateShippingLineInput {
  const CreateShippingLineInput({
    required this.carrierId,
    required this.code,
    required this.name,
    this.provider,
    this.priority = 0,
    this.declaredPrice = 0,
    this.isPlatformShipping,
    this.coverage = const [],
    this.isActive,
  });

  /// UUID hãng.
  final String carrierId;

  /// Chữ/số/gạch, 1–64 ký tự.
  final String code;

  /// 1–255 ký tự.
  final String name;

  /// Hãng con thực hiện, tối đa 64 ký tự.
  final String? provider;

  /// ≥ 0, số nhỏ = ưu tiên cao.
  final int priority;

  /// Cents, 0 – 2.147.483.647 (trần int4).
  final int declaredPrice;
  final bool? isPlatformShipping;

  /// Tối đa 500 mục.
  final List<CoverageItemInput> coverage;
  final bool? isActive;

  Map<String, dynamic> toJson() => _$CreateShippingLineInputToJson(this);
}

/// Sửa dịch vụ. `code` và `carrierId` bất biến sau khi tạo.
@JsonSerializable(createFactory: false)
class UpdateShippingLineInput {
  const UpdateShippingLineInput({
    required this.name,
    this.provider,
    this.priority = 0,
    this.declaredPrice = 0,
    this.isPlatformShipping,
    this.coverage = const [],
    required this.isActive,
  });

  final String name;

  /// Gửi `null` để xoá.
  @JsonKey(includeIfNull: true)
  final String? provider;
  final int priority;

  /// Cents, 0 – 2.147.483.647.
  final int declaredPrice;
  final bool? isPlatformShipping;
  final List<CoverageItemInput> coverage;
  final bool isActive;

  Map<String, dynamic> toJson() => _$UpdateShippingLineInputToJson(this);
}

/// Huỷ một dòng đơn. Lý do **bắt buộc khi dòng đã xuất phôi** vì lần huỷ đó động vào tồn
/// kho — BE trả 400 `cancel_reason_required` nếu thiếu.
@JsonSerializable(createFactory: false)
class CancelOrderItemInput {
  const CancelOrderItemInput({this.reason});

  /// Tối đa 500 ký tự.
  final String? reason;

  Map<String, dynamic> toJson() => _$CancelOrderItemInputToJson(this);
}

@JsonEnum(alwaysCreate: true)
enum HoldOrderItemKind { hold, pause }

/// Giữ lại (`hold`) hoặc Tạm dừng (`pause`) một dòng đơn — lý do luôn bắt buộc.
@JsonSerializable(createFactory: false)
class HoldOrderItemInput {
  const HoldOrderItemInput({required this.kind, required this.reason});

  final HoldOrderItemKind kind;

  /// 1–500 ký tự.
  final String reason;

  Map<String, dynamic> toJson() => _$HoldOrderItemInputToJson(this);
}

/// Hoàn tiền = huỷ dòng + ghi khoản hoàn. Bỏ trống [amount] là hoàn đủ thành tiền của dòng.
@JsonSerializable(createFactory: false)
class RefundOrderItemInput {
  const RefundOrderItemInput({this.amount, required this.reason});

  /// Chuỗi số nguyên dương.
  final Money? amount;

  /// 1–500 ký tự.
  final String reason;

  Map<String, dynamic> toJson() => _$RefundOrderItemInputToJson(this);
}

/// Mã theo dõi / nhãn nhập tự do trên đơn (không cần vận đơn). Nhãn là file đã tải lên
/// ([labelKey], lấy từ API tải nhãn) HOẶC link dán từ ngoài ([labelUrl]) — không cả hai.
/// Phải có ít nhất mã hoặc nhãn. Chuỗi rỗng được BE coi là `null` (xoá).
@JsonSerializable(createFactory: false)
class ManualTrackingInput {
  const ManualTrackingInput({
    this.carrierName,
    this.trackingNumber,
    this.labelKey,
    this.labelUrl,
  });

  /// Tối đa 100 ký tự.
  @JsonKey(includeIfNull: true)
  final String? carrierName;

  /// Tối đa 128 ký tự.
  @JsonKey(includeIfNull: true)
  final String? trackingNumber;

  /// Tối đa 512 ký tự.
  @JsonKey(includeIfNull: true)
  final String? labelKey;

  /// Bắt đầu bằng `http(s)://`, tối đa 2048 ký tự.
  @JsonKey(includeIfNull: true)
  final String? labelUrl;

  Map<String, dynamic> toJson() => _$ManualTrackingInputToJson(this);
}
