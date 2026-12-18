// Port từ app/services/material.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/material.dart';
import '../models/schemas/material_schema.dart';

class MaterialService {
  const MaterialService(this._api);

  final ApiClient _api;

  /// Tìm kiếm vật tư theo quyền `Material.View`. Chỉ trả vật tư của xưởng đang chọn — không có
  /// danh mục vật tư dùng chung toàn hệ thống.
  Future<PaginatedData<Material>> search([MaterialSearchParams? params]) {
    return _api.get(
      '/materials',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, Material.fromJson),
    );
  }

  /// Chi tiết 1 vật tư theo quyền `Material.View`. 404 nếu [materialId] không tồn tại hoặc
  /// thuộc xưởng khác.
  Future<Material> getById(String materialId) {
    return _api.get(
      '/materials/$materialId',
      decode: (json) => Decoders.object(json, Material.fromJson),
    );
  }

  /// Thêm vật tư cho xưởng đang chọn theo quyền `Material.Manage`. 409 nếu `sku` đã tồn tại
  /// trong xưởng.
  Future<Material> create(CreateMaterialInput payload) {
    return _api.post(
      '/materials',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Material.fromJson),
    );
  }

  /// Sửa tên/đơn vị/cách xuất/mô tả theo quyền `Material.Manage` — `sku` không đổi được. 409 nếu
  /// BE khoá đổi `uom` do vật tư đã phát sinh giao dịch kho (PRD-79); không có cờ báo trước nên
  /// cứ gửi rồi bắt lỗi.
  Future<Material> update(String materialId, UpdateMaterialInput payload) {
    return _api.put(
      '/materials/$materialId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Material.fromJson),
    );
  }

  /// Bật/ngừng dùng vật tư theo quyền `Material.Manage`. Không có endpoint xoá — ngừng dùng để
  /// phiếu kho cũ vẫn đọc được.
  Future<Material> setStatus(
    String materialId,
    SetMaterialStatusInput payload,
  ) {
    return _api.post(
      '/materials/$materialId/status',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Material.fromJson),
    );
  }
}
