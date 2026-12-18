// Port từ app/services/pricing.service.ts.
//
// Hai tầng giá, đừng lẫn:
// - **Bảng giá seller** (`/sellers/{id}/price-list`) — nguồn giá duy nhất chốt vào đơn.
// - **Đơn giá vị trí sản xuất** (`/position-rates`) — giá niêm yết mặc định của xưởng cho bộ
//   ba Mặt hàng × Vị trí sản xuất × Công nghệ, không đè bảng giá seller.
//
// Chưa có vòng duyệt kế toán ở cả hai: khai xong là có hiệu lực ngay.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/api.dart';
import '../models/pricing.dart';
import '../models/pricing_service_types.dart';

class PricingService {
  const PricingService(this._api);

  final ApiClient _api;

  /// Bảng giá đang hiệu lực của seller theo quyền `Pricing.View`. Seller chưa có bảng giá ở
  /// xưởng thì trả `list: null` kèm các nhóm rỗng — **không phải 404**.
  Future<PriceList> getPriceList(String sellerId) {
    return _api.get(
      '/sellers/$sellerId/price-list',
      decode: (json) => Decoders.object(json, PriceList.fromJson),
    );
  }

  /// Lịch sử phiên bản bảng giá theo quyền `Pricing.View` — chỉ đầu bảng.
  Future<PaginatedData<PriceListVersion>> getPriceListVersions(
    String sellerId, [
    PaginationParams? params,
  ]) {
    return _api.get(
      '/sellers/$sellerId/price-list/versions',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, PriceListVersion.fromJson),
    );
  }

  /// Một phiên bản cụ thể theo quyền `Pricing.View`, kể cả bản đã bị thay — đối chiếu một đơn
  /// cũ là đọc đúng bảng giá lúc đó.
  Future<PriceList> getPriceListVersion(String sellerId, String priceListId) {
    return _api.get(
      '/sellers/$sellerId/price-list/versions/$priceListId',
      decode: (json) => Decoders.object(json, PriceList.fromJson),
    );
  }

  /// Lưu bảng giá theo quyền `Pricing.Approve` — gửi **toàn bộ** nội dung, không gửi phần
  /// thay đổi. Mỗi lần lưu ra một phiên bản mới, bản đang chạy tự hạ xuống và đóng lại trong
  /// cùng transaction. Mọi số tiền không được âm.
  /// 404 `seller_not_found` · 422 `not_a_seller` · 422 lỗi validation theo từng nhóm.
  Future<PriceList> savePriceList(String sellerId, SavePriceListInput payload) {
    return _api.put(
      '/sellers/$sellerId/price-list',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, PriceList.fromJson),
    );
  }

  /// Một bản đơn giá vị trí sản xuất theo quyền `Product.View` — cùng shape với phần tử của
  /// [searchPositionRates].
  Future<PositionRate> getPositionRate(String rateId) {
    return _api.get(
      '/position-rates/$rateId',
      decode: (json) => Decoders.object(json, PositionRate.fromJson),
    );
  }

  /// Đơn giá vị trí sản xuất theo quyền `Product.View`. Mặc định trả **mọi** bản, cả bản đã
  /// đóng — lịch sử giá cần cho đối soát; muốn chỉ bản đang áp thì truyền `asOf` là hiện tại.
  Future<PaginatedData<PositionRate>> searchPositionRates([
    PositionRateSearchParams? params,
  ]) {
    return _api.get(
      '/position-rates',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, PositionRate.fromJson),
    );
  }

  /// Mở bản giá mới theo quyền `Product.Manage` — không có endpoint sửa một bản giá. Chỉ khai
  /// được bộ ba mà vị trí × công nghệ đã có trong cấu hình mặt hàng và xưởng đã bật công nghệ.
  /// 404 `product_not_found` · `technology_not_found` ·
  /// 422 `position_technology_not_configured` · `technology_not_enabled_in_workshop`.
  Future<PositionRate> createPositionRate(CreatePositionRateInput payload) {
    return _api.post(
      '/position-rates',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, PositionRate.fromJson),
    );
  }

  /// Đóng một bản giá theo quyền `Product.Manage`. `effectiveTo` bỏ trống là ngay bây giờ và
  /// phải sau mốc bắt đầu của chính bản đó. Không có đường xoá, kể cả khi chưa ai dùng.
  /// 404 `position_rate_not_found` · 409 `position_rate_already_ended` ·
  /// 422 `effective_to_too_early`.
  Future<PositionRate> endPositionRate(
    String rateId, [
    EndPositionRateInput? payload,
  ]) {
    return _api.post(
      '/position-rates/$rateId/end',
      body: payload?.toJson() ?? const <String, dynamic>{},
      decode: (json) => Decoders.object(json, PositionRate.fromJson),
    );
  }
}
