// Port từ app/services/inventory.service.ts.

import 'package:dio/dio.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/inventory.dart';
import '../models/inventory_service_types.dart';
import '../models/warehouse_import.dart';

/// Một lần mở form lập phiếu = một khoá: bấm hai lần hay mạng gửi lại thì BE trả lại đúng phiếu
/// đã lập, không sinh phiếu thứ hai.
Map<String, String>? _idempotencyHeaders(String? key) =>
    (key == null || key.isEmpty) ? null : {'Idempotency-Key': key};

/// Kho append-only: tồn là **kết quả tính** từ sổ cái, không có endpoint sửa tồn. Muốn đổi số thì
/// lập phiếu, sai thì đảo phiếu. Giá vốn bình quân tính riêng theo từng xưởng.
class InventoryService {
  const InventoryService(this._api);

  final ApiClient _api;

  /// Tồn hiện tại theo quyền `Inventory.View`. Chỉ liệt kê mặt hàng **đã từng phát sinh giao
  /// dịch** — chưa có dòng sổ cái nào thì không xuất hiện.
  Future<PaginatedData<StockRow>> getStock([StockSearchParams? params]) {
    return _api.get(
      '/inventory/stock',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, StockRow.fromJson),
    );
  }

  /// Đơn đang giữ phôi của một biến thể (chiếc đã chốt, chưa xuất phôi) theo quyền `Inventory.View`.
  Future<List<VariantReservation>> getVariantReservations(String variantId) {
    return _api.get(
      '/inventory/variants/$variantId/reservations',
      decode: (json) => Decoders.list(json, VariantReservation.fromJson),
    );
  }

  /// Bảng Nhập – Xuất – Tồn cho **khoảng ngày bất kỳ** theo quyền `Inventory.View`. Khác
  /// [getStock] (tồn hiện tại) ở chỗ tính lại từ sổ cái theo khoảng ngày.
  Future<StockSummaryPage> getStockSummary(StockSummaryParams params) {
    return _api.get(
      '/inventory/stock-summary',
      query: params.toJson(),
      decode: (json) => Decoders.object(json, StockSummaryPage.fromJson),
    );
  }

  /// Sổ cái của **một** mặt hàng theo quyền `Inventory.View`. Kèm `periodTotals`: tổng cả khoảng
  /// ngày do BE cộng, không phụ thuộc trang hay `docType` — dùng để đối chiếu với Nhập – Xuất – Tồn.
  /// 400 `stock_item_kind_required` · `stock_item_id_required`.
  Future<LedgerPage> getLedger(LedgerSearchParams params) {
    return _api.get(
      '/inventory/ledger',
      query: params.toJson(),
      decode: (json) => Decoders.object(json, LedgerPage.fromJson),
    );
  }

  /// Đọc thử file Excel để lập phiếu ([kind]: nhập nháp, xuất, huỷ) — trả các dòng đã khớp mã
  /// hàng và lỗi từng dòng, chưa ghi gì vào kho.
  Future<WarehouseImportPreview> previewImport(
    MultipartFile file,
    WarehouseImportKind kind,
  ) {
    final body = FormData()
      ..files.add(MapEntry('file', file))
      ..fields.add(MapEntry('kind', kind.value));
    return _api.post(
      '/inventory/import/preview',
      body: body,
      decode: (json) => Decoders.object(json, WarehouseImportPreview.fromJson),
    );
  }

  /// Lập phiếu nhập nháp theo quyền `Inventory.StockIn` — hàng **chưa** vào tồn ở bước này. Mã
  /// phiếu cấp ngay để dán lên lô hàng; huỷ nháp sẽ làm thủng dãy số.
  Future<InventoryDocumentRef> createReceiptDraft(
    CreateReceiptDraftInput payload, {
    String? idempotencyKey,
  }) {
    return _api.post(
      '/inventory/receipt-drafts',
      body: payload.toJson(),
      headers: _idempotencyHeaders(idempotencyKey),
      decode: (json) => Decoders.object(json, InventoryDocumentRef.fromJson),
    );
  }

  /// Danh sách phiếu nhập theo quyền `Inventory.View`.
  Future<PaginatedData<ReceiptDraft>> getReceiptDrafts([
    ReceiptDraftSearchParams? params,
  ]) {
    return _api.get(
      '/inventory/receipt-drafts',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, StockDocument.fromJson),
    );
  }

  /// Nội dung một phiếu kho theo quyền `Inventory.View` — **mọi loại phiếu**. Cũng là dữ liệu của
  /// màn kiểm đếm; phiếu đã ghi sổ vẫn xem được để đối soát biên bản chênh lệch.
  Future<StockDocumentDetail> getDocument(String documentId) {
    return _api.get(
      '/inventory/documents/$documentId',
      decode: (json) => Decoders.object(json, StockDocumentDetail.fromJson),
    );
  }

  /// Gắn chứng từ vào phiếu theo quyền `Inventory.StockIn` — chỉ khi phiếu còn nháp.
  /// `attachmentKey` là URL đầy đủ của ảnh đã tải lên, không phải khoá S3.
  /// 400 `attachment_key_required` · 409 `already_posted`.
  Future<void> setReceiptDraftAttachment(
    String documentId,
    SetReceiptDraftAttachmentInput payload,
  ) {
    return _api.post<void>(
      '/inventory/receipt-drafts/$documentId/attachment',
      body: payload.toJson(),
    );
  }

  /// Duyệt (ghi sổ) phiếu nhập theo quyền `Inventory.Approve` — **hàng vào tồn ở bước này**.
  /// Người lập không tự duyệt được, và phiếu phải có chứng từ.
  ///
  /// Sau khi ghi sổ, id của mọi dòng phiếu đổi hết và dòng nhận 0 biến mất — phải tải lại chi
  /// tiết, không giữ `lineId` cũ.
  ///
  /// 404 `draft_not_found` · 409 `already_posted` · 422 `discrepancy_required` · `empty_document` ·
  /// `invalid_qty` · `stock_locked_by_count` · `attachment_required` · 403 `self_approval_forbidden`.
  Future<InventoryDocumentRef> postReceiptDraft(
    String documentId,
    PostReceiptDraftInput payload,
  ) {
    return _api.post(
      '/inventory/receipt-drafts/$documentId/post',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, InventoryDocumentRef.fromJson),
    );
  }

  /// Huỷ phiếu nháp theo quyền `Inventory.StockIn`. Phiếu đã ghi sổ không huỷ được — muốn đảo thì
  /// lập phiếu ngược chiều. 409 `already_posted`.
  Future<void> deleteReceiptDraft(String documentId) {
    return _api.delete<void>('/inventory/receipt-drafts/$documentId');
  }

  /// Xuất dữ liệu phiếu kho dạng luồng NDJSON (`meta` → `summary` → nhiều `detail` → `issues` →
  /// `done`). Quá trần bút toán thì 400 `export_too_large` (ném `ApiException` trước khi mở luồng).
  Stream<StockExportChunk> exportStream(
    InventoryExportStreamParams params, {
    CancelToken? cancelToken,
  }) {
    return _api
        .ndjson(
          '/inventory/documents/export',
          query: params.toJson(),
          cancelToken: cancelToken,
        )
        .map(StockExportChunk.fromJson);
  }

  /// Xuất kho thường theo quyền `Inventory.StockOut` — lấy giá bình quân hiện tại, không làm đổi
  /// giá đó. Tồn không được xuống âm (422 `insufficient_stock`).
  ///
  /// `issuePurpose` **bắt buộc**. Huỷ đi đường [createDisposal]. Xuất phôi cho sản xuất **không**
  /// đi qua đây mà qua `/production/issue-blanks`.
  ///
  /// 400 `issue_purpose_required` · `invalid_issue_purpose` · `issue_purpose_invalid`.
  Future<InventoryDocumentRef> createIssue(
    CreateStockIssueInput payload, {
    String? idempotencyKey,
  }) {
    return _api.post(
      '/inventory/issues',
      body: payload.toJson(),
      headers: _idempotencyHeaders(idempotencyKey),
      decode: (json) => Decoders.object(json, InventoryDocumentRef.fromJson),
    );
  }

  /// Huỷ / hao hụt theo quyền `Inventory.StockOut` (không phải `Inventory.Adjust`).
  ///
  /// `disposalKind` **bắt buộc**: `rework` bắt buộc kèm mã chiếc, `warehouseLoss` cấm kèm. Phôi
  /// lỗi do QC trượt là `rework`; phôi hỏng trong kho là `warehouseLoss`.
  ///
  /// 400 `disposal_kind_required` · `invalid_disposal_kind` · `rework_unit_required` ·
  /// `rework_unit_not_allowed`.
  Future<InventoryDocumentRef> createDisposal(
    CreateDisposalInput payload, {
    String? idempotencyKey,
  }) {
    return _api.post(
      '/inventory/disposals',
      body: payload.toJson(),
      headers: _idempotencyHeaders(idempotencyKey),
      decode: (json) => Decoders.object(json, InventoryDocumentRef.fromJson),
    );
  }

  /// Phiếu điều chỉnh giá (DG) theo quyền `Inventory.Approve`: đặt lại giá bình quân của toàn bộ
  /// số đang tồn về giá mới. 400 `validation_failed` nêu từng mã hàng hết tồn / giá không đổi.
  Future<InventoryDocumentRef> createCostAdjustment(
    CreateCostAdjustmentInput payload, {
    String? idempotencyKey,
  }) {
    return _api.post(
      '/inventory/cost-adjustments',
      body: payload.toJson(),
      headers: _idempotencyHeaders(idempotencyKey),
      decode: (json) => Decoders.object(json, InventoryDocumentRef.fromJson),
    );
  }

  /// Đảo một phiếu đã ghi sổ theo quyền `Inventory.Reverse` — sinh phiếu DP ghi ngược mọi bút
  /// toán, phiếu gốc giữ nguyên. Mọi loại phiếu, trừ khi chiếc đã lên máy.
  /// 409 `already_reversed` · `document_not_posted` · `unit_not_reversible` ·
  /// 422 `reversal_not_reversible` · `insufficient_stock`.
  Future<InventoryDocumentRef> reverseDocument(
    String documentId,
    ReverseStockDocumentInput payload, {
    String? idempotencyKey,
  }) {
    return _api.post(
      '/inventory/documents/$documentId/reverse',
      body: payload.toJson(),
      headers: _idempotencyHeaders(idempotencyKey),
      decode: (json) => Decoders.object(json, InventoryDocumentRef.fromJson),
    );
  }

  /// Soát toàn vẹn sổ cái của xưởng theo quyền `Inventory.View` — chỉ báo, không sửa gì.
  Future<StockReconciliationReport> getReconciliation() {
    return _api.get(
      '/inventory/reconciliation',
      decode: (json) =>
          Decoders.object(json, StockReconciliationReport.fromJson),
    );
  }

  /// Tra cứu **mọi** phiếu kho theo quyền `Inventory.View` — đường duy nhất nhìn được danh sách
  /// phiếu xuất và phiếu huỷ, lọc thẳng theo `issuePurpose`.
  ///
  /// 400 kèm danh sách giá trị hợp lệ nếu `docType` hoặc `issuePurpose` sai.
  Future<PaginatedData<StockDocument>> getDocuments([
    StockDocumentSearchParams? params,
  ]) {
    return _api.get(
      '/inventory/documents',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, StockDocument.fromJson),
    );
  }
}
