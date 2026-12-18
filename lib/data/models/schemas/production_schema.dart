// Port từ shared/schemas/production.schema.ts.
//
// Bỏ qua `buildIssueReasonSchema` (helper dựng form, chỉ có trường `reason` — đã nằm trong
// `IssueBlanksInput`) và `StepAbortReasonSchema` (không export type, gộp vào `StepAbortInput`).
// BE giới hạn 500 ký tự cho lý do xuất phôi làm lại lẫn lý do huỷ bước.

import 'package:json_annotation/json_annotation.dart';

part 'production_schema.g.dart';

/// Trần của BE cho một lần chốt; quá thì trả `too_many_items`.
const int pickItemsMax = 500;

const int productionErrorMaxPhotos = 8;
const int productionErrorNoteMax = 1000;

/// Chốt dòng đơn: sinh chiếc hàng kèm mã QR. 1–500 dòng mỗi lần chốt.
@JsonSerializable(createFactory: false)
class PickItemsInput {
  const PickItemsInput({required this.orderItemIds});

  final List<String> orderItemIds;

  Map<String, dynamic> toJson() => _$PickItemsInputToJson(this);
}

/// Gỡ chốt — cùng hình dạng với chốt, và **không nhận lý do**.
typedef UnpickItemsInput = PickItemsInput;

/// Xuất phôi theo **dòng đơn + số chiếc**, không theo danh sách chiếc.
///
/// Dòng phải **đã chốt**, `quantity` không vượt số chiếc đang chờ phôi, và xuất được làm nhiều
/// lượt — lượt sau chỉ còn phần chưa xuất.
@JsonSerializable(createFactory: false)
class IssueBlanksInput {
  const IssueBlanksInput({required this.items, this.reason});

  /// Ít nhất 1 dòng.
  final List<IssueBlanksInputItem> items;

  /// Lý do xuất, tối đa 500 ký tự. Chỉ bắt buộc khi có hàng làm lại — thiếu thì BE trả 422
  /// `rework_reason_required`.
  final String? reason;

  Map<String, dynamic> toJson() => _$IssueBlanksInputToJson(this);
}

@JsonSerializable(createFactory: false)
class IssueBlanksInputItem {
  const IssueBlanksInputItem({
    required this.orderItemId,
    required this.quantity,
  });

  final String orderItemId;

  /// Số chiếc, ≥ 1.
  final int quantity;

  Map<String, dynamic> toJson() => _$IssueBlanksInputItemToJson(this);
}

@JsonSerializable(createFactory: false)
class MachineCheckinInput {
  const MachineCheckinInput({required this.machineId});

  final String machineId;

  Map<String, dynamic> toJson() => _$MachineCheckinInputToJson(this);
}

/// Check-out gửi `sessionId` của phiên đang mở, không phải `machineId`.
@JsonSerializable(createFactory: false)
class MachineCheckoutInput {
  const MachineCheckoutInput({required this.sessionId});

  final String sessionId;

  Map<String, dynamic> toJson() => _$MachineCheckoutInputToJson(this);
}

/// Việc người quét định làm khi gửi [StepScanInput].
@JsonEnum(alwaysCreate: true)
enum StepScanExpectedAction { start, end }

@JsonSerializable(createFactory: false)
class StepScanInput {
  const StepScanInput({
    required this.unitId,
    required this.stepId,
    this.machineId,
    this.expectedAction,
    this.advanceNext,
    this.printPosition,
  });

  final String unitId;
  final String stepId;

  /// Chỉ gửi khi bắt đầu bước dùng máy mà người thao tác đang mở nhiều máy cùng công nghệ.
  final String? machineId;

  /// Việc người quét định làm, theo trạng thái màn đang thấy. Cùng một endpoint vừa mở vừa
  /// đóng bước, nên quét trùng / bấm lại sau timeout mà không gửi cờ này sẽ đảo bước; có cờ
  /// thì trạng thái đã đổi → 409, không ghi gì.
  final StepScanExpectedAction? expectedAction;

  /// Một lần quét kết thúc bước trước và mở bước kế khi cùng nhân viên/cùng vùng; backend
  /// quyết định và ghi nguyên tử.
  final bool? advanceNext;

  /// Vùng thợ chọn khi BẮT ĐẦU (1–100 ký tự). Bỏ trống thì hệ thống tự lấy vùng kế theo thứ tự.
  final String? printPosition;

