import 'package:material_ui/material_ui.dart';

import '../../../data/models/order.dart';
import '../../../shared/widgets/swipe_actions.dart';

/// Ngữ cảnh chung mà sheet chi tiết đưa cho mọi section.
class OrderDetailContext {
  const OrderDetailContext({
    required this.order,
    required this.isComplete,
    required this.openOrder,
    required this.reload,
    this.itemActions,
  });

  /// Đơn đang xem. Lúc mới mở có thể là bản rút gọn từ danh sách (thiếu `units`,
  /// `positions`); khi tải xong `GET /orders/{id}` sheet dựng lại với bản đầy đủ.
  final OrderDetail order;

  /// `true` khi [order] đã là bản đầy đủ từ `GET /orders/{id}`.
  final bool isComplete;

  /// Mở chi tiết một đơn khác (đơn gốc / đơn gửi lại) chồng lên sheet hiện tại.
  final void Function(String orderId) openOrder;

  /// Tải lại đơn (sau khi một thao tác đổi dữ liệu).
  final Future<void> Function() reload;

  /// Thao tác từng dòng hàng, lộ ra khi vuốt dòng sang trái; `null` = không có.
  final OrderDetailItemActionsBuilder? itemActions;
}

/// Dựng thao tác vuốt của một dòng hàng; trả `null` khi dòng đó không có gì để làm.
typedef OrderDetailItemActionsBuilder = SwipeActionSet? Function(
  BuildContext context,
  OrderDetailContext ctx,
  OrderDetailItem item,
);

/// Một khối thông tin trong sheet chi tiết đơn.
///
/// **Điểm mở rộng của sheet**: muốn thêm/bớt/đổi khối thì viết lớp con và truyền danh sách
/// section khác vào `showOrderDetailSheet(sections: ...)` — không sửa sheet. VD màn Sản
/// xuất thêm một section "Từng chiếc" đọc `order.items[].units`:
///
/// ```dart
/// class UnitsSection extends OrderDetailSection {
///   const UnitsSection();
///   @override String get title => 'Từng chiếc';
///   @override bool isVisible(OrderDetailContext ctx) => ctx.isComplete;
///   @override Widget build(BuildContext context, OrderDetailContext ctx) => ...;
/// }
///
/// showOrderDetailSheet(context, orderId: id,
///     sections: [...OrderDetailSections.standard, const UnitsSection()]);
/// ```
abstract class OrderDetailSection {
  const OrderDetailSection();

  /// Tiêu đề khối; `null` = không có dòng tiêu đề (VD khối tóm tắt đầu sheet).
  String? get title;

  /// Ẩn cả khối (kèm tiêu đề, đường kẻ) khi không có gì để hiện.
  bool isVisible(OrderDetailContext ctx) => true;

  /// Nút nhỏ cạnh tiêu đề (VD "Sao chép"); `null` = không có.
  Widget? buildTrailing(BuildContext context, OrderDetailContext ctx) => null;

  Widget build(BuildContext context, OrderDetailContext ctx);
}

/// Thanh thao tác ghim dưới đáy sheet, dựng theo đơn đang xem. Trả `null` = không có.
/// Bản đầu chỉ xem nên mặc định không có; màn nào cần (huỷ, giữ dòng…) tự truyền vào.
typedef OrderDetailActionsBuilder = Widget? Function(
  BuildContext context,
  OrderDetailContext ctx,
);
