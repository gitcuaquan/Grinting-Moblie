// Port từ app/services/technology.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/technology.dart';

class TechnologyService {
  const TechnologyService(this._api);

  final ApiClient _api;

  /// Tìm kiếm công nghệ theo quyền `Technology.View`. Danh mục dùng chung toàn hệ thống,
  /// không có create/update/delete vì công nghệ là hằng số trong code (SYS-06).
  Future<PaginatedData<Technology>> search([TechnologySearchParams? params]) {
    return _api.get(
      '/technologies',
      query: params?.toJson(),
      decode: (json) => PaginatedData.fromJson(json, Technology.fromJson),
    );
  }

  /// Công nghệ xưởng đang chọn làm được, theo quyền `Technology.View`. Cần header xưởng.
  Future<List<Technology>> getWorkshopTechnologies() {
    return _api.get(
      '/technologies/workshop',
      decode: (json) => Decoders.list(json, Technology.fromJson),
    );
  }

  /// Chi tiết 1 công nghệ theo quyền `Technology.View`. 404 nếu [technologyId] không tồn tại.
  Future<Technology> getById(String technologyId) {
    return _api.get(
      '/technologies/$technologyId',
      decode: (json) => Decoders.object(json, Technology.fromJson),
    );
  }
}
