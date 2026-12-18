import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Nền màn đăng nhập: hai lớp khối hình học trôi lên xuống chậm, ngược pha nhau.
class FloatingBackground extends StatefulWidget {
  const FloatingBackground({super.key});

  @override
  State<FloatingBackground> createState() => _FloatingBackgroundState();
}

class _FloatingBackgroundState extends State<FloatingBackground>
    with SingleTickerProviderStateMixin {
  /// Một chu kỳ lên-xuống trọn vẹn.
  static const _period = Duration(seconds: 7);

  /// Biên độ trôi (px) của từng lớp.
  static const double _topAmplitude = 12;
  static const double _bottomAmplitude = 9;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _period,
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final phase = _controller.value * 2 * math.pi;
          return Stack(
            fit: StackFit.expand,
            children: [
              // Lớp dưới và lớp trên lệch nửa chu kỳ để chuyển động có chiều sâu.
              Transform.translate(
                offset: Offset(0, math.sin(phase + math.pi) * _bottomAmplitude),
                child: _bottomLayer,
              ),
              Transform.translate(
                offset: Offset(0, math.sin(phase) * _topAmplitude),
                child: _topLayer,
              ),
            ],
          );
        },
      ),
    );
  }

  // Widget ảnh dựng một lần, mỗi khung hình chỉ dịch vị trí.
  static const _bottomLayer = Image(
    image: AssetImage('assets/images/login/bg_bottom.png'),
    fit: BoxFit.cover,
  );
  static const _topLayer = Image(
    image: AssetImage('assets/images/login/bg_top.png'),
    fit: BoxFit.cover,
  );
}
