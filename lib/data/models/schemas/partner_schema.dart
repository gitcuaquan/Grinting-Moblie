// Port từ shared/schemas/partner.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../order.dart';

part 'partner_schema.g.dart';

@JsonEnum(alwaysCreate: true)
enum PartnerOrderDesignType { mockup, design, embroidery }

/// Một vùng in khai thẳng trong [PartnerOrderItemPayload.positions].
@JsonSerializable(createFactory: false)
class PartnerOrderItemPosition {
  const PartnerOrderItemPosition({
    required this.printPosition,
    required this.driverQty,
  });

  /// 1–64 ký tự.
  final String printPosition;

  /// ≥ 0.
  final double driverQty;

  Map<String, dynamic> toJson() => _$PartnerOrderItemPositionToJson(this);
}

/// Một tệp của dòng đơn partner.
@JsonSerializable(createFactory: false)
class PartnerOrderItemDesign {
  const PartnerOrderItemDesign({
    required this.designType,
    required this.printPosition,
    required this.url,
    this.thumbUrl,
    this.fileExt,
    this.stitchCount,
    this.colorCount,
    this.stitchSource,
    this.note,
    this.isPrintOversize,
    this.isRedesignManual,
    this.isRedesignSpecial,
    this.isRedesignCustomSize,
    this.gangsheetWidthIn,
    this.gangsheetHeightIn,
  });

  final PartnerOrderDesignType designType;
  final String printPosition;

  /// URL, tối đa 2000 ký tự.
  final String url;
  final String? thumbUrl;
  final String? fileExt;
  final int? stitchCount;
  final int? colorCount;
  final DriverQtySource? stitchSource;
  final String? note;

  /// GangSheet metadata — oversize/redesign/custom-size theo vùng. Bỏ trống = mặc định false/null.
  final bool? isPrintOversize;
  final bool? isRedesignManual;
  final bool? isRedesignSpecial;
  final bool? isRedesignCustomSize;

  /// Inch, > 0.
  final double? gangsheetWidthIn;
  final double? gangsheetHeightIn;

  Map<String, dynamic> toJson() => _$PartnerOrderItemDesignToJson(this);
}

/// Một dòng đơn partner. Hai cách chỉ mặt hàng / công nghệ — server đổi về UUID:
/// - `variantSku` + `technologyCode` (VD `EMB`) — **nên dùng**, tra ở `GET /api/v1/partner/catalog`;
/// - `productVariantId` + `technologyId` (cách cũ, vẫn nhận).
///
/// `positions` bỏ trống thì suy từ `designs` theo thứ tự xuất hiện (= thứ tự chạy máy); số mũi
/// lấy từ `stitchCount` của tệp thêu. Phải có `designs` hoặc `positions`.
@JsonSerializable(createFactory: false)
class PartnerOrderItemPayload {
  const PartnerOrderItemPayload({
    this.itemId,
    this.itemID,
    this.externalItemId,
    this.sellerItemId,
    this.productVariantId,
    this.variantSku,
    this.technologyId,
    this.technologyCode,
    this.workflowId,
    required this.quantity,
    this.difficultyLevel,
    this.itemNote,
    this.driverQtySource,
    this.positions,
    this.optionMaterialIds,
    this.designs,
  });

  /// Mã dòng phía đối tác (≤128). Nhận nhiều tên khoá: `itemId`, `itemID`, `externalItemId`,
  /// `sellerItemId`.
  final String? itemId;
  // ignore: non_constant_identifier_names
  final String? itemID;
  final String? externalItemId;
  final String? sellerItemId;
  final String? productVariantId;
  final String? variantSku;
  final String? technologyId;
  final String? technologyCode;
  final String? workflowId;

  /// Ít nhất 1.
  final int quantity;
  final OrderDifficultyLevel? difficultyLevel;
  final String? itemNote;
  final DriverQtySource? driverQtySource;
  final List<PartnerOrderItemPosition>? positions;
  final List<String>? optionMaterialIds;
  final List<PartnerOrderItemDesign>? designs;

  Map<String, dynamic> toJson() => _$PartnerOrderItemPayloadToJson(this);
}

/// Payload tương thích `OrderCreateRequestDto` của partner API .NET.
@JsonSerializable(createFactory: false)
class PartnerOrderPayload {
  const PartnerOrderPayload({
    this.sellerId,
    required this.orderNumber,
    this.shipName,
    this.shipPhone,
    this.shipAddress1,
    this.shipAddress2,
    this.shipProvince,
    this.shipCity,
    this.shipCountryCode,
    this.shipPostalCode,
    this.shipEmail,
    this.note,
    this.carrierName,
    this.trackingNumber,
    this.labelUrl,
    required this.items,
  });

  final String? sellerId;

  /// Bắt buộc, không rỗng sau trim, tối đa 64. Không tự sinh.
  final String orderNumber;
  final String? shipName;
  final String? shipPhone;
  final String? shipAddress1;
  final String? shipAddress2;
  final String? shipProvince;
  final String? shipCity;
  final String? shipCountryCode;
  final String? shipPostalCode;

  /// Không bắt buộc và không chặn đơn: rỗng hoặc sai định dạng thì BE lưu null.
  final String? shipEmail;
  final String? note;

  /// Vận chuyển khách tự mua — tuỳ chọn, theo cả đơn. Lưu thành mã theo dõi / nhãn nhập tay.
  final String? carrierName;
  final String? trackingNumber;

  /// Link nhãn, phải bắt đầu bằng http(s)://.
  final String? labelUrl;

  /// 1–500 dòng.
  final List<PartnerOrderItemPayload> items;

  Map<String, dynamic> toJson() => _$PartnerOrderPayloadToJson(this);
}

/// Query của `GET /partner/catalog`.
@JsonSerializable(createFactory: false)
class PartnerCatalogQuery {
  const PartnerCatalogQuery({this.keyword, this.page, this.pageSize});

  /// Tối đa 100 ký tự.
  final String? keyword;
  final int? page;

  /// 1–100.
  final int? pageSize;

  Map<String, dynamic> toJson() => _$PartnerCatalogQueryToJson(this);
}
