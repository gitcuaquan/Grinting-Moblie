// Port từ shared/schemas/workshop.schema.ts.

import 'package:json_annotation/json_annotation.dart';

import '../auth.dart';

part 'workshop_schema.g.dart';

/// `timeZone` và `currency` đều tuỳ chọn ở BE (bỏ trống lấy `Asia/Ho_Chi_Minh` và `USD`), nhưng
/// form vẫn nên bắt chọn: **đơn vị tiền không đổi được** sau khi xưởng có đơn, phiếu kho hoặc
/// bảng giá — DB chặn bằng trigger.
@JsonSerializable(createFactory: false)
class CreateWorkshopInput {
  const CreateWorkshopInput({
    required this.code,
    required this.name,
    this.timeZone = 'Asia/Ho_Chi_Minh',
    this.currency = CurrencyCode.usd,
  });

  /// Chỉ gồm chữ và số, dài 2–12 ký tự. Không đổi được sau khi tạo.
  final String code;

  /// 1–200 ký tự.
  final String name;

  /// Tối đa 60 ký tự.
  final String timeZone;

  /// Chỉ `USD` hoặc `VND`.
  final CurrencyCode currency;

  Map<String, dynamic> toJson() => _$CreateWorkshopInputToJson(this);
}

/// Body `PUT /api/v1/workshops/{workshopId}/telegram-config`. Mọi field tuỳ chọn — không gửi =
/// giữ nguyên.
/// - `telegramBotToken`: không gửi / null / chuỗi rỗng → GIỮ token cũ.
/// - `clearBotToken: true` → xoá token (cách DUY NHẤT để xoá). Không được gửi kèm token mới.
/// - `telegramChatId`: không gửi → giữ; chuỗi rỗng → xoá.
/// - `telegramSlaEnabled: true` chỉ hợp lệ khi SAU cập nhật còn đủ token + chat id + ít nhất
///   1 giờ gửi (422).
/// - `telegramSlaSendTimes`: không gửi → giữ; gửi → thay toàn bộ (đã bỏ trùng + sắp). Chưa
///   migrate → 409.
@JsonSerializable(createFactory: false)
class UpdateWorkshopTelegramConfigInput {
  const UpdateWorkshopTelegramConfigInput({
    this.telegramSlaEnabled,
    this.telegramSlaSendTimes,
    this.telegramChatId,
    this.telegramBotToken,
    this.clearBotToken,
  });

  final bool? telegramSlaEnabled;

  /// Mỗi mốc dạng "HH:mm" 24h theo giờ xưởng. Gửi → thay toàn bộ danh sách.
  final List<String>? telegramSlaSendTimes;

  /// Số (VD `-1001234567890`) hoặc `@username` kênh. Muốn xoá thì gửi chuỗi rỗng (null bị bỏ
  /// khỏi JSON, nghĩa là giữ nguyên).
  final String? telegramChatId;

  /// Token BotFather `<bot_id>:<secret>`.
  final String? telegramBotToken;
  final bool? clearBotToken;

  Map<String, dynamic> toJson() =>
      _$UpdateWorkshopTelegramConfigInputToJson(this);
}

/// Body `POST /api/v1/workshops/{workshopId}/telegram-config/test`. Field nào không gửi / rỗng
/// thì lấy giá trị ĐÃ LƯU của xưởng.
@JsonSerializable(createFactory: false)
class TestWorkshopTelegramConfigInput {
  const TestWorkshopTelegramConfigInput({
    this.telegramBotToken,
    this.telegramChatId,
  });

  final String? telegramBotToken;
  final String? telegramChatId;

  Map<String, dynamic> toJson() =>
      _$TestWorkshopTelegramConfigInputToJson(this);
}

/// Body `POST /api/v1/workshops/{workshopId}/telegram-config/test-mode`: gửi mỗi 5 phút trong
/// [minutes] phút.
@JsonSerializable(createFactory: false)
class EnableTelegramTestModeInput {
  const EnableTelegramTestModeInput({this.minutes = 60});

  /// Số nguyên 5–120, mặc định 60.
  final int minutes;

  Map<String, dynamic> toJson() => _$EnableTelegramTestModeInputToJson(this);
}
