// Port từ app/services/seller-docs.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/seller_docs_service_types.dart';

/// Tài liệu Seller API công khai (`/api/seller-docs`) — không cần đăng nhập. Đi qua
/// [ApiTarget.local] chứ không qua `/api/v1`.
///
/// Route Nuxt này vẫn trả envelope `{ status, message, data }` (dùng `ok()` phía server),
/// mà [ApiTarget.local] không tự bóc envelope, nên service tự lấy `data`.
class SellerDocsService {
  const SellerDocsService(this._api);

  final ApiClient _api;

  /// Mục lục, bắt đầu bằng trang tổng quan.
  Future<List<SellerDocPage>> listPages() {
    return _api.get(
      '/seller-docs',
      target: ApiTarget.local,
      decode: (json) => Decoders.list(_data(json), SellerDocPage.fromJson),
    );
  }

  /// Một trang theo slug; slug lạ → 404 `seller_doc_not_found`.
  Future<SellerDocContent> getPage(String slug) {
    return _api.get(
      '/seller-docs/${Uri.encodeComponent(slug)}',
      target: ApiTarget.local,
      decode: (json) => Decoders.object(_data(json), SellerDocContent.fromJson),
    );
  }

  static Object? _data(Object? body) =>
      body is Map<String, dynamic> && body.containsKey('data')
      ? body['data']
      : body;
}
