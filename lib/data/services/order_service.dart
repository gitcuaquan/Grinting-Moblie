// Port từ app/services/order.service.ts.

import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/design.dart';
import '../models/label.dart';
import '../models/order.dart';
import '../models/order_import.dart';
import '../models/order_service_types.dart';
import '../models/schemas/after_ship_claim_schema.dart';
import '../models/schemas/carrier_dispatch_schema.dart';
import '../models/schemas/shipping_schema.dart';
import '../models/shipping.dart';

class OrderService {
  const OrderService(this._api);

  final ApiClient _api;

  /// Danh sách đơn theo quyền `Order.View`.
  ///
  /// Mỗi hàng là **nguyên khối chi tiết đơn** ([OrderListRow]), kèm `items[]` và `designs[]`
  /// của từng dòng — không cần gọi thêm [getById] chỉ để lấy tên hàng hay ảnh. Đổi lại `units`
  /// luôn rỗng và payload nặng hơn hẳn, nên đừng để `pageSize` chạm trần 200.
  Future<PaginatedData<OrderListRow>> search([OrderFilter? filter]) {
    return _api.post(
      '/orders/search',
      body: filter?.toJson() ?? <String, dynamic>{},
      decode: (json) => PaginatedData.fromJson(json, OrderListRow.fromJson),
    );
  }

  /// Từng lượt gửi Carrier của đơn (mới nhất trước), kèm request/response đã giải mã.
  /// 403 khi thiếu `Shipping.Dispatch`.
  Future<List<CarrierDispatchAttempt>> getCarrierResponses(String orderId) {
    return _api.get(
      '/orders/$orderId/carrier-responses',
      decode: (json) => Decoders.list(json, CarrierDispatchAttempt.fromJson),
    );
  }

