import 'package:material_ui/material_ui.dart';

import '../../core/api/api_exception.dart';
import '../../core/app_scope.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/order.dart';
import '../../data/models/technology.dart';
import '../../shared/widgets/shimmer.dart';
import 'filter/code_list_editor_sheet.dart';
import 'filter/seller_multi_picker_sheet.dart';
import 'order_list_filter.dart';
import 'order_status.dart';

/// Mở sheet lọc nâng cao. Trả bộ lọc mới khi bấm "Áp dụng", `null` khi đóng ngang.
///
/// Sửa trên bản nháp; chỉ khi "Áp dụng" danh sách mới tải lại.
Future<OrderAdvancedFilter?> showOrderFilterSheet(
  BuildContext context,
  OrderAdvancedFilter initial,
) {
  return showModalBottomSheet<OrderAdvancedFilter>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (_) => _OrderFilterSheet(initial: initial),
  );
}

class _OrderFilterSheet extends StatefulWidget {
  const _OrderFilterSheet({required this.initial});

  final OrderAdvancedFilter initial;

  @override
  State<_OrderFilterSheet> createState() => _OrderFilterSheetState();
}

class _OrderFilterSheetState extends State<_OrderFilterSheet> {
  late OrderAdvancedFilter _draft = widget.initial;

