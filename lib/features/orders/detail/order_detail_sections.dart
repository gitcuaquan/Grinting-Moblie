import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/design.dart' show StitchSource;
import '../../../data/models/order.dart';
import '../order_row_summary.dart';
import '../actions/order_action_rules.dart' show itemReadinessGaps;
import '../order_status.dart';
import '../../../shared/widgets/image_viewer.dart';
import '../../../shared/widgets/swipe_actions.dart';
import '../widgets/order_status_text.dart';
import 'design_display.dart';
import 'order_detail_format.dart';
import 'order_detail_section.dart';

/// Bộ section dựng sẵn. Màn khác ghép lại theo nhu cầu, VD bỏ người nhận:
/// `OrderDetailSections.standard.where((s) => s is! OrderRecipientSection)`.
abstract final class OrderDetailSections {
  /// Dòng hàng lên đầu (thứ người xem cần nhất), thông tin chi tiết xuống cuối.
  static const List<OrderDetailSection> standard = [
    OrderItemsSection(),
    OrderShippingSection(),
    OrderRecipientSection(),
    OrderNoteSection(),
    OrderRelatedSection(),
    OrderSummarySection(),
  ];
}

/// Bề rộng cột nhãn bên trái, đủ cho các nhãn như "Điện thoại", "Mã tra cứu".
const double _labelWidth = 92;

// ---------------------------------------------------------------------------
// Khối dựng chung cho các section (public để section ngoài dùng lại cho đồng bộ).
// ---------------------------------------------------------------------------

/// Sao chép rồi báo nhỏ ở đáy màn hình.
void copyToClipboard(BuildContext context, String text, {String? what}) {
  Clipboard.setData(ClipboardData(text: text));
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('Đã sao chép ${what ?? text}'),
        duration: const Duration(seconds: 2),
      ),
    );
}

/// Một dòng `nhãn ........ giá trị`, giá trị có thể bấm để sao chép.
class DetailField extends StatelessWidget {
  const DetailField({
    super.key,
    required this.label,
    required this.value,
    this.copyable = false,
    this.valueStyle,
  });

  final String label;
  final String value;
  final bool copyable;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: _labelWidth,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style:
                  valueStyle ??
                  theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          if (copyable) ...[
            const SizedBox(width: 6),
            Icon(Icons.copy_rounded, size: 14, color: muted),
          ],
        ],
      ),
    );
    if (!copyable) return row;
    return InkWell(
      borderRadius: AppTheme.borderRadiusXs,
      onTap: () => copyToClipboard(context, value),
      child: row,
    );
  }
}

/// Dòng chữ xám nhạt cho trạng thái "chưa có gì".
class DetailEmpty extends StatelessWidget {
  const DetailEmpty(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Các section mặc định.
// ---------------------------------------------------------------------------

/// Thông tin chi tiết: mã tra cứu, số lượng, thời gian, người tạo, nguồn, SLA. Số đơn seller
/// không nằm ở đây — đã hiện ở đầu sheet.
class OrderSummarySection extends OrderDetailSection {
  const OrderSummarySection();

  @override
  String get title => 'Thông tin chi tiết';

  @override
  Widget build(BuildContext context, OrderDetailContext ctx) {
    final order = ctx.order;
    final created = formatIsoDateTime(order.createdAt);
    final source = orderSourceLabel(order.source);
    final age = order.maxAgeHours;
    final slaColor = slaLevelColor(order.slaLevel);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (order.publicRef case final ref? when ref.isNotEmpty)
          DetailField(label: 'Mã tra cứu', value: ref, copyable: true),
        DetailField(
          label: 'Số lượng',
          value: '${order.itemCount} dòng · ${order.unitCount} chiếc',
        ),
        if (created != null) DetailField(label: 'Tạo lúc', value: created),
        if (order.createdByName case final by? when by.isNotEmpty)
          DetailField(label: 'Người tạo', value: by),
        if (source != null) DetailField(label: 'Nguồn', value: source),
        if (slaColor != null)
          DetailField(
            label: 'SLA',
            value: [
              'Mức ${order.slaLevel}',
              if ((order.lateItemCount ?? 0) > 0)
                '${order.lateItemCount} dòng trễ',
              if (age != null && age > 0) 'chậm ${formatAgeHours(age)}',
            ].join(' · '),
            valueStyle: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: slaColor, fontWeight: FontWeight.w700),
          ),
      ],
    );
  }
}

