// Port quy tắc thao tác đơn từ web: `shared/utils/rule.ts`, `useOrderPermissions.ts` và các
// hàm canPick/canHold… của `pages/orders/index.vue`.
//
// FE chỉ dùng để bày đúng nút, không mở thao tác chắc chắn hỏng; BE vẫn là cửa chặn cuối.

import '../../../data/models/auth.dart';
import '../../../data/models/design.dart';
import '../../../data/models/order.dart';

/// Quyền thao tác đơn của người dùng hiện tại. `admin` là tập cha — có nó là qua mọi quyền.
class OrderPermissions {
  OrderPermissions(Iterable<String> codes, {this.isSeller = false})
    : _codes = Set.unmodifiable(codes);

  factory OrderPermissions.of(MeData? me) => OrderPermissions(
    me?.permissions ?? const [],
    isSeller: me?.user.userType == AuthUserType.seller,
  );

  /// Chưa tải được hồ sơ → không quyền gì (ẩn hết thao tác).
  static final none = OrderPermissions(const []);

  final Set<String> _codes;
  final bool isSeller;

  bool has(String code) => _codes.contains('admin') || _codes.contains(code);

  bool get canEdit => has('Order.Edit');

  /// Duyệt (chốt) dòng sản xuất — API `POST /production/pick` đòi `Inventory.StockOut`.
  bool get canPick => has('Inventory.StockOut');
  bool get canCreate => has('Order.Create');

  /// Giữ lại / tạm dừng / huỷ dòng.
  bool get canCancel => has('Order.Cancel');

  /// Gỡ chốt (huỷ duyệt).
  bool get canRevert => has('Order.Revert');

  /// Gửi lại / tạo lại đơn: có quyền tạo đơn và không phải seller.
  bool get canReorder => canCreate && !isSeller;

  /// Gửi lại hàng / hoàn tiền sau giao: quản lý xưởng.
  bool get canAfterShip => !isSeller && has('Order.AfterShip');
}

/// Đơn / dòng đã huỷ. Hai mã vì BE có hai đời tên (`cancel` hiện hành, `cancelled` cũ).
bool isCancelledStatus(String? status) =>
    status == 'cancel' || status == 'cancelled';

/// Trạng thái đơn đã khoá thông tin giao hàng (đã rời xưởng, đóng, huỷ/hoàn).
const shipLockedStatuses = {
  'shipped',
  'delivered',
  'completed',
  'resend',
  'refund',
  'refunded',
  'cancel',
  'cancelled',
};

bool isShippingEditableStatus(String? status) =>
    status != null && !shipLockedStatuses.contains(status);

/// Khớp `fn_cancel_item`: đã chờ giao, đã giao hoặc đã quét bước thì không huỷ được.
bool isItemCancellable(OrderDetailItem item) =>
    !const {'cancel', 'waiting_for_ship', 'shipped'}.contains(item.status) &&
    !item.productionStarted;

/// Giữ được tới trước khi dòng sang chờ giao (khớp `fn_hold_item`).
const _nonHoldableItemStatuses = {'cancel', 'waiting_for_ship', 'shipped'};

/// Mã sản xuất của một dòng: `MÃĐƠN.số dòng`.
String lineItemCode(String orderCode, int lineSequence) =>
    '$orderCode.$lineSequence';

// --- Sẵn sàng duyệt -------------------------------------------------------------------

/// Công nghệ của một vùng: của riêng vùng nếu BE trả, không thì công nghệ của dòng.
String positionTechnologyCode(OrderDetailItem item, String position) {
  for (final entry
      in item.positionTechnologies ??
          const <OrderDetailItemPositionTechnology>[]) {
    if (entry.printPosition == position) return entry.technologyCode;
  }
  return item.technologyCode;
}

/// Loại tệp chạy máy của vùng: thêu (`EMB`) cần file thêu, còn lại file in.
DesignType machineFileType(OrderDetailItem item, [String? position]) {
  final code = position == null
      ? item.technologyCode
      : positionTechnologyCode(item, position);
  return code == 'EMB' ? DesignType.embroidery : DesignType.design;
}

/// Mọi công nghệ của dòng, không trùng, công nghệ chính đứng đầu.
List<String> itemTechnologyCodes(OrderDetailItem item) => <String>{
  item.technologyCode,
  for (final e
      in item.positionTechnologies ??
          const <OrderDetailItemPositionTechnology>[])
    e.technologyCode,
}.toList();

/// File thêu còn thiếu số mũi hoặc số màu.
bool isStitchIncomplete(DesignFile d) =>
    d.designType == DesignType.embroidery &&
    (d.stitchCount == null || d.colorCount == null);

/// Những thứ dòng còn thiếu để duyệt sản xuất, mỗi mục một câu ngắn ("mockup FRONT",
/// "file thêu BACK", "số mũi"). Rỗng = đủ điều kiện. Khớp `fn_item_production_gaps`:
/// đòi đủ mockup + tệp máy cho **từng** vùng đã khai.
List<String> itemReadinessGaps(OrderDetailItem item) {
  final designs = item.designs;
  final codes = itemTechnologyCodes(item);
  final isEmbroidery = codes.contains('EMB');
  final machineLabel = codes.length > 1
      ? 'file máy'
      : (isEmbroidery ? 'file thêu' : 'file in');
  final positions = item.printPositions;
  final gaps = <String>[];

  bool hasMachineFile(DesignFile d, [String? position]) =>
      d.designType == machineFileType(item, position ?? d.printPosition);

  if (positions.isNotEmpty) {
    final missingMockup = [
      for (final p in positions)
        if (!designs.any(
          (d) => d.designType == DesignType.mockup && d.printPosition == p,
        ))
          p,
    ];
    final missingMachine = [
      for (final p in positions)
        if (!designs.any((d) => d.printPosition == p && hasMachineFile(d, p)))
          p,
    ];
    if (missingMockup.isNotEmpty) {
      gaps.add('mockup ${missingMockup.join(', ')}');
    }
    if (missingMachine.isNotEmpty) {
      gaps.add('$machineLabel ${missingMachine.join(', ')}');
    }
  } else {
    if (!designs.any((d) => d.designType == DesignType.mockup)) {
      gaps.add('mockup');
    }
    if (!designs.any((d) => d.designType == machineFileType(item))) {
      gaps.add(machineLabel);
    }
  }
  final machineFiles = designs.where((d) => hasMachineFile(d));
  if (isEmbroidery && machineFiles.any(isStitchIncomplete)) gaps.add('số mũi');
  return gaps;
}