  /// Ghi kết quả đối soát Carrier của đơn: hãng đã tạo vận đơn
  /// ([ReconcileCarrierConfirmedCreated]) hay chưa ([ReconcileCarrierConfirmedNotCreated]).
  Future<ReconcileCarrierResult> reconcileCarrier(
    String orderId,
    ReconcileCarrierInput payload,
  ) {
    return _api.post(
      '/orders/$orderId/carrier-reconcile',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ReconcileCarrierResult.fromJson),
    );
  }

  Future<List<CarrierDispatchSummary>> getCarrierDispatches(
    List<String> orderIds,
  ) {
    return _api.post(
      '/orders/carrier-dispatches',
      body: {'orderIds': orderIds},
      decode: (json) => Decoders.list(json, CarrierDispatchSummary.fromJson),
    );
  }

  /// Tải file nhãn vận chuyển của các đơn.
  Future<DownloadedFile> printCarrierLabels(List<String> orderIds) {
    return _api.download(
      '/orders/carrier-labels',
      method: 'POST',
      body: {'orderIds': orderIds},
    );
  }

  Future<ChooseCarrierResult> chooseCarrier(ChooseCarrierInput payload) {
    return _api.post(
      '/orders/choose-carrier',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ChooseCarrierResult.fromJson),
    );
  }

  /// Chọn nhà vận chuyển **thủ công** cho một đơn khi không mua được label qua API: không gọi
  /// hãng, chỉ ghi carrier + dịch vụ + tracking rồi gửi webhook cho đối tác như luồng tự động.
  /// Quyền `Shipping.Dispatch`. Gọi từng đơn một.
  ///
  /// Lỗi chính: 422 `validation_failed` (data = [{ field, message }]); 409
  /// `carrier_dispatch_already_created`, `carrier_dispatch_in_flight`,
  /// `carrier_dispatch_confirm_replace_required`, `tracking_number_in_use`,
  /// `carrier_manual_order_closed`.
  Future<ManualCarrierDispatchResult> chooseManualCarrier(
    String orderId,
    ManualCarrierDispatchInput payload,
  ) {
    return _api.post(
      '/orders/$orderId/carrier-dispatch/manual',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, ManualCarrierDispatchResult.fromJson),
    );
  }

  Future<OrderRedesignCapability> getRedesignCapability() {
    return _api.get(
      '/orders/redesign-capability',
      decode: (json) => Decoders.object(json, OrderRedesignCapability.fromJson),
    );
  }

  Future<OrderRedesignBatchResult> requestRedesign(
    CreateOrderRedesignInput payload,
  ) {
    return _api.post(
      '/orders/redesign',
      body: payload.toJson(),
      decode: (json) =>
          Decoders.object(json, OrderRedesignBatchResult.fromJson),
    );
  }

  Future<List<OrderRedesignJob>> getRedesignJobs(List<String> jobIds) {
    return _api.post(
      '/orders/redesign-jobs/status',
      body: {'jobIds': jobIds},
      decode: (json) => Decoders.list(json, OrderRedesignJob.fromJson),
    );
  }

  /// Dữ liệu xuất Excel dạng **luồng NDJSON** ([OrderExportChunk]): cùng bộ lọc với [search],
  /// bỏ phân trang (`page`/`pageSize` không dùng), server đẩy từng lô 200 đơn.
  /// Quá 20.000 đơn thì 400 `export_too_large` (lỗi thường, trước khi mở luồng).
  Stream<OrderExportChunk> exportStream({
    OrderFilter? filter,
    CancelToken? cancelToken,
  }) {
    return _api
        .ndjson(
          '/orders/export',
          method: 'POST',
          body: filter?.toJson() ?? <String, dynamic>{},
          cancelToken: cancelToken,
        )
        .map(OrderExportChunk.fromJson);
  }

  /// Số đơn theo trạng thái cho thanh lọc nhanh — cùng bộ lọc với [search], trừ `status`,
  /// `orderBy`, `page`, `pageSize` (không dùng).
  Future<OrderStatusCounts> statusCounts([OrderFilter? filter]) {
    return _api.post(
      '/orders/status-counts',
      body: filter?.toJson() ?? <String, dynamic>{},
      decode: (json) => Decoders.object(json, OrderStatusCounts.fromJson),
    );
  }

  /// Hàng đợi việc theo quyền `Order.View`: các dòng đơn chưa vào sản xuất được vì thiếu dữ
  /// liệu, sắp cũ nhất trước theo `orderCreatedAt`.
  ///
  /// Đây là **bộ lọc trên đơn PENDING**, không phải trạng thái đơn mới — khai đủ dữ liệu là
  /// dòng tự rời hàng đợi.
  Future<PaginatedData<OrderWorkQueueRow>> getWorkQueue([
    OrderWorkQueueParams? params,
  ]) {
    return _api.get(
      '/orders/work-queue',
      query: params?.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, OrderWorkQueueRow.fromJson),
    );
  }

  /// Tải file GangSheet **hiện hành** của một ảnh thiết kế. 409 `gangsheet_not_ready` khi file
  /// chưa dựng / đã cũ / đang dựng / lỗi. `file: print` = file nạp máy DTG (.arxp).
  Future<DownloadedFile> downloadDesignGangSheet(
    String orderId,
    String designId, {
    DownloadDesignGangSheetFile file = DownloadDesignGangSheetFile.preview,
  }) {
    return _api.download(
      '/orders/$orderId/designs/$designId/gangsheet-file',
      query: file == DownloadDesignGangSheetFile.print
          ? {'file': 'print'}
          : null,
    );
  }

  /// Chi tiết đơn theo quyền `Order.View` — cùng hình dạng với một hàng của [search], khác
  /// đúng một chỗ: ở đây `units` và `positions` mới có dữ liệu thật.
  Future<OrderDetail> getById(String orderId) {
    return _api.get(
      '/orders/$orderId',
      decode: (json) => Decoders.object(json, OrderDetail.fromJson),
    );
  }

  /// Nhật ký đơn: mọi thao tác trên đơn, dòng đơn, chiếc, lần kiểm, phiếu kho, kiện và vận đơn,
  /// mới nhất trước (tối đa 300). Nội bộ xưởng — seller nhận 403.
  Future<List<OrderLogEntry>> getLog(String orderId) {
    return _api.get(
      '/orders/$orderId',
      query: {'view': 'log'},
      decode: (json) => Decoders.list(json, OrderLogEntry.fromJson),
    );
  }

  /// Gửi lại hàng (`resend`) / tạo lại đơn (`recreate`) theo quyền `Order.Create` — sinh đơn
  /// MỚI nối về đơn gốc (`reference`), đơn gốc không đổi. Nhân sự xưởng; seller nhận 403.
  Future<ReorderResult> reorder(String orderId, ReorderInput payload) {
    return _api.post(
      '/orders/$orderId/reorders',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ReorderResult.fromJson),
    );
  }

  /// Hoàn tiền các dòng ĐÃ GIAO của đơn kèm khiếu nại (lý do, ảnh, mô tả, chiếc lỗi) — chỉ ghi
  /// khoản hoàn, không huỷ dòng, không hoàn kho.
  /// 409 `item_already_refunded` · 422 `item_not_shipped` · `claim_unit_*`.
  Future<RefundShippedResult> refundShipped(
    String orderId,
    AfterShipRefundInput payload,
  ) {
    return _api.post(
      '/orders/$orderId/after-ship-refunds',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, RefundShippedResult.fromJson),
    );
  }

  /// Chiếc đã giao của đơn + QC đã kiểm đạt — chọn chiếc lỗi khi hoàn tiền / gửi lại vì lỗi
  /// sản xuất.
  Future<List<AfterShipUnit>> getAfterShipUnits(String orderId) {
    return _api.get(
      '/orders/$orderId/after-ship-units',
      decode: (json) => Decoders.list(json, AfterShipUnit.fromJson),
    );
  }

  /// Thêm mã theo dõi / nhãn tự do cho đơn — không cần vận đơn.
  Future<OrderManualTracking> addManualTracking(
    String orderId,
    ManualTrackingInput payload,
  ) {
    return _api.post(
      '/orders/$orderId/manual-trackings',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, OrderManualTracking.fromJson),
    );
  }

  Future<OrderManualTracking> updateManualTracking(
    String orderId,
    String trackingId,
    ManualTrackingInput payload,
  ) {
    return _api.put(
      '/orders/$orderId/manual-trackings/$trackingId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, OrderManualTracking.fromJson),
    );
  }

  Future<void> removeManualTracking(String orderId, String trackingId) {
    return _api.delete<void>('/orders/$orderId/manual-trackings/$trackingId');
  }

  /// Tải file nhãn (PDF/ảnh, trường `file`) — trả `key` để gửi kèm `labelKey` khi lưu.
  Future<UploadManualTrackingLabelResult> uploadManualTrackingLabel(
    String orderId,
    MultipartFile file,
  ) {
    return _api.post(
      '/orders/$orderId/manual-trackings/label-file',
      body: FormData.fromMap({'file': file}),
      decode: (json) =>
          Decoders.object(json, UploadManualTrackingLabelResult.fromJson),
    );
  }

  /// Xem trước lô nhập đơn từ file (mẫu V2) theo quyền `Order.Import`: chạy đủ luật tạo đơn +
  /// chốt giá, **không ghi gì**, trả lỗi / cảnh báo theo từng dòng file. [sellerId] bắt buộc
  /// với nhân sự xưởng; seller bỏ trống.
  Future<OrderImportResult> importPreview({
    required MultipartFile file,
    String? sellerId,
  }) {
    return _api.post(
      '/orders/import/preview',
      body: _importForm(file, sellerId),
      decode: (json) => Decoders.object(json, OrderImportResult.fromJson),
    );
  }

  /// Lưu file đã tải lên và xếp hàng tạo đơn. Tham số như [importPreview].
  Future<OrderImportBatchResponse> importCommit({
    required MultipartFile file,
    String? sellerId,
  }) {
    return _api.post(
      '/orders/import',
      body: _importForm(file, sellerId),
      decode: (json) =>
          Decoders.object(json, OrderImportBatchResponse.fromJson),
    );
  }

  Future<OrderImportBatchProgress> getImportBatch(String batchId) {
    return _api.get(
      '/orders/import/${Uri.encodeComponent(batchId)}',
      decode: (json) =>
          Decoders.object(json, OrderImportBatchProgress.fromJson),
    );
  }

  /// Lịch sử lô nhập (tìm lại lô sau khi đóng modal / refresh). Seller chỉ thấy lô của chính mình.
  Future<PaginatedData<OrderImportBatchSummary>> listImportBatches([
    ListImportBatchesParams? params,
  ]) {
    return _api.get(
      '/orders/import',
      query: params?.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, OrderImportBatchSummary.fromJson),
    );
  }

  /// Danh sách order một lô đã tạo (phân trang) — truy vết batch → order.
  Future<PaginatedData<OrderImportCreatedOrder>> getImportBatchOrders(
    String batchId, [
    GetImportBatchOrdersParams? params,
  ]) {
    return _api.get(
      '/orders/import/${Uri.encodeComponent(batchId)}/orders',
      query: params?.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, OrderImportCreatedOrder.fromJson),
    );
  }

  /// Đọc label (PDF/ảnh qua URL https) để điền sẵn người nhận — đồng bộ, mất khoảng 10–20 giây.
  Future<LabelExtraction> extractLabel(String url) {
    return _api.post(
      '/orders/label-extract',
      body: {'url': url},
      decode: (json) => Decoders.object(json, LabelExtraction.fromJson),
    );
  }

  /// Tạo đơn và **chốt giá** theo quyền `Order.Create` — một transaction. Giá lấy từ cấu hình
  /// sản phẩm đang hiệu lực rồi đóng băng vào `snap_*`; đổi cấu hình giá sau không hồi tố.
  ///
  /// Bốn cửa chặn: tài khoản phải là seller · số đơn chưa dùng · biến thể thuộc xưởng và đang
  /// bật · mặt hàng đã khai vùng sản xuất và công nghệ. Cấu hình giá phải đủ cho mọi vị trí/công
  /// nghệ đã chọn.
  ///
  /// 404 `seller_not_found` · 422 `not_a_seller` · 409 `order_number_taken` ·
  /// 422 `variant_inactive` · `empty_order` · `invalid_quantity` · `too_many_items` ·
  /// 400 `design_url_required` · `stitch_on_non_embroidery` · `print_position_invalid` ·
  /// 422 `driver_unit_invalid` · `public_ref_gen_failed`.
  Future<CreateOrderResult> create(CreateOrderInput payload) {
    return _api.post(
      '/orders',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, CreateOrderResult.fromJson),
    );
  }

  /// Sửa **chỉ** thông tin giao hàng của đầu đơn theo quyền `Order.Edit` — để đơn thiếu
  /// `ship_info` qua được cửa xuất phôi. Không đụng seller/giá/trạng thái. Chỉ sửa khi đơn chưa
  /// rời xưởng. Trả cả envelope: `data` là **chi tiết đơn** đã cập nhật, `message` để hiện toast.
  /// 404 `order_not_found` · 422 `ship_update_not_allowed` · 400 validation (email/độ dài).
  Future<ApiEnvelope<OrderDetail>> updateShipping(
    String orderId,
    UpdateOrderShippingInput payload,
  ) {
    return _api.requestEnvelope(
      'PATCH',
      '/orders/$orderId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, OrderDetail.fromJson),
    );
  }

  /// Công nghệ dòng đơn đổi sang được — server chạy thử đúng các bước sửa dòng, không ghi gì.
  Future<OrderItemTechnologyOptions> getItemTechnologyOptions(
    String orderId,
    String itemId,
  ) {
    return _api.get(
      '/orders/$orderId/items/$itemId/technology-options',
      decode: (json) =>
          Decoders.object(json, OrderItemTechnologyOptions.fromJson),
    );
  }

  /// Sửa một **dòng đơn** theo quyền `Order.Edit` — chỉ dòng `pending`. BE tính lại giá và trả
  /// về **chi tiết đơn** mới.
  /// 404 `order_item_not_found` · 422 `item_not_pending` · `item_already_picked` ·
  /// `position_not_in_product` · `product_position_price_missing` ·
  /// 409 `item_changed_concurrently` (dòng đã bị đổi công nghệ ở nơi khác).
  Future<OrderDetail> updateItem(
    String orderId,
    String itemId,
    UpdateOrderItemInput payload,
  ) {
    return _api.patch(
      '/orders/$orderId/items/$itemId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, OrderDetail.fromJson),
    );
  }

  /// File thêu của đơn còn thiếu số mũi hoặc số màu, theo quyền `Order.View`. Rỗng nghĩa là
  /// đơn qua được cửa số mũi — đây là cảnh báo, cửa chặn thật nằm ở bước xuất phôi.
  Future<List<StitchGap>> getStitchGaps(String orderId) {
    return _api.get(
      '/orders/$orderId/stitch-gaps',
      decode: (json) => Decoders.list(json, StitchGap.fromJson),
    );
  }

  /// Huỷ một dòng đơn theo quyền `Order.Cancel`, hoàn kho khi dòng đã xuất phôi.
  ///
  /// Chờ xử lý: seller tự huỷ được, không bắt lý do · đã xuất phôi: chỉ nhân sự xưởng, bắt buộc
  /// lý do, hệ thống sinh phiếu hoàn kho theo phiếu xuất gốc · từ sản xuất trở đi: không huỷ
  /// được. Mọi dòng đều huỷ thì đơn tự chuyển sang huỷ.
  ///
  /// 404 `item_not_found` · 409 `already_cancelled` · 422 `cancel_not_allowed` ·
  /// 403 `cancel_forbidden_seller` · 400 `cancel_reason_required` ·
  /// 422 `missing_issue_ledger` (hỏng dữ liệu, không phải lỗi người dùng).
  Future<CancelOrderItemResult> cancelItem(
    String orderId,
    String itemId,
    CancelOrderItemInput payload,
  ) {
    return _api.post(
      '/orders/$orderId/items/$itemId/cancel',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, CancelOrderItemResult.fromJson),
    );
  }

  /// Giữ lại (`hold`) hoặc Tạm dừng (`pause`) một dòng đơn, quyền `Order.Cancel`. Dòng bị giữ
  /// không duyệt, xuất phôi, quét bước, QC hay đóng gói được — bước đang chạy dở vẫn kết thúc.
  ///
  /// 400 `hold_reason_required` · 409 `already_on_hold` · 409 `already_cancelled` ·
  /// 422 `hold_not_allowed` (đã chờ giao / đã giao).
  Future<void> holdItem(
    String orderId,
    String itemId,
    HoldOrderItemInput payload,
  ) {
    return _api.post<void>(
      '/orders/$orderId/items/$itemId/hold',
      body: payload.toJson(),
    );
  }

  /// Gỡ cờ giữ, dòng chạy tiếp. 422 `not_on_hold`.
  Future<void> releaseItem(String orderId, String itemId) {
    return _api.post<void>('/orders/$orderId/items/$itemId/release');
  }

  FormData _importForm(MultipartFile file, String? sellerId) {
    return FormData.fromMap({
      'file': file,
      if (sellerId != null && sellerId.isNotEmpty) 'sellerId': sellerId,
    });
  }
}
