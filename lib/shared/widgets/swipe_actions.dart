import 'package:flutter/services.dart' show HapticFeedback;
import 'package:material_ui/material_ui.dart';

/// Một nút lộ ra khi vuốt hàng sang trái.
class SwipeAction {
  const SwipeAction({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    this.dimmed = false,
  });

  final String label;
  final IconData icon;

  /// Màu nền ô nút (chữ, icon màu trắng).
  final Color color;
  final VoidCallback onTap;

  /// Trông mờ (VD thao tác đang bị khoá, bấm chỉ để đọc lý do).
  final bool dimmed;
}

/// Vuốt từ trái sang phải để kích một việc (VD chọn hàng): hàng trượt theo tay, lộ icon
/// phía sau; thả quá [threshold] thì gọi [onTriggered] rồi hàng trượt về chỗ cũ.
class SwipeStartAction {
  const SwipeStartAction({
    required this.icon,
    required this.onTriggered,
    this.threshold = 72,
  });

  final IconData icon;
  final VoidCallback onTriggered;

  /// Quãng vuốt (px) cần vượt để kích hoạt.
  final double threshold;
}

/// Bộ nút vuốt dựng sẵn cho một hàng (để builder trả về một giá trị).
class SwipeActionSet {
  const SwipeActionSet({required this.actions, this.fullSwipe = false});

  final List<SwipeAction> actions;

  /// Vuốt hết cỡ thì chạy luôn nút đầu.
  final bool fullSwipe;
}

/// Vuốt nội dung từ phải sang trái để lộ hàng nút ở mép phải (kiểu danh sách iOS); tuỳ
/// chọn thêm [start] cho chiều trái → phải. Gộp hai chiều trong một widget vì hai
/// GestureDetector vuốt ngang lồng nhau thì cái trong giành hết cử chỉ.
///
/// - Kéo quá nửa bề rộng hàng nút hoặc hất nhanh thì mở hẳn, ngược lại đóng.
/// - Cùng lúc chỉ một hàng mở: mở hàng này thì hàng đang mở khác tự đóng.
/// - Khi đang mở, bấm vào nội dung chỉ đóng lại (không bấm nhầm ảnh / ghi chú bên dưới).
/// - Bấm một nút thì hàng đóng rồi mới chạy thao tác.
/// - [fullSwipe]: vuốt tiếp quá [fullSwipeFraction] bề rộng hàng thì ô đầu giãn ra phủ hết,
///   buông tay là chạy luôn thao tác đầu (kiểu "vuốt để duyệt").
class SwipeActions extends StatefulWidget {
  const SwipeActions({
    super.key,
    required this.child,
    this.actions = const [],
    this.start,
    this.actionWidth = 68,
    this.fullSwipe = false,
    this.fullSwipeFraction = 0.6,
  });

  final Widget child;
  final List<SwipeAction> actions;

  /// Việc của chiều vuốt trái → phải; `null` = chiều đó không làm gì.
  final SwipeStartAction? start;
  final double actionWidth;
  final bool fullSwipe;
  final double fullSwipeFraction;

  @override
  State<SwipeActions> createState() => _SwipeActionsState();
}

/// Hàng đang mở (toàn app), để mở hàng khác thì đóng hàng cũ.
final _openRow = ValueNotifier<Object?>(null);

