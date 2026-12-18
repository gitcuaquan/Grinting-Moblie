/// Tóm tắt một đơn để hiện gọn trong một hàng của danh sách. Hàm thuần, không phụ thuộc
/// widget, để test được.
library;

/// Tiến độ sản xuất của cả đơn: số chiếc đã xong trên tổng số chiếc.
class OrderProgress {
  const OrderProgress({required this.done, required this.total})
    : assert(done >= 0 && done <= total);

  /// Cộng từ các dòng hàng. `done` của một dòng bị kẹp vào `[0, quantity]` — dữ liệu lệch
  /// (làm lại, huỷ một phần) không được đẩy tiến độ quá 100%.
  factory OrderProgress.sum(Iterable<({int done, int quantity})> lines) {
    var done = 0, total = 0;
    for (final line in lines) {
      final quantity = line.quantity < 0 ? 0 : line.quantity;
      total += quantity;
      done += line.done.clamp(0, quantity);
    }
    return OrderProgress(done: done, total: total);
  }

  final int done;
  final int total;

  /// 0..1; đơn không có chiếc nào tính là 0.
  double get ratio => total == 0 ? 0 : done / total;

  bool get isComplete => total > 0 && done == total;
}

/// Tên một dòng hàng: `Tên sản phẩm · Biến thể ×SL`, bỏ phần trống.
String orderLineLabel({
  required String productName,
  String? variant,
  required int quantity,
}) {
  final name = productName.trim();
  final v = variant?.trim();
  final head = [
    if (name.isNotEmpty) name,
    if (v != null && v.isNotEmpty) v,
  ].join(' · ');
  if (quantity <= 1) return head;
  return head.isEmpty ? '×$quantity' : '$head ×$quantity';
}

/// Rút gọn số đơn của seller để hiện trong danh sách: bỏ tiền tố chữ + đoạn ngày phía sau.
/// `LF-20261207-XWEVFY-P1` → `XWEVFY-P1`, `DH-261206-04R3` → `04R3`.
///
/// Chỉ cắt khi đúng mẫu `CHỮ-NGÀY-phần còn lại` (ngày `yyyyMMdd` hoặc `yyMMdd` hợp lệ);
/// không khớp thì giữ nguyên, để số đơn dạng khác không bị cắt sai.
String shortOrderNumber(String orderNumber) {
  final value = orderNumber.trim();
  final parts = value.split('-');
  if (parts.length < 3) return value;
  if (!RegExp(r'^[A-Za-z]+$').hasMatch(parts[0])) return value;
  if (!_isDateSegment(parts[1])) return value;
  final rest = parts.sublist(2).join('-');
  return rest.isEmpty ? value : rest;
}

/// `yyyyMMdd` hoặc `yyMMdd`, tháng/ngày phải có thật.
bool _isDateSegment(String s) {
  if (!RegExp(r'^\d{6}(\d{2})?$').hasMatch(s)) return false;
  final long = s.length == 8;
  final year = int.parse(long ? s.substring(0, 4) : '20${s.substring(0, 2)}');
  final month = int.parse(s.substring(long ? 4 : 2, long ? 6 : 4));
  final day = int.parse(s.substring(long ? 6 : 4));
  if (month < 1 || month > 12 || day < 1) return false;
  return day <= DateTime(year, month + 1, 0).day;
}

/// Dòng sản phẩm của hàng: nhãn dòng đầu + số dòng còn lại (hiện thành `+n`).
({String first, int more}) orderProductsSummary(List<String> lineLabels) =>
    lineLabels.isEmpty
    ? (first: '', more: 0)
    : (first: lineLabels.first, more: lineLabels.length - 1);

/// Vận chuyển: tên hãng (không trùng, giữ thứ tự) + số mã tracking không trùng.
/// `null` khi đơn chưa có gì để giao.
({String carriers, int trackingCount})? orderShippingSummary({
  required List<String> carrierNames,
  required List<String> trackingNumbers,
}) {
  final carriers = <String>{
    for (final c in carrierNames)
      if (c.trim().isNotEmpty) c.trim(),
  };
  final tracking = <String>{
    for (final t in trackingNumbers)
      if (t.trim().isNotEmpty) t.trim(),
  };
  if (carriers.isEmpty && tracking.isEmpty) return null;
  return (carriers: carriers.join(', '), trackingCount: tracking.length);
}
