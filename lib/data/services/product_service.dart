// Port từ app/services/product.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../models/product_service_types.dart';
import '../models/schemas/product_schema.dart';

class ProductService {
  const ProductService(this._api);

  final ApiClient _api;

  /// Tìm kiếm mặt hàng theo quyền `Product.View`. Danh mục dùng chung toàn hệ thống, không
  /// lọc theo xưởng — nhưng vẫn cần header xưởng.
  /// `fields` bỏ hẳn cột không xin khỏi JSON (không trả null) — tên cột lạ thì 400.
  /// 400 `sort_too_many_fields` nếu `orderBy` quá 3 vế.
  Future<PaginatedData<ProductResponse>> search([ProductSearchParams? params]) {
    return _api.get(
      '/products',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, ProductResponse.fromJson),
    );
  }

  /// Xuất CSV toàn bộ biến thể theo bộ lọc hiện hành, không phụ thuộc trang.
  Future<DownloadedFile> exportCatalog([ExportProductCatalogParams? params]) {
    return _api.download('/products/export', query: params?.toJson());
  }

  /// Chi tiết 1 mặt hàng theo quyền `Product.View`. Truyền [include] để lấy kèm
  /// options/variants/categories — phần không include trả về null, có include mà rỗng thì
  /// trả `[]`. Mỗi biến thể kèm `stock` như [getVariants]. 404 `product_not_found`.
  Future<ProductDetailResponse> getById(
    String productId, [
    List<ProductDetailInclude>? include,
  ]) {
    return _api.get(
      '/products/$productId',
      query: include != null && include.isNotEmpty
          ? {'include': include.map((e) => e.name).join(',')}
          : null,
      decode: (json) => Decoders.object(json, ProductDetailResponse.fromJson),
    );
  }

  /// Tạo mặt hàng mới theo quyền `Product.Manage`. `options` tuỳ chọn — khai kèm thì sinh
  /// luôn toàn bộ tổ hợp biến thể, không khai thì sinh một biến thể mặc định; response đã có
  /// sẵn options + variants. `categoryIds` xếp vào thư mục của xưởng đang chọn.
  /// `printPositions` gắn trong cùng transaction — hỏng một cặp là không tạo gì.
  /// 409 `product_sku_taken` · 409 `option_code_taken` · 400 `category_not_found`
  /// (data.categoryIds) · 400 `product_too_many_images` · 400 `variant_count_exceeded`
  /// (data: { combinationCount, limit }) · 400 `option_code_undeducible` ·
  /// 400 `product_slug_undeducible` · 409 `product_slug_exhausted`.
  Future<ProductDetailResponse> create(CreateProductInput payload) {
    return _api.post(
      '/products',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ProductDetailResponse.fromJson),
    );
  }

  /// Xoá mặt hàng (xoá mềm, nhả SKU để tạo lại được). Chỉ xoá được khi chưa phát sinh kho và
  /// đơn: 409 `product_has_inventory` (đã có sổ kho / phiếu kho) · 409 `product_has_orders`.
  Future<void> remove(String productId) {
    return _api.delete<void>('/products/$productId');
  }

  /// Sửa tên/ảnh/mô tả theo quyền `Product.Manage`. SKU không đổi được qua endpoint này.
  /// `imageUrls` là danh sách cuối cùng — ảnh không gửi lại sẽ bị gỡ. Trả về bản rút gọn,
  /// không kèm options/variants. Đổi `name` là `slugName` đổi theo.
  /// 400 `product_slug_undeducible` · 409 `product_slug_exhausted`.
  Future<ProductResponse> update(String productId, UpdateProductInput payload) {
    return _api.put(
      '/products/$productId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ProductResponse.fromJson),
    );
  }

  /// Bật hoặc tắt nhiều mặt hàng cùng lúc theo quyền `Product.Manage`. Chỉ tắt được khi mọi
  /// biến thể đã hết tồn (PRD-77).
  Future<List<ProductResponse>> setProductsStatus(
    SetProductsStatusInput payload,
  ) {
    return _api.post(
      '/products/status',
      body: payload.toJson(),
      decode: (json) => Decoders.list(json, ProductResponse.fromJson),
    );
  }

  /// Đặt lại toàn bộ thư mục chứa mặt hàng trong xưởng đang chọn — thay thế hoàn toàn, không
  /// cộng thêm. Theo quyền `Category.Manage` (đây là sắp xếp của xưởng, không sửa mặt hàng).
  /// 400 `category_not_found` (data.categoryIds).
  Future<List<Category>> setCategories(
    String productId,
    SetProductCategoriesInput payload,
  ) {
    return _api.put(
      '/products/$productId/categories',
      body: payload.toJson(),
      decode: (json) => Decoders.list(json, Category.fromJson),
    );
  }

  /// Danh sách option của mặt hàng theo quyền `Product.View`. [orderBy] nhận code | name |
  /// sortOrder | createdAt | updatedAt, mặc định `sortOrder,createdAt`.
  Future<List<ProductOptionResponse>> getOptions(
    String productId, [
    ProductOptionOrderBy? orderBy,
  ]) {
    return _api.get(
      '/products/$productId/options',
      query: {'orderBy': orderBy},
      decode: (json) => Decoders.list(json, ProductOptionResponse.fromJson),
    );
  }

  /// Thêm option mới theo quyền `Product.Manage`. Thêm xong chưa sinh biến thể — phải gọi
  /// tiếp [generateVariants]. Bỏ trống `code` thì BE tự sinh từ `name`.
  /// 409 `product_variant_has_stock` (data.variantNames) nếu mặt hàng còn tồn kho ·
  /// 409 `option_code_taken` · 400 `option_code_undeducible`.
  Future<ProductOptionResponse> createOption(
    String productId,
    CreateProductOptionInput payload,
  ) {
    return _api.post(
      '/products/$productId/options',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ProductOptionResponse.fromJson),
    );
  }

  /// Thêm giá trị vào option có sẵn theo quyền `Product.Manage` — luôn được, kể cả mặt hàng
  /// đã có tồn kho. Trả về nguyên option sau khi thêm (đủ mảng `values`).
  /// 404 `option_not_found` · 409 `option_value_taken` (không phân biệt hoa thường).
  Future<ProductOptionResponse> addOptionValue(
    String productId,
    String optionId,
    AddProductOptionValueInput payload,
  ) {
    return _api.post(
      '/products/$productId/options/$optionId/values',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ProductOptionResponse.fromJson),
    );
  }

  /// Danh sách biến thể theo quyền `Product.View`. Bỏ trống `isActive` để lấy cả hai.
  /// `orderBy` nhận name | variantSku | isActive | weight | createdAt | updatedAt, mặc định
  /// `createdAt` — không sắp theo `optionValues` được, muốn xếp theo giá trị option thì xếp
  /// theo `name`.
  ///
  /// Mỗi biến thể kèm `stock` — tồn ở xưởng đang chọn, `null` khi người xem thiếu
  /// `Inventory.View` hoặc là seller. Biến thể chưa từng nhập vẫn có mặt (`qty = 0`,
  /// `hasLedger = false`); vì vậy xem tồn một mặt hàng thì dùng hàm này chứ đừng lọc
  /// `inventory.getStock` theo từ khoá — mã hàng là tiền tố của mã khác sẽ bị kéo nhầm.
  Future<List<ProductVariantWithStock>> getVariants(
    String productId, [
    GetProductVariantsParams? params,
  ]) {
    return _api.get(
      '/products/$productId/variants',
      query: params?.toJson(),
      decode: (json) => Decoders.list(json, ProductVariantWithStock.fromJson),
    );
  }

  /// Sinh các biến thể còn thiếu từ tổ hợp option hiện có theo quyền `Product.Manage`. Không
  /// có body, biến thể cũ giữ nguyên id/mã kho/tồn. Trả về chỉ gồm biến thể mới sinh
  /// (rỗng = đã đủ). Mặt hàng không có option thì sinh đúng một biến thể mặc định.
  /// 400 `option_has_no_value` · `variant_count_exceeded`.
  Future<List<ProductVariantResponse>> generateVariants(String productId) {
    return _api.post(
      '/products/$productId/variants',
      decode: (json) => Decoders.list(json, ProductVariantResponse.fromJson),
    );
  }

  /// Bật/tắt nhiều biến thể trong 1 transaction theo quyền `Product.Manage`. Tối đa 500 id,
  /// id trùng tự bỏ, dòng đã đúng trạng thái thì bỏ qua. Trả về theo đúng thứ tự id đã gửi.
  /// 400 `variants_required` · 400 `too_many_variants` · 404 `variant_not_found`
  /// (data.variantIds) · 409 `variant_has_stock`
  /// (data.variants = [{ variantId, name, onHandQuantity }] — trả về HẾT các dòng vướng tồn).
  Future<List<ProductVariantResponse>> setVariantsStatus(
    String productId,
    SetProductVariantsStatusInput payload,
  ) {
    return _api.post(
      '/products/$productId/variants/status',
      body: payload.toJson(),
      decode: (json) => Decoders.list(json, ProductVariantResponse.fromJson),
    );
  }

  /// Sửa 1 biến thể: mã kho + 4 số đo. Gửi trạng thái cuối cùng nên phải gửi lại cả những
  /// giá trị không đổi, bỏ trống trường nào là xoá giá trị cũ của trường đó.
  /// Quyền xét theo thứ thật sự đổi: số đo → `Product.Measure`, mã kho → `Product.Manage`.
  /// 403 `permission_denied` · 404 `variant_not_found` · 409 `variant_sku_taken`
  /// (data: { variantId, variantSku }) · 400 `validation_failed`.
  Future<ProductVariantResponse> updateVariant(
    String variantId,
    UpdateProductVariantInput payload,
  ) {
    return _api.put(
      '/product-variants/$variantId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ProductVariantResponse.fromJson),
    );
  }

  /// Sửa nhiều biến thể trong 1 transaction (tối đa 500 dòng) — sai một dòng là không dòng
  /// nào được ghi. Hai dòng đổi mã kho cho nhau là hợp lệ. Trả về theo đúng thứ tự gửi.
  /// Lỗi validation trả field dạng `items[0].variantSku`. Quyền xét như [updateVariant].
  Future<List<ProductVariantResponse>> updateVariants(
    String productId,
    UpdateProductVariantsInput payload,
  ) {
    return _api.put(
      '/products/$productId/variants',
      body: payload.toJson(),
      decode: (json) => Decoders.list(json, ProductVariantResponse.fromJson),
    );
  }

  /// Danh sách vùng sản xuất toàn hệ thống theo quyền `Product.View` — hằng số ở BE. Mọi chỗ
  /// nhận `printPosition` phải gửi đúng một trong các chuỗi này (không phân biệt hoa thường,
  /// DB lưu dạng chuẩn `LeftChest`).
  Future<List<String>> getPrintPositions() {
    return _api.get('/print-positions', decode: Decoders.stringList);
  }

  /// Cấu hình vùng sản xuất × công nghệ của một mặt hàng theo quyền `Product.View`.
  Future<List<ProductPrintPosition>> getProductPrintPositions(
    String productId,
  ) {
    return _api.get(
      '/products/$productId/print-positions',
      decode: (json) => Decoders.list(json, ProductPrintPosition.fromJson),
    );
  }

  /// Khai thêm một cặp vùng sản xuất × công nghệ theo quyền `Product.Manage` — luôn thêm được
  /// kể cả khi mặt hàng đã có giao dịch kho.
  /// 400 `print_position_required` · `print_position_invalid` · 404 `technology_not_found` ·
  /// `product_not_found` · 409 `position_technology_exists`.
  Future<ProductPrintPosition> addPrintPosition(
    String productId,
    ProductPrintPositionInput payload,
  ) {
    return _api.post(
      '/products/$productId/print-positions',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ProductPrintPosition.fromJson),
    );
  }

  /// Khai file thiết kế (mockup, file máy, số mũi) cho một cặp vùng × công nghệ đã có, theo
  /// quyền `Product.Manage`. Gửi state cuối — trường bỏ trống là xoá.
  /// 404 `position_technology_not_found`.
  Future<ProductPrintPosition> updatePrintPosition(
    String productId,
    String entryId,
    UpdateProductPositionConfigInput payload,
  ) {
    return _api.patch(
      '/products/$productId/print-positions/$entryId',
      body: payload.toJson(),
      decode: (json) => Decoders.object(json, ProductPrintPosition.fromJson),
    );
  }

  /// Gỡ một cặp vùng sản xuất × công nghệ theo quyền `Product.Manage`.
  /// 404 `position_technology_not_found` · 409 `position_technology_in_use` (đã có đơn hoặc
  /// bản giá dùng tới).
  Future<void> removePrintPosition(String productId, String entryId) {
    return _api.delete<void>('/products/$productId/print-positions/$entryId');
  }

  /// Một biến thể theo quyền `Product.View` — cùng shape với phần tử của [getVariants]. Dùng
  /// khi chỉ cầm `variantId` (quét tem, đi từ đường dẫn).
  Future<ProductVariantResponse> getVariant(String variantId) {
    return _api.get(
      '/product-variants/$variantId',
      decode: (json) => Decoders.object(json, ProductVariantResponse.fromJson),
    );
  }

  /// Mặt hàng còn thiếu gì mới lên đơn được, theo quyền `Product.View`.
  Future<ProductOrderReadiness> getOrderReadiness(String productId) {
    return _api.get(
      '/products/$productId/order-readiness',
      decode: (json) => Decoders.object(json, ProductOrderReadiness.fromJson),
    );
  }
}
