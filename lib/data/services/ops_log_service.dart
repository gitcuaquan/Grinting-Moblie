// Port từ app/services/ops-log.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/ops_log.dart';
import '../models/ops_log_service_types.dart';

/// Log vận hành (bảng `ops_logs`), chỉ admin đọc được. Khác nhật ký nghiệp vụ
/// `AuditService`.
class OpsLogService {
  const OpsLogService(this._api);

  final ApiClient _api;

  /// Các ngày có log, kèm số phần tải về của mỗi ngày.
  Future<List<OpsLogDayWithParts>> getDays() {
    return _api.get(
      '/admin/ops-logs/days',
      decode: (json) => Decoders.list(json, OpsLogDayWithParts.fromJson),
    );
  }

  /// Một phần danh sách, mới nhất trước. Truyền `before` từ `nextBefore` của phần trước để
  /// tải tiếp.
  Future<OpsLogPage> search(OpsLogSearchParams params) {
    return _api.get(
      '/admin/ops-logs',
      query: params.toJson(),
      decode: (json) => Decoders.object(json, OpsLogPage.fromJson),
    );
  }

  /// Đủ nội dung một dòng, gồm request và response.
  Future<OpsLogEntry> getEntry(String id) {
    return _api.get(
      '/admin/ops-logs/entry',
      query: {'id': id},
      decode: (json) => Decoders.object(json, OpsLogEntry.fromJson),
    );
  }

  /// Tải một phần log, mỗi phần 2000 dòng.
  Future<DownloadedFile> download(String date, int part) {
    return _api.download(
      '/admin/ops-logs/download',
      query: {'date': date, 'part': part},
    );
  }
}
