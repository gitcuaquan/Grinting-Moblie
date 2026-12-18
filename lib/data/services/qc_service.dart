// Port từ app/services/qc.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/qc.dart';
import '../models/qc_service_types.dart';

/// Kiểm ở cấp từng chiếc và kiểm 100%, mỗi chiếc một bộ ảnh riêng. Kết quả chỉ ghi thêm —
/// không có đường sửa hay xoá một lần kiểm; đổi ý thì ghi bản mới.
class QcService {
  const QcService(this._api);

  final ApiClient _api;

  /// Hàng đợi kiểm theo quyền `QC.View` — chỉ chiếc đã chạy hết bộ bước mới vào đây.
  Future<PaginatedData<QcQueueRow>> getQueue([QcQueueParams? params]) {
    return _api.get(
      '/qc/queue',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, QcQueueRow.fromJson),
    );
  }

  /// Mọi lần kiểm của một chiếc theo quyền `QC.View`, mới nhất trước, mỗi lần kèm bộ ảnh riêng.
  /// Đây là chỗ đọc được ai đảo kết luận, lúc nào, dựa trên ảnh gì. [includeLineage] kèm các lần
  /// kiểm của chiếc gốc khi đây là chiếc làm lại.
  Future<List<QcInspection>> getInspections(
    String unitId, [
    bool includeLineage = false,
  ]) {
    return _api.get(
      '/qc/units/$unitId/inspections',
      query: includeLineage ? {'lineage': '1'} : null,
      decode: (json) => Decoders.list(json, QcInspection.fromJson),
    );
  }

  /// Ghi kết quả đạt theo quyền `QC.Inspect`. Ảnh bắt buộc kể cả khi đạt — bằng chứng bảo vệ
  /// xưởng khi khách khiếu nại. Đơn đủ chiếc thì tự sang chờ đóng gói.
  /// 400 `qc_product_photo_required` · 404 `unit_not_found` · 422 `unit_not_waiting_qc`.
  Future<QcPassResult?> pass(QcPassInput payload) {
    return _api.post(
      '/qc/inspections/pass',
      body: payload.toJson(),
      decode: (json) =>
          json == null ? null : Decoders.object(json, QcPassResult.fromJson),
    );
  }

  /// Ghi kết quả trượt theo quyền `QC.Inspect` — chiếc hỏng chuyển `scrapped` nhưng giữ nguyên
  /// tiến trình để truy thu, đồng thời sinh một chiếc làm lại ở trạng thái chờ xuất phôi.
  ///
  /// Item hỏng lặp lại từ 2 lần trở lên sinh nhật ký cảnh báo cho Admin. Không giới hạn số lần
  /// làm lại. 400 `qc_defect_photo_required` · 404 `unit_not_found` · 422 `unit_not_waiting_qc`
  /// · `invalid_failure_reason`.
  Future<QcFailResult> fail(QcFailInput payload) {
    return _api.post(
      '/qc/inspections/fail',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, QcFailResult.fromJson),
    );
  }

  /// Gán/đổi/xoá nguyên nhân cho một lần kiểm KHÔNG ĐẠT đã ghi (xác định nguyên nhân sau), theo
  /// quyền `QC.Inspect`. `failureReasonId = null` = xoá về "chưa xác định".
  /// 404 `qc_inspection_not_found` · 422 `qc_inspection_not_fail` / `invalid_failure_reason`.
  Future<void> assignInspectionCause(
    String inspectionId,
    String? failureReasonId,
  ) {
    return _api.put<void>(
      '/qc/inspections/$inspectionId/cause',
      body: {'failureReasonId': failureReasonId},
    );
  }

  /// QC nhìn theo đơn, theo quyền `QC.View` — đây chính là đầu vào của khâu đóng gói.
  Future<PaginatedData<QcOrderProgress>> getOrderProgress([
    QcOrderProgressParams? params,
  ]) {
    return _api.get(
      '/qc/order-progress',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, QcOrderProgress.fromJson),
    );
  }

  /// Một lý do lỗi theo quyền `QC.View` — cùng shape với phần tử của [getFailureReasons].
  Future<QcFailureReason> getFailureReason(String reasonId) {
    return _api.get(
      '/qc/failure-reasons/$reasonId',
      decode: (json) => Decoders.object(json, QcFailureReason.fromJson),
    );
  }

  /// Danh mục lý do lỗi theo quyền `QC.View` — không phân trang. Gồm mục dùng chung của hệ
  /// thống và mục riêng của xưởng; mục riêng xếp trước.
  Future<List<QcFailureReason>> getFailureReasons([
    QcFailureReasonParams? params,
  ]) {
    return _api.get(
      '/qc/failure-reasons',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, QcFailureReason.fromJson),
    );
  }

  /// Công nghệ đang bật của xưởng (id/code/name) theo quyền `QC.View` — dùng để chọn "áp dụng
  /// cho công nghệ nào" khi khai nguyên nhân lỗi và để lọc danh mục theo công nghệ. Không cần
  /// thêm quyền `Technology.View`.
  Future<List<QcFailureReasonTechnology>> getWorkshopTechnologies() {
    return _api.get(
      '/qc/technologies',
      decode: (json) => Decoders.list(json, QcFailureReasonTechnology.fromJson),
    );
  }

  /// Khai lý do lỗi riêng của xưởng theo quyền `QC.Manage`.
  /// 409 `failure_reason_code_taken`.
  Future<QcFailureReason> createFailureReason(
    CreateQcFailureReasonInput payload,
  ) {
    return _api.post(
      '/qc/failure-reasons',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, QcFailureReason.fromJson),
    );
  }

  /// Sửa lý do lỗi theo quyền `QC.Manage`. `code` không sửa được (là khoá mà báo cáo gom nhóm
  /// theo), và không có đường xoá — thôi dùng thì đặt `isActive: false`.
  /// 404 `failure_reason_not_found` · 422 `failure_reason_is_shared` (mục dùng chung).
  Future<QcFailureReason> updateFailureReason(
    String reasonId,
    UpdateQcFailureReasonInput payload,
  ) {
    return _api.put(
      '/qc/failure-reasons/$reasonId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, QcFailureReason.fromJson),
    );
  }

  /// Xoá (mềm) nguyên nhân riêng của xưởng theo quyền `QC.Manage`. Chỉ xoá được mục CHƯA dùng
  /// và KHÔNG phải mục chuẩn hệ thống.
  /// 422 `failure_reason_is_shared` · 409 `failure_reason_in_use`.
  Future<void> deleteFailureReason(String reasonId) {
    return _api.delete<void>('/qc/failure-reasons/$reasonId');
  }
}
