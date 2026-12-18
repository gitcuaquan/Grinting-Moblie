// Port từ app/services/cost.service.ts.
//
// Giá vốn **ước tính**, chốt lúc tạo đơn từ ba thành phần: vốn phôi từ sổ cái, vốn vật tư theo
// định mức, chi phí công đoạn theo đơn giá vốn định mức của bộ ba Mặt hàng × Vị trí sản xuất ×
// Công nghệ.
//
// Dữ liệu nhạy cảm — chỉ admin, kế toán, quản lý xưởng trong phạm vi; seller chỉ thấy phần giá
// bán. Thiếu định mức không chặn đơn: đơn vẫn lên được, giá vốn để trống.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/cost.dart';

class CostService {
  const CostService(this._api);

  final ApiClient _api;

  /// Giá vốn của một đơn theo quyền `BaseCost.View`.
  Future<OrderCost> getOrderCost(String orderId) {
    return _api.get(
      '/orders/$orderId/cost',
      decode: (json) => Decoders.object(json, OrderCost.fromJson),
    );
  }

  /// Tính lại phần **ước tính** theo quyền `BaseCost.View` — dùng sau khi khai xong định mức
  /// còn thiếu, hoặc sau khi điền tay số mũi cho .EMB. Giá vốn thực tế đã tính thì giữ nguyên:
  /// chênh lệch giữa hai nhóm chính là số liệu quản trị cần nhìn.
  Future<OrderCost> recomputeOrderCost(String orderId) {
    return _api.post(
      '/orders/$orderId/cost/recompute',
      decode: (json) => Decoders.object(json, OrderCost.fromJson),
    );
  }

  /// Hàng đợi việc của quản lý xưởng theo quyền `BaseCost.View`: các dòng đơn còn thiếu định
  /// mức. Không phân trang.
  Future<List<CostNormGap>> getNormGaps([CostNormGapParams? params]) {
    return _api.get(
      '/costs/norm-gaps',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, CostNormGap.fromJson),
    );
  }

  /// Chênh lệch ước tính ↔ thực tế theo quyền `BaseCost.View`, sắp theo độ lớn tuyệt đối của
  /// chênh lệch. Chỉ gồm dòng đã có **cả hai** con số.
  ///
  /// ⚠️ Là **giá thành trực tiếp**: không có chi phí sở hữu máy, không có chi phí chung.
  /// `missingRates` không rỗng nghĩa là số thực đang cộng hụt vì thiếu đơn giá giờ.
  Future<List<CostVariance>> getVariance([CostVarianceParams? params]) {
    return _api.get(
      '/costs/variance',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, CostVariance.fromJson),
    );
  }
}
