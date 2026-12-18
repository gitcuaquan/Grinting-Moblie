/// Địa chỉ backend. Mặc định là server production; đổi khi chạy/build bằng
/// `--dart-define=API_BASE_URL=https://...`.
class ApiConfig {
  const ApiConfig({
    this.baseUrl = const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://v2.grinting.com',
    ),
    this.connectTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 60),
  });

  /// Gốc server, không có `/` ở cuối và không kèm `/api`.
  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  String get _root => baseUrl.endsWith('/')
      ? baseUrl.substring(0, baseUrl.length - 1)
      : baseUrl;

  /// Backend nghiệp vụ (`server/api/v1` bên web). Tương ứng `$business`.
  String get businessBaseUrl => '$_root/api/v1';

  /// Route riêng của server Nuxt ngoài `/api/v1` (upload, chuyển phiên QR…). Tương ứng `$local`.
  String get localBaseUrl => '$_root/api';
}