/// Từng dòng hàng: ảnh, tên, biến thể, tiến độ, trạng thái, ghi chú, thiết kế, thao tác.
class OrderItemsSection extends OrderDetailSection {
  const OrderItemsSection();

  @override
  String get title => 'Dòng hàng';

  @override
  Widget build(BuildContext context, OrderDetailContext ctx) {
    final items = ctx.order.items;
    if (items.isEmpty) return const DetailEmpty('Đơn chưa có dòng hàng');
    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: 20),
          _SwipeableItem(
            ctx: ctx,
            item: items[i],
            // Đơn một dòng: mở sẵn thiết kế; nhiều dòng: đóng để thấy hết các dòng.
            designsExpanded: items.length == 1,
          ),
        ],
      ],
    );
  }
}

/// Dòng hàng kèm thao tác vuốt sang trái (nếu màn mở sheet có truyền `itemActions`).
class _SwipeableItem extends StatelessWidget {
  const _SwipeableItem({
    required this.ctx,
    required this.item,
    required this.designsExpanded,
  });

  final OrderDetailContext ctx;
  final OrderDetailItem item;
  final bool designsExpanded;

  @override
  Widget build(BuildContext context) {
    final swipe = ctx.itemActions?.call(context, ctx, item);
    final tile = OrderItemTile(
      item: item,
      designsExpanded: designsExpanded,
      swipeHint: swipe != null,
    );
    if (swipe == null) return tile;
    return SwipeActions(
      actions: swipe.actions,
      fullSwipe: swipe.fullSwipe,
      child: tile,
    );
  }
}

/// Một dòng hàng trong [OrderItemsSection]; public để màn khác hiện dòng hàng giống hệt.
///
/// Bố cục từ trên xuống: thông tin dòng → ghi chú → khối thiết kế thu gọn được. Thao tác
/// dòng không bày nút: vuốt dòng sang trái để hiện (xem [SwipeActions]).
class OrderItemTile extends StatelessWidget {
  const OrderItemTile({
    super.key,
    required this.item,
    this.designsExpanded = true,
    this.swipeHint = false,
  });

  final OrderDetailItem item;

  /// Hiện mũi tên nhỏ ở góc phải, gợi ý vuốt sang trái để thao tác.
  final bool swipeHint;

  /// Mở sẵn khối thiết kế. Đơn nhiều dòng nên để đóng cho gọn, người xem mở khi cần.
  final bool designsExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final muted = onSurface.withValues(alpha: 0.65);
    final small = theme.textTheme.bodySmall?.copyWith(color: muted);
    final preview = itemPreviewUrl(
      productImageUrl: item.productImageUrl,
      designs: [
        for (final d in item.designs)
          (type: d.designType, url: d.url, thumbUrl: d.thumbUrl),
      ],
    );
    final hold = holdKindLabel(item.holdKind);
    final progress = OrderProgress.sum([
      (done: item.doneQty, quantity: item.quantity),
    ]);
    final notes = [
      if (item.itemNote case final n? when n.trim().isNotEmpty) n.trim(),
      if (item.designNote case final n? when n.trim().isNotEmpty) n.trim(),
    ];
    final tiles = designTiles([
      for (final d in item.designs)
        (
          type: d.designType,
          position: d.printPosition,
          url: d.url,
          thumbUrl: d.thumbUrl,
          operatorPreviewUrl: d.operatorPreviewUrl,
          fileExt: d.fileExt,
          stitchCount: d.stitchCount,
          colorCount: d.colorCount,
          stitchSource: d.stitchSource,
          note: d.note,
        ),
    ]);
    // Chỉ nhắc thiếu file khi dòng còn ở bước cần file (chờ duyệt / đã duyệt).
    final gaps = const {'pending', 'picked'}.contains(item.status)
        ? itemReadinessGaps(item)
        : const <String>[];

