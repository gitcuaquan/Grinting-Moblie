// Port từ shared/types/shipping.ts.
//
// Vận chuyển: **một đơn đúng một kiện**. Không ship từng phần, không tách kiện, và kiện chỉ
// bàn giao được khi đã quét đủ danh sách chiếc của đơn.

import 'package:json_annotation/json_annotation.dart';

import 'api.dart';

part 'shipping.g.dart';

/// Trần số mã gửi kèm một lần lọc theo danh sách mã — quá thì BE trả 400. Cùng luật với
/// `docCodes` của phiếu kho.
const shippingMaxCodes = 200;

@JsonEnum(alwaysCreate: true)
enum PackageStatus {
  packing,
  packed,
  shipped,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum ShipmentStatus {
  created,
  @JsonValue('in_transit')
  inTransit,
  delivered,
  failed,
  @JsonValue('__unknown__')
  unknown,
}

/// Nguồn của mã tracking. `null` ở vận đơn cũ — lúc đó BE chưa ghi nguồn.
@JsonEnum(alwaysCreate: true)
enum TrackingSource {
  api,
  manual,
  @JsonValue('import')
  imported,
  @JsonValue('__unknown__')
  unknown,
}

/// Kiểu ô nhập của field credential trong form tích hợp hãng.
@JsonEnum(alwaysCreate: true)
enum CarrierCredentialFieldType {
  text,
  password,
  @JsonValue('__unknown__')
  unknown,
}

@JsonEnum(alwaysCreate: true)
enum PackageOrderBy { packageCode, packedAt, createdAt, orderCode }

@JsonEnum(alwaysCreate: true)
enum ShipmentOrderBy { createdAt, status, trackingNumber, orderCode }

/// Hành động của một dòng file nhập mã vận đơn: `update` ghi mã mới · `unchanged` mã đã
/// đúng, không ghi · `error` có lỗi.
@JsonEnum(alwaysCreate: true)
enum TrackingImportRowAction {
  update,
  unchanged,
  error,
  @JsonValue('__unknown__')
  unknown,
}

/// Kết quả lượt gửi Carrier gần nhất của một đơn — cột Vận chuyển ở danh sách đơn.
@JsonEnum(alwaysCreate: true)
enum CarrierAttemptOutcome {
  accepted,
  rejected,
  uncertain,
  @JsonValue('preflight_error')
  preflightError,
  @JsonValue('__unknown__')
  unknown,
}

/// Phủ (coverage) của một dịch vụ: `stateCode = null` nghĩa là áp dụng cho cả nước.
@JsonSerializable()
class CarrierServiceCoverage {
  const CarrierServiceCoverage({required this.countryCode, this.stateCode});

  factory CarrierServiceCoverage.fromJson(Map<String, dynamic> json) =>
      _$CarrierServiceCoverageFromJson(json);

  final String countryCode;
  final String? stateCode;

