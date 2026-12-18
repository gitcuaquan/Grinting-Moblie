// Port từ shared/utils/label.ts (ORDER_STATUS_*) bên web.

import 'package:material_ui/material_ui.dart';

/// Giai đoạn của đơn. Màu nói giai đoạn, nên đứng cạnh nhau vẫn đọc ra đơn đang ở khúc nào.
enum OrderStatusStage {
  /// Chưa động tới.
  idle(Color(0xFF6B7280)),

  /// Cần người can thiệp.
  attention(Color(0xFFD97706)),

  /// Đã chốt, đã lấy phôi.
  picked(Color(0xFF7C3AED)),

  /// Đang chạy máy.
  running(Color(0xFF2563EB)),

  /// Xong hàng, chưa rời xưởng.
  ready(Color(0xFF0891B2)),

  /// Đã rời xưởng.
  done(Color(0xFF16A34A)),

  /// Tiền đi ngược: huỷ, hoàn tiền.
  reversed(Color(0xFFDC2626));

  const OrderStatusStage(this.color);

  final Color color;
}

/// Mười mã đầu là bộ chuẩn theo BA, đúng thứ tự vòng đời. Phần dưới là **bí danh** của cùng
/// trạng thái ở chỗ khác trong hệ thống (sự kiện webhook, bộ lọc cũ) — giữ để không lối nào
/// lọt ra màn hình dưới dạng mã thô.
const _labels = <String, String>{
  'pending': 'Chờ xử lý',
  'hold': 'Tạm dừng',
  'picked': 'Đã chốt',
  'processing': 'Đang sản xuất',
  'waiting_for_ship': 'Chờ giao',
  'shipped': 'Đã bàn giao',
  'completed': 'Hoàn tất',
  'resend': 'Gửi lại',
  'refund': 'Đã hoàn tiền',
  'cancel': 'Đã huỷ',
  'in_production': 'Đang sản xuất',
  'waiting_packing': 'Chờ đóng gói',
  'packed': 'Đã đóng gói',
  'delivered': 'Đã giao tới khách',
  'refunded': 'Đã hoàn tiền',
  'cancelled': 'Đã huỷ',
};

const _stages = <String, OrderStatusStage>{
  'pending': OrderStatusStage.idle,
  'hold': OrderStatusStage.attention,
  'picked': OrderStatusStage.picked,
  'processing': OrderStatusStage.running,
  'waiting_for_ship': OrderStatusStage.ready,
  'shipped': OrderStatusStage.done,
  'completed': OrderStatusStage.done,
  'resend': OrderStatusStage.attention,
  'refund': OrderStatusStage.reversed,
  'cancel': OrderStatusStage.reversed,
  'in_production': OrderStatusStage.running,
  'waiting_packing': OrderStatusStage.ready,
  'packed': OrderStatusStage.ready,
  'delivered': OrderStatusStage.done,
  'refunded': OrderStatusStage.reversed,
  'cancelled': OrderStatusStage.reversed,
};

/// Mười trạng thái BA chốt, theo thứ tự vòng đời — dùng cho bộ lọc (không gồm bí danh, để
/// không có hai mục cùng chữ "Đã huỷ").
const orderStatusFilterValues = [
  'pending',
  'hold',
  'picked',
  'processing',
  'waiting_for_ship',
  'shipped',
  'completed',
  'resend',
  'refund',
  'cancel',
];

/// Trạng thái hiện thành tab ở danh sách đơn: chỉ những trạng thái phải theo dõi hằng ngày,
/// theo thứ tự vòng đời. Tập con của [orderStatusFilterValues].
const orderStatusTabValues = ['pending', 'processing', 'waiting_for_ship'];

/// Tên hiển thị; mã lạ trả lại chính mã đó (DB không chặn mã bằng CHECK constraint).
String orderStatusLabel(String status) => _labels[status] ?? status;

/// Giai đoạn của trạng thái; mã lạ xếp vào [OrderStatusStage.idle].
OrderStatusStage orderStatusStage(String status) =>
    _stages[status] ?? OrderStatusStage.idle;

/// Mức cảnh báo SLA 1..4: Vàng → Tím → Đỏ → Đỏ đậm. `null` khi không trễ (0 hoặc null).
Color? slaLevelColor(int? level) => switch (level) {
  1 => const Color(0xFFEAB308),
  2 => const Color(0xFF8B5CF6),
  3 => const Color(0xFFEF4444),
  4 => const Color(0xFF991B1B),
  _ => null,
};