    final info = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Thumb(url: preview, caption: item.snapProductName),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.snapProductName,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${progress.done}/${progress.total}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: progress.isComplete ? onSurface : muted,
                    ),
                  ),
                  if (swipeHint)
                    Padding(
                      padding: const EdgeInsets.only(left: 2),
                      child: Icon(
                        Icons.chevron_left_rounded,
                        size: 18,
                        color: muted.withValues(alpha: 0.5),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                [
                  item.variantName ?? item.snapVariantSku,
                  item.technologyCode,
                ].join(' · '),
                style: small,
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 10,
                runSpacing: 2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OrderStatusText(
                    status: item.status,
                    style: theme.textTheme.labelSmall,
                  ),
                  if (hold != null)
                    Text(
                      item.holdReason == null || item.holdReason!.isEmpty
                          ? hold
                          : '$hold: ${item.holdReason}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: OrderStatusStage.attention.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  if (item.reworkOpenQty > 0)
                    Text(
                      'Làm lại ${item.reworkOpenQty}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: OrderStatusStage.attention.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        info,
        for (final note in notes) ...[
          const SizedBox(height: 8),
          _ItemNote(note),
        ],
        if (tiles.isNotEmpty || gaps.isNotEmpty) ...[
          const SizedBox(height: 8),
          OrderDesignPanel(
            tiles: tiles,
            gaps: gaps,
            initiallyExpanded: designsExpanded,
          ),
        ],
      ],
    );
  }
}

/// Ghi chú của dòng: khung xám nhạt cả bề ngang, dài quá thì gập lại, bấm để xem hết.
class _ItemNote extends StatefulWidget {
  const _ItemNote(this.text);

  final String text;

  @override
  State<_ItemNote> createState() => _ItemNoteState();
}