  Map<String, dynamic> toJson() => _$StepScanInputToJson(this);
}

/// Hoàn thành nhanh: đóng bước đang chạy + ghi xong các bước còn lại của VÙNG đang làm.
@JsonSerializable(createFactory: false)
class QuickFinishInput {
  const QuickFinishInput({required this.unitId});

  final String unitId;

  Map<String, dynamic> toJson() => _$QuickFinishInputToJson(this);
}

/// Báo lỗi ở vùng đang chạy của một chiếc: chọn lỗi trong Bộ lỗi (nơi báo `line`), ảnh bắt buộc,
/// ghi chú tuỳ chọn. Người làm, vùng, bước, máy BE lấy từ lượt đang chạy. Báo xong chiếc bị huỷ
/// và sinh chiếc làm lại.
@JsonSerializable(createFactory: false)
class ProductionErrorReportInput {
  const ProductionErrorReportInput({
    required this.unitId,
    required this.failureReasonId,
    this.note,
    required this.photos,
  });

  final String unitId;
  final String failureReasonId;

  /// Tối đa [productionErrorNoteMax] ký tự.
  final String? note;

  /// 1–[productionErrorMaxPhotos] ảnh.
  final List<ProductionErrorReportInputPhoto> photos;

  Map<String, dynamic> toJson() => _$ProductionErrorReportInputToJson(this);
}

@JsonSerializable(createFactory: false)
class ProductionErrorReportInputPhoto {
  const ProductionErrorReportInputPhoto({required this.s3Key});

  final String s3Key;

  Map<String, dynamic> toJson() =>
      _$ProductionErrorReportInputPhotoToJson(this);
}

/// Huỷ bước đang chạy. Lý do bắt buộc, để truy được vì sao bước phải làm lại.
@JsonSerializable(createFactory: false)
class StepAbortInput {
  const StepAbortInput({
    required this.reason,
    required this.unitId,
    required this.stepId,
  });

  /// 1–500 ký tự.
  final String reason;
  final String unitId;
  final String stepId;

  Map<String, dynamic> toJson() => _$StepAbortInputToJson(this);
}

/// Tạm dừng bước đang chạy cuối ca (không bắt nhập lý do; lượt vào lại sau mang
/// `checkin_kind = 'continue'`).
@JsonSerializable(createFactory: false)
class StepPauseInput {
  const StepPauseInput({required this.unitId, required this.stepId});

  final String unitId;
  final String stepId;

  Map<String, dynamic> toJson() => _$StepPauseInputToJson(this);
}

/// Ghi nhận một lượt in tem cho các chiếc vừa đưa vào hộp in.
@JsonSerializable(createFactory: false)
class RecordLabelPrintsInput {
  const RecordLabelPrintsInput({required this.unitIds});

  /// 1–1000 chiếc mỗi lượt in.
  final List<String> unitIds;

  Map<String, dynamic> toJson() => _$RecordLabelPrintsInputToJson(this);
}

/// Trạm Xuất Nhanh: một lần quét là mã đơn hoặc mã chiếc bất kỳ trong đơn.
@JsonSerializable(createFactory: false)
class ExpressScanInput {
  const ExpressScanInput({required this.code});

  /// 1–100 ký tự.
  final String code;

  Map<String, dynamic> toJson() => _$ExpressScanInputToJson(this);
}

/// Tra mã quét (chỉ đọc).
@JsonSerializable(createFactory: false)
class ScanResolveQuery {
  const ScanResolveQuery({required this.code});

  /// 1–100 ký tự.
  final String code;

  Map<String, dynamic> toJson() => _$ScanResolveQueryToJson(this);
}

/// "Đã vận chuyển" ở Trạm Xuất Nhanh — cân nặng chỉ gửi khi biến thể chưa khai trọng lượng.
@JsonSerializable(createFactory: false)
class ExpressShipInput {
  const ExpressShipInput({this.shippingLineId, this.weightGrams});

  /// Dịch vụ vận chuyển. `null` chỉ khi đơn tự có nhãn / mã theo dõi gửi kèm (web gửi `null`
  /// tường minh).
  @JsonKey(includeIfNull: true)
  final String? shippingLineId;

  /// Gram, nguyên dương, tối đa 200 000.
  final int? weightGrams;

  Map<String, dynamic> toJson() => _$ExpressShipInputToJson(this);
}
