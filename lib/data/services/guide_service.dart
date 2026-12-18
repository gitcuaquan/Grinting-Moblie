// Port từ app/services/guide.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/guide.dart';

/// Bài hướng dẫn chi tiết cho nhân viên (`docs/guides`), cần đăng nhập.
class GuideService {
  const GuideService(this._api);

  final ApiClient _api;

  /// Một bài theo slug trong whitelist `USER_GUIDES`; ảnh đã nhúng sẵn trong Markdown.
  Future<UserGuide> getGuide(String slug) {
    return _api.get(
      '/guides/${Uri.encodeComponent(slug)}',
      decode: (json) => Decoders.object(json, UserGuide.fromJson),
    );
  }
}
