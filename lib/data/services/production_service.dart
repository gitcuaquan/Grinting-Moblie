// Port từ app/services/production.service.ts.

import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/production.dart';
import '../models/production_service_types.dart';
import '../models/production_sla.dart';
import '../models/schemas/production_schema.dart';
import '../models/schemas/production_sla_schema.dart';

class ProductionService {
  const ProductionService(this._api);

  final ApiClient _api;

  /// Phôi cần xuất của xưởng, gộp theo đơn → biến thể, theo quyền `Inventory.View`
  /// (màn của thủ kho, không phải `Production.View`). Mảng trần, không phân trang.
  Future<List<PickOrder>> getPickList([PickListParams? params]) {
    return _api.get(
      '/production/pick-list',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, PickOrder.fromJson),
    );
  }

  /// **Chốt dòng đơn** theo quyền `Inventory.StockOut`: sinh chiếc hàng kèm mã QR. Chiếc chỉ ra
  /// đời ở đây, không phải lúc tạo đơn — nên dòng `pending` có `units: []` là bình thường.
  ///
  /// ⚠️ Trả **kết quả một phần**: 200 kèm cả `picked` lẫn `rejected`. Dòng bị từ chối là **dữ
  /// liệu**, không phải exception. Chỉ khi không dòng nào chốt được mới ra 422.
  ///
  /// Mã trong `rejected[].errorCode`: `item_not_pending` · `already_picked` · `item_cancelled`;
  /// 400 `too_many_items` · `empty_selection` cho cả lần gọi.
  Future<PickResult> pickItems(PickItemsInput payload) {
    return _api.post(
      '/production/pick',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, PickResult.fromJson),
    );
  }

  /// **Gỡ chốt** theo quyền `Order.Revert` — không nhận lý do.
  ///
  /// ⚠️ Xoá **mềm** chiếc hàng: chốt lại sẽ ra mã chiếc mới, nên tem đã in của lần chốt trước
  /// phải bỏ đi. Đã xuất phôi (`blanks_already_issued`) hoặc đã quét bước
  /// (`already_in_production`) thì không gỡ được — muốn dừng hẳn thì huỷ dòng đơn.
  ///
  /// Cùng kiểu trả một phần như [pickItems]: đọc cả `unpicked` lẫn `rejected`.
  Future<UnpickResult> unpickItems(UnpickItemsInput payload) {
    return _api.post(
      '/production/unpick',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UnpickResult.fromJson),
    );
  }

  /// Xuất phôi cho các **dòng đơn** đã chốt, theo quyền `Inventory.StockOut`. Một lần xuất phục
  /// vụ đúng một đơn; phiếu, dòng phiếu, sổ cái và trạng thái unit ghi trong cùng một transaction.
  ///
  /// Phiếu sinh ra là **phiếu xuất kho với `issuePurpose = production`** — mục đích cố định.
  /// Muốn xuất mục đích khác thì lập phiếu ở màn Phiếu Kho (`inventory.createIssue`).
  ///
  /// Body nhận `items: [{ orderItemId, quantity }]` — dòng hàng và số chiếc, **không** phải
  /// danh sách chiếc. Xuất được làm nhiều lượt; lượt sau chỉ còn phần chưa xuất.
  ///
  /// Lỗi 422: `production_gate_unmet` (xem dưới) · `insufficient_stock` · `item_not_picked` ·
  /// `not_enough_waiting_units` · `invalid_quantity` · `quantity_exceeds_order` ·
  /// `multiple_orders` · `rework_reason_required`; 400 `empty_selection`;
  /// 404 `order_item_not_found`; 409 `ledger_blocked_during_count` (xưởng đang kiểm kê).
  ///
  /// `production_gate_unmet` là cửa chặn vào sản xuất: đơn còn thiếu số mũi, số màu, mockup,
  /// file thêu hoặc thông tin giao hàng thì phôi không được rời kho. `data` là
  /// [ProductionGateErrorData] — mảng từng mặt hàng kèm `missingText` tiếng Việt dựng sẵn.
  Future<IssueBlanksResult> issueBlanks(IssueBlanksInput payload) {
    return _api.post(
      '/production/issue-blanks',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, IssueBlanksResult.fromJson),
    );
  }

  /// Toàn cảnh chuyền theo quyền `Production.View`: máy kèm phiên đang mở và các unit đang làm
  /// được (chỉ status `material_issued` và `in_production`). `orderBy` chỉ sắp phần `units`.
  Future<ProductionFloor> getFloor([FloorParams? params]) {
    return _api.get(
      '/production/floor',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, ProductionFloor.fromJson),
    );
  }

  /// Chỉ danh sách máy kèm phiên đang mở — cho màn cập nhật trực tiếp, nhẹ hơn cả `/floor`.
  Future<List<MachineWithSession>> getFloorMachines() {
    return _api.get(
      '/production/floor',
      query: {'view': 'machines'},
      decode: (json) => Decoders.list(json, MachineWithSession.fromJson),
    );
  }

  /// Ghi một lượt in tem chiếc (nhãn sản xuất) cho các chiếc vừa đưa vào hộp in — gọi lúc mở
  /// hộp thoại in. 422 `label_prints_not_ready` khi DB chưa chạy migration 2026-10-06.
  Future<RecordLabelPrintsResult> recordLabelPrints(
    RecordLabelPrintsInput payload,
  ) {
    return _api.post(
      '/production/label-prints',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, RecordLabelPrintsResult.fromJson),
    );
  }

  /// Nhật ký mọi việc đã xảy ra với một chiếc, mới nhất trước: sinh chiếc, xuất/hoàn phôi, từng
  /// lượt bước, QC, đóng gói, in tem, thao tác trên dòng đơn. 404 `unit_not_found`.
  Future<List<UnitLogEntry>> getUnitLog(String unitCode) {
    return _api.get(
      '/production/units/$unitCode',
      query: {'view': 'log'},
      decode: (json) => Decoders.list(json, UnitLogEntry.fromJson),
    );
  }

  /// Tra máy theo mã in trên tem QR (phần sau tiền tố `M:`), theo quyền `Production.View`.
  /// 404 `machine_not_found`.
  Future<ResolvedMachine> resolveMachine(String machineCode) {
    return _api.get(
      '/production/machines/$machineCode',
      decode: (json) => Decoders.object(json, ResolvedMachine.fromJson),
    );
  }

  /// Tra unit theo mã in trên tem QR (phần sau tiền tố `U:`), kèm bước và bản thiết kế, theo
  /// quyền `Production.View`. 404 `unit_not_found`.
  Future<ResolvedUnit> resolveUnit(String unitCode) {
    return _api.get(
      '/production/units/$unitCode',
      decode: (json) => Decoders.object(json, ResolvedUnit.fromJson),
    );
  }

  /// Dữ liệu đúng khổ tem U:; chỉ đọc các trường cần in, thủ kho không xem được nhật ký sản xuất.
  Future<ResolveUnitLabelResult> resolveUnitLabel(String unitCode) {
    return _api.get(
      '/production/units/$unitCode',
      query: {'view': 'label'},
      decode: (json) => Decoders.object(json, ResolveUnitLabelResult.fromJson),
    );
  }

  /// Tra mã quét đa năng — mã đơn, mã dòng in trên GangSheet, mã chiếc hoặc tem `U:` — **chỉ
  /// đọc**, không ghi gì. Mở cho `Production.View/Execute`, `QC.View/Inspect`, `Shipping.Pack`.
  /// 404 `scan_code_not_found` · 409 `scan_code_ambiguous` · 422 `scan_code_invalid` /
  /// `scan_tag_not_item`.
  Future<ScanResolution> resolveScan(String code) {
    return _api.get(
      '/production/scan-resolve',
      query: {'code': code},
      decode: (json) => Decoders.object(json, ScanResolution.fromJson),
    );
  }

  /// Check-in máy theo quyền `Production.Execute` — trả Guid trần của phiên vừa mở.
  /// 404 `machine_not_found` · 422 `machine_not_active` · 409 `machine_busy` (một máy chỉ một
  /// người) · 422 `machine_not_production` (tài sản xưởng không mở phiên được).
  Future<String> checkinMachine(MachineCheckinInput payload) {
    return _api.post(
      '/production/machine-sessions',
      body: payload.toJson(),
      decode: (json) => json as String,
    );
  }

  /// Check-out — đóng phiên đang mở, theo quyền `Production.Execute`. Gửi `sessionId`, không
  /// phải `machineId`. 422 `session_not_open`.
  Future<void> checkoutMachine(MachineCheckoutInput payload) {
    return _api.post<void>(
      '/production/machine-sessions/close',
      body: payload.toJson(),
    );
  }

  /// Quét bước theo quyền `Production.Execute`. Cùng một endpoint cho cả hai lần quét — lần đầu
  /// bắt đầu, lần sau kết thúc; server tự suy ra.
  ///
  /// 422 `pick_machine` kèm `data.machines` ([PickMachineErrorData]) khi người thao tác đang mở
  /// nhiều máy cùng công nghệ — hiện dialog chọn máy rồi gọi lại chính request này kèm
  /// `machineId`. Các mã khác: `machine_required` · `machine_tech_mismatch` ·
  /// `machine_session_owner_mismatch` · `step_tech_mismatch` · `not_next_step` ·
  /// `step_in_progress` · `unit_not_ready` · `position_not_found` · `position_done` ·
  /// `no_steps_configured` · `no_positions_configured`; 409 `machine_capacity_exceeded` (máy đã
  /// giữ đủ số phôi nó chứa được); 404 `step_not_found` · `unit_not_found`.
  ///
  /// Tiến trình giờ là **bước × vị trí in**, đọc ở `unit.positions[]` của chi tiết đơn.
  Future<StepScanResult> scanStep(StepScanInput payload) {
    return _api.post(
      '/production/step-scans',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, StepScanResult.fromJson),
    );
  }

  /// Hoàn thành nhanh (quét lại tem chiếc): đóng bước đang chạy, ghi xong các bước còn lại của
  /// VÙNG đang làm, trả máy hết việc. Hết vùng → chờ QC; còn vùng → `remainingPositions` khác
  /// rỗng. 403 `step_owned_by_other` · 422 `step_not_in_progress` · `unit_not_ready`.
  Future<QuickFinishResult> quickFinish(QuickFinishInput payload) {
    return _api.post(
      '/production/quick-finishes',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, QuickFinishResult.fromJson),
    );
  }

  /// Báo lỗi ở vùng đang chạy (chọn lỗi trong Bộ lỗi): chiếc bị huỷ, sinh chiếc làm lại chờ xuất
  /// phôi. 422 `step_not_in_progress` · `invalid_failure_reason` · `qc_photo_*` (ảnh chưa có trên
  /// kho / không phải ảnh); 404 `unit_not_found`.
  Future<ProductionErrorReportResult> reportError(
    ProductionErrorReportInput payload,
  ) {
    return _api.post(
      '/production/error-reports',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, ProductionErrorReportResult.fromJson),
    );
  }

  /// Tạm dừng bước đang chạy khi hết ca, theo quyền `Production.Execute` — hôm sau quét lại để
  /// làm tiếp, không cần nhập lý do.
  /// 422 `step_not_in_progress`; 404 `unit_not_found` · `step_not_found`.
  Future<void> pauseStep(StepPauseInput payload) {
    return _api.post<void>('/production/step-pauses', body: payload.toJson());
  }

  /// Huỷ bước đang chạy, theo quyền `Production.Execute` — bước quay lại hàng chờ để làm lại.
  /// Lý do bắt buộc, không riêng ca máy hỏng.
  /// 422 `step_not_in_progress` · `abort_reason_required`; 404 `unit_not_found` ·
  /// `step_not_found`.
  Future<void> abortStep(StepAbortInput payload) {
    return _api.post<void>('/production/step-aborts', body: payload.toJson());
  }

  /// **Trạm Xuất Nhanh** theo quyền `Production.ExpressScan`, chỉ ở xưởng đã bật (403
  /// `feature_disabled`). `code` là mã đơn hoặc mã chiếc trong đơn. Dòng đủ điều kiện được xuất
  /// phôi, ghi xong bước và QC đạt; dòng vướng (thiếu file, đang giữ, chạy dở…) trả về
  /// `outcome: blocked` kèm `reasons` — là **dữ liệu**, không phải exception.
  /// 404 `express_order_not_found`.
  Future<ExpressScanResult> expressScan(ExpressScanInput payload) {
    return _api.post(
      '/production/express-scans',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ExpressScanResult.fromJson),
    );
  }

  /// "Đã vận chuyển" ở Trạm Xuất Nhanh: mở kiện, đóng đủ chiếc và bàn giao qua dịch vụ đã chọn.
  /// 422 `order_not_ready_to_ship` (còn dòng chưa xong) · 409 `order_already_shipped` ·
  /// 400 `package_weight_unknown` (biến thể chưa khai trọng lượng — gửi lại kèm `weightGrams`).
  Future<ExpressShipResult> expressShip(
    String orderId,
    ExpressShipInput payload,
  ) {
    return _api.post(
      '/production/express/orders/$orderId/ship',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ExpressShipResult.fromJson),
    );
  }

  /// File nhãn vận chuyển thứ [index] của đơn (PDF/ảnh thô) để in. 404 `label_not_found`.
  Future<DownloadedFile> getExpressLabel(
    String orderId,
    int index, {
    CancelToken? cancelToken,
  }) {
    return _api.download(
      '/production/express/orders/$orderId/labels/$index',
      cancelToken: cancelToken,
    );
  }

  /// Tổng hợp số đơn chậm theo mức SLA cho dashboard và badge.
  Future<ProductionSlaSummary> getSlaSummary() {
    return _api.get(
      '/production/sla/summary',
      decode: (json) => Decoders.object(json, ProductionSlaSummary.fromJson),
    );
  }

  /// Danh sách các dòng đơn chậm sản xuất theo phân trang và lọc theo mức.
  Future<PaginatedData<ProductionSlaLateItem>> getLateItems([
    LateItemsQuery? params,
  ]) {
    return _api.get(
      '/production/sla/late-items',
      query: params?.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, ProductionSlaLateItem.fromJson),
    );
  }
}
