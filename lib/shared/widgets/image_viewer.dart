import 'package:material_ui/material_ui.dart';

/// Xem ảnh toàn màn hình, nền đen, phóng to bằng hai ngón / chạm đúp. Đóng bằng nút ✕,
/// nút back hoặc bấm vùng trống.
Future<void> showImageViewer(
  BuildContext context, {
  required String url,
  String? caption,
}) {
  return Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.black,
      pageBuilder: (_, _, _) => _ImageViewer(url: url, caption: caption),
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

class _ImageViewer extends StatefulWidget {
  const _ImageViewer({required this.url, this.caption});

  final String url;
  final String? caption;

  @override
  State<_ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<_ImageViewer> {
  final _transform = TransformationController();

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  /// Chạm đúp: đang thu nhỏ thì phóng 2.5×, đang phóng thì về vừa màn hình.
  void _toggleZoom(TapDownDetails details) {
    if (_transform.value.getMaxScaleOnAxis() > 1.01) {
      _transform.value = Matrix4.identity();
      return;
    }
    const scale = 2.5;
    final p = details.localPosition;
    _transform.value = Matrix4.identity()
      ..translateByDouble(-p.dx * (scale - 1), -p.dy * (scale - 1), 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  @override
  Widget build(BuildContext context) {
    TapDownDetails? lastDoubleTap;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        // Phủ hết màn hình: vùng ảnh (Positioned.fill) lấy đúng cỡ này.
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              onDoubleTapDown: (d) => lastDoubleTap = d,
              onDoubleTap: () {
                if (lastDoubleTap != null) _toggleZoom(lastDoubleTap!);
              },
              // Ảnh phải được ép đúng kích thước màn hình thì `BoxFit.contain` mới phóng
              // vừa khung; không ép thì Image vẽ theo cỡ gốc (VD ảnh nhỏ nằm lọt góc trên).
              child: LayoutBuilder(
                builder: (context, constraints) => InteractiveViewer(
                  transformationController: _transform,
                  maxScale: 6,
                  child: SizedBox(
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    child: Image.network(
                      widget.url,
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                      loadingBuilder: (_, child, progress) => progress == null
                          ? child
                          : const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            ),
                      errorBuilder: (_, _, _) => const Center(
                        child: Text(
                          'Không tải được ảnh',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Thanh tiêu đề ghim mép trên; không để nó là con không định vị của Stack, vì
          // Stack sẽ lấy cỡ theo nó và thu vùng ảnh về đúng chiều cao thanh này.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Đóng',
                    color: Colors.white,
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  if (widget.caption != null)
                    Expanded(
                      child: Text(
                        widget.caption!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
