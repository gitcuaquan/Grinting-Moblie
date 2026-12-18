import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/app_scope.dart';
import '../../../data/models/order.dart';
import '../../../data/models/production.dart';
import '../../../data/models/schemas/production_schema.dart';
import '../../../data/models/schemas/shipping_schema.dart';
import '../../../shared/widgets/action_sheet.dart';
import 'action_result_sheet.dart';
import 'order_action_rules.dart';
import 'order_log_sheet.dart';
import 'shipping_edit_sheet.dart';

/// Thực thi thao tác đơn / dòng đơn: hỏi xác nhận hoặc lý do, chặn màn trong lúc gửi, báo
/// kết quả. Mỗi hàm trả `true` khi dữ liệu có thể đã đổi — nơi gọi tải lại.
///
/// Thao tác nhiều dòng gọi API **từng dòng** (giữ/huỷ) hoặc một lần (duyệt/huỷ duyệt), rồi
/// báo riêng dòng được / dòng bị từ chối như web.
class OrderActions {
  const OrderActions._();

  // --- Dòng đơn -------------------------------------------------------------------------

  static Future<bool> runItemAction(
    BuildContext context,
    ItemAction action,
    List<OrderItemRef> refs,
  ) {
    return switch (action) {
      ItemAction.pick => pick(context, refs),
      ItemAction.unpick => unpick(context, refs),
      ItemAction.hold => hold(context, refs, HoldOrderItemKind.hold),
      ItemAction.pause => hold(context, refs, HoldOrderItemKind.pause),
      ItemAction.release => release(context, refs),
      ItemAction.cancel => cancel(context, refs),
    };
  }

  /// Duyệt sản xuất (chốt): một lần gọi, BE trả cả dòng được lẫn dòng bị từ chối.
  static Future<bool> pick(
    BuildContext context,
    List<OrderItemRef> refs,
  ) async {
    if (refs.isEmpty) return false;
    final services = AppScope.servicesOf(context);
    final codes = _codesById(refs);
    try {
      final result = await runBlocking(
        context,
        () => services.production.pickItems(
          PickItemsInput(orderItemIds: [for (final r in refs) r.item.id]),
        ),
      );
      if (!context.mounted) return true;
      await showActionResultSheet(
        context,
        title: 'Duyệt sản xuất',
        done: [
          for (final p in result.picked)
            ActionResultRow(
              code: codes[p.orderItemId],
              name: p.productName,
              detail: 'Sinh ${p.unitsCreated} chiếc',
            ),
        ],
        rejected: _rejectedRows(result.rejected, codes),
      );
      return true;
    } on ApiException catch (e) {
      if (context.mounted) {
        await _showRejectedError(context, e, codes, 'Không duyệt được');
      }
      return false;
    }
  }

  /// Huỷ duyệt (gỡ chốt): xác nhận trước vì chiếc + tem đã in bị bỏ.
  static Future<bool> unpick(
    BuildContext context,
    List<OrderItemRef> refs,
  ) async {
    if (refs.isEmpty) return false;
    final ok = await showConfirmDialog(
      context,
      title: refs.length == 1
          ? 'Huỷ duyệt ${_code(refs.single)}?'
          : 'Huỷ duyệt ${refs.length} dòng?',
      message:
          'Chiếc hàng của các dòng này bị xoá. Duyệt lại sẽ sinh mã chiếc mới — tem đã in '
          'phải bỏ đi. Dòng đã xuất phôi hoặc đã quét bước thì không huỷ duyệt được.',
      confirmLabel: 'Huỷ duyệt',
      destructive: true,
    );
    if (!ok || !context.mounted) return false;
    final services = AppScope.servicesOf(context);
    final codes = _codesById(refs);
    try {
      final result = await runBlocking(
        context,
        () => services.production.unpickItems(
          PickItemsInput(orderItemIds: [for (final r in refs) r.item.id]),
        ),
      );
      if (!context.mounted) return true;
      await showActionResultSheet(
        context,
        title: 'Huỷ duyệt',
        done: [
          for (final u in result.unpicked)
            ActionResultRow(
              code: codes[u.orderItemId],
              name: u.productName,
              detail: 'Bỏ ${u.unitsRemoved} chiếc',
            ),
        ],
        rejected: _rejectedRows(result.rejected, codes),
      );
      return true;
    } on ApiException catch (e) {
      if (context.mounted) {
        await _showRejectedError(context, e, codes, 'Không huỷ duyệt được');
      }
      return false;
    }
  }

