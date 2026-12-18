// Port từ app/services/workshop.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/auth.dart';
import '../models/schemas/workshop_schema.dart';
import '../models/workshop.dart';

class WorkshopService {
  const WorkshopService(this._api);

  final ApiClient _api;

  /// Danh sách xưởng theo quyền `Factory.View`. Admin thấy toàn bộ hệ thống, tài khoản khác chỉ
  /// thấy xưởng trong phạm vi (workshop_memberships).
  Future<List<Workshop>> getList() {
    return _api.get(
      '/workshops',
      decode: (json) => Decoders.list(json, Workshop.fromJson),
    );
  }

  /// Chi tiết 1 xưởng theo quyền `Factory.View`. 403 nếu tài khoản không phải Admin và xưởng
  /// nằm ngoài phạm vi (`workshop_out_of_scope`), 404 nếu không tồn tại.
  Future<Workshop> getById(String id) {
    return _api.get(
      '/workshops/$id',
      decode: (json) => Decoders.object(json, Workshop.fromJson),
    );
  }

  /// Tạo xưởng mới theo quyền `Factory.Create` (chỉ Admin theo seed hiện tại). `code` không đổi
  /// được sau khi tạo (đi vào tên bucket S3 + mã nghiệp vụ nội bộ). 409 nếu `code` đã tồn tại.
  Future<Workshop> create(CreateWorkshopInput payload) {
    return _api.post(
      '/workshops',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Workshop.fromJson),
    );
  }

  /// Bật/tắt Trạm Xuất Nhanh theo quyền `Factory.Manage`. Bật thì menu xưởng chỉ còn Trạm Xuất
  /// Nhanh, tắt thì về Trạm Sản Xuất. 403 `workshop_out_of_scope`, 404 `workshop_not_found`.
  Future<Workshop> setExpressScan(String id, bool enableExpressScan) {
    return _api.patch(
      '/workshops/$id/express-scan',
      body: {'enableExpressScan': enableExpressScan},
      decode: (json) => Decoders.object(json, Workshop.fromJson),
    );
  }

  /// Cấu hình Telegram cảnh báo đơn chậm của xưởng (`Factory.Manage` + đúng phạm vi xưởng).
  /// Không bao giờ có token thô: chỉ `hasBotToken` + `botTokenMasked`.
  Future<WorkshopTelegramSettings> getTelegramConfig(String id) {
    return _api.get(
      '/workshops/$id/telegram-config',
      decode: (json) =>
          Decoders.object(json, WorkshopTelegramSettings.fromJson),
    );
  }

  /// Lưu cấu hình Telegram. `telegramBotToken` không gửi/rỗng = giữ token cũ. 422
  /// `telegram_config_incomplete` khi bật mà thiếu token hoặc chat id.
  Future<WorkshopTelegramSettings> updateTelegramConfig(
    String id,
    UpdateWorkshopTelegramConfigInput payload,
  ) {
    return _api.put(
      '/workshops/$id/telegram-config',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, WorkshopTelegramSettings.fromJson),
    );
  }

  /// Gửi tin thử. Field không gửi thì BE lấy giá trị đã lưu. Không ghi DB. Telegram từ chối vẫn
  /// HTTP 200 với `sent: false`; 429 `telegram_test_too_frequent` khi bấm liên tục.
  Future<WorkshopTelegramTestResult> testTelegramConfig(
    String id,
    TestWorkshopTelegramConfigInput payload,
  ) {
    return _api.post(
      '/workshops/$id/telegram-config/test',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, WorkshopTelegramTestResult.fromJson),
    );
  }

  /// Bật chế độ TEST: worker gửi báo cáo mỗi 5 phút (kể cả 0 đơn) tới `now + minutes` (5–120,
  /// mặc định 60), không cần bật cảnh báo. Bật lại khi đang test = gia hạn tính từ bây giờ.
  /// 422 `telegram_config_incomplete` khi chưa lưu token / chat id; 409
  /// `telegram_send_times_not_migrated` khi chưa chạy migration.
  Future<WorkshopTelegramSettings> enableTelegramTestMode(
    String id, [
    EnableTelegramTestModeInput payload = const EnableTelegramTestModeInput(),
  ]) {
    return _api.post(
      '/workshops/$id/telegram-config/test-mode',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, WorkshopTelegramSettings.fromJson),
    );
  }

  /// Tắt sớm chế độ TEST (idempotent). 409 `telegram_send_times_not_migrated` khi chưa chạy
  /// migration.
  Future<WorkshopTelegramSettings> disableTelegramTestMode(String id) {
    return _api.delete(
      '/workshops/$id/telegram-config/test-mode',
      decode: (json) =>
          Decoders.object(json, WorkshopTelegramSettings.fromJson),
    );
  }
}
