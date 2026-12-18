// Port từ app/services/health.service.ts.

import '../../core/api/api_client.dart';

class HealthService {
  const HealthService(this._api);

  final ApiClient _api;

  /// Kiểm tra dịch vụ backend có đang chạy hay không.
  Future<void> check() {
    return _api.get<void>('/health');
  }

  /// Kiểm tra kết nối cơ sở dữ liệu backend có sống hay không.
  Future<void> checkDatabase() {
    return _api.get<void>('/health/database');
  }
}
