import 'package:material_ui/material_ui.dart';

import '../../../data/models/order.dart' show OrderDetail;
import '../../../shared/widgets/action_sheet.dart';
import '../../../shared/widgets/swipe_actions.dart';
import '../detail/order_detail_section.dart';
import '../order_status.dart';
import 'order_action_rules.dart';
import 'order_actions.dart';

/// Nhãn + icon của thao tác dòng (cùng tên gọi với web).
ActionItem<ItemAction> itemActionItem(
  ItemAction a, {
  int? count,
  String? disabledReason,
}) {
  final n = count == null ? '' : ' ($count)';
  return switch (a) {
    ItemAction.pick => ActionItem(
      value: a,
      label: 'Duyệt sản xuất$n',
      icon: Icons.play_circle_outline_rounded,
      disabledReason: disabledReason,
    ),
    ItemAction.unpick => ActionItem(
      value: a,
      label: 'Huỷ duyệt$n',
      icon: Icons.undo_rounded,
    ),
    ItemAction.pause => ActionItem(
      value: a,
      label: 'Tạm dừng$n',
      icon: Icons.pause_circle_outline_rounded,
    ),
    ItemAction.hold => ActionItem(
      value: a,
      label: 'Giữ lại$n',
      icon: Icons.back_hand_outlined,
      destructive: true,
    ),
    ItemAction.release => ActionItem(
      value: a,
      label: 'Tiếp tục$n',
      icon: Icons.play_arrow_rounded,
    ),
    ItemAction.cancel => ActionItem(
      value: a,
      label: 'Huỷ sản xuất$n',
      icon: Icons.block_rounded,
      destructive: true,
    ),
  };
}

ActionItem<OrderAction> _orderActionItem(
  OrderAction a,
  int pending,
  int picked,
) => switch (a) {
  OrderAction.pickAll => ActionItem(
    value: a,
    label: 'Duyệt sản xuất cả đơn ($pending)',
    icon: Icons.play_circle_outline_rounded,
  ),
  OrderAction.unpickAll => ActionItem(
    value: a,
    label: 'Huỷ duyệt cả đơn ($picked)',
    icon: Icons.undo_rounded,
  ),
  OrderAction.editShipping => ActionItem(
    value: a,
    label: 'Sửa thông tin giao hàng',
    icon: Icons.edit_location_alt_outlined,
  ),
  OrderAction.resend => ActionItem(
    value: a,
    label: 'Gửi lại hàng',
    icon: Icons.inventory_outlined,
  ),
  OrderAction.recreate => ActionItem(
    value: a,
    label: 'Tạo lại đơn',
    icon: Icons.copy_all_rounded,
  ),
  OrderAction.viewLog => ActionItem(
    value: a,
    label: 'Xem nhật ký đơn',
    icon: Icons.history_rounded,
  ),
};

/// Thứ tự ưu tiên khi bày nút: việc hay làm nhất lên trước, việc phá huỷ xuống cuối.
const _itemActionPriority = [
  ItemAction.pick,
  ItemAction.release,
  ItemAction.unpick,
  ItemAction.hold,
  ItemAction.pause,
  ItemAction.cancel,
];

/// Nhãn ngắn trên nút (menu dùng nhãn đầy đủ của [itemActionItem]).
String _shortLabel(ItemAction a) => switch (a) {
  ItemAction.pick => 'Duyệt',
  ItemAction.unpick => 'Huỷ duyệt',
  ItemAction.pause => 'Tạm dừng',
  ItemAction.hold => 'Giữ lại',
  ItemAction.release => 'Tiếp tục',
  ItemAction.cancel => 'Huỷ SX',
};

/// Màu ô nút khi vuốt dòng hàng.
Color _swipeColor(ItemAction a) => switch (a) {
  ItemAction.pick => const Color(0xFF111111),
  ItemAction.release => OrderStatusStage.done.color,
  ItemAction.unpick => const Color(0xFF6B7280),
  ItemAction.hold => OrderStatusStage.attention.color,
  ItemAction.pause => const Color(0xFF2563EB),
  ItemAction.cancel => const Color(0xFFDC2626),
};

/// Số ô hiện khi vuốt; nhiều hơn thì ô cuối là "Thêm" mở menu phần còn lại.
const _maxSwipeActions = 3;

