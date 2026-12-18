import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'api_config.dart';
import 'api_exception.dart';
import 'api_types.dart';
import 'session_store.dart';

/// Đích của request, tương ứng hai bộ gọi bên web.
enum ApiTarget {
  /// `$business`: backend nghiệp vụ `/api/v1`. Gắn token + `X-Workshop-Code`, response bọc envelope.
  business,

  /// `$local`: route của server Nuxt ngoài `/api/v1` (upload, chuyển phiên QR, tài liệu seller).
  /// Chỉ gắn token, response **không** bọc envelope.
  local,
}

/// Bộ gọi HTTP dùng chung cho mọi service. Thay cho plugin `app/plugins/api.ts` bên web.
class ApiClient {
  ApiClient({
    ApiConfig config = const ApiConfig(),
    required this.session,
    this.onUnauthorized,
    Dio? businessDio,
    Dio? localDio,
  }) : _business = businessDio ?? Dio(),
       _local = localDio ?? Dio() {
    _configure(_business, config.businessBaseUrl, config, sendWorkshop: true);
    _configure(_local, config.localBaseUrl, config, sendWorkshop: false);
  }

  final SessionStore session;
  final Dio _business;
  final Dio _local;

  /// Gọi khi gặp 401: token và xưởng đã bị xoá, app nên đưa người dùng về màn đăng nhập.
  void Function()? onUnauthorized;

  // ---------------------------------------------------------------------------
  // Gọi JSON
  // ---------------------------------------------------------------------------

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? query,
    JsonDecoder<T>? decode,
    ApiTarget target = ApiTarget.business,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => request<T>(
    'GET',
    path,
    query: query,
    decode: decode,
    target: target,
    headers: headers,
    cancelToken: cancelToken,
  );

  Future<T> post<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    JsonDecoder<T>? decode,
    ApiTarget target = ApiTarget.business,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => request<T>(
    'POST',
    path,
    body: body,
    query: query,
    decode: decode,
    target: target,
    headers: headers,
    cancelToken: cancelToken,
  );

  Future<T> put<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    JsonDecoder<T>? decode,
    ApiTarget target = ApiTarget.business,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => request<T>(
    'PUT',
    path,
    body: body,
    query: query,
    decode: decode,
    target: target,
    headers: headers,
    cancelToken: cancelToken,
  );

  Future<T> patch<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    JsonDecoder<T>? decode,
    ApiTarget target = ApiTarget.business,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => request<T>(
    'PATCH',
    path,
    body: body,
    query: query,
    decode: decode,
    target: target,
    headers: headers,
    cancelToken: cancelToken,
  );

