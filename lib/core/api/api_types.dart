import 'dart:typed_data';

/// Hàm đổi phần `data` (đã parse JSON) thành kiểu Dart.
typedef JsonDecoder<T> = T Function(Object? json);

/// Số tiền ở đơn vị nhỏ nhất của tiền tệ xưởng, dạng chuỗi số nguyên (bigint bên server
/// không biểu diễn an toàn bằng number). Đọc theo `Workshop.currencyMinorUnits`.
typedef Money = String;

/// Envelope chung của mọi response BE: `data` là phần payload thật.
class ApiEnvelope<T> {
  const ApiEnvelope({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ApiEnvelope.fromJson(
    Map<String, dynamic> json,
    JsonDecoder<T> decode,
  ) {
    return ApiEnvelope(
      status: json['status'] as bool? ?? true,
      message: json['message'] as String? ?? '',
      data: decode(json['data']),
    );
  }

  final bool status;
  final String message;
  final T data;
}

/// Trang dữ liệu của endpoint danh sách.
class PaginatedData<T> {
  const PaginatedData({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.totalPages,
  });

  factory PaginatedData.fromJson(
    Object? json,
    T Function(Map<String, dynamic> json) decodeItem,
  ) {
    final map = json as Map<String, dynamic>;
    return PaginatedData(
      items: (map['items'] as List<dynamic>? ?? const [])
          .map((e) => decodeItem(e as Map<String, dynamic>))
          .toList(),
      page: (map['page'] as num?)?.toInt() ?? 1,
      pageSize: (map['pageSize'] as num?)?.toInt() ?? 0,
      totalCount: (map['totalCount'] as num?)?.toInt() ?? 0,
      totalPages: (map['totalPages'] as num?)?.toInt() ?? 0,
    );
  }

  final List<T> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final int totalPages;

  bool get hasNextPage => page < totalPages;
}

/// File nhị phân tải về (PDF nhãn, Excel xuất, file gangsheet…), thay cho `Blob` bên web.
class DownloadedFile {
  const DownloadedFile({required this.bytes, this.fileName, this.contentType});

  final Uint8List bytes;

  /// Lấy từ header `Content-Disposition`, `null` nếu server không gửi.
  final String? fileName;
  final String? contentType;
}

/// Bộ giải mã dùng lại nhiều lần trong service.
abstract final class Decoders {
  /// `List<Model>` từ mảng JSON.
  static List<T> list<T>(
    Object? json,
    T Function(Map<String, dynamic> json) decodeItem,
  ) => (json as List<dynamic>? ?? const [])
      .map((e) => decodeItem(e as Map<String, dynamic>))
      .toList();

  /// Đối tượng JSON → model.
  static T object<T>(
    Object? json,
    T Function(Map<String, dynamic> json) decode,
  ) => decode(json as Map<String, dynamic>);

  static List<String> stringList(Object? json) =>
      (json as List<dynamic>? ?? const []).map((e) => e as String).toList();
}

/// Bỏ các khoá có giá trị null, dùng cho query string (ofetch bỏ `undefined`).
Map<String, dynamic>? compactQuery(Map<String, dynamic>? query) {
  if (query == null) return null;
  final result = <String, dynamic>{};
  query.forEach((key, value) {
    if (value != null) result[key] = value;
  });
  return result.isEmpty ? null : result;
}
