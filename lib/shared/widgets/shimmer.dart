import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

/// Hiệu ứng shimmer: một dải sáng quét ngang qua [child] (thường là các [SkeletonBox]).
///
/// Quy ước dự án: mọi chỗ đang tải API — lần đầu hay tải lại — hiện shimmer thay nội dung,
/// và nội dung cũ không bấm được trong lúc tải (xem CLAUDE.md).
class Shimmer extends StatefulWidget {
  const Shimmer({super.key, required this.child});

  final Widget child;

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Khung xương không bấm được, không đọc bởi trình đọc màn hình.
    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _controller,
          child: widget.child,
          builder: (context, child) => ShaderMask(
            blendMode: BlendMode.srcATop,
            shaderCallback: (bounds) {
              // Dải sáng chạy từ ngoài mép trái sang ngoài mép phải.
              final dx = (_controller.value * 3 - 1) * bounds.width;
              return LinearGradient(
                colors: const [
                  Color(0xFFEDEEF0),
                  Color(0xFFF8F8F9),
                  Color(0xFFEDEEF0),
                ],
                stops: const [0.35, 0.5, 0.65],
                transform: _SlideGradient(dx),
              ).createShader(bounds);
            },
            child: child,
          ),
        ),
      ),
    );
  }
}

class _SlideGradient extends GradientTransform {
  const _SlideGradient(this.dx);

  final double dx;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(dx - bounds.width, 0, 0);
}

/// Khối xám của khung xương. Đặt trong [Shimmer] để có hiệu ứng quét.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height = 12,
    this.radius,
    this.circle = false,
  });

  final double? width;
  final double height;
  final BorderRadius? radius;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: circle ? height : width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEDEEF0),
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : (radius ?? AppTheme.borderRadiusXs),
      ),
    );
  }
}

/// Khung xương dạng danh sách: [count] hàng dựng bởi [rowBuilder], ngăn bằng kẻ.
class SkeletonList extends StatelessWidget {
  const SkeletonList({
    super.key,
    required this.count,
    required this.rowBuilder,
    this.divider = true,
  });

  final int count;
  final Widget Function(BuildContext context, int index) rowBuilder;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < count; i++) ...[
            if (divider && i > 0) const Divider(height: 1),
            rowBuilder(context, i),
          ],
        ],
      ),
    );
  }
}

/// Hàng xương chung cho danh sách: [lines] dòng chữ, dòng đầu dài, các dòng sau ngắn dần.
/// [index] làm độ dài lệch nhau giữa các hàng cho tự nhiên.
class SkeletonRow extends StatelessWidget {
  const SkeletonRow({
    super.key,
    this.index = 0,
    this.lines = 2,
    this.leading = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  });

  final int index;
  final int lines;
  final bool leading;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          if (leading) ...[
            const SkeletonBox(height: 22, width: 22),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var l = 0; l < lines; l++) ...[
                      if (l > 0) const SizedBox(height: 8),
                      SkeletonBox(
                        height: l == 0 ? 13 : 11,
                        width: w * _fraction(index, l),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Độ dài tương đối của dòng [line] ở hàng [index], trong khoảng 0.3..0.85.
  static double _fraction(int index, int line) {
    const base = [0.62, 0.8, 0.48, 0.7, 0.55];
    final f = base[(index * 2 + line * 3) % base.length] - line * 0.12;
    return f.clamp(0.3, 0.85);
  }
}