  Future<T> delete<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    JsonDecoder<T>? decode,
    ApiTarget target = ApiTarget.business,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) => request<T>(
    'DELETE',
    path,
    body: body,
    query: query,
    decode: decode,
    target: target,
    headers: headers,
    cancelToken: cancelToken,
  );

  /// Request JSON chung.
  ///
  /// Với [ApiTarget.business], [decode] nhận phần `data` của envelope; với [ApiTarget.local]
  /// nhận nguyên body. Bỏ [decode] khi không cần kết quả (`ApiEnvelope<null>` bên web) và
  /// khai `T` là `void`.
  Future<T> request<T>(
    String method,
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    JsonDecoder<T>? decode,
    ApiTarget target = ApiTarget.business,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) async {
    final response = await _send<Object?>(
      target,
      method,
      path,
      body: body,
      query: query,
      headers: headers,
      responseType: ResponseType.json,
      cancelToken: cancelToken,
    );
    final payload = target == ApiTarget.business
        ? _unwrapEnvelope(response.data)
        : response.data;
    if (decode == null) return null as T;
    return decode(payload);
  }

  /// Giống [request] nhưng trả cả envelope, khi cần `message` của BE.
  Future<ApiEnvelope<T>> requestEnvelope<T>(
    String method,
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    required JsonDecoder<T> decode,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) async {
    final response = await _send<Object?>(
      ApiTarget.business,
      method,
      path,
      body: body,
      query: query,
      headers: headers,
      responseType: ResponseType.json,
      cancelToken: cancelToken,
    );
    final data = response.data;
    if (data is! Map<String, dynamic>) {
      throw const ApiException(
        message: 'Phản hồi từ máy chủ không đúng định dạng',
      );
    }
    return ApiEnvelope.fromJson(data, decode);
  }

  // ---------------------------------------------------------------------------
  // Nhị phân và luồng
  // ---------------------------------------------------------------------------

  /// Tải file nhị phân (thay cho `responseType: 'blob'` bên web).
  Future<DownloadedFile> download(
    String path, {
    String method = 'GET',
    Object? body,
    Map<String, dynamic>? query,
    ApiTarget target = ApiTarget.business,
    Map<String, String>? headers,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    final response = await _send<List<int>>(
      target,
      method,
      path,
      body: body,
      query: query,
      headers: headers,
      responseType: ResponseType.bytes,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
    final data = response.data ?? const <int>[];
    return DownloadedFile(
      bytes: data is Uint8List ? data : Uint8List.fromList(data),
      fileName: _fileNameFrom(response.headers.value('content-disposition')),
      contentType: response.headers.value(Headers.contentTypeHeader),
    );
  }

  /// Đọc luồng NDJSON: mỗi dòng là một đối tượng JSON (thay cho `responseType: 'stream'`).
  /// Lỗi trước khi mở luồng (VD 400 `export_too_large`) ném [ApiException] như request thường.
  Stream<Map<String, dynamic>> ndjson(
    String path, {
    String method = 'GET',
    Object? body,
    Map<String, dynamic>? query,
    ApiTarget target = ApiTarget.business,
    CancelToken? cancelToken,
  }) async* {
    final response = await _send<ResponseBody>(
      target,
      method,
      path,
      body: body,
      query: query,
      responseType: ResponseType.stream,
      cancelToken: cancelToken,
    );
    final lines = response.data!.stream
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter());
    await for (final line in lines) {
      if (line.trim().isEmpty) continue;
      yield jsonDecode(line) as Map<String, dynamic>;
    }
  }

  // ---------------------------------------------------------------------------
  // Nội bộ
  // ---------------------------------------------------------------------------

  void _configure(
    Dio dio,
    String baseUrl,
    ApiConfig config, {
    required bool sendWorkshop,
  }) {
    dio.options
      ..baseUrl = baseUrl
      ..connectTimeout = config.connectTimeout
      ..receiveTimeout = config.receiveTimeout
      ..listFormat = ListFormat.multi;
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = session.accessToken;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          final workshopCode = session.workshopCode;
          if (sendWorkshop && workshopCode != null && workshopCode.isNotEmpty) {
            options.headers['X-Workshop-Code'] = workshopCode;
          }
          handler.next(options);
        },
      ),
    );
  }

  Future<Response<R>> _send<R>(
    ApiTarget target,
    String method,
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    required ResponseType responseType,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    final dio = target == ApiTarget.business ? _business : _local;
    try {
      return await dio.request<R>(
        path,
        data: body,
        queryParameters: compactQuery(query),
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
        options: Options(
          method: method,
          headers: headers,
          responseType: responseType,
        ),
      );
    } on DioException catch (e) {
      throw await _toApiException(e, target);
    }
  }

  Object? _unwrapEnvelope(Object? body) {
    if (body is Map<String, dynamic> && body.containsKey('data')) {
      return body['data'];
    }
    // Endpoint không bọc envelope (hiếm): trả nguyên body.
    return body;
  }

  Future<ApiException> _toApiException(DioException e, ApiTarget target) async {
    final response = e.response;
    if (response == null) {
      return ApiException(
        message: switch (e.type) {
          DioExceptionType.cancel => 'Đã huỷ yêu cầu',
          DioExceptionType.connectionTimeout ||
          DioExceptionType.sendTimeout ||
          DioExceptionType.receiveTimeout =>
            'Máy chủ phản hồi quá lâu, vui lòng thử lại',
          _ => 'Không kết nối được máy chủ, kiểm tra mạng và thử lại',
        },
      );
    }

    final status = response.statusCode;
    final errorCode = response.headers.value('x-error-code');
    final requestId = response.headers.value('x-request-id');
    final body = await _readErrorBody(response.data);

    if (status == 401 && target == ApiTarget.business) {
      session.clear();
      onUnauthorized?.call();
    }

    final bodyMessage = body is Map<String, dynamic>
        ? body['message'] as String?
        : null;
    final message = (bodyMessage == null || bodyMessage.isEmpty)
        ? 'Đã xảy ra lỗi hệ thống, vui lòng thử lại sau'
        : bodyMessage;

    return ApiException(
      statusCode: status,
      // Lỗi 5xx kèm mã tra cứu để người dùng gửi lại là tìm ra đúng dòng log.
      message: status != null && status >= 500 && requestId != null
          ? '$message (Mã tra cứu: $requestId)'
          : message,
      errorCode: errorCode,
      requestId: requestId,
      data: body,
    );
  }

  /// Body lỗi có thể là JSON đã parse, bytes (request tải file) hoặc luồng (request NDJSON).
  Future<Object?> _readErrorBody(Object? data) async {
    try {
      List<int>? bytes;
      if (data is ResponseBody) {
        final chunks = await data.stream.toList();
        bytes = chunks.expand((c) => c).toList();
      } else if (data is List<int>) {
        bytes = data;
      } else if (data is String) {
        return data.isEmpty ? null : jsonDecode(data);
      } else {
        return data;
      }
      if (bytes.isEmpty) return null;
      return jsonDecode(utf8.decode(bytes));
    } catch (_) {
      return null;
    }
  }

  String? _fileNameFrom(String? contentDisposition) {
    if (contentDisposition == null) return null;
    final star = RegExp(
      r"filename\*=(?:UTF-8'')?([^;]+)",
      caseSensitive: false,
    ).firstMatch(contentDisposition);
    if (star != null) {
      return Uri.decodeComponent(star.group(1)!.trim().replaceAll('"', ''));
    }
    final plain = RegExp(
      r'filename="?([^";]+)"?',
      caseSensitive: false,
    ).firstMatch(contentDisposition);
    return plain?.group(1)?.trim();
  }
}
