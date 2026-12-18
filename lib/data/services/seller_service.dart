// Port từ app/services/seller.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/schemas/user_schema.dart';
import '../models/seller.dart';
import '../models/user.dart';

/// Dịch vụ Khách Hàng (seller). Tách khỏi `UserService` vì khách hàng có surface riêng: chỉ tên
/// bắt buộc, email tuỳ chọn, mã khách hàng do backend sinh. Đổi trạng thái vẫn đi qua
/// `UserService.updateStatus`.
class SellerService {
  const SellerService(this._api);

  final ApiClient _api;

  /// Danh sách khách hàng theo quyền `User.Manage` hoặc `Seller.View`. Lọc theo từ khoá
  /// (tên/mã/email/SĐT/công ty) và trạng thái; kèm sẵn số đơn của từng khách.
  Future<PaginatedData<SellerListItem>> list([SellerSearchParams? params]) {
    return _api.get(
      '/sellers',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, SellerListItem.fromJson),
    );
  }

  /// Chi tiết một khách hàng theo quyền `User.Manage` hoặc `Seller.View`. 404 nếu id không phải
  /// khách hàng.
  Future<UserDetail> getById(String sellerId) {
    return _api.get(
      '/sellers/$sellerId',
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Tạo khách hàng thủ công theo quyền `User.Manage`. Chỉ `fullName` bắt buộc; backend tự sinh
  /// mã và đặt trạng thái "đang hoạt động". 409 nếu email (nếu có nhập) đã tồn tại.
  Future<UserDetail> create(CreateSellerInput payload) {
    return _api.post(
      '/sellers',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }

  /// Sửa thông tin khách hàng theo quyền `User.Manage`. Không đổi mã/email.
  Future<UserDetail> update(String sellerId, UpdateSellerInput payload) {
    return _api.patch(
      '/sellers/$sellerId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, UserDetail.fromJson),
    );
  }
}
