/// Định dạng dữ liệu đơn cho sheet chi tiết. Hàm thuần, không phụ thuộc widget/model nặng,
/// để test được bằng dữ liệu sinh ngẫu nhiên.
library;

import '../../../data/models/design.dart' show DesignType;
import '../../../data/models/order.dart';

String _two(int n) => n.toString().padLeft(2, '0');

/// `dd/MM/yyyy HH:mm` theo giờ máy.
String formatDateTime(DateTime time) {
  final t = time.toLocal();
  return '${_two(t.day)}/${_two(t.month)}/${t.year} ${_two(t.hour)}:${_two(t.minute)}';
}

/// Như [formatDateTime] nhưng nhận ISO từ API; chuỗi hỏng hoặc `null` trả `null`.
String? formatIsoDateTime(String? iso) {
  final time = iso == null ? null : DateTime.tryParse(iso);
  return time == null ? null : formatDateTime(time);
}

/// Độ chậm theo giờ: dưới 1 ngày `N giờ`, từ 1 ngày `N ngày` hoặc `N ngày M giờ`.
/// Số lẻ làm tròn xuống giờ; âm coi như 0.
String formatAgeHours(num hours) {
  final total = hours <= 0 ? 0 : hours.floor();
  final days = total ~/ 24, rest = total % 24;
  if (days == 0) return '$rest giờ';
  return rest == 0 ? '$days ngày' : '$days ngày $rest giờ';
}

/// Đơn vào hệ thống bằng đường nào (`manual` · `import` · `api`), port `ORDER_SOURCE_LABEL`
/// của web. Mã lạ trả lại chính nó; trống trả `null`.
String? orderSourceLabel(String? source) {
  final s = source?.trim();
  if (s == null || s.isEmpty) return null;
  return const {'manual': 'Gõ tay', 'import': 'Import', 'api': 'API'}[s] ?? s;
}

/// Tên loại đơn sinh từ đơn khác.
String reorderKindLabel(OrderReorderKind kind) => switch (kind) {
  OrderReorderKind.resend => 'Gửi lại',
  OrderReorderKind.recreate => 'Tạo lại',
  OrderReorderKind.unknown => 'Đơn liên quan',
};

/// Cờ giữ dòng; `null` khi dòng không bị giữ.
String? holdKindLabel(OrderItemHoldKind? kind) => switch (kind) {
  OrderItemHoldKind.hold => 'Giữ lại',
  OrderItemHoldKind.pause => 'Tạm dừng',
  OrderItemHoldKind.unknown => 'Đang giữ',
  null => null,
};

/// Địa chỉ giao hàng thành các dòng hiển thị, bỏ phần trống:
/// `địa chỉ 1` / `địa chỉ 2` / `thành phố, tỉnh mã bưu chính` / `quốc gia`.
List<String> addressLines({
  String? address1,
  String? address2,
  String? city,
  String? province,
  String? postalCode,
  String? countryCode,
}) {
  String? clean(String? s) {
    final t = s?.trim();
    return t == null || t.isEmpty ? null : t;
  }

  final region = [
    clean(city),
    [clean(province), clean(postalCode)].whereType<String>().join(' '),
  ].whereType<String>().where((s) => s.isNotEmpty).join(', ');

  return [
    clean(address1),
    clean(address2),
    region.isEmpty ? null : region,
    clean(countryCode),
  ].whereType<String>().toList();
}

/// Ảnh đại diện của một dòng hàng: mockup đầu tiên (ưu tiên ảnh thu nhỏ), không có thì ảnh
/// sản phẩm. `null` khi không có ảnh nào.
String? itemPreviewUrl({
  String? productImageUrl,
  required List<({DesignType type, String url, String? thumbUrl})> designs,
}) {
  String? usable(String? s) => s == null || s.trim().isEmpty ? null : s.trim();
  for (final d in designs) {
    if (d.type != DesignType.mockup) continue;
    final url = usable(d.thumbUrl) ?? usable(d.url);
    if (url != null) return url;
  }
  return usable(productImageUrl);
}
