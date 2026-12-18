// Port từ app/services/category.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/category.dart';
import '../models/schemas/category_schema.dart';

class CategoryService {
  const CategoryService(this._api);

  final ApiClient _api;

  /// Tìm kiếm thư mục sản phẩm theo quyền `Category.View`. Thuộc xưởng đang chọn.
  Future<PaginatedData<Category>> search([CategorySearchParams? params]) {
    return _api.get(
      '/categories',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, Category.fromJson),
    );
  }

  /// Chi tiết 1 thư mục theo quyền `Category.View`. Truyền `include: 'products'` để lấy
  /// kèm mặt hàng trong thư mục. 404 nếu [categoryId] không tồn tại.
  Future<CategoryDetail> getById(String categoryId, {String? include}) {
    return _api.get(
      '/categories/$categoryId',
      query: {'include': include},
      decode: (json) => Decoders.object(json, CategoryDetail.fromJson),
    );
  }

  /// Tạo thư mục mới theo quyền `Category.Manage`. 409 nếu `name` đã tồn tại trong xưởng.
  Future<CategoryDetail> create(CreateCategoryInput payload) {
    return _api.post(
      '/categories',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, CategoryDetail.fromJson),
    );
  }

  /// Sửa tên/mô tả/thứ tự theo quyền `Category.Manage`. 409 nếu `name` đã tồn tại.
  Future<Category> update(String categoryId, UpdateCategoryInput payload) {
    return _api.put(
      '/categories/$categoryId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Category.fromJson),
    );
  }

  /// Bật/ẩn thư mục theo quyền `Category.Manage`.
  Future<Category> setStatus(
    String categoryId,
    SetCategoryStatusInput payload,
  ) {
    return _api.post(
      '/categories/$categoryId/status',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, Category.fromJson),
    );
  }

  /// Đặt lại toàn bộ mặt hàng trong thư mục — thay thế hoàn toàn, không phải thêm/bớt.
  /// 400 nếu có `productId` không hợp lệ.
  Future<CategoryDetail> setProducts(
    String categoryId,
    SetCategoryProductsInput payload,
  ) {
    return _api.put(
      '/categories/$categoryId/products',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, CategoryDetail.fromJson),
    );
  }
}