class _ItemNoteState extends State<_ItemNote> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.75);
    return InkWell(
      borderRadius: AppTheme.borderRadius,
      onTap: () => setState(() => _open = !_open),
      onLongPress: () => copyToClipboard(context, widget.text, what: 'ghi chú'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(10, 7, 10, 7),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F6F7),
          borderRadius: AppTheme.borderRadius,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Icon(Icons.notes_rounded, size: 14, color: muted),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                widget.text,
                maxLines: _open ? null : 2,
                overflow: _open ? null : TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// File thiết kế của một dòng hàng trong một khung: dòng tóm tắt (số vùng, số file, thiếu
/// gì) bấm để mở/đóng; mở ra thì mỗi vùng in một hàng thấp — tên vùng + số mũi/màu bên
/// trái, ảnh nhỏ bên phải. Bấm ảnh để phóng to; file không xem được (VD .DST) thì bấm để
/// sao chép link.
class OrderDesignPanel extends StatefulWidget {
  const OrderDesignPanel({
    super.key,
    required this.tiles,
    this.gaps = const [],
    this.initiallyExpanded = true,
  });

  final List<DesignTile> tiles;

  /// Các thứ còn thiếu để duyệt được (VD `mockup FRONT`); rỗng = đủ.
  final List<String> gaps;
  final bool initiallyExpanded;

  @override
  State<OrderDesignPanel> createState() => _OrderDesignPanelState();
}

class _OrderDesignPanelState extends State<OrderDesignPanel> {
  late bool _open = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final muted = onSurface.withValues(alpha: 0.6);
    final label = theme.textTheme.labelSmall;
    final groups = groupDesignsByPosition(widget.tiles);
    final warn = OrderStatusStage.attention.color;
    final hasGaps = widget.gaps.isNotEmpty;

    final summary = InkWell(
      onTap: groups.isEmpty ? null : () => setState(() => _open = !_open),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
        child: Row(
          children: [
            Icon(Icons.layers_outlined, size: 15, color: muted),
            const SizedBox(width: 6),
            Text(
              groups.isEmpty
                  ? 'Chưa có file'
                  : '${groups.length} vùng · ${widget.tiles.length} file',
              style: label?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: hasGaps
                  ? Text(
                      'Thiếu ${widget.gaps.join(', ')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: label?.copyWith(
                        color: warn,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            if (groups.isNotEmpty)
              AnimatedRotation(
                turns: _open ? 0.5 : 0,
                duration: const Duration(milliseconds: 180),
                child: Icon(Icons.expand_more_rounded, size: 20, color: muted),
              ),
          ],
        ),
      ),
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      // Nền nhạt thay viền: bớt đường kẻ; thiếu file thì nền cam nhạt.
      decoration: BoxDecoration(
        borderRadius: AppTheme.borderRadius,
        color: hasGaps ? warn.withValues(alpha: 0.08) : const Color(0xFFF6F6F7),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            summary,
            AnimatedSize(
              duration: const Duration(milliseconds: 180),
              alignment: Alignment.topCenter,
              child: !_open || groups.isEmpty
                  ? const SizedBox(width: double.infinity)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final g in groups) _DesignGroupRow(group: g),
                        const SizedBox(height: 6),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Một vùng in: cột trái tên vùng + số mũi/màu, bên phải các file xếp ngang.
class _DesignGroupRow extends StatelessWidget {
  const _DesignGroupRow({required this.group});

  final DesignGroup group;

  static const _size = 44.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final label = theme.textTheme.labelSmall;
    final stitches = group.stitchCount;
    final colors = group.colorCount;
    final stats = [
      if (stitches != null) '${formatThousands(stitches)} mũi',
      if (colors != null) '$colors màu',
      if (stitches != null && group.stitchSource == StitchSource.manual)
        'nhập tay',
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 4, 10, 4),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  printPositionLabel(group.position),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: label?.copyWith(fontWeight: FontWeight.w700),
                ),
                if (stats.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    stats.join(' · '),
                    maxLines: 2,
                    style: label?.copyWith(color: muted, fontSize: 10.5),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Wrap thay vì cuộn ngang: không giành cử chỉ vuốt ngang của dòng hàng.
          Expanded(
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final t in group.tiles)
                  _DesignTileView(tile: t, size: _size),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Ô file: ảnh vuông, loại file ghi trên dải tối ở đáy ảnh (không tốn thêm dòng chữ).
class _DesignTileView extends StatelessWidget {
  const _DesignTileView({required this.tile, required this.size});

  final DesignTile tile;
  final double size;

  String get _caption =>
      '${designTypeLabel(tile.type)} · ${printPositionLabel(tile.position)}';

  void _open(BuildContext context) {
    final zoom = tile.zoomUrl;
    if (zoom != null) {
      showImageViewer(context, url: zoom, caption: _caption);
    } else {
      copyToClipboard(context, tile.fullUrl, what: 'link file');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    final caption = theme.textTheme.labelSmall;

    final fileBox = Container(
      width: size,
      height: size,
      color: const Color(0xFFE6E7EA),
      alignment: const Alignment(0, -0.4),
      child: Text(
        (tile.ext ?? 'file').toUpperCase(),
        style: caption?.copyWith(fontWeight: FontWeight.w700, color: muted),
      ),
    );

    return GestureDetector(
      onTap: () => _open(context),
      child: ClipRRect(
        borderRadius: AppTheme.borderRadius,
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (tile.previewUrl == null)
                fileBox
              else
                Image.network(
                  tile.previewUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => fileBox,
                  loadingBuilder: (_, child, p) => p == null ? child : fileBox,
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  color: const Color(0x99000000),
                  padding: const EdgeInsets.symmetric(vertical: 1),
                  child: Text(
                    designTypeShortLabel(tile.type),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: caption?.copyWith(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.url, this.caption});

  final String? url;
  final String? caption;

  static const _size = 52.0;

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      width: _size,
      height: _size,
      color: const Color(0xFFF2F2F2),
      child: const Icon(
        Icons.image_outlined,
        size: 20,
        color: Color(0xFFBDBDBD),
      ),
    );
    final image = ClipRRect(
      borderRadius: AppTheme.borderRadius,
      child: url == null
          ? placeholder
          : Image.network(
              url!,
              width: _size,
              height: _size,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => placeholder,
              loadingBuilder: (_, child, progress) =>
                  progress == null ? child : placeholder,
            ),
    );
    if (url == null) return image;
    return GestureDetector(
      onTap: () => showImageViewer(context, url: url!, caption: caption),
      child: image,
    );
  }
}

/// Vận đơn (mỗi kiện một vận đơn) + mã theo dõi nhập tay.
class OrderShippingSection extends OrderDetailSection {
  const OrderShippingSection();

  @override
  String get title => 'Vận chuyển';

  @override
  Widget build(BuildContext context, OrderDetailContext ctx) {
    final order = ctx.order;
    final entries = <({String carrier, String? tracking})>[
      for (final s in order.shipments ?? const <OrderShipmentBrief>[])
        (
          carrier: s.carrierName ?? s.carrierCode ?? 'Vận đơn',
          tracking: s.trackingNumber,
        ),
      for (final m in order.manualTrackings ?? const <OrderManualTracking>[])
        (
          carrier: '${m.carrierName ?? 'Nhập tay'} (nhập tay)',
          tracking: m.trackingNumber,
        ),
    ];
    // Bản rút gọn từ danh sách có thể chưa có `shipments`: dùng mảng tracking gộp sẵn.
    if (entries.isEmpty) {
      final summary = orderShippingSummary(
        carrierNames: order.carrierNames,
        trackingNumbers: order.trackingNumbers,
      );
      if (summary == null) return const DetailEmpty('Chưa có vận đơn');
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final t in order.trackingNumbers.toSet())
            DetailField(
              label: summary.carriers.isEmpty ? 'Tracking' : summary.carriers,
              value: t,
              copyable: true,
            ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final e in entries)
          e.tracking == null || e.tracking!.isEmpty
              ? DetailField(label: e.carrier, value: 'Chưa có mã tra cứu')
              : DetailField(
                  label: e.carrier,
                  value: e.tracking!,
                  copyable: true,
                ),
      ],
    );
  }
}

/// Người nhận và địa chỉ giao.
class OrderRecipientSection extends OrderDetailSection {
  const OrderRecipientSection();

  @override
  String get title => 'Người nhận';

  @override
  bool isVisible(OrderDetailContext ctx) {
    final o = ctx.order;
    return [
      o.shipName,
      o.shipPhone,
      o.shipEmail,
      o.shipAddress1,
      o.shipCountryCode,
    ].any((s) => s != null && s.trim().isNotEmpty);
  }

  @override
  Widget build(BuildContext context, OrderDetailContext ctx) {
    final o = ctx.order;
    final address = addressLines(
      address1: o.shipAddress1,
      address2: o.shipAddress2,
      city: o.shipCity,
      province: o.shipProvince,
      postalCode: o.shipPostalCode,
      countryCode: o.shipCountryCode,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (o.shipName case final v? when v.trim().isNotEmpty)
          DetailField(label: 'Tên', value: v.trim()),
        if (o.shipPhone case final v? when v.trim().isNotEmpty)
          DetailField(label: 'Điện thoại', value: v.trim(), copyable: true),
        if (o.shipEmail case final v? when v.trim().isNotEmpty)
          DetailField(label: 'Email', value: v.trim(), copyable: true),
        if (address.isNotEmpty)
          DetailField(
            label: 'Địa chỉ',
            value: address.join(', '),
            copyable: true,
          ),
      ],
    );
  }
}

/// Ghi chú đầu đơn.
class OrderNoteSection extends OrderDetailSection {
  const OrderNoteSection();

  @override
  String get title => 'Ghi chú';

  @override
  bool isVisible(OrderDetailContext ctx) =>
      ctx.order.note != null && ctx.order.note!.trim().isNotEmpty;

  @override
  Widget build(BuildContext context, OrderDetailContext ctx) => Text(
    ctx.order.note!.trim(),
    style: Theme.of(context).textTheme.bodySmall,
  );
}

/// Đơn gốc (nếu đơn này là bản gửi lại/tạo lại) và các đơn sinh ra từ đơn này.
class OrderRelatedSection extends OrderDetailSection {
  const OrderRelatedSection();

  @override
  String get title => 'Đơn liên quan';

  @override
  bool isVisible(OrderDetailContext ctx) =>
      ctx.order.reference != null ||
      (ctx.order.derivedOrders?.isNotEmpty ?? false);

  @override
  Widget build(BuildContext context, OrderDetailContext ctx) {
    final order = ctx.order;
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    Widget link(String label, OrderReference ref) => InkWell(
      borderRadius: AppTheme.borderRadiusXs,
      onTap: () => ctx.openOrder(ref.orderId),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            SizedBox(
              width: _labelWidth,
              child: Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ),
            Expanded(
              child: Text(
                ref.orderCode,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: muted),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (order.reference case final ref?)
          link('Đơn gốc (${reorderKindLabel(ref.kind).toLowerCase()})', ref),
        for (final ref in order.derivedOrders ?? const <OrderReference>[])
          link(reorderKindLabel(ref.kind), ref),
      ],
    );
  }
}