  /// Giữ lại / tạm dừng: lý do bắt buộc, gọi từng dòng.
  static Future<bool> hold(
    BuildContext context,
    List<OrderItemRef> refs,
    HoldOrderItemKind kind,
  ) async {
    if (refs.isEmpty) return false;
    final verb = kind == HoldOrderItemKind.pause ? 'Tạm dừng' : 'Giữ lại';
    final reason = await showReasonDialog(
      context,
      title: refs.length == 1
          ? '$verb ${_code(refs.single)}'
          : '$verb ${refs.length} dòng',
      message: kind == HoldOrderItemKind.pause
          ? 'Dòng dừng ở bước hiện tại cho tới khi bấm Tiếp tục.'
          : 'Dòng bị giữ, không duyệt / xuất phôi được cho tới khi bấm Tiếp tục.',
      confirmLabel: verb,
      suggestions: const [
        'Khách yêu cầu đổi thiết kế',
        'Chờ khách xác nhận',
        'Sai thông tin đơn',
        'Thiếu phôi',
      ],
    );
    if (reason == null || !context.mounted) return false;
    final services = AppScope.servicesOf(context);
    return _perItem(
      context,
      title: verb,
      refs: refs,
      doneDetail: verb,
      call: (r) => services.order.holdItem(
        r.order.id,
        r.item.id,
        HoldOrderItemInput(kind: kind, reason: reason),
      ),
    );
  }

  /// Tiếp tục (gỡ cờ giữ / tạm dừng).
  static Future<bool> release(
    BuildContext context,
    List<OrderItemRef> refs,
  ) async {
    if (refs.isEmpty) return false;
    final services = AppScope.servicesOf(context);
    return _perItem(
      context,
      title: 'Tiếp tục',
      refs: refs,
      doneDetail: 'Đã chạy tiếp',
      call: (r) => services.order.releaseItem(r.order.id, r.item.id),
      // Một dòng thì báo ngắn bằng snackbar, không mở sheet kết quả.
      quietSingle: true,
    );
  }

  /// Huỷ sản xuất dòng: lý do bắt buộc khi dòng đã xuất phôi (BE báo), nên luôn hỏi.
  static Future<bool> cancel(
    BuildContext context,
    List<OrderItemRef> refs,
  ) async {
    if (refs.isEmpty) return false;
    final reason = await showReasonDialog(
      context,
      title: refs.length == 1
          ? 'Huỷ sản xuất ${_code(refs.single)}?'
          : 'Huỷ sản xuất ${refs.length} dòng?',
      message:
          'Dòng bị huỷ không làm tiếp được. Lý do bắt buộc nếu dòng đã xuất phôi '
          '(phôi được trả về kho).',
      confirmLabel: 'Huỷ dòng',
      required: false,
      destructive: true,
      suggestions: const ['Khách huỷ đơn', 'Trùng đơn', 'Sai sản phẩm'],
    );
    if (reason == null || !context.mounted) return false;
    final services = AppScope.servicesOf(context);
    return _perItem(
      context,
      title: 'Huỷ sản xuất',
      refs: refs,
      doneDetail: 'Đã huỷ',
      call: (r) => services.order.cancelItem(
        r.order.id,
        r.item.id,
        CancelOrderItemInput(reason: reason.isEmpty ? null : reason),
      ),
    );
  }

  // --- Cả đơn ---------------------------------------------------------------------------

  static Future<bool> runOrderAction(
    BuildContext context,
    OrderAction action,
    OrderDetail order,
    OrderPermissions perms,
  ) async {
    switch (action) {
      case OrderAction.pickAll:
        return pick(context, [
          for (final i in pendingItemsOf(order)) (order: order, item: i),
        ]);
      case OrderAction.unpickAll:
        return unpick(context, [
          for (final i in pickedItemsOf(order)) (order: order, item: i),
        ]);
      case OrderAction.editShipping:
        return editShipping(context, order);
      case OrderAction.resend:
        return resend(context, order);
      case OrderAction.recreate:
        return recreate(context, order);
      case OrderAction.viewLog:
        await showOrderLogSheet(context, order);
        return false;
    }
  }

  static Future<bool> editShipping(
    BuildContext context,
    OrderDetail order,
  ) async {
    final input = await showShippingEditSheet(context, order);
    if (input == null || !context.mounted) return false;
    final services = AppScope.servicesOf(context);
    try {
      final envelope = await runBlocking(
        context,
        () => services.order.updateShipping(order.id, input),
      );
      if (context.mounted) {
        _toast(
          context,
          envelope.message.isEmpty
              ? 'Đã lưu thông tin giao hàng'
              : envelope.message,
        );
      }
      return true;
    } on ApiException catch (e) {
      if (context.mounted) _toast(context, e.message, error: true);
      return false;
    }
  }

