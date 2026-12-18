// Port từ shared/types/workshop.ts. Bản thân `Workshop` nằm ở auth.dart (shared/types/auth.ts).

import 'package:json_annotation/json_annotation.dart';

part 'workshop.g.dart';

/// Cấu hình Telegram cảnh báo SLA của một xưởng — đúng `data` của
/// `GET/PUT /api/v1/workshops/{workshopId}/telegram-config`.
///
/// KHÔNG BAO GIỜ chứa bot token thô: chỉ `hasBotToken` và `botTokenMasked` (4 ký tự cuối).
@JsonSerializable()
class WorkshopTelegramSettings {
  const WorkshopTelegramSettings({
    required this.workshopId,
    required this.telegramSlaEnabled,
    this.telegramChatId,
    required this.hasBotToken,
    this.botTokenMasked,
    required this.telegramSlaSendTimes,
    this.telegramSlaTestUntil,
    required this.updatedAt,
  });

  factory WorkshopTelegramSettings.fromJson(Map<String, dynamic> json) =>
      _$WorkshopTelegramSettingsFromJson(json);

  final String workshopId;
  final bool telegramSlaEnabled;

  /// `null` = chưa cấu hình. Số (VD `-1001234567890`) hoặc `@username` kênh.
  final String? telegramChatId;
  final bool hasBotToken;

  /// Dạng che `••••abcd` (4 ký tự cuối); `null` khi chưa có token.
  final String? botTokenMasked;

  /// Mốc giờ gửi "HH:mm" theo giờ của xưởng, đã bỏ trùng + sắp tăng dần. Chưa migrate thì
  /// mặc định 6 mốc 08:00→18:00.
  final List<String> telegramSlaSendTimes;

  /// Chế độ test (gửi mỗi 5 phút) đang chạy tới lúc này, ISO UTC; `null` = không test / đã hết
  /// hạn / chưa migrate.
  final String? telegramSlaTestUntil;
  final String updatedAt;

  Map<String, dynamic> toJson() => _$WorkshopTelegramSettingsToJson(this);
}

/// Nguồn thông số đã dùng để gửi thử: từ body hay đã lưu trong DB.
@JsonEnum(alwaysCreate: true)
enum WorkshopTelegramTestResultSource {
  body,
  saved,
  @JsonValue('__unknown__')
  unknown,
}

/// `data` của `POST /api/v1/workshops/{workshopId}/telegram-config/test`.
@JsonSerializable()
class WorkshopTelegramTestResult {
  const WorkshopTelegramTestResult({
    required this.sent,
    this.messageId,
    this.errorCode,
    this.description,
    required this.botTokenSource,
    required this.chatIdSource,
    this.level4Count,
  });

  factory WorkshopTelegramTestResult.fromJson(Map<String, dynamic> json) =>
      _$WorkshopTelegramTestResultFromJson(json);

  /// `true` = Telegram nhận tin. `false` = Telegram từ chối/lỗi mạng (HTTP vẫn 200, đọc
  /// [errorCode]).
  final bool sent;
  final int? messageId;

  /// error_code Telegram (401 sai token, 400 chat không tồn tại, 403 bot bị kick...); 0 = lỗi
  /// mạng/timeout.
  final int? errorCode;
  final String? description;
  @JsonKey(unknownEnumValue: WorkshopTelegramTestResultSource.unknown)
  final WorkshopTelegramTestResultSource botTokenSource;
  @JsonKey(unknownEnumValue: WorkshopTelegramTestResultSource.unknown)
  final WorkshopTelegramTestResultSource chatIdSource;

  /// Số đơn Mức 4 trong báo cáo thử vừa soạn (0 = đã gửi bản tóm tắt "Hiện không có đơn Mức 4").
  final int? level4Count;

  Map<String, dynamic> toJson() => _$WorkshopTelegramTestResultToJson(this);
}
