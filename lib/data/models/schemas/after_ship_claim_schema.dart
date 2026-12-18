// Port từ shared/schemas/after-ship-claim.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../order.dart';

part 'after_ship_claim_schema.g.dart';

const int afterShipClaimMaxPhotos = 8;
const int afterShipClaimDescriptionMax = 1000;

/// Ảnh chứng minh của khiếu nại, đã tải lên S3.
@JsonSerializable(createFactory: false)
class AfterShipClaimInputPhoto {
  const AfterShipClaimInputPhoto({required this.s3Key});

  final String s3Key;

  Map<String, dynamic> toJson() => _$AfterShipClaimInputPhotoToJson(this);
}

/// Khiếu nại sau giao — bắt buộc khi hoàn tiền / gửi lại dòng ĐÃ GIAO: lý do, ảnh chứng minh,
/// mô tả. Lỗi do sản xuất phải chỉ đúng chiếc bị lỗi (`unitIds`) — người chịu là QC đã kiểm đạt
/// từng chiếc, BE tự tra.
@JsonSerializable(createFactory: false)
class AfterShipClaimInput {
  const AfterShipClaimInput({
    required this.fault,
    required this.description,
    required this.photos,
    this.unitIds = const [],
  });

  final AfterShipFault fault;

  /// 1–[afterShipClaimDescriptionMax] ký tự sau trim: ghi rõ khách báo gì.
  final String description;

  /// 1–[afterShipClaimMaxPhotos] ảnh.
  final List<AfterShipClaimInputPhoto> photos;

  /// Tối đa 500. Bắt buộc không rỗng khi `fault = production`.
  final List<String> unitIds;

  Map<String, dynamic> toJson() => _$AfterShipClaimInputToJson(this);
}

/// Một dòng cần hoàn tiền trong [AfterShipRefundInput.items].
@JsonSerializable(createFactory: false)
class AfterShipRefundInputItem {
  const AfterShipRefundInputItem({required this.itemId});

  final String itemId;

  Map<String, dynamic> toJson() => _$AfterShipRefundInputItemToJson(this);
}

/// Hoàn tiền dòng đã giao — thao tác của ĐƠN: chọn các dòng (luôn hoàn cả thành tiền của dòng)
/// + một khiếu nại.
@JsonSerializable(createFactory: false)
class AfterShipRefundInput {
  const AfterShipRefundInput({required this.items, required this.claim});

  /// 1–500 dòng.
  final List<AfterShipRefundInputItem> items;
  final AfterShipClaimInput claim;

  Map<String, dynamic> toJson() => _$AfterShipRefundInputToJson(this);
}
