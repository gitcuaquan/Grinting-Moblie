/// Lỗi chuẩn hoá từ mọi request, tương ứng `createError(...)` trong plugin `api.ts` bên web.
class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.errorCode,
    this.requestId,
    this.data,
  });

  /// Câu hiển thị cho người dùng. Lỗi 5xx đã kèm "(Mã tra cứu: ...)" nếu có.
  final String message;

  /// `null` khi không tới được server (mất mạng, timeout, hủy request).
  final int? statusCode;

  /// Header `X-Error-Code`: mã rẽ nhánh duy nhất đáng tin, message chỉ để hiển thị.
  final String? errorCode;

  /// Header `X-Request-Id`, để tra log.
  final String? requestId;

  /// Body lỗi BE trả về (thường có `message`, `errors`, và chi tiết riêng như `variantNames`).
  final Object? data;

  bool get isNetworkError => statusCode == null;
  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
  bool get isConflict => statusCode == 409;

  /// Body lỗi dạng Map, rỗng nếu không có.
  Map<String, dynamic> get dataMap =>
      data is Map<String, dynamic> ? data as Map<String, dynamic> : const {};

  /// Lỗi theo từng ô BE trả kèm 400: khoá là đường dẫn trường (`items[0].designs[1].mockupImage`),
  /// giá trị luôn chuẩn hoá về danh sách câu (BE gửi khi chuỗi, khi mảng).
  Map<String, List<String>> get fieldErrors {
    final raw = dataMap['errors'];
    if (raw is! Map) return const {};
    return raw.map(
      (key, value) => MapEntry(
        key.toString(),
        value is List
            ? value.map((e) => e.toString()).toList()
            : [value.toString()],
      ),
    );
  }

  @override
  String toString() =>
      'ApiException($statusCode${errorCode != null ? ', $errorCode' : ''}): $message';
}
