// Port từ app/services/stock-count.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/schemas/stock_count_schema.dart';
import '../models/stock_count.dart';

/// Kiểm kê kho và chốt kỳ khoá sổ — hai cái chốt hai đầu của sổ cái.
///
/// Mở phiên kiểm kê là **khoá tạm xuất nhập cả xưởng**: mọi phiếu kho khác nhận 409
/// `stock_locked_by_count` cho tới khi phiên chốt hoặc huỷ. Chốt kỳ thì khoá hẳn kỳ đó, phiếu
/// ghi vào kỳ đã chốt nhận 409 `period_closed`.
class StockCountService {
  const StockCountService(this._api);

  final ApiClient _api;

  /// Danh sách phiên kiểm kê theo quyền `Inventory.Count` — không phân trang, mới nhất trước.
  /// Bỏ trống `status` thì lấy hết.
  Future<List<StockCount>> search([StockCountSearchParams? params]) {
    return _api.get(
      '/inventory/stock-counts',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, StockCount.fromJson),
    );
  }

  /// Một phiên kèm toàn bộ dòng đếm theo quyền `Inventory.Count`. `onlyVariance` chỉ lấy dòng có
  /// chênh lệch — dùng cho màn duyệt. 404 `count_not_found`.
  Future<StockCountDetail> getById(
    String countId, [
    StockCountDetailParams? params,
  ]) {
    return _api.get(
      '/inventory/stock-counts/$countId',
      query: params?.toJson(),
      decode: (json) => Decoders.object(json, StockCountDetail.fromJson),
    );
  }

  /// Mở phiên theo quyền `Inventory.Count`: chụp số sổ tại thời điểm gọi và **khoá xuất nhập**
  /// của cả xưởng. Mỗi xưởng mỗi lúc chỉ một phiên chưa chốt.
  /// 400 `invalid_period` · 409 `count_already_active` · 409 `period_already_counted`.
  Future<StockCountDetail> open(OpenStockCountInput payload) {
    return _api.post(
      '/inventory/stock-counts',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, StockCountDetail.fromJson),
    );
  }

  /// Ghi số đếm theo lô, quyền `Inventory.Count`. Gửi dòng nào thì ghi đè dòng đó, gửi nhiều nhịp
  /// được. 400 `invalid_counted_qty` · 404 `count_line_not_found` · 422 `count_not_counting`.
  Future<StockCountDetail> enterLines(
    String countId,
    StockCountEntriesInput payload,
  ) {
    return _api.post(
      '/inventory/stock-counts/$countId/lines',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, StockCountDetail.fromJson),
    );
  }

  /// Chốt phiên, quyền `Inventory.Count`. Thủ kho tự chốt: DB kiểm đếm đủ dòng và dòng lệch có lý
  /// do, rồi sinh phiếu điều chỉnh và đóng phiên trong cùng một lượt.
  /// 422 `count_incomplete` · `variance_reason_required` · `count_not_review` (phiên đã chốt).
  Future<StockCountDetail> approve(String countId) {
    return _api.post(
      '/inventory/stock-counts/$countId/approve',
      decode: (json) => Decoders.object(json, StockCountDetail.fromJson),
    );
  }

  /// Huỷ phiên và mở khoá kho lại, quyền `Inventory.Count`. Phiên đã chốt thì không huỷ được nữa
  /// (422 `count_not_cancelable`).
  Future<void> cancel(String countId) {
    return _api.post<void>('/inventory/stock-counts/$countId/cancel');
  }
}
