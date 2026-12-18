// Port từ app/services/shipping.service.ts.

import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/carrier_tracking.dart';
import '../models/schemas/carrier_tracking_schema.dart';
import '../models/schemas/shipping_schema.dart';
import '../models/shipping.dart';

/// Đóng gói và vận chuyển. Nguyên tắc chi phối cả module: **một đơn đúng một kiện**, không
/// ship từng phần, không tách kiện, và kiện chỉ bàn giao được khi khớp đủ danh sách chiếc.
///
/// Đường nằm trên hai tiền tố khác nhau (`/shipping/*` và `/packing/*`) — giữ nguyên đường
/// thật, đừng "dọn" cho đều.
class ShippingService {
  const ShippingService(this._api);

  final ApiClient _api;

  /// Xem trước nhập mã vận đơn từ file theo quyền `Shipping.Tracking.Update` — không ghi gì,
  /// kết quả theo từng dòng (ghi mới / đã đúng / lỗi).
  Future<TrackingImportResult> importTrackingPreview(MultipartFile file) {
    return _api.post(
      '/shipping/tracking-import/preview',
      body: FormData.fromMap({'file': file}),
      decode: (json) => Decoders.object(json, TrackingImportResult.fromJson),
    );
  }

  /// Ghi mã vận đơn từ file — tất cả hoặc không; còn lỗi là 422 `import_has_errors`, khi đó
  /// `ApiException.data['data']` là [TrackingImportResult].
  Future<TrackingImportResult> importTrackingCommit(MultipartFile file) {
    return _api.post(
      '/shipping/tracking-import',
      body: FormData.fromMap({'file': file}),
      decode: (json) => Decoders.object(json, TrackingImportResult.fromJson),
    );
  }

