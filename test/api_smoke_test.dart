// Gọi thật tới backend để kiểm tra ApiClient + service hoạt động đầu-cuối.
// Chạy riêng: flutter test test/api_smoke_test.dart --dart-define=API_SMOKE=true
// Mặc định bị bỏ qua để `flutter test` không phụ thuộc mạng.

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/core/api/api_client.dart';
import 'package:gt_mobile/core/api/api_exception.dart';
import 'package:gt_mobile/core/api/session_store.dart';
import 'package:gt_mobile/data/services/services.dart';

const _enabled = bool.fromEnvironment('API_SMOKE');

void main() {
  final services = Services(ApiClient(session: InMemorySessionStore()));

  test('health trả về thành công', () async {
    await services.health.check();
  }, skip: !_enabled);

  test('chưa đăng nhập thì /auth/me ném ApiException 401', () async {
    await expectLater(
      services.auth.getMe(),
      throwsA(isA<ApiException>()
          .having((e) => e.statusCode, 'statusCode', 401)),
    );
  }, skip: !_enabled);
}
