// Port từ app/services/supplier.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/schemas/supplier_schema.dart';
import '../models/supplier.dart';

/// Danh mục nhà cung cấp của xưởng đang chọn. Xem theo quyền `Inventory.View`, sửa theo quyền
/// `Supplier.Manage`. Không có endpoint xoá — NCC chỉ ngừng dùng, để phiếu cũ vẫn truy được.
class SupplierService {
  const SupplierService(this._api);

  final ApiClient _api;

  /// Tìm theo mã NCC, tên, mã số thuế, điện thoại; phân trang ở BE.
  Future<PaginatedData<Supplier>> search([SupplierSearchParams? params]) {
    return _api.get(
      '/suppliers',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, Supplier.fromJson),
    );
  }

  Future<Supplier> getById(String supplierId) {
    return _api.get(
      '/suppliers/$supplierId',
      decode: (json) => Decoders.object(json, Supplier.fromJson),
    );
  }

  /// Mã NCC do BE cấp (NCC-000001).
  Future<Supplier> create(CreateSupplierInput payload) {
    return _api.post(
      '/suppliers',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Supplier.fromJson),
    );
  }

  /// Đổi tên không đổi phiếu nhập cũ — phiếu giữ snapshot tên lúc lập.
  Future<Supplier> update(String supplierId, UpdateSupplierInput payload) {
    return _api.put(
      '/suppliers/$supplierId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Supplier.fromJson),
    );
  }

  /// Ngừng dùng: không chọn được cho phiếu mới; lịch sử cũ giữ nguyên.
  Future<Supplier> setStatus(
    String supplierId,
    SetSupplierStatusInput payload,
  ) {
    return _api.post(
      '/suppliers/$supplierId/status',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Supplier.fromJson),
    );
  }

  /// Lịch sử hàng đã nhập từ NCC — từng dòng của từng phiếu nhập gắn NCC, mới nhất trước.
  Future<PaginatedData<SupplierReceiptLine>> getReceipts(
    String supplierId, [
    SupplierReceiptSearchParams? params,
  ]) {
    return _api.get(
      '/suppliers/$supplierId/receipts',
      query: params?.toJson(),
      decode: (json) =>
          PaginatedData.fromJson(json, SupplierReceiptLine.fromJson),
    );
  }
}
