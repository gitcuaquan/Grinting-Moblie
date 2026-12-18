// Port từ shared/schemas/carrier-dispatch.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'carrier_dispatch_schema.g.dart';

/// Mã tracking nhập tay: chữ/số/gạch ngang, 4-64 ký tự (đã trim). So trùng không phân biệt
/// hoa thường ở server.
final manualTrackingNumberPattern = RegExp(r'^[A-Za-z0-9][A-Za-z0-9-]{3,63}$');

/// Body `POST /orders/{orderId}/carrier-dispatch/manual` — "Chọn nhà vận chuyển thủ công".
/// Cùng quyền như mua label qua API nhưng KHÔNG gọi hãng: người dùng tự chọn hãng + dịch vụ,
/// nhập trackingNumber; ghi lượt Carrier `created` giống hệt lượt API rồi phát webhook +
/// follow-up như luồng tự động.
@JsonSerializable(createFactory: false)
class ManualCarrierDispatchInput {
  const ManualCarrierDispatchInput({
    required this.carrierId,
    required this.shippingLineId,
    required this.trackingNumber,
    this.note,
    this.confirmReplace,
  });

  final String carrierId;

  /// Dịch vụ người dùng tự chọn (đang bật, thuộc [carrierId]). Không áp luật tự chọn dịch vụ
  /// của mua qua API.
  final String shippingLineId;

  /// Khớp [manualTrackingNumberPattern].
  final String trackingNumber;

  /// Tối đa 500 ký tự.
  final String? note;

  /// Xác nhận thay lượt Carrier đang ở trạng thái chưa rõ (uncertain/manual_required/sending
  /// quá hạn).
  final bool? confirmReplace;

  Map<String, dynamic> toJson() => _$ManualCarrierDispatchInputToJson(this);
}