  Map<String, dynamic> toJson() => _$CarrierServiceCoverageToJson(this);
}

/// Dịch vụ vận chuyển (Carrier Service) thuộc một hãng. Người đóng gói chọn **dịch vụ**,
/// không chọn hãng — cùng một hãng có nhiều mức giá và thời gian giao khác nhau.
///
/// [id] chính là `shippingLineId` lúc bàn giao kiện.
@JsonSerializable()
class ShippingLine {
  const ShippingLine({
    required this.id,
    required this.carrierId,
    required this.carrierCode,
    required this.carrierName,
    required this.carrierIsActive,
    required this.code,
    required this.name,
    required this.isActive,
    required this.priority,
    this.provider,
    required this.declaredPrice,
    required this.isPlatformShipping,
    required this.coverage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ShippingLine.fromJson(Map<String, dynamic> json) =>
      _$ShippingLineFromJson(json);

  final String id;
  final String carrierId;
  final String carrierCode;
  final String carrierName;

  /// Trạng thái của hãng chứa dịch vụ — dịch vụ chỉ dùng được khi cả hai cùng bật.
  final bool carrierIsActive;
  final String code;
  final String name;
  final bool isActive;

  /// Ưu tiên chọn dịch vụ (số nhỏ = ưu tiên cao).
  final int priority;

  /// Hãng con thực hiện (USPS/DHL/TK…) — KHÁC với Carrier.
  final String? provider;

  /// Trần giá có thể set cho 1 line item (cents). KHÔNG phải giá bán seller.
  ///
  /// Trường tiền duy nhất là số chứ không phải [Money]: cột DB là int4 nên `int` chính xác.
  final int declaredPrice;

  /// Nhãn từ nền tảng thay vì gọi API hãng.
  final bool isPlatformShipping;

  /// Phủ quốc gia/bang. Rỗng = chưa khai phủ (không tự động chọn được cho điểm đến nào).
  final List<CarrierServiceCoverage> coverage;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$ShippingLineToJson(this);
}

@JsonSerializable(createFactory: false)
class ShippingLineParams {
  const ShippingLineParams({this.isActive, this.carrierId});

  /// Bỏ trống thì lấy cả dịch vụ đã tắt. `true` = dịch vụ bật + hãng bật.
  final bool? isActive;

  /// Lọc theo hãng vận chuyển.
  final String? carrierId;

  Map<String, dynamic> toJson() => _$ShippingLineParamsToJson(this);
}

/// Địa chỉ gửi hàng của hãng — từng trường rời.
@JsonSerializable()
class CarrierOriginAddress {
  const CarrierOriginAddress({
    this.address1,
    this.address2,
    this.city,
    this.province,
    this.postalCode,
    this.countryCode,
  });

  factory CarrierOriginAddress.fromJson(Map<String, dynamic> json) =>
      _$CarrierOriginAddressFromJson(json);

  final String? address1;
  final String? address2;
  final String? city;
  final String? province;
  final String? postalCode;
  final String? countryCode;

  Map<String, dynamic> toJson() => _$CarrierOriginAddressToJson(this);
}

/// Đơn vị vận chuyển (hãng) — master data theo XƯỞNG. Một hãng có nhiều tuyến (dịch vụ).
/// [shippingLineCount] gộp sẵn để không phải đếm riêng từng dòng.
@JsonSerializable()
class Carrier {
  const Carrier({
    required this.id,
    this.workshopId,
    required this.code,
    required this.name,
    this.description,
    required this.originAddress,
    required this.isActive,
    required this.shippingLineCount,
    this.integrationAdapterKey,
    required this.integrationConfigured,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Carrier.fromJson(Map<String, dynamic> json) =>
      _$CarrierFromJson(json);

  final String id;

  /// Carrier config thuộc XƯỞNG — không còn catalog toàn cục.
  final String? workshopId;
  final String code;
  final String name;
  final String? description;
  final CarrierOriginAddress originAddress;
  final bool isActive;
  final int shippingLineCount;

  /// null = chưa cấu hình adapter.
  final String? integrationAdapterKey;
  final bool integrationConfigured;
  final String createdAt;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$CarrierToJson(this);
}

@JsonSerializable(createFactory: false)
class CarrierParams {
  const CarrierParams({this.isActive});

  final bool? isActive;

  Map<String, dynamic> toJson() => _$CarrierParamsToJson(this);
}

/// Metadata một field credential của adapter (không có `configured`/giá trị) để form hiện
/// đúng field khi đổi adapter.
@JsonSerializable()
class CarrierAdapterOptionCredentialField {
  const CarrierAdapterOptionCredentialField({
    required this.key,
    required this.label,
    required this.type,
    required this.required,
  });

  factory CarrierAdapterOptionCredentialField.fromJson(
    Map<String, dynamic> json,
  ) => _$CarrierAdapterOptionCredentialFieldFromJson(json);

  final String key;
  final String label;
  @JsonKey(unknownEnumValue: CarrierCredentialFieldType.unknown)
  final CarrierCredentialFieldType type;
  final bool required;

  Map<String, dynamic> toJson() =>
      _$CarrierAdapterOptionCredentialFieldToJson(this);
}

/// Adapter tích hợp hãng chọn được — metadata AN TOÀN, KHÔNG chứa secret.
@JsonSerializable()
class CarrierAdapterOption {
  const CarrierAdapterOption({
    required this.key,
    required this.displayName,
    required this.credentialFields,
  });

  factory CarrierAdapterOption.fromJson(Map<String, dynamic> json) =>
      _$CarrierAdapterOptionFromJson(json);

  final String key;
  final String displayName;
  final List<CarrierAdapterOptionCredentialField> credentialFields;

  Map<String, dynamic> toJson() => _$CarrierAdapterOptionToJson(this);
}

@JsonSerializable()
class CarrierIntegrationCredentialFieldView {
  const CarrierIntegrationCredentialFieldView({
    required this.key,
    required this.label,
    required this.type,
    required this.required,
    required this.configured,
  });

  factory CarrierIntegrationCredentialFieldView.fromJson(
    Map<String, dynamic> json,
  ) => _$CarrierIntegrationCredentialFieldViewFromJson(json);

  final String key;
  final String label;
  @JsonKey(unknownEnumValue: CarrierCredentialFieldType.unknown)
  final CarrierCredentialFieldType type;
  final bool required;

  /// Đã có giá trị lưu chưa (KHÔNG kèm giá trị).
  final bool configured;

  Map<String, dynamic> toJson() =>
      _$CarrierIntegrationCredentialFieldViewToJson(this);
}

@JsonSerializable()
class CarrierIntegrationViewCapabilities {
  const CarrierIntegrationViewCapabilities({
    required this.testConnection,
    required this.createShipment,
    required this.getLabel,
    required this.trackShipment,
  });

  factory CarrierIntegrationViewCapabilities.fromJson(
    Map<String, dynamic> json,
  ) => _$CarrierIntegrationViewCapabilitiesFromJson(json);

  final bool testConnection;
  final bool createShipment;
  final bool getLabel;
  final bool trackShipment;

  Map<String, dynamic> toJson() =>
      _$CarrierIntegrationViewCapabilitiesToJson(this);
}

/// Trạng thái tích hợp của một hãng. Không bao giờ trả secret.
@JsonSerializable()
class CarrierIntegrationView {
  const CarrierIntegrationView({
    required this.carrierId,
    this.adapterKey,
    this.adapterName,
    required this.configured,
    required this.autoBuyLabel,
    this.capabilities,
    required this.credentialFields,
    this.lastTestedAt,
    this.lastTestStatus,
    this.lastTestCode,
    required this.availableAdapters,
  });

  factory CarrierIntegrationView.fromJson(Map<String, dynamic> json) =>
      _$CarrierIntegrationViewFromJson(json);

  final String carrierId;
  final String? adapterKey;
  final String? adapterName;
  final bool configured;
  final bool autoBuyLabel;
  final CarrierIntegrationViewCapabilities? capabilities;
  final List<CarrierIntegrationCredentialFieldView> credentialFields;
  final String? lastTestedAt;
  final String? lastTestStatus;
  final String? lastTestCode;
  final List<CarrierAdapterOption> availableAdapters;

  Map<String, dynamic> toJson() => _$CarrierIntegrationViewToJson(this);
}

@JsonSerializable(createFactory: false)
class UpdateCarrierIntegrationInput {
  const UpdateCarrierIntegrationInput({
    required this.adapterKey,
    this.autoBuyLabel,
    this.credentials,
  });

  final String adapterKey;
  final bool? autoBuyLabel;

  /// Chỉ gửi field muốn ĐẶT/ĐỔI. Bỏ trống = giữ giá trị cũ (cùng adapter). Secret không
  /// echo lại.
  final Map<String, String>? credentials;

  Map<String, dynamic> toJson() => _$UpdateCarrierIntegrationInputToJson(this);
}

/// Kết quả gợi ý dịch vụ theo điểm đến (resolver). [errorCode] là mã lỗi nghiệp vụ khi
/// không chọn được.
@JsonSerializable()
class ResolvedServicePreview {
  const ResolvedServicePreview({
    required this.available,
    this.service,
    this.reason,
    this.errorCode,
  });

  factory ResolvedServicePreview.fromJson(Map<String, dynamic> json) =>
      _$ResolvedServicePreviewFromJson(json);

  final bool available;
  final ShippingLine? service;
  final String? reason;
  final String? errorCode;

  Map<String, dynamic> toJson() => _$ResolvedServicePreviewToJson(this);
}

@JsonSerializable(createFactory: false)
class ResolveServiceParams {
  const ResolveServiceParams({
    required this.country,
    this.state,
    this.serviceCode,
    this.hasPlatformLabel,
  });

  final String country;
  final String? state;
  final String? serviceCode;
  final bool? hasPlatformLabel;

  Map<String, dynamic> toJson() => _$ResolveServiceParamsToJson(this);
}

/// Một đơn trong hàng chờ đóng gói — chỉ đơn đã đủ toàn bộ chiếc đạt QC mới vào đây. Đơn
/// đã mở kiện vẫn nằm lại kèm [packedUnits]: đóng gói là việc làm nhiều nhịp.
///
/// [shipAddress] BE đã ghép sẵn address1, city, province và bỏ phần rỗng.
/// `packageId = null` nghĩa là chưa mở kiện.
@JsonSerializable()
class PackingQueueRow {
  const PackingQueueRow({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.sellerId,
    this.sellerName,
    this.shipName,
    this.shipPhone,
    this.shipAddress,
    required this.totalUnits,
    required this.packedUnits,
    this.packageId,
    this.packageCode,
    this.packageStatus,
    required this.orderCreatedAt,
  });

  factory PackingQueueRow.fromJson(Map<String, dynamic> json) =>
      _$PackingQueueRowFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String sellerId;
  final String? sellerName;
  final String? shipName;
  final String? shipPhone;
  final String? shipAddress;
  final int totalUnits;
  final int packedUnits;
  final String? packageId;
  final String? packageCode;
  @JsonKey(unknownEnumValue: PackageStatus.unknown)
  final PackageStatus? packageStatus;
  final String orderCreatedAt;

  Map<String, dynamic> toJson() => _$PackingQueueRowToJson(this);
}

/// Đơn **đang gom đủ**: đã có chiếc đạt QC nhưng chưa đủ cả đơn nên chưa vào hàng chờ đóng
/// gói. Chỉ để xem — chiếc đạt nằm chờ ở `qc_passed` cho tới khi đơn đủ.
@JsonSerializable()
class GatheringOrderRow {
  const GatheringOrderRow({
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    this.sellerName,
    required this.orderStatus,
    required this.totalUnits,
    required this.passedUnits,
    required this.orderCreatedAt,
    required this.lines,
  });

  factory GatheringOrderRow.fromJson(Map<String, dynamic> json) =>
      _$GatheringOrderRowFromJson(json);

  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String? sellerName;
  final String orderStatus;

  /// Tổng số chiếc phải làm của các dòng chưa huỷ (theo số lượng đặt).
  final int totalUnits;
  final int passedUnits;
  final String orderCreatedAt;
  final List<GatheringLine> lines;

  Map<String, dynamic> toJson() => _$GatheringOrderRowToJson(this);
}

/// Một dòng đơn trong đơn đang gom: đạt bao nhiêu trên số lượng, dòng đang ở chặng nào.
@JsonSerializable()
class GatheringLine {
  const GatheringLine({
    required this.orderItemId,
    required this.lineNo,
    required this.productName,
    required this.variantSku,
    required this.quantity,
    required this.passedUnits,
    required this.status,
  });

  factory GatheringLine.fromJson(Map<String, dynamic> json) =>
      _$GatheringLineFromJson(json);

  final String orderItemId;
  final int lineNo;
  final String productName;
  final String variantSku;
  final int quantity;
  final int passedUnits;
  final String status;

  Map<String, dynamic> toJson() => _$GatheringLineToJson(this);
}

/// Hàng đợi đóng gói không có `orderBy` — BE sắp sẵn, chỉ nhận phân trang.
typedef PackingQueueParams = PaginationParams;

/// [variantWeight] là trọng lượng khai ở biến thể, tính bằng gam; `null` là chưa khai.
@JsonSerializable()
class PackageUnit {
  const PackageUnit({
    required this.unitId,
    required this.unitCode,
    this.qrPayload,
    required this.status,
    required this.isPacked,
    required this.productSku,
    this.variantSku,
    this.variantName,
    this.variantWeight,
  });

  factory PackageUnit.fromJson(Map<String, dynamic> json) =>
      _$PackageUnitFromJson(json);

  final String unitId;
  final String unitCode;
  final String? qrPayload;
  final String status;
  final bool isPacked;
  final String productSku;
  final String? variantSku;
  final String? variantName;
  final num? variantWeight;

  Map<String, dynamic> toJson() => _$PackageUnitToJson(this);
}

/// Label đã mua qua Carrier.
@JsonSerializable()
class PurchasedCarrierLabel {
  const PurchasedCarrierLabel({
    required this.carrierName,
    this.serviceName,
    this.trackingNumber,
  });

  factory PurchasedCarrierLabel.fromJson(Map<String, dynamic> json) =>
      _$PurchasedCarrierLabelFromJson(json);

  final String carrierName;
  final String? serviceName;
  final String? trackingNumber;

  Map<String, dynamic> toJson() => _$PurchasedCarrierLabelToJson(this);
}

/// Toàn cảnh một kiện — dữ liệu của màn hình đóng gói.
///
/// [remaining] là số chiếc còn thiếu, khác 0 thì chưa bàn giao được.
/// [suggestedWeightGrams] là **tổng trọng lượng khai ở biến thể**, không hệ số, không phụ
/// trội bao bì; `null` nghĩa là còn chiếc chưa khai số và [missingWeightUnits] gọi tên đúng
/// những chiếc đó — lúc đó phải nhập tay `weightGrams`.
@JsonSerializable()
class PackageDetail {
  const PackageDetail({
    required this.id,
    required this.packageCode,
    required this.status,
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.orderStatus,
    this.shipName,
    this.shipPhone,
    this.shipAddress,
    this.shipProvince,
    this.shipCountryCode,
    this.packedByName,
    this.packedAt,
    this.weightGrams,
    this.lengthMm,
    this.widthMm,
    this.heightMm,
    this.shippingLineCode,
    required this.units,
    required this.remaining,
    this.suggestedWeightGrams,
    required this.missingWeightUnits,
    this.shipment,
    this.outsideLabel,
    this.carrierLabel,
    required this.labelCount,
    required this.labelLinks,
  });

  factory PackageDetail.fromJson(Map<String, dynamic> json) =>
      _$PackageDetailFromJson(json);

  final String id;
  final String packageCode;
  @JsonKey(unknownEnumValue: PackageStatus.unknown)
  final PackageStatus status;
  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String orderStatus;
  final String? shipName;
  final String? shipPhone;
  final String? shipAddress;

  /// Điểm đến rời để resolver chọn dịch vụ (không phá [shipAddress] đã ghép).
  final String? shipProvince;
  final String? shipCountryCode;
  final String? packedByName;
  final String? packedAt;

  /// Gam.
  final int? weightGrams;

  /// Milimet.
  final int? lengthMm;
  final int? widthMm;
  final int? heightMm;
  final String? shippingLineCode;
  final List<PackageUnit> units;
  final int remaining;
  final num? suggestedWeightGrams;
  final List<PackageUnit> missingWeightUnits;
  final Shipment? shipment;

  /// Nhãn khách tự mua chưa dùng — có thì bàn giao không chọn dịch vụ (`shippingLineId` bỏ
  /// trống).
  final OutsideLabel? outsideLabel;

  /// Label đã mua qua Carrier: bàn giao đúng dịch vụ đã mua, không chọn lại.
  final PurchasedCarrierLabel? carrierLabel;

  /// Số nhãn in được; in qua `GET /packing/packages/{id}/labels/{index}`.
  final int labelCount;

  /// Link nhãn không in được (không phải ảnh/PDF) — mở ngoài để xem.
  final List<String> labelLinks;

  Map<String, dynamic> toJson() => _$PackageDetailToJson(this);
}

/// Mã theo dõi / nhãn đơn tự có (Seller API, file nhập đơn, nhập tay) — hãng là chữ tự do
/// seller ghi.
@JsonSerializable()
class OutsideLabel {
  const OutsideLabel({this.carrierName, this.trackingNumber});

  factory OutsideLabel.fromJson(Map<String, dynamic> json) =>
      _$OutsideLabelFromJson(json);

  final String? carrierName;
  final String? trackingNumber;

  Map<String, dynamic> toJson() => _$OutsideLabelToJson(this);
}

@JsonSerializable(createFactory: false)
class PackageSearchParams extends PaginationParams {
  const PackageSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.status,
    this.orderId,
    this.shippingLineId,
    this.keyword,
    this.packageCodes,
    this.orderBy,
  });

  final PackageStatus? status;
  final String? orderId;
  final String? shippingLineId;
  final String? keyword;

  /// Khớp chính xác theo danh sách mã kiện, tối đa [shippingMaxCodes] mã.
  final List<String>? packageCodes;

  /// Tên cột [PackageOrderBy], có thể kèm `:asc` / `:desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$PackageSearchParamsToJson(this);
}

/// Một kiện nhìn từ danh sách.
///
/// ⚠️ Khác [PackageDetail] ở phần địa chỉ: bản danh sách trả **từng trường rời** chứ không
/// ghép sẵn thành `shipAddress` — muốn hiện một dòng thì tự nối.
@JsonSerializable()
class PackageView {
  const PackageView({
    required this.id,
    required this.packageCode,
    required this.status,
    required this.orderId,
    required this.orderCode,
    this.orderNumber,
    required this.orderStatus,
    this.shipName,
    this.shipPhone,
    this.shipAddress1,
    this.shipAddress2,
    this.shipProvince,
    this.shipCity,
    this.shipCountryCode,
    this.packedBy,
    this.packedByName,
    this.packedAt,
    this.weightGrams,
    this.lengthMm,
    this.widthMm,
    this.heightMm,
    this.shippingLineId,
  });

  factory PackageView.fromJson(Map<String, dynamic> json) =>
      _$PackageViewFromJson(json);

  final String id;
  final String packageCode;
  @JsonKey(unknownEnumValue: PackageStatus.unknown)
  final PackageStatus status;
  final String orderId;
  final String orderCode;
  final String? orderNumber;
  final String orderStatus;
  final String? shipName;
  final String? shipPhone;
  final String? shipAddress1;
  final String? shipAddress2;
  final String? shipProvince;
  final String? shipCity;
  final String? shipCountryCode;
  final String? packedBy;
  final String? packedByName;
  final String? packedAt;
  final int? weightGrams;
  final int? lengthMm;
  final int? widthMm;
  final int? heightMm;
  final String? shippingLineId;

  Map<String, dynamic> toJson() => _$PackageViewToJson(this);
}

@JsonSerializable(createFactory: false)
class ShipmentSearchParams extends PaginationParams {
  const ShipmentSearchParams({
    super.fromDate,
    super.toDate,
    super.page,
    super.pageSize,
    this.status,
    this.carrierId,
    this.shippingLineId,
    this.orderId,
    this.hasTracking,
    this.keyword,
    this.trackingNumbers,
    this.orderBy,
  });

  final ShipmentStatus? status;
  final String? carrierId;
  final String? shippingLineId;
  final String? orderId;

  /// `false` là **vận đơn chưa có mã tra cứu** — hàng đã bàn giao mà không tra được ở đâu.
  final bool? hasTracking;
  final String? keyword;

  /// Khớp chính xác theo danh sách mã vận đơn, tối đa [shippingMaxCodes] mã.
  final List<String>? trackingNumbers;

  /// Tên cột [ShipmentOrderBy], có thể kèm `:asc` / `:desc`.
  final String? orderBy;

  @override
  Map<String, dynamic> toJson() => _$ShipmentSearchParamsToJson(this);
}

@JsonSerializable(createFactory: false)
class CreatePackageInput {
  const CreatePackageInput({required this.orderId});

  final String orderId;

  Map<String, dynamic> toJson() => _$CreatePackageInputToJson(this);
}

@JsonSerializable(createFactory: false)
class ScanUnitInput {
  const ScanUnitInput({required this.unitId});

  final String unitId;

  Map<String, dynamic> toJson() => _$ScanUnitInputToJson(this);
}

/// `remaining = 0` nghĩa là đã đủ chiếc, bàn giao được.
@JsonSerializable()
class ScanUnitResult {
  const ScanUnitResult({required this.unitCode, required this.remaining});

  factory ScanUnitResult.fromJson(Map<String, dynamic> json) =>
      _$ScanUnitResultFromJson(json);

  final String unitCode;
  final int remaining;

  Map<String, dynamic> toJson() => _$ScanUnitResultToJson(this);
}

/// Chỉ ghi thêm, không ghi đè — kể cả khi hai nguồn nói khác nhau.
@JsonSerializable()
class ShipmentHistoryEntry {
  const ShipmentHistoryEntry({
    required this.id,
    required this.status,
    required this.occurredAt,
    required this.createdAt,
  });

  factory ShipmentHistoryEntry.fromJson(Map<String, dynamic> json) =>
      _$ShipmentHistoryEntryFromJson(json);

  final String id;
  @JsonKey(unknownEnumValue: ShipmentStatus.unknown)
  final ShipmentStatus status;
  final String occurredAt;
  final String createdAt;

  Map<String, dynamic> toJson() => _$ShipmentHistoryEntryToJson(this);
}

/// Vận đơn nhìn từ danh sách — **không kèm `history`**, dòng thời gian đọc ở bản chi tiết.
@JsonSerializable()
class ShipmentSummary {
  const ShipmentSummary({
    required this.id,
    required this.orderId,
    required this.orderCode,
    required this.packageId,
    required this.packageCode,
    required this.carrierCode,
    required this.carrierName,
    this.shippingLineCode,
    this.trackingNumber,
    this.trackingSource,
    this.trackingEnteredByName,
    this.trackingEnteredAt,
    this.labelS3Key,
    required this.status,
    required this.createdAt,
  });

  factory ShipmentSummary.fromJson(Map<String, dynamic> json) =>
      _$ShipmentSummaryFromJson(json);

  final String id;
  final String orderId;
  final String orderCode;
  final String packageId;
  final String packageCode;
  final String carrierCode;
  final String carrierName;
  final String? shippingLineCode;
  final String? trackingNumber;

  /// `null` ở vận đơn cũ — lúc đó BE chưa ghi nguồn của mã tracking.
  @JsonKey(unknownEnumValue: TrackingSource.unknown)
  final TrackingSource? trackingSource;
  final String? trackingEnteredByName;
  final String? trackingEnteredAt;

  /// `null` khi hãng chưa có tích hợp in nhãn.
  final String? labelS3Key;
  @JsonKey(unknownEnumValue: ShipmentStatus.unknown)
  final ShipmentStatus status;
  final String createdAt;

  Map<String, dynamic> toJson() => _$ShipmentSummaryToJson(this);
}

/// Vận đơn của một kiện. [history] sắp cũ nhất trước.
@JsonSerializable()
class Shipment extends ShipmentSummary {
  const Shipment({
    required super.id,
    required super.orderId,
    required super.orderCode,
    required super.packageId,
    required super.packageCode,
    required super.carrierCode,
    required super.carrierName,
    super.shippingLineCode,
    super.trackingNumber,
    super.trackingSource,
    super.trackingEnteredByName,
    super.trackingEnteredAt,
    super.labelS3Key,
    required super.status,
    required super.createdAt,
    required this.history,
  });

  factory Shipment.fromJson(Map<String, dynamic> json) =>
      _$ShipmentFromJson(json);

  final List<ShipmentHistoryEntry> history;

  @override
  Map<String, dynamic> toJson() => _$ShipmentToJson(this);
}

/// Một dòng file nhập mã vận đơn sau khi đối chiếu: gắn vào vận đơn nào, đổi gì.
@JsonSerializable()
class TrackingImportRow {
  const TrackingImportRow({
    required this.rowNumber,
    required this.orderCode,
    required this.trackingNumber,
    this.shipmentId,
    this.carrierName,
    this.previousTrackingNumber,
    required this.action,
    required this.errors,
    required this.warnings,
  });

  factory TrackingImportRow.fromJson(Map<String, dynamic> json) =>
      _$TrackingImportRowFromJson(json);

  final int rowNumber;
  final String orderCode;
  final String trackingNumber;
  final String? shipmentId;
  final String? carrierName;
  final String? previousTrackingNumber;
  @JsonKey(unknownEnumValue: TrackingImportRowAction.unknown)
  final TrackingImportRowAction action;
  final List<String> errors;
  final List<String> warnings;

  Map<String, dynamic> toJson() => _$TrackingImportRowToJson(this);
}

/// Kết quả xem trước / ghi. Ghi là tất cả hoặc không: còn lỗi → 422 `import_has_errors`,
/// `data` của body lỗi = kết quả này.
@JsonSerializable()
class TrackingImportResult {
  const TrackingImportResult({
    required this.fileName,
    required this.totalRows,
    required this.updateCount,
    required this.unchangedCount,
    required this.errorCount,
    required this.warningCount,
    required this.committed,
    required this.fileErrors,
    required this.rows,
  });

  factory TrackingImportResult.fromJson(Map<String, dynamic> json) =>
      _$TrackingImportResultFromJson(json);

  final String fileName;
  final int totalRows;
  final int updateCount;
  final int unchangedCount;
  final int errorCount;
  final int warningCount;
  final bool committed;
  final List<String> fileErrors;
  final List<TrackingImportRow> rows;

  Map<String, dynamic> toJson() => _$TrackingImportResultToJson(this);
}

@JsonSerializable()
class CarrierDispatchSummary {
  const CarrierDispatchSummary({
    required this.orderId,
    required this.carrierName,
    this.serviceName,
    this.status,
    this.trackingNumber,
    this.labelUrl,
    this.errorMessage,
    this.lastOutcome,
    required this.updatedAt,
  });

  factory CarrierDispatchSummary.fromJson(Map<String, dynamic> json) =>
      _$CarrierDispatchSummaryFromJson(json);

  final String orderId;
  final String carrierName;

  /// Dịch vụ của lượt gửi hiện tại (VD "US Premium"); `null` khi chưa giữ chỗ gửi.
  final String? serviceName;

  /// Trạng thái lượt gửi (`order_carrier_dispatches`); `null` khi chỉ có lượt bị chặn trước
  /// khi gửi hãng.
  final String? status;
  final String? trackingNumber;
  final String? labelUrl;
  final String? errorMessage;
  @JsonKey(unknownEnumValue: CarrierAttemptOutcome.unknown)
  final CarrierAttemptOutcome? lastOutcome;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$CarrierDispatchSummaryToJson(this);
}

/// Một lượt gửi Carrier: request gửi đi và response hãng trả về (đã giải mã), để tra lỗi.
@JsonSerializable()
class CarrierDispatchAttempt {
  const CarrierDispatchAttempt({
    required this.id,
    required this.attemptId,
    required this.adapterKey,
    this.carrierName,
    this.actorName,
    required this.phase,
    this.httpStatus,
    this.requestPreview,
    required this.requestTruncated,
    this.responsePreview,
    required this.responseTruncated,
    required this.outcome,
    this.errorCode,
    required this.createdAt,
    this.request,
    this.response,
  });

  factory CarrierDispatchAttempt.fromJson(Map<String, dynamic> json) =>
      _$CarrierDispatchAttemptFromJson(json);

  final String id;
  final String attemptId;
  final String adapterKey;
  final String? carrierName;
  final String? actorName;
  final String phase;
  final int? httpStatus;
  final Map<String, dynamic>? requestPreview;
  final bool requestTruncated;
  final Map<String, dynamic>? responsePreview;
  final bool responseTruncated;
  final String outcome;
  final String? errorCode;
  final String createdAt;
  final Object? request;
  final Object? response;

  Map<String, dynamic> toJson() => _$CarrierDispatchAttemptToJson(this);
}

/// `data` của `POST /api/v1/orders/{orderId}/carrier-dispatch/manual` — "Chọn nhà vận
/// chuyển thủ công".
@JsonSerializable()
class ManualCarrierDispatchResult {
  const ManualCarrierDispatchResult({
    required this.orderId,
    required this.orderCode,
    required this.status,
    required this.carrierId,
    required this.carrierName,
    required this.shippingLineId,
    required this.serviceName,
    required this.trackingNumber,
    this.previousStatus,
    required this.alreadyApplied,
    required this.lenfulTrackingQueued,
  });

  factory ManualCarrierDispatchResult.fromJson(Map<String, dynamic> json) =>
      _$ManualCarrierDispatchResultFromJson(json);

  final String orderId;
  final String orderCode;

  /// Luôn là `created`.
  final String status;
  final String carrierId;
  final String carrierName;
  final String shippingLineId;
  final String serviceName;
  final String trackingNumber;

  /// Trạng thái lượt Carrier cũ đã bị thay (rejected/uncertain/…); null = đơn chưa từng có
  /// lượt Carrier.
  final String? previousStatus;

  /// true = bấm lặp, đã ghi y hệt trước đó — không ghi lại, không phát webhook lần hai.
  final bool alreadyApplied;

  /// Đã xếp follow-up PUT tracking cho đối tác Lenful — chỉ khi đơn có order_number.
  final bool lenfulTrackingQueued;

  Map<String, dynamic> toJson() => _$ManualCarrierDispatchResultToJson(this);
}
