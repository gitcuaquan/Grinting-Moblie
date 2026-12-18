// Type khai báo ngay trong app/services/inventory.service.ts.

import 'package:json_annotation/json_annotation.dart';

part 'inventory_service_types.g.dart';

/// Payload của `setReceiptDraftAttachment`.
@JsonSerializable(createFactory: false)
class SetReceiptDraftAttachmentInput {
  const SetReceiptDraftAttachmentInput({required this.attachmentKey});

  /// URL đầy đủ của ảnh đã tải lên, không phải khoá S3.
  final String attachmentKey;

  Map<String, dynamic> toJson() => _$SetReceiptDraftAttachmentInputToJson(this);
}

/// Tham số của `exportStream`. Tên có tiền tố `Inventory` để không trùng với `exportStream`
/// của đơn hàng.
@JsonSerializable(createFactory: false)
class InventoryExportStreamParams {
  const InventoryExportStreamParams({
    required this.fromDate,
    required this.toDate,
    this.docTypes,
  });

  /// Mốc ISO đầy đủ; `toDate` không bao gồm.
  final String fromDate;
  final String toDate;

  /// CSV các giá trị `InventoryDocType` (VD `goods_receipt,stock_out`). Bỏ trống = mọi loại.
  final String? docTypes;

  Map<String, dynamic> toJson() => _$InventoryExportStreamParamsToJson(this);
}