  /// Cả danh mục công nghệ (ít dòng), không chỉ công nghệ xưởng đang bật: đơn cũ vẫn có
  /// thể mang công nghệ đã tắt. Tải một lần khi mở sheet.
  List<TechnologyRef>? _technologies;
  String? _technologyError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadTechnologies());
  }

  void _update(OrderAdvancedFilter next) => setState(() => _draft = next);

  Future<void> _loadTechnologies() async {
    setState(() => _technologyError = null);
    try {
      final page = await AppScope.servicesOf(context).technology
          .search(const TechnologySearchParams(pageSize: 100));
      if (!mounted) return;
      setState(
        () => _technologies = [
          for (final t in page.items)
            TechnologyRef(id: t.id, label: '${t.code} · ${t.name}'),
        ],
      );
    } on ApiException catch (e) {
      if (mounted) setState(() => _technologyError = e.message);
    }
  }

  Future<void> _pickSellers() async {
    final picked = await showSellerMultiPicker(context, _draft.sellers);
    if (picked != null) _update(_draft.copyWith(sellers: picked));
  }

  Future<void> _pickCustomDates() async {
    final now = DateTime.now();
    final current = _draft.dates;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year, now.month, now.day),
      initialDateRange: current == null
          ? null
          : DateTimeRange(start: current.start, end: current.end),
      helpText: 'Chọn khoảng ngày tạo đơn',
      saveText: 'Chọn',
    );
    if (picked != null) {
      _update(_draft.copyWith(dates: () => DayRange(picked.start, picked.end)));
    }
  }

  Future<void> _editCodes(CodeListKind kind) async {
    final codes = await showCodeListEditor(context, kind, _draft.codesOf(kind));
    if (codes != null) _update(_draft.withCodes(kind, codes));
  }

  static Set<String> _toggled(Set<String> set, String value) =>
      set.contains(value) ? ({...set}..remove(value)) : {...set, value};

  @override
  Widget build(BuildContext context) {
    final d = _draft;
    final today = DateTime.now();
    final presets = {
      for (final (days, label) in datePresetDays)
        DayRange.lastDays(days, today): label,
    };
    final customDates = d.dates != null && !presets.containsKey(d.dates);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: 8),
              children: [
                _Section(
                  title: 'Khách hàng',
                  onClear: d.sellers.isEmpty
                      ? null
                      : () => _update(d.copyWith(sellers: const [])),
                  child: _PickerField(
                    icon: Icons.storefront_outlined,
                    text: _sellerSummary(d.sellers),
                    placeholder: 'Tất cả khách hàng',
                    onTap: _pickSellers,
                  ),
                ),
                _Section(
                  title: 'Ngày tạo đơn',
                  onClear: d.dates == null
                      ? null
                      : () => _update(d.copyWith(dates: () => null)),
                  child: _ChipWrap(
                    children: [
                      for (final MapEntry(key: range, value: label)
                          in presets.entries)
                        _OptionChip(
                          label: label,
                          selected: d.dates == range,
                          onTap: () => _update(
                            d.copyWith(
                              dates: () => d.dates == range ? null : range,
                            ),
                          ),
                        ),
                      _OptionChip(
                        icon: Icons.calendar_today_outlined,
                        label: customDates
                            ? '${_day(d.dates!.start)} – ${_day(d.dates!.end)}'
                            : 'Tuỳ chọn…',
                        selected: customDates,
                        onTap: _pickCustomDates,
                      ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Trạng thái item',
                  onClear: d.itemStatuses.isEmpty
                      ? null
                      : () => _update(d.copyWith(itemStatuses: const {})),
                  child: _ChipWrap(
                    children: [
                      for (final (value, label) in itemStatusOptions)
                        _OptionChip(
                          label: label,
                          dotColor: orderStatusStage(value).color,
                          selected: d.itemStatuses.contains(value),
                          onTap: () => _update(
                            d.copyWith(
                              itemStatuses: _toggled(d.itemStatuses, value),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Bước sản xuất',
                  onClear: d.procedureStatuses.isEmpty
                      ? null
                      : () => _update(d.copyWith(procedureStatuses: const {})),
                  child: _ChipWrap(
                    children: [
                      for (final (value, label) in procedureStatusOptions)
                        _OptionChip(
                          label: label,
                          selected: d.procedureStatuses.contains(value),
                          onTap: () => _update(
                            d.copyWith(
                              procedureStatuses: _toggled(
                                d.procedureStatuses,
                                value,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                _Section(
                  title: 'SLA',
                  onClear: d.slaLevel == null && !d.lateOnly
                      ? null
                      : () => _update(
                          d.copyWith(slaLevel: () => null, lateOnly: false),
                        ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _ChipWrap(
                        children: [
                          for (var level = 1; level <= 4; level++)
                            _OptionChip(
                              label: 'Mức $level',
                              dotColor: slaLevelColor(level),
                              selected: d.slaLevel == level,
                              onTap: () => _update(
                                d.copyWith(
                                  slaLevel: () =>
                                      d.slaLevel == level ? null : level,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      _SwitchRow(
                        label: 'Chỉ đơn chậm sản xuất',
                        value: d.lateOnly,
                        onChanged: (v) => _update(d.copyWith(lateOnly: v)),
                      ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Công nghệ in',
                  onClear: d.technologies.isEmpty
                      ? null
                      : () => _update(d.copyWith(technologies: const [])),
                  child: _buildTechnologies(d),
                ),
                _Section(
                  title: 'Thuộc tính đơn',
                  onClear: _attributesEmpty(d)
                      ? null
                      : () => _update(
                          d.copyWith(
                            tracking: () => null,
                            shippingLabel: () => null,
                            redesign: () => null,
                            operatorPreview: () => null,
                            warehouseExport: () => null,
                          ),
                        ),
                  child: Column(
                    children: [
                      _SegmentRow<OrderPresenceFilter>(
                        label: 'Tracking',
                        value: d.tracking,
                        options: _presence,
                        onChanged: (v) =>
                            _update(d.copyWith(tracking: () => v)),
                      ),
                      _SegmentRow<OrderPresenceFilter>(
                        label: 'Nhãn vận chuyển',
                        value: d.shippingLabel,
                        options: _presence,
                        onChanged: (v) =>
                            _update(d.copyWith(shippingLabel: () => v)),
                      ),
                      _SegmentRow<OrderPresenceFilter>(
                        label: 'File Re-Design',
                        value: d.redesign,
                        options: _presence,
                        onChanged: (v) =>
                            _update(d.copyWith(redesign: () => v)),
                      ),
                      _SegmentRow<OrderPresenceFilter>(
                        label: 'Ảnh chụp cho thợ',
                        value: d.operatorPreview,
                        options: _presence,
                        onChanged: (v) =>
                            _update(d.copyWith(operatorPreview: () => v)),
                      ),
                      _SegmentRow<OrderFilterWarehouseExport>(
                        label: 'Xuất kho',
                        value: d.warehouseExport,
                        options: const [
                          (OrderFilterWarehouseExport.waiting, 'Đang đợi'),
                          (OrderFilterWarehouseExport.none, 'Không đợi'),
                        ],
                        onChanged: (v) =>
                            _update(d.copyWith(warehouseExport: () => v)),
                      ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Tra theo danh sách mã',
                  onClear: d.codes.isEmpty
                      ? null
                      : () => _update(d.copyWith(codes: const {})),
                  padChild: false,
                  child: Column(
                    children: [
                      for (final kind in CodeListKind.values)
                        _CodeListRow(
                          kind: kind,
                          count: d.codesOf(kind).length,
                          onTap: () => _editCodes(kind),
                          onClear: () => _update(d.withCodes(kind, const [])),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          _Footer(
            draft: d,
            onReset: () => _update(const OrderAdvancedFilter()),
            onApply: () => Navigator.pop(context, d),
          ),
        ],
      ),
    );
  }

  Widget _buildTechnologies(OrderAdvancedFilter d) {
    final techs = _technologies;
    if (_technologyError != null) {
      return Row(
        children: [
          Expanded(
            child: Text(
              _technologyError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
          TextButton(
            onPressed: _loadTechnologies,
            child: const Text('Thử lại'),
          ),
        ],
      );
    }
    if (techs == null) {
      // Chip xương trong lúc tải danh mục — không bấm được.
      return Shimmer(
        child: _ChipWrap(
          children: [
            for (final w in const [96.0, 128.0, 84.0, 140.0, 110.0])
              SkeletonBox(width: w, height: 32, radius: AppTheme.borderRadius),
          ],
        ),
      );
    }
    // Công nghệ đã chọn mà không còn trong danh mục vẫn hiện để bỏ chọn được.
    final all = [
      ...techs,
      for (final t in d.technologies)
        if (!techs.any((x) => x.id == t.id)) t,
    ];
    return _ChipWrap(
      children: [
        for (final t in all)
          _OptionChip(
            label: t.label,
            selected: d.technologies.any((x) => x.id == t.id),
            onTap: () {
              final on = d.technologies.any((x) => x.id == t.id);
              _update(
                d.copyWith(
                  technologies: on
                      ? [
                          for (final x in d.technologies)
                            if (x.id != t.id) x,
                        ]
                      : [...d.technologies, t],
                ),
              );
            },
          ),
      ],
    );
  }

  static const _presence = [
    (OrderPresenceFilter.has, 'Đã có'),
    (OrderPresenceFilter.none, 'Chưa có'),
  ];

  static bool _attributesEmpty(OrderAdvancedFilter d) =>
      d.tracking == null &&
      d.shippingLabel == null &&
      d.redesign == null &&
      d.operatorPreview == null &&
      d.warehouseExport == null;

  /// "A" · "A, B" · "A, B +3".
  static String? _sellerSummary(List<SellerRef> sellers) {
    if (sellers.isEmpty) return null;
    final head = sellers.take(2).map((s) => s.name).join(', ');
    return sellers.length > 2 ? '$head +${sellers.length - 2}' : head;
  }

  static String _day(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}';
}

/// Một nhóm lọc: tiêu đề viết hoa xám + nút "Bỏ chọn" khi nhóm đang bật, ngăn bằng kẻ.
class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.child,
    this.onClear,
    this.padChild = true,
  });

  final String title;
  final Widget child;

  /// `null` = nhóm đang trống, không hiện nút bỏ chọn.
  final VoidCallback? onClear;

  /// `false` khi con tự lo lề ngang (danh sách hàng bấm được, chạy hết bề ngang).
  final bool padChild;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.55);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
          child: SizedBox(
            height: 32,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: muted,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                if (onClear != null)
                  TextButton(
                    onPressed: onClear,
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      textStyle: theme.textTheme.labelMedium,
                    ),
                    child: const Text('Bỏ chọn'),
                  ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            padChild ? 20 : 0,
            2,
            padChild ? 20 : 0,
            12,
          ),
          child: child,
        ),
        const Divider(height: 1),
      ],
    );
  }
}

class _ChipWrap extends StatelessWidget {
  const _ChipWrap({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) =>
      Wrap(spacing: 6, runSpacing: 6, children: children);
}

/// Ô bấm để chọn (mở sheet con). Đã chọn thì viền đen, chữ đậm.
class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.icon,
    required this.text,
    required this.placeholder,
    required this.onTap,
  });

  final IconData icon;
  final String? text;
  final String placeholder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasValue = text != null;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppTheme.borderRadius,
        side: BorderSide(
          color: hasValue ? scheme.primary : const Color(0xFFE0E0E0),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 44,
          child: Row(
            children: [
              const SizedBox(width: 12),
              Icon(icon, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text ?? placeholder,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hasValue
                      ? const TextStyle(fontWeight: FontWeight.w600)
                      : TextStyle(
                          color: scheme.onSurface.withValues(alpha: 0.6),
                        ),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, size: 20),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}

/// Chip chọn: đang chọn nền đen chữ trắng; chưa chọn nền xám nhạt, không viền.
class _OptionChip extends StatelessWidget {
  const _OptionChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.dotColor,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? dotColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = selected ? scheme.onPrimary : scheme.onSurface;
    return Material(
      color: selected ? scheme.primary : const Color(0xFFF2F2F2),
      borderRadius: AppTheme.borderRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTheme.borderRadius,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (dotColor != null) ...[
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                    border: selected
                        ? Border.all(color: scheme.onPrimary, width: 1)
                        : null,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              if (icon != null) ...[
                Icon(icon, size: 14, color: fg),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  color: fg,
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Một dòng: nhãn bên trái, nút phân đoạn gọn bên phải [Tất cả | a | b].
class _SegmentRow<T> extends StatelessWidget {
  const _SegmentRow({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final T? value;
  final List<(T, String)> options;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final all = <(T?, String)>[(null, 'Tất cả'), ...options];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: value == null ? FontWeight.w400 : FontWeight.w600,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F2),
              borderRadius: AppTheme.borderRadius,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (option, text) in all)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onChanged(option),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: value == option
                            ? scheme.surface
                            : Colors.transparent,
                        borderRadius: AppTheme.borderRadiusXs,
                        boxShadow: value == option
                            ? const [
                                BoxShadow(
                                  color: Color(0x1F000000),
                                  blurRadius: 3,
                                  offset: Offset(0, 1),
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        text,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: value == option
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: value == option
                              ? scheme.onSurface
                              : scheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/// Một loại danh sách mã: bấm mở trình dán mã; đã có mã thì hiện số + nút xoá.
class _CodeListRow extends StatelessWidget {
  const _CodeListRow({
    required this.kind,
    required this.count,
    required this.onTap,
    required this.onClear,
  });

  final CodeListKind kind;
  final int count;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final muted = scheme.onSurface.withValues(alpha: 0.55);
    final has = count > 0;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 8, 4),
        child: SizedBox(
          height: 40,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  kind.label,
                  style: TextStyle(
                    fontWeight: has ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
              if (has) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: AppTheme.borderRadiusXs,
                  ),
                  child: Text(
                    '$count mã',
                    style: TextStyle(
                      color: scheme.onPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Xoá danh sách',
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: onClear,
                ),
              ] else ...[
                Text('Dán mã', style: TextStyle(color: muted, fontSize: 13)),
                const SizedBox(width: 4),
                Icon(Icons.chevron_right_rounded, size: 20, color: muted),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.draft,
    required this.onReset,
    required this.onApply,
  });

  final OrderAdvancedFilter draft;
  final VoidCallback onReset;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        12 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(46),
              ),
              onPressed: draft.isEmpty ? null : onReset,
              child: const Text('Đặt lại'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(46),
              ),
              onPressed: draft.isOverLimit ? null : onApply,
              child: Text(
                draft.isEmpty ? 'Áp dụng' : 'Áp dụng (${draft.activeCount})',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