  /// Danh mục dịch vụ vận chuyển theo quyền `Shipping.Package.View` — không phân trang.
  /// Bỏ trống `isActive` thì lấy hết.
  Future<List<ShippingLine>> getLines([ShippingLineParams? params]) {
    return _api.get(
      '/shipping/lines',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, ShippingLine.fromJson),
    );
  }

  // ── Master data: Đơn vị vận chuyển (Carrier) ──

  /// Danh mục hãng vận chuyển theo quyền `Shipping.Config.View`.
  Future<List<Carrier>> getCarriers([CarrierParams? params]) {
    return _api.get(
      '/shipping/carriers',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, Carrier.fromJson),
    );
  }

  /// Tạo hãng theo quyền `Shipping.Config.Manage`. 409 `carrier_code_taken`.
  Future<Carrier> createCarrier(CreateCarrierInput payload) {
    return _api.post(
      '/shipping/carriers',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Carrier.fromJson),
    );
  }

  Future<Carrier> updateCarrier(String carrierId, UpdateCarrierInput payload) {
    return _api.put(
      '/shipping/carriers/$carrierId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Carrier.fromJson),
    );
  }

  Future<Carrier> setCarrierStatus(String carrierId, bool isActive) {
    return _api.post(
      '/shipping/carriers/$carrierId/status',
      body: SetActiveInput(isActive: isActive).toJson(),
      decode: (json) => Decoders.object(json, Carrier.fromJson),
    );
  }

  // ── Master data: Tuyến vận chuyển (Shipping Line) ──

  Future<ShippingLine> getLine(String lineId) {
    return _api.get(
      '/shipping/lines/$lineId',
      decode: (json) => Decoders.object(json, ShippingLine.fromJson),
    );
  }

  /// Tạo tuyến theo quyền `Shipping.Config.Manage`. 409 `shipping_line_code_taken` ·
  /// 422 `carrier_inactive`.
  Future<ShippingLine> createLine(CreateShippingLineInput payload) {
    return _api.post(
      '/shipping/lines',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ShippingLine.fromJson),
    );
  }

  Future<ShippingLine> updateLine(
    String lineId,
    UpdateShippingLineInput payload,
  ) {
    return _api.put(
      '/shipping/lines/$lineId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ShippingLine.fromJson),
    );
  }

  Future<ShippingLine> setLineStatus(String lineId, bool isActive) {
    return _api.post(
      '/shipping/lines/$lineId/status',
      body: SetActiveInput(isActive: isActive).toJson(),
      decode: (json) => Decoders.object(json, ShippingLine.fromJson),
    );
  }

  /// Gợi ý dịch vụ của một hãng theo điểm đến (chạy resolver ở BE). Dùng để kiểm tra phủ khi
  /// cấu hình và gợi ý lúc bàn giao kiện. Quyền `Shipping.Config.View` hoặc
  /// `Shipping.Package.View`.
  Future<ResolvedServicePreview> resolveService(
    String carrierId,
    ResolveServiceParams params,
  ) {
    return _api.get(
      '/shipping/carriers/$carrierId/resolve-service',
      query: params.toJson(),
      decode: (json) => Decoders.object(json, ResolvedServicePreview.fromJson),
    );
  }

  // ── Tích hợp hãng (credential store) — chỉ metadata, KHÔNG secret ──

  /// Trạng thái tích hợp của hãng theo `Shipping.Config.View`/`Package.View`. Không trả secret.
  Future<CarrierIntegrationView> getCarrierIntegration(String carrierId) {
    return _api.get(
      '/shipping/carriers/$carrierId/integration',
      decode: (json) => Decoders.object(json, CarrierIntegrationView.fromJson),
    );
  }

  /// Lưu cấu hình tích hợp theo `Shipping.Config.Manage`. Chỉ gửi field credential muốn đổi.
  Future<CarrierIntegrationView> updateCarrierIntegration(
    String carrierId,
    UpdateCarrierIntegrationInput payload,
  ) {
    return _api.put(
      '/shipping/carriers/$carrierId/integration',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, CarrierIntegrationView.fromJson),
    );
  }

  /// Kiểm tra kết nối theo `Shipping.Config.Manage`. Hiện trả
  /// `carrier_adapter_test_not_supported`.
  Future<void> testCarrierIntegration(String carrierId) {
    return _api.post('/shipping/carriers/$carrierId/integration/test');
  }

  /// Hàng chờ đóng gói theo quyền `Shipping.Package.View` — chỉ đơn đã đủ toàn bộ chiếc đạt
  /// QC mới vào đây. Đơn đã mở kiện vẫn nằm trong danh sách kèm số chiếc đã quét.
  Future<PaginatedData<PackingQueueRow>> getPackingQueue([
    PackingQueueParams? params,
  ]) {
    return _api.get(
      '/packing/queue',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, PackingQueueRow.fromJson),
    );
  }

  /// Đơn đang gom đủ: đã có chiếc đạt QC nhưng chưa đủ cả đơn nên chưa vào hàng chờ đóng gói.
  /// Kèm tiến độ từng dòng. Chỉ để xem.
  Future<PaginatedData<GatheringOrderRow>> getGatheringOrders([
    PackingQueueParams? params,
  ]) {
    return _api.get(
      '/packing/queue',
      query: {...?params?.toJson(), 'view': 'gathering'},
      decode: (json) =>
          PaginatedData.fromJson(json, GatheringOrderRow.fromJson),
    );
  }

  /// Danh sách kiện theo quyền `Shipping.Package.View`.
  ///
  /// ⚠️ Địa chỉ ở đây là **từng trường rời**, không ghép sẵn như [getPackage] — xem
  /// [PackageView].
  Future<PaginatedData<PackageView>> getPackages([
    PackageSearchParams? params,
  ]) {
    return _api.get(
      '/packing/packages',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, PackageView.fromJson),
    );
  }

  /// Danh sách vận đơn theo quyền `Shipping.Package.View` — **không kèm dòng thời gian**, cái
  /// đó đọc ở [getShipment].
  ///
  /// `hasTracking: false` lọc ra vận đơn chưa có mã tra cứu: hàng đã bàn giao cho hãng mà
  /// không tra được ở đâu.
  Future<PaginatedData<ShipmentSummary>> searchShipments([
    ShipmentSearchParams? params,
  ]) {
    return _api.get(
      '/shipping/shipments',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, ShipmentSummary.fromJson),
    );
  }

  // ── Theo dõi tracking từ API hãng (HPW, KL) ──

  /// Đơn đã có dispatch `created` kèm mã nội bộ của hãng, nối dữ liệu tracking đã lưu.
  Future<PaginatedData<CarrierTrackingListItem>> searchCarrierTracking(
    TrackingScreenQuery params,
  ) {
    return _api.get(
      '/shipping/tracking',
      query: params.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, CarrierTrackingListItem.fromJson),
    );
  }

  /// Đếm tracking chậm vận chuyển của xưởng: tạo label quá `thresholdDays` ngày mà chưa in
  /// transit. `byCarrier` luôn đủ HPW + KL; `notFetched` (chưa lấy được dữ liệu) nằm trong
  /// `total`. Kèm khối `slowArrival`: rời VN quá N ngày mà chưa tới nước đích (`unavailable`
  /// khi chưa có cột).
  Future<CarrierTrackingSlowSummaryResponse> getCarrierTrackingSlowSummary() {
    return _api.get(
      '/shipping/tracking/slow-summary',
      decode: (json) =>
          Decoders.object(json, CarrierTrackingSlowSummaryResponse.fromJson),
    );
  }

  /// Chi tiết tracking của một đơn, kèm toàn bộ sự kiện.
  Future<CarrierTrackingDetail> getCarrierTracking(String orderId) {
    return _api.get(
      '/shipping/tracking/$orderId',
      decode: (json) => Decoders.object(json, CarrierTrackingDetail.fromJson),
    );
  }

  /// Gọi API hãng lấy lại tracking, tối đa [carrierTrackingRefreshLimit] đơn; kết quả theo
  /// từng đơn.
  Future<CarrierTrackingRefreshResult> refreshCarrierTracking(
    List<String> orderIds,
  ) {
    return _api.post(
      '/shipping/tracking/refresh',
      body: CarrierTrackingRefreshInput(orderIds: orderIds).toJson(),
      decode: (json) =>
          Decoders.object(json, CarrierTrackingRefreshResult.fromJson),
    );
  }

  /// Ghi tay trạng thái tracking theo quyền `Shipping.Tracking.Update` — trạng thái bị khoá,
  /// làm mới từ hãng không ghi đè. `status: null` bỏ ghi tay, quay về trạng thái hãng trả.
  /// Không đổi trạng thái đơn / vận đơn.
  Future<CarrierTrackingManualStatusResult> setCarrierTrackingManualStatus(
    List<String> orderIds,
    CarrierTrackingManualStatus? status, {
    String? note,
  }) {
    return _api.post(
      '/shipping/tracking/manual-status',
      body: CarrierTrackingManualStatusInput(
        orderIds: orderIds,
        status: status,
        note: (note == null || note.isEmpty) ? null : note,
      ).toJson(),
      decode: (json) =>
          Decoders.object(json, CarrierTrackingManualStatusResult.fromJson),
    );
  }

  /// Mở kiện cho một đơn theo quyền `Shipping.Pack`.
  ///
  /// Gọi lần hai — hoặc hai người bấm cùng lúc — thì người sau nhận 409 chứ không tạo kiện
  /// thứ hai; lúc đó đọc lại đơn để lấy `packageId` đã có.
  /// 404 `order_not_found` · 422 `order_not_ready_to_ship` · 409 `package_exists`.
  Future<PackageDetail> createPackage(CreatePackageInput payload) {
    return _api.post(
      '/packing/packages',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, PackageDetail.fromJson),
    );
  }

  /// Toàn cảnh một kiện theo quyền `Shipping.Package.View` — dữ liệu của màn hình đóng gói.
  /// 404 `package_not_found`.
  Future<PackageDetail> getPackage(String packageId) {
    return _api.get(
      '/packing/packages/$packageId',
      decode: (json) => Decoders.object(json, PackageDetail.fromJson),
    );
  }

  /// Quét một chiếc vào kiện theo quyền `Shipping.Pack`. `remaining = 0` là bàn giao được.
  ///
  /// Ba cửa chặn, mỗi cửa một kiểu nhầm: 422 `unit_wrong_order` (chiếc thuộc đơn khác) ·
  /// 422 `unit_not_qc_passed` · 409 `unit_already_packed`.
  /// Thêm 404 `unit_not_found` · 404 `package_not_found` · 422 `package_not_open`.
  Future<ScanUnitResult> scanUnit(String packageId, ScanUnitInput payload) {
    return _api.post(
      '/packing/packages/$packageId/scans',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ScanUnitResult.fromJson),
    );
  }

  /// Bàn giao kiện cho hãng và tạo vận đơn theo quyền `Shipping.Dispatch` — xong hết hoặc
  /// không gì cả.
  ///
  /// `weightGrams` tính bằng gam, ba cạnh tính bằng milimet; bỏ trống trọng lượng thì BE lấy
  /// tổng trọng lượng biến thể. Số gửi lên thắng số suy ra.
  /// Đơn tự mua nhãn (`outsideLabel` của kiện) thì bỏ trống `shippingLineId`.
  /// 404 `package_not_found` · 422 `package_incomplete` · 422 `shipping_line_not_found` ·
  /// 422 `shipping_line_required`.
  Future<Shipment> shipPackage(String packageId, ShipPackageInput payload) {
    return _api.post(
      '/packing/packages/$packageId/ship',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Shipment.fromJson),
    );
  }

  /// File nhãn vận chuyển thứ [index] của kiện (PDF/ảnh thô) để in. 404 `label_not_found`.
  Future<DownloadedFile> getPackageLabel(String packageId, int index) {
    return _api.download('/packing/packages/$packageId/labels/$index');
  }

  /// Vận đơn kèm dòng thời gian theo quyền `Shipping.Package.View`. `history` sắp cũ nhất
  /// trước và chỉ ghi thêm; `labelS3Key = null` khi hãng chưa có tích hợp in nhãn.
  Future<Shipment> getShipment(String shipmentId) {
    return _api.get(
      '/shipping/shipments/$shipmentId',
      decode: (json) => Decoders.object(json, Shipment.fromJson),
    );
  }

  /// Ghi một mốc trạng thái mới theo quyền `Shipping.Tracking.Update`. Mốc mới không ghi đè
  /// mốc cũ, kể cả khi hai nguồn nói khác nhau.
  ///
  /// ⚠️ Đường này tồn tại vì chưa có đồng bộ tự động từ hãng.
  Future<Shipment> addShipmentStatus(
    String shipmentId,
    AddShipmentStatusInput payload,
  ) {
    return _api.post(
      '/shipping/shipments/$shipmentId/status',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Shipment.fromJson),
    );
  }

  /// Ghi mã vận đơn gõ tay theo quyền `Shipping.Tracking.Update`. BE tự ghi
  /// `trackingSource = "manual"` kèm người gõ và thời điểm.
  Future<Shipment> updateTrackingNumber(
    String shipmentId,
    UpdateTrackingNumberInput payload,
  ) {
    return _api.put(
      '/shipping/shipments/$shipmentId/tracking-number',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Shipment.fromJson),
    );
  }
}
