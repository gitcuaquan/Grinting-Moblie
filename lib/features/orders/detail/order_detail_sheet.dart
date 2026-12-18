import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/app_scope.dart';
import '../../../core/utils/relative_time.dart';
import '../../../data/models/order.dart';
import '../../../shared/widgets/shimmer.dart';
import '../widgets/order_status_text.dart';
import 'order_detail_section.dart';
import 'order_detail_sections.dart';

/// Mở sheet chi tiết đơn.
///
/// - [preview]: dữ liệu đơn đã có sẵn (VD một hàng của danh sách) — hiện ngay, không phải
///   đợi mạng; sheet vẫn tải `GET /orders/{id}` để bổ sung phần danh sách không có.
/// - [sections]: các khối hiển thị, theo thứ tự. Mặc định [OrderDetailSections.standard];
///   màn khác thêm/bớt/thay khối bằng lớp con của [OrderDetailSection].
/// - [actions]: thanh thao tác ghim dưới đáy (mặc định không có — chỉ xem).
/// - [itemActions]: thao tác từng dòng hàng (vuốt dòng sang trái để hiện).
/// - [onChanged]: gọi khi một thao tác trong sheet đã đổi dữ liệu (nơi mở tải lại danh sách).
Future<void> showOrderDetailSheet(
  BuildContext context, {
  required String orderId,
  OrderDetail? preview,
  List<OrderDetailSection> sections = OrderDetailSections.standard,
  OrderDetailActionsBuilder? actions,
  OrderDetailItemActionsBuilder? itemActions,
  VoidCallback? onChanged,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (_) => OrderDetailSheet(
      orderId: orderId,
      preview: preview,
      sections: sections,
      actions: actions,
      itemActions: itemActions,
      onChanged: onChanged,
    ),
  );
}

/// Nội dung sheet chi tiết đơn. Public để nhúng chỗ khác (VD một trang đầy đủ) hoặc kế
/// thừa; phần lớn tuỳ biến nên làm qua [sections]/[actions] thay vì kế thừa lớp này.
class OrderDetailSheet extends StatefulWidget {
  const OrderDetailSheet({
    super.key,
    required this.orderId,
    this.preview,
    this.sections = OrderDetailSections.standard,
    this.actions,
    this.itemActions,
    this.onChanged,
  });

  final String orderId;
  final OrderDetail? preview;
  final List<OrderDetailSection> sections;
  final OrderDetailActionsBuilder? actions;
  final OrderDetailItemActionsBuilder? itemActions;

  /// Báo nơi mở sheet: dữ liệu đơn đã đổi do thao tác trong sheet.
  final VoidCallback? onChanged;

  @override
  State<OrderDetailSheet> createState() => OrderDetailSheetState();
}