class _SwipeActionsState extends State<SwipeActions>
    with TickerProviderStateMixin {
  /// Độ mở tính theo bề rộng hàng nút: 0 = đóng, 1 = mở vừa đủ, >1 = đang vuốt hết cỡ.
  late final AnimationController _c = AnimationController(
    vsync: this,
    upperBound: 20,
    duration: const Duration(milliseconds: 200),
  );

  /// Quãng đã vuốt theo chiều trái → phải ([SwipeActions.start]).
  double _startDx = 0;
  bool _startArmed = false;

  /// Đưa hàng về chỗ cũ sau khi vuốt trái → phải.
  late final AnimationController _back = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );

  /// Bề rộng hàng (đo khi dựng), để tính ngưỡng vuốt hết cỡ.
  double _rowWidth = 0;

  /// Đã qua ngưỡng vuốt hết cỡ (để rung nhẹ một lần khi vừa qua).
  bool _armed = false;

  double get _maxValue => widget.fullSwipe && _width > 0
      ? (_rowWidth / _width).clamp(1.0, 20.0)
      : 1.0;

  bool get _pastThreshold =>
      widget.fullSwipe &&
      _c.value * _width > _rowWidth * widget.fullSwipeFraction &&
      _c.value > 1;

  double get _width => widget.actions.length * widget.actionWidth;

  @override
  void initState() {
    super.initState();
    _openRow.addListener(_onOtherOpened);
  }

  @override
  void dispose() {
    _openRow.removeListener(_onOtherOpened);
    if (_openRow.value == this) _openRow.value = null;
    _c.dispose();
    _back.dispose();
    super.dispose();
  }

  void _onOtherOpened() {
    if (_openRow.value != this && _c.value > 0) _close();
  }

  void _open() {
    _openRow.value = this;
    _c.animateTo(1, curve: Curves.easeOutCubic);
  }

  void _close() {
    if (_openRow.value == this) _openRow.value = null;
    _c.animateTo(0, curve: Curves.easeOutCubic);
  }

  void _onDragUpdate(DragUpdateDetails d) {
    final start = widget.start;
    // Đang đóng mà kéo sang phải (hoặc đang dở chiều phải) → chiều trái → phải.
    if (start != null && _c.value == 0 && (_startDx > 0 || d.delta.dx > 0)) {
      _back.stop();
      final next = (_startDx + d.delta.dx).clamp(0.0, start.threshold * 1.6);
      final armed = next >= start.threshold;
      if (armed && !_startArmed) HapticFeedback.mediumImpact();
      setState(() {
        _startDx = next;
        _startArmed = armed;
      });
      return;
    }
    if (_width == 0) return;
    _c.value = (_c.value - d.delta.dx / _width).clamp(0.0, _maxValue);
    final armed = _pastThreshold;
    if (armed != _armed) {
      _armed = armed;
      if (armed) HapticFeedback.mediumImpact();
      setState(() {});
    }
  }

  void _onDragEnd(DragEndDetails d) {
    if (_startDx > 0) {
      if (_startArmed) widget.start?.onTriggered();
      _startArmed = false;
      final from = _startDx;
      final anim = CurvedAnimation(parent: _back, curve: Curves.easeOutCubic);
      void tick() => setState(() => _startDx = from * (1 - anim.value));
      _back
        ..reset()
        ..addListener(tick)
        ..forward().whenComplete(() => _back.removeListener(tick));
      return;
    }
    final v = d.primaryVelocity ?? 0;
    if (_armed) {
      _armed = false;
      _close();
      widget.actions.first.onTap();
    } else if (v < -300) {
      _open();
    } else if (v > 300) {
      _close();
    } else if (_c.value > 0.5) {
      _open();
    } else {
      _close();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.actions.isEmpty && widget.start == null) return widget.child;
    final background = Theme.of(context).colorScheme.surface;
    final labelStyle = Theme.of(context).textTheme.labelSmall
        ?.copyWith(color: Colors.white, fontWeight: FontWeight.w600);

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragUpdate: _onDragUpdate,
      onHorizontalDragEnd: _onDragEnd,
      onHorizontalDragCancel: () => _onDragEnd(DragEndDetails()),
      child: LayoutBuilder(
        builder: (context, box) {
          _rowWidth = box.maxWidth;
          return ClipRect(child: _buildRow(labelStyle, background));
        },
      ),
    );
  }

  Widget _buildRow(TextStyle? labelStyle, Color background) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final shift = _c.value * _width;
        // Vuốt quá mức mở: ô đầu nhận phần dư; qua ngưỡng thì phủ hết hàng.
        final extra = (shift - _width).clamp(0.0, double.infinity);
        final n = widget.actions.length;
        double panelWidth(int i) {
          if (_armed) return i == 0 ? shift : 0;
          if (extra > 0) {
            return widget.actionWidth + (i == 0 ? extra : 0);
          }
          return shift / n;
        }

        final start = widget.start;
        final scheme = Theme.of(context).colorScheme;
        return Stack(
          children: [
            // Chiều trái → phải: nền xám lộ ra, chuyển đen khi đủ ngưỡng.
            if (start != null && _startDx > 0)
              Positioned.fill(
                child: ColoredBox(
                  color: _startArmed ? scheme.primary : const Color(0xFFF2F2F2),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Opacity(
                        opacity: (_startDx / start.threshold).clamp(0.0, 1.0),
                        child: Icon(
                          start.icon,
                          size: 22,
                          color: _startArmed
                              ? scheme.onPrimary
                              : scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            if (shift > 0)
              Positioned(
                top: 0,
                bottom: 0,
                right: 0,
                width: shift,
                child: Row(
                  children: [
                    for (var i = 0; i < n; i++)
                      SizedBox(
                        width: panelWidth(i),
                        child: _ActionPanel(
                          action: widget.actions[i],
                          style: labelStyle,
                          onTap: () {
                            _close();
                            widget.actions[i].onTap();
                          },
                        ),
                      ),
                  ],
                ),
              ),
            Transform.translate(
              offset: Offset(_startDx - shift, 0),
              child: GestureDetector(
                // Đang mở: bấm nội dung = đóng, không lọt xuống nội dung.
                onTap: _c.value > 0 ? _close : null,
                child: AbsorbPointer(
                  absorbing: _c.value > 0,
                  child: ColoredBox(color: background, child: child),
                ),
              ),
            ),
          ],
        );
      },
      child: widget.child,
    );
  }
}

class _ActionPanel extends StatelessWidget {
  const _ActionPanel({
    required this.action,
    required this.style,
    required this.onTap,
  });

  final SwipeAction action;
  final TextStyle? style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: action.dimmed
          ? action.color.withValues(alpha: 0.45)
          : action.color,
      child: InkWell(
        onTap: onTap,
        child: ClipRect(
          child: OverflowBox(
            // Lúc đang kéo ô còn hẹp: giữ nguyên cỡ icon/chữ, chỉ cắt bớt.
            minWidth: 0,
            maxWidth: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(action.icon, color: Colors.white, size: 20),
                const SizedBox(height: 4),
                Text(action.label, maxLines: 1, softWrap: false, style: style),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
