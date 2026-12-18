import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class CurvedTabItem {
  const CurvedTabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Thanh tab dưới có vết lõm cong chạy tới tab đang chọn. Tab đang chọn nằm trong vòng tròn
/// nổi phía trên, tên tab hiện bên dưới vết lõm.
///
/// Dùng với `Scaffold(extendBody: true, bottomNavigationBar: CurvedTabBar(...))`: phần vòng
/// tròn nhô lên khỏi thanh cần trong suốt để thấy nội dung phía sau.
class CurvedTabBar extends StatefulWidget {
  const CurvedTabBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.duration = const Duration(milliseconds: 500),
  });

  final List<CurvedTabItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Duration duration;

  @override
  State<CurvedTabBar> createState() => _CurvedTabBarState();
}

class _CurvedTabBarState extends State<CurvedTabBar>
    with SingleTickerProviderStateMixin {
  static const double _barHeight = 56;
  static const double _circleRadius = 21;
  static const double _iconSize = 22;
  static const double _activeIconSize = 21;

  /// Tâm vòng tròn nằm thấp hơn mép thanh một đoạn này.
  static const double _circleDrop = 5;

  /// Khe hở giữa vòng tròn và đáy vết lõm.
  static const double _notchGap = 6;
  static const double _notchDepth = _circleDrop + _circleRadius + _notchGap;
  static const double _notchHalfWidth = 56;

  /// Phần nhô lên trên mép thanh để chứa nửa trên vòng tròn.
  static const double _overflowTop = _circleRadius - _circleDrop + 4;

  /// Độ chìm của vòng tròn ở giữa đường khi chuyển tab.
  static const double _travelDip = 10;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );
  late Animation<double> _position = AlwaysStoppedAnimation(
    widget.currentIndex.toDouble(),
  );

  @override
  void didUpdateWidget(CurvedTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      // Bắt đầu từ vị trí đang hiển thị, để bấm liên tục giữa chừng vẫn mượt.
      _position =
          Tween<double>(
            begin: _position.value,
            end: widget.currentIndex.toDouble(),
          ).animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
          );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final surface = theme.colorScheme.surface;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final count = widget.items.length;

    return SizedBox(
      height: _overflowTop + _barHeight + bottomInset,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final itemWidth = width / count;

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final position = _position.value;
              final centerX = itemWidth * (position + 0.5);
              final dip = _controller.isAnimating
                  ? math.sin(math.pi * _controller.value) * _travelDip
                  : 0.0;
              final active = widget.items[widget.currentIndex];

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _NotchedBarPainter(
                        centerX: centerX,
                        top: _overflowTop,
                        depth: _notchDepth,
                        halfWidth: _notchHalfWidth,
                        barColor: surface,
                      ),
                    ),
                  ),

                  // Icon các tab không chọn: mờ dần khi vết lõm đi qua.
                  for (var i = 0; i < count; i++)
                    Positioned(
                      left: itemWidth * i,
                      width: itemWidth,
                      top: _overflowTop,
                      height: _barHeight,
                      child: Opacity(
                        opacity: (position - i).abs().clamp(0.0, 1.0),
                        child: Icon(
                          widget.items[i].icon,
                          size: _iconSize,
                          // Đậm đủ để nhìn rõ trên nền trắng, vẫn nhạt hơn tab đang chọn.
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                        ),
                      ),
                    ),

                  // Vòng tròn của tab đang chọn.
                  Positioned(
                    left: centerX - _circleRadius,
                    top: _overflowTop + _circleDrop - _circleRadius + dip,
                    child: Container(
                      width: _circleRadius * 2,
                      height: _circleRadius * 2,
                      decoration: BoxDecoration(
                        color: primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: primary.withValues(alpha: 0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: AnimatedSwitcher(
                        duration: widget.duration * 0.6,
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Icon(
                          active.activeIcon,
                          key: ValueKey(widget.currentIndex),
                          size: _activeIconSize,
                          color: theme.colorScheme.onPrimary,
                        ),
                      ),
                    ),
                  ),

                  // Tên tab đang chọn, ngay dưới vết lõm.
                  Positioned(
                    left: centerX - itemWidth,
                    width: itemWidth * 2,
                    top: _overflowTop + _notchDepth + 2,
                    child: AnimatedSwitcher(
                      duration: widget.duration * 0.6,
                      child: Text(
                        active.label,
                        key: ValueKey(widget.currentIndex),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: primary,
                        ),
                      ),
                    ),
                  ),

                  // Vùng bấm.
                  for (var i = 0; i < count; i++)
                    Positioned(
                      left: itemWidth * i,
                      width: itemWidth,
                      top: 0,
                      bottom: 0,
                      child: Semantics(
                        button: true,
                        selected: i == widget.currentIndex,
                        label: widget.items[i].label,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => widget.onTap(i),
                        ),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Vẽ thanh trắng có vết lõm cong tại [centerX].
class _NotchedBarPainter extends CustomPainter {
  _NotchedBarPainter({
    required this.centerX,
    required this.top,
    required this.depth,
    required this.halfWidth,
    required this.barColor,
  });

  final double centerX;
  final double top;
  final double depth;
  final double halfWidth;
  final Color barColor;

  @override
  void paint(Canvas canvas, Size size) {
    final left = centerX - halfWidth;
    final right = centerX + halfWidth;
    final bottom = top + depth;

    final bar = Path()
      ..moveTo(0, top)
      ..lineTo(left, top)
      // Hai đường cong đối xứng, tiếp tuyến ngang ở mép và ở đáy cho mềm.
      ..cubicTo(
        left + halfWidth * 0.45,
        top,
        centerX - halfWidth * 0.55,
        bottom,
        centerX,
        bottom,
      )
      ..cubicTo(
        centerX + halfWidth * 0.55,
        bottom,
        right - halfWidth * 0.45,
        top,
        right,
        top,
      )
      ..lineTo(size.width, top)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    // Lòng vết lõm để trống: lộ nền trang phía sau (Scaffold.extendBody).
    // Thanh và body cùng nền trắng: bóng phải hắt LÊN trên (drawShadow chỉ hắt xuống) cộng
    // một đường viền mảnh theo mép trên — kể cả đường cong vết lõm — để tách hẳn hai vùng.
    canvas.drawPath(
      bar.shift(const Offset(0, -3)),
      Paint()
        ..color = const Color(0x2E000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    canvas.drawPath(bar, Paint()..color = barColor);
    canvas.drawPath(
      bar,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = const Color(0x24000000),
    );
  }

  @override
  bool shouldRepaint(_NotchedBarPainter old) =>
      old.centerX != centerX ||
      old.top != top ||
      old.depth != depth ||
      old.halfWidth != halfWidth ||
      old.barColor != barColor;
}