// --- Thao tác từng dòng ------------------------------------------------------------------

/// Thao tác trên một dòng đơn.
enum ItemAction { pick, unpick, hold, pause, release, cancel }

/// Các thao tác bày cho một dòng (theo đúng thứ tự menu web). Duyệt vẫn bày khi dòng còn
/// thiếu file — [pickBlockedReason] cho biết vì sao mục bị khoá.
List<ItemAction> itemActions(
  OrderDetail order,
  OrderDetailItem item,
  OrderPermissions perms,
) {
  if (isCancelledStatus(order.status)) return const [];
  return [
    if (item.status == 'pending' && perms.canPick)
      ItemAction.pick
    else if (item.status == 'picked' && perms.canRevert)
      ItemAction.unpick,
    if (item.holdKind != null && perms.canCancel)
      ItemAction.release
    else if (canHoldItem(order, item) && perms.canCancel) ...[
      ItemAction.pause,
      ItemAction.hold,
    ],
    if (isItemCancellable(item) && perms.canCancel) ItemAction.cancel,
  ];
}

bool canHoldItem(OrderDetail order, OrderDetailItem item) =>
    !isCancelledStatus(order.status) &&
    !_nonHoldableItemStatuses.contains(item.status) &&
    item.holdKind == null;

/// Lý do chưa duyệt được dòng; `null` = duyệt được.
String? pickBlockedReason(OrderDetailItem item) {
  if (item.holdKind case final kind?) {
    final label = kind == OrderItemHoldKind.pause ? 'tạm dừng' : 'giữ lại';
    return 'Dòng đang $label — bấm Tiếp tục trước';
  }
  final gaps = itemReadinessGaps(item);
  return gaps.isEmpty ? null : 'Thiếu ${gaps.join(', ')}';
}

// --- Thao tác cả đơn ---------------------------------------------------------------------

enum OrderAction { pickAll, unpickAll, editShipping, resend, recreate, viewLog }

/// Dòng còn chờ duyệt của đơn (đơn huỷ → rỗng).
List<OrderDetailItem> pendingItemsOf(OrderDetail order) =>
    isCancelledStatus(order.status)
    ? const []
    : order.items.where((i) => i.status == 'pending').toList();

/// Dòng đã duyệt, chưa xuất phôi (gỡ chốt được).
List<OrderDetailItem> pickedItemsOf(OrderDetail order) =>
    isCancelledStatus(order.status)
    ? const []
    : order.items.where((i) => i.status == 'picked').toList();

/// Đơn đã gửi lại / đã hoàn tiền thì khép lại — không gửi lại thêm.
bool isAfterShipDone(OrderDetail order) =>
    order.status == 'resend' || order.status == 'refund';

/// Dòng gửi lại được: đã rời chuyền (chờ giao / đã giao) và chưa hoàn tiền.
List<OrderDetailItem> resendableItemsOf(OrderDetail order) =>
    isAfterShipDone(order)
    ? const []
    : order.items
          .where(
            (i) =>
                const {'waiting_for_ship', 'shipped'}.contains(i.status) &&
                i.refundAmount == null,
          )
          .toList();

/// Các thao tác cả đơn, đúng thứ tự menu web. "Gửi lại" trên mobile chỉ cho dòng **chờ
/// giao** (gửi lại dòng đã giao cần khiếu nại kèm ảnh — làm ở đợt sau).
List<OrderAction> orderActions(OrderDetail order, OrderPermissions perms) => [
  if (pendingItemsOf(order).isNotEmpty && perms.canPick) OrderAction.pickAll,
  if (pickedItemsOf(order).isNotEmpty && perms.canRevert) OrderAction.unpickAll,
  if (isShippingEditableStatus(order.status) && perms.canEdit)
    OrderAction.editShipping,
  if (perms.canAfterShip &&
      resendableItemsOf(order).any((i) => i.status == 'waiting_for_ship'))
    OrderAction.resend,
  if (perms.canReorder && order.items.isNotEmpty) OrderAction.recreate,
  OrderAction.viewLog,
];

// --- Hàng loạt -------------------------------------------------------------------------

/// Một dòng đơn kèm đơn chứa nó.
typedef OrderItemRef = ({OrderDetail order, OrderDetailItem item});

/// Mọi dòng của các đơn đã chọn.
List<OrderItemRef> itemsOfOrders(Iterable<OrderDetail> orders) => [
  for (final o in orders)
    for (final i in o.items) (order: o, item: i),
];

/// Dòng đủ điều kiện cho một thao tác hàng loạt — cùng điều kiện với menu từng dòng; dòng
/// duyệt còn thiếu file vẫn tính (BE từ chối và báo từng dòng).
List<OrderItemRef> bulkTargets(
  Iterable<OrderItemRef> refs,
  ItemAction action,
  OrderPermissions perms,
) => [
  for (final r in refs)
    if (itemActions(r.order, r.item, perms).contains(action)) r,
];