  /// Gửi lại hàng cho các dòng **chờ giao** (chưa giao, chưa hoàn): sinh đơn mới nối về đơn
  /// gốc. Mặc định không tính tiền seller.
  static Future<bool> resend(BuildContext context, OrderDetail order) async {
    final items = resendableItemsOf(order)
        .where((i) => i.status == 'waiting_for_ship')
        .toList();
    if (items.isEmpty) return false;
    final reason = await showReasonDialog(
      context,
      title: 'Gửi lại hàng ${order.orderCode}',
      message:
          'Tạo đơn gửi lại cho ${items.length} dòng chờ giao. Đơn gốc giữ nguyên, '
          'không tính tiền seller.',
      confirmLabel: 'Gửi lại',
      suggestions: const ['Kiện thất lạc', 'Hàng hỏng khi giao', 'Sai địa chỉ'],
    );
    if (reason == null || !context.mounted) return false;
    return _reorder(
      context,
      order,
      ReorderInput(
        kind: OrderReorderKind.resend,
        items: [for (final i in items) ReorderInputItem(itemId: i.id)],
        reason: reason,
        chargeSeller: false,
      ),
    );
  }

  /// Tạo lại đơn với mọi dòng.
  static Future<bool> recreate(BuildContext context, OrderDetail order) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Tạo lại đơn ${order.orderCode}?',
      message: 'Sinh một đơn mới với mọi dòng của đơn này, nối về đơn gốc. Đơn gốc không đổi.',
      confirmLabel: 'Tạo lại',
    );
    if (!ok || !context.mounted) return false;
    return _reorder(
      context,
      order,
      const ReorderInput(kind: OrderReorderKind.recreate),
    );
  }

  static Future<bool> _reorder(
    BuildContext context,
    OrderDetail order,
    ReorderInput input,
  ) async {
    final services = AppScope.servicesOf(context);
    try {
      final result = await runBlocking(
        context,
        () => services.order.reorder(order.id, input),
      );
      if (context.mounted) {
        final verb = result.kind == OrderReorderKind.resend
            ? 'Đã tạo đơn gửi lại'
            : 'Đã tạo lại đơn';
        _toast(context, '$verb ${result.orderCode}');
      }
      return true;
    } on ApiException catch (e) {
      if (context.mounted) _toast(context, e.message, error: true);
      return false;
    }
  }

  // --- Dùng chung -------------------------------------------------------------------------

  /// Gọi [call] lần lượt từng dòng (giữ lớp chặn suốt lượt), rồi báo được / lỗi từng dòng.
  static Future<bool> _perItem(
    BuildContext context, {
    required String title,
    required List<OrderItemRef> refs,
    required String doneDetail,
    required Future<Object?> Function(OrderItemRef ref) call,
    bool quietSingle = false,
  }) async {
    final done = <ActionResultRow>[];
    final rejected = <ActionResultRow>[];
    await runBlocking(context, () async {
      for (final r in refs) {
        try {
          await call(r);
          done.add(
            ActionResultRow(
              code: _code(r),
              name: r.item.snapProductName,
              detail: doneDetail,
            ),
          );
        } on ApiException catch (e) {
          rejected.add(
            ActionResultRow(
              code: _code(r),
              name: r.item.snapProductName,
              detail: e.message,
            ),
          );
        }
      }
    });
    if (!context.mounted) return done.isNotEmpty;
    if (quietSingle && refs.length == 1) {
      if (done.isNotEmpty) {
        _toast(context, '$doneDetail ${done.single.code}');
      } else {
        _toast(context, rejected.single.detail ?? 'Lỗi', error: true);
      }
    } else {
      await showActionResultSheet(
        context,
        title: title,
        done: done,
        rejected: rejected,
      );
    }
    return done.isNotEmpty;
  }

  static String _code(OrderItemRef r) =>
      lineItemCode(r.order.orderCode, r.item.lineSequence);

  static Map<String, String> _codesById(List<OrderItemRef> refs) => {
    for (final r in refs) r.item.id: _code(r),
  };

  static List<ActionResultRow> _rejectedRows(
    List<RejectedItem> rejected,
    Map<String, String> codes,
  ) => [
    for (final r in rejected)
      ActionResultRow(
        code: codes[r.orderItemId],
        name: r.productName,
        detail: r.missingText.isNotEmpty
            ? 'Thiếu ${r.missingText.join(', ')}'
            : r.message,
      ),
  ];

  /// 422 "không dòng nào được" có kèm danh sách dòng bị từ chối trong `data` → hiện như
  /// kết quả; không có thì báo lỗi gọn.
  static Future<void> _showRejectedError(
    BuildContext context,
    ApiException e,
    Map<String, String> codes,
    String title,
  ) async {
    final data = e.data;
    final list = data is Map ? data['data'] : data;
    if (list is List && list.isNotEmpty) {
      final rejected = <RejectedItem>[];
      for (final raw in list) {
        if (raw is Map<String, dynamic>) {
          try {
            rejected.add(RejectedItem.fromJson(raw));
          } catch (_) {}
        }
      }
      if (rejected.isNotEmpty) {
        await showActionResultSheet(
          context,
          title: title,
          done: const [],
          rejected: _rejectedRows(rejected, codes),
        );
        return;
      }
    }
    _toast(context, '$title: ${e.message}', error: true);
  }

  static void _toast(BuildContext context, String text, {bool error = false}) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          backgroundColor: error ? Theme.of(context).colorScheme.error : null,
        ),
      );
  }
}
