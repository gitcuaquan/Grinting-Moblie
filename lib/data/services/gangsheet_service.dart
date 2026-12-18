// Port từ app/services/gangsheet.service.ts.
//
// Web đặt `timeout: 10000` cho các lệnh dựng lại thủ công; ApiClient chưa có timeout riêng
// từng request nên các hàm đó dùng timeout chung.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/gangsheet.dart';
import '../models/gangsheet_service_types.dart';

class GangsheetService {
  const GangsheetService(this._api);

  final ApiClient _api;

  /// Cấu hình GangSheet của xưởng. `null` khi xưởng chưa có cấu hình.
  Future<WorkshopGangSheetSettings?> getWorkshopSettings(String workshopId) {
    return _api.get(
      '/workshops/${Uri.encodeComponent(workshopId)}/gangsheet-settings',
      decode: (json) => json == null
          ? null
          : Decoders.object(json, WorkshopGangSheetSettings.fromJson),
    );
  }

  Future<WorkshopGangSheetSettings> updateWorkshopSettings(
    String workshopId,
    WorkshopGangSheetSettingsPatch payload,
  ) {
    return _api.patch(
      '/workshops/${Uri.encodeComponent(workshopId)}/gangsheet-settings',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, WorkshopGangSheetSettings.fromJson),
    );
  }

  Future<List<GangSheetFooterTemplate>> getFooterTemplates() {
    return _api.get(
      '/gangsheet-footer-templates',
      decode: (json) => Decoders.list(json, GangSheetFooterTemplate.fromJson),
    );
  }

  /// Trang tấm cụm + thống kê cùng phạm vi (ngày + tìm kiếm) + dòng đang chặn thứ tự.
  /// Lọc/phân trang ở server.
  Future<GangSheetClusterMonitor> getClusters([
    GangSheetClusterListParams? params,
  ]) {
    return _api.get(
      '/gangsheet-clusters',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, GangSheetClusterMonitor.fromJson),
    );
  }

  /// `current: true` — chỉ lượt dựng hiện hành (cùng số với tóm tắt ở màn tấm cụm).
  Future<PaginatedData<GangSheetRenderJobRow>> getRenderJobs([
    GangSheetRenderJobsParams? params,
  ]) {
    return _api.get(
      '/gangsheet-render-jobs',
      query: params?.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, GangSheetRenderJobRow.fromJson),
    );
  }

  Future<GangSheetMissingJobList> getMissingRenderJobs() {
    return _api.get(
      '/gangsheet-render-jobs/missing',
      decode: (json) => Decoders.object(json, GangSheetMissingJobList.fromJson),
    );
  }

  Future<GangSheetClusterDetail> getCluster(String clusterId) {
    return _api.get(
      '/gangsheet-clusters/${Uri.encodeComponent(clusterId)}',
      decode: (json) => Decoders.object(json, GangSheetClusterDetail.fromJson),
    );
  }

  /// Xếp lại một tấm cụm `failed` (giữ nguyên item/thứ tự). 409 không còn lỗi · 422 item
  /// không còn hiện hành.
  Future<RetryGangSheetClusterResult> retryCluster(String clusterId) {
    return _api.post(
      '/gangsheet-clusters/${Uri.encodeComponent(clusterId)}/retry',
      decode: (json) =>
          Decoders.object(json, RetryGangSheetClusterResult.fromJson),
    );
  }

  /// Tải file tấm cụm. Không tự ghi nhận "đã tải" — phải gọi [recordClusterDownload] sau khi
  /// đã nhận đủ file.
  Future<DownloadedFile> downloadClusterFile(String clusterId) {
    return _api.download(
      '/gangsheet-clusters/${Uri.encodeComponent(clusterId)}/file',
    );
  }

  /// Ghi nhận một lần tải đã xác nhận / đánh dấu thủ công. Cùng `requestKey` gửi lại không
  /// cộng thêm.
  Future<RecordGangSheetClusterDownloadResult> recordClusterDownload(
    String clusterId,
    RecordGangSheetClusterDownloadInput payload,
  ) {
    return _api.post(
      '/gangsheet-clusters/${Uri.encodeComponent(clusterId)}/downloads',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, RecordGangSheetClusterDownloadResult.fromJson),
    );
  }

  Future<RetryGangSheetResult> retryOrderGangSheet(String orderId) {
    return _api.post(
      '/orders/${Uri.encodeComponent(orderId)}/retry-gangsheet',
      decode: (json) => Decoders.object(json, RetryGangSheetResult.fromJson),
    );
  }

  Future<GangSheetManualRebuildJob> createManualRebuild(
    String orderId,
    CreateGangSheetManualRebuildInput payload,
  ) {
    return _api.post(
      '/orders/${Uri.encodeComponent(orderId)}/rebuild-gangsheet',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, GangSheetManualRebuildJob.fromJson),
    );
  }

  Future<GangSheetManualRebuildCapability> getManualRebuildCapability(
    String orderId,
    String designId,
  ) {
    return _api.get(
      '/orders/${Uri.encodeComponent(orderId)}/gangsheet-rebuilds/capability',
      query: {'designId': designId},
      decode: (json) =>
          Decoders.object(json, GangSheetManualRebuildCapability.fromJson),
    );
  }

  Future<List<GangSheetManualRebuildJob>> getManualRebuilds(String orderId) {
    return _api.get(
      '/orders/${Uri.encodeComponent(orderId)}/gangsheet-rebuilds',
      decode: (json) => Decoders.list(json, GangSheetManualRebuildJob.fromJson),
    );
  }

  Future<GangSheetManualRebuildJob> getManualRebuild(
    String orderId,
    String jobId,
  ) {
    return _api.get(
      '/orders/${Uri.encodeComponent(orderId)}/gangsheet-rebuilds/${Uri.encodeComponent(jobId)}',
      decode: (json) =>
          Decoders.object(json, GangSheetManualRebuildJob.fromJson),
    );
  }

  Future<GangSheetManualRebuildJob> cancelManualRebuild(
    String orderId,
    String jobId,
  ) {
    return _api.post(
      '/orders/${Uri.encodeComponent(orderId)}/gangsheet-rebuilds/${Uri.encodeComponent(jobId)}/cancel',
      decode: (json) =>
          Decoders.object(json, GangSheetManualRebuildJob.fromJson),
    );
  }
}
