// Port từ app/services/permission.service.ts.

import '../../core/api/api_client.dart';
import '../../core/api/api_types.dart';
import '../models/permission.dart';

class PermissionService {
  const PermissionService(this._api);

  final ApiClient _api;

  /// Toàn bộ permission hệ thống, đã sắp theo nhóm chức năng (`module`).
  Future<List<Permission>> getList() {
    return _api.get(
      '/permissions',
      decode: (json) => Decoders.list(json, Permission.fromJson),
    );
  }
}