class OrderDetailSheetState extends State<OrderDetailSheet> {
  late OrderDetail? _order = widget.preview;
  bool _complete = false;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => reload());
  }

  /// Tải lại bản đầy đủ. Public để thanh thao tác gọi sau khi sửa đơn.
  Future<void> reload() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final order = await AppScope.servicesOf(context).order
          .getById(widget.orderId);
      if (!mounted) return;
      setState(() {
        _order = order;
        _complete = true;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Sau thao tác: tải lại đơn trong sheet và báo nơi mở để tải lại danh sách.
  Future<void> _reloadAfterChange() async {
    widget.onChanged?.call();
    await reload();
  }

  void _openOrder(String orderId) => showOrderDetailSheet(
    context,
    orderId: orderId,
    sections: widget.sections,
    actions: widget.actions,
    itemActions: widget.itemActions,
    onChanged: widget.onChanged,
  );

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 1,
      snap: true,
      snapSizes: const [0.9],
      builder: (context, scrollController) {
        final order = _order;
        if (order == null) {
          return _Placeholder(
            scrollController: scrollController,
            error: _error,
            onRetry: reload,
          );
        }

        final ctx = OrderDetailContext(
          order: order,
          isComplete: _complete,
          openOrder: _openOrder,
          reload: _reloadAfterChange,
          itemActions: widget.itemActions,
        );
        final visible = widget.sections.where((s) => s.isVisible(ctx)).toList();
        final actionBar = widget.actions?.call(context, ctx);

        return Column(
          children: [
            _Header(order: order),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: EdgeInsets.fromLTRB(
                  16,
                  8,
                  16,
                  24 +
                      (actionBar == null
                          ? MediaQuery.paddingOf(context).bottom
                          : 0),
                ),
                // Đang tải (lần đầu hay tải lại): shimmer thay các mục, không bấm nhầm
                // vào dữ liệu bản xem trước sắp bị thay.
                children: _loading
                    ? const [_BodySkeleton()]
                    : [
                        if (_error != null)
                          _ErrorBanner(message: _error!, onRetry: reload),
                        for (var i = 0; i < visible.length; i++) ...[
                          // Tách mục bằng khoảng trắng, không kẻ: tiêu đề mục đã đủ phân ranh.
                          if (i > 0) const SizedBox(height: 24),
                          _SectionFrame(section: visible[i], ctx: ctx),
                        ],
                      ],
              ),
            ),
            if (actionBar != null) ...[
              const Divider(height: 1),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  // Khoá thao tác khi đang tải.
                  child: AbsorbPointer(
                    absorbing: _loading,
                    child: AnimatedOpacity(
                      opacity: _loading ? 0.4 : 1,
                      duration: const Duration(milliseconds: 150),
                      child: actionBar,
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Đầu sheet: thanh kéo, mã đơn (bấm để sao chép), nhãn trễ, trạng thái, thời gian tạo.
class _Header extends StatelessWidget {
  const _Header({required this.order});

  final OrderDetail order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD6D6D6),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Mã + nhãn trễ chiếm hết phần còn lại (Flexible + Spacer sẽ chia đôi chỗ
              // trống và cắt mã). Mã dài quá thì xuống dòng, không cắt — đây là ID đầy đủ.
              Expanded(
                child: Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => copyToClipboard(
                        context,
                        order.orderCode,
                        what: 'mã đơn',
                      ),
                      child: Text(
                        order.orderCode,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SlaTag(
                      slaLevel: order.slaLevel,
                      lateItems: order.lateItemCount,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              OrderStatusText(status: order.status),
            ],
          ),
          // Số đơn seller đầy đủ (bấm để sao chép); đơn không có số thì thay bằng giờ tạo.
          const SizedBox(height: 2),
          if (order.orderNumber case final number?
              when number.trim().isNotEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: () => copyToClipboard(
                  context,
                  number.trim(),
                  what: 'số đơn seller',
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.tag_rounded, size: 14, color: muted),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        number.trim(),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(Icons.copy_rounded, size: 12, color: muted),
                  ],
                ),
              ),
            )
          else
            Text(
              'Tạo ${relativeTimeFromIso(order.createdAt, now: DateTime.now())}',
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
        ],
      ),
    );
  }
}

/// Tiêu đề (nếu có) + nội dung của một section.
class _SectionFrame extends StatelessWidget {
  const _SectionFrame({required this.section, required this.ctx});

  final OrderDetailSection section;
  final OrderDetailContext ctx;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = section.title;
    final trailing = section.buildTrailing(context, ctx);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 8),
        ],
        section.build(context, ctx),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 16,
            color: theme.colorScheme.error,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              'Chưa tải được bản đầy đủ: $message',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Thử lại')),
        ],
      ),
    );
  }
}

/// Chưa có dữ liệu nào (mở bằng id, không có preview): đang tải hoặc lỗi.
class _Placeholder extends StatelessWidget {
  const _Placeholder({
    required this.scrollController,
    required this.error,
    required this.onRetry,
  });

  final ScrollController scrollController;
  final String? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      children: [
        if (error == null)
          const _HeaderSkeleton()
        else ...[
          const SizedBox(height: 120),
          Center(child: Text(error!, textAlign: TextAlign.center)),
          Center(
            child: TextButton(onPressed: onRetry, child: const Text('Thử lại')),
          ),
        ],
      ],
    );
  }
}

/// Khung xương phần đầu sheet (khi chưa có cả bản xem trước).
class _HeaderSkeleton extends StatelessWidget {
  const _HeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SkeletonBox(width: 170, height: 18),
                    Spacer(),
                    SkeletonBox(width: 80, height: 13),
                  ],
                ),
                SizedBox(height: 10),
                SkeletonBox(width: 140, height: 12),
              ],
            ),
          ),
          SizedBox(height: 16),
          _BodySkeleton(),
        ],
      ),
    );
  }
}

/// Khung xương thân sheet: dòng hàng (ảnh + chữ) rồi các mục chi tiết dạng nhãn–giá trị.
class _BodySkeleton extends StatelessWidget {
  const _BodySkeleton();

  @override
  Widget build(BuildContext context) {
    Widget item(int i) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonBox(width: 52, height: 52),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: i.isEven ? 180 : 140, height: 13),
                const SizedBox(height: 8),
                const SkeletonBox(width: 120, height: 11),
                const SizedBox(height: 8),
                const SkeletonBox(width: 70, height: 11),
              ],
            ),
          ),
        ],
      ),
    );
    Widget field(int i) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const SkeletonBox(width: 72, height: 11),
          const SizedBox(width: 20),
          SkeletonBox(width: 90.0 + (i * 37) % 90, height: 11),
        ],
      ),
    );

    return Shimmer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const SkeletonBox(width: 80, height: 10),
          const SizedBox(height: 6),
          for (var i = 0; i < 2; i++) item(i),
          const SizedBox(height: 24),
          const SkeletonBox(width: 100, height: 10),
          const SizedBox(height: 6),
          for (var i = 0; i < 5; i++) field(i),
        ],
      ),
    );
  }
}