/// Thao tác dòng hàng khi vuốt từ phải sang trái trong sheet chi tiết. Ô đầu là thao tác
/// chính (Duyệt / Tiếp tục…); vuốt hết cỡ là chạy luôn ô đầu. Chỉ có khi đơn đã tải đủ
/// (cần file thiết kế để biết dòng duyệt được chưa) và dòng có thao tác.
OrderDetailItemActionsBuilder itemSwipeActions(OrderPermissions perms) =>
    (context, ctx, item) {
      if (!ctx.isComplete) return null;
      final available = itemActions(ctx.order, item, perms).toSet();
      final actions = [
        for (final a in _itemActionPriority)
          if (available.contains(a)) a,
      ];
      if (actions.isEmpty) return null;
      final pickBlocked = pickBlockedReason(item);

      Future<void> run(ItemAction a) async {
        if (a == ItemAction.pick && pickBlocked != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(pickBlocked)));
          return;
        }
        final changed = await OrderActions.runItemAction(context, a, [
          (order: ctx.order, item: item),
        ]);
        if (changed) await ctx.reload();
      }

      final shown = actions.length <= _maxSwipeActions
          ? actions
          : actions.take(_maxSwipeActions - 1).toList();
      final rest = actions.skip(shown.length).toList();

      Future<void> openMenu() async {
        final chosen = await showActionSheet<ItemAction>(
          context,
          title: lineItemCode(ctx.order.orderCode, item.lineSequence),
          subtitle: item.snapProductName,
          items: [for (final a in rest) itemActionItem(a)],
        );
        if (chosen != null && context.mounted) await run(chosen);
      }

      return SwipeActionSet(
        // Vuốt hết cỡ chỉ cho thao tác chính không phá huỷ và đang làm được.
        fullSwipe:
            (shown.first == ItemAction.pick && pickBlocked == null) ||
            shown.first == ItemAction.release,
        actions: [
          for (final a in shown)
            SwipeAction(
              label: _shortLabel(a),
              icon: itemActionItem(a).icon,
              color: _swipeColor(a),
              dimmed: a == ItemAction.pick && pickBlocked != null,
              onTap: () => run(a),
            ),
          if (rest.isNotEmpty)
            SwipeAction(
              label: 'Thêm',
              icon: Icons.more_horiz_rounded,
              color: const Color(0xFF9CA3AF),
              onTap: openMenu,
            ),
        ],
      );
    };

/// Thanh đáy sheet chi tiết: nút chính "Duyệt cả đơn (n)" khi còn dòng chờ duyệt, cạnh đó
/// nút "Thao tác" mở mọi thao tác cả đơn. Chưa tải đủ đơn thì chưa bày.
OrderDetailActionsBuilder orderActionBar(
  OrderPermissions perms,
) => (context, ctx) {
  if (!ctx.isComplete) return null;
  final order = ctx.order;
  final actions = orderActions(order, perms);
  if (actions.isEmpty) return null;
  final pending = pendingItemsOf(order).length;
  final picked = pickedItemsOf(order).length;
  final primary = actions.contains(OrderAction.pickAll);

  Future<void> run(OrderAction a) async {
    final changed = await OrderActions.runOrderAction(context, a, order, perms);
    if (changed) await ctx.reload();
  }

  Future<void> openMenu() async {
    final chosen = await showActionSheet<OrderAction>(
      context,
      title: order.orderCode,
      subtitle: 'Thao tác cả đơn',
      items: [for (final a in actions) _orderActionItem(a, pending, picked)],
    );
    if (chosen != null && context.mounted) await run(chosen);
  }

  final menu = OutlinedButton.icon(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size(0, 44),
      padding: const EdgeInsets.symmetric(horizontal: 14),
    ),
    onPressed: openMenu,
    icon: const Icon(Icons.more_horiz_rounded, size: 18),
    label: const Text('Thao tác', maxLines: 1, softWrap: false),
  );
  if (!primary) return SizedBox(width: double.infinity, child: menu);
  return Row(
    children: [
      menu,
      const SizedBox(width: 10),
      Expanded(
        child: FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(44)),
          onPressed: () => run(OrderAction.pickAll),
          icon: const Icon(Icons.play_arrow_rounded, size: 20),
          label: Text('Duyệt cả đơn ($pending)', maxLines: 1, softWrap: false),
        ),
      ),
    ],
  );
};

/// Thao tác cả đơn khi vuốt hàng đơn từ phải sang trái trong danh sách: "Duyệt (n)" (vuốt
/// hết cỡ là duyệt luôn), "Huỷ duyệt", còn lại (sửa giao hàng, gửi lại, tạo lại, nhật ký…)
/// gom vào ô "Khác". [context] nên là context của màn (sống lâu hơn hàng).
SwipeActionSet orderSwipeActions(
  BuildContext context,
  OrderDetail order,
  OrderPermissions perms, {
  required VoidCallback onChanged,
}) {
  final actions = orderActions(order, perms);
  final pending = pendingItemsOf(order).length;
  final picked = pickedItemsOf(order).length;

  Future<void> run(OrderAction a) async {
    final changed = await OrderActions.runOrderAction(context, a, order, perms);
    if (changed && context.mounted) onChanged();
  }

  final rest = [
    for (final a in actions)
      if (a != OrderAction.pickAll && a != OrderAction.unpickAll) a,
  ];

  Future<void> openMenu() async {
    final chosen = await showActionSheet<OrderAction>(
      context,
      title: order.orderCode,
      subtitle: 'Thao tác cả đơn',
      items: [for (final a in rest) _orderActionItem(a, pending, picked)],
    );
    if (chosen != null && context.mounted) await run(chosen);
  }

  final canPickAll = actions.contains(OrderAction.pickAll);
  return SwipeActionSet(
    fullSwipe: canPickAll,
    actions: [
      if (canPickAll)
        SwipeAction(
          label: 'Duyệt ($pending)',
          icon: Icons.play_arrow_rounded,
          color: _swipeColor(ItemAction.pick),
          onTap: () => run(OrderAction.pickAll),
        ),
      if (actions.contains(OrderAction.unpickAll))
        SwipeAction(
          label: 'Huỷ duyệt',
          icon: Icons.undo_rounded,
          color: _swipeColor(ItemAction.unpick),
          onTap: () => run(OrderAction.unpickAll),
        ),
      if (rest.isNotEmpty)
        SwipeAction(
          label: 'Khác',
          icon: Icons.more_horiz_rounded,
          color: const Color(0xFF9CA3AF),
          onTap: openMenu,
        ),
    ],
  );
}
