import 'package:material_ui/material_ui.dart';

/// Header chung của app: nền trắng, cao gọn [height], tiêu đề trái, nút phải.
///
/// [shadow]: bóng đổ dưới header. Tắt khi ngay dưới header đã có thanh riêng (hàng tab,
/// thanh lọc…) để header và thanh đó liền một khối; bật khi nội dung cuộn ngay dưới header.
/// Đổi qua lại có hiệu ứng (Material tự chuyển elevation).
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.actions = const [],
    this.shadow = true,
    this.titleSpacing = 16,
  });

  static const height = 46.0;

  /// Thường là chữ tiêu đề; có thể thay bằng widget khác (VD ô tìm kiếm chiếm cả header).
  final Widget title;
  final List<Widget> actions;
  final bool shadow;
  final double titleSpacing;

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    // Elevation theo theme khi bật bóng, 0 khi tắt — giữ màu bóng của theme.
    final themed = Theme.of(context).appBarTheme.elevation ?? 3;
    final elevation = shadow ? themed : 0.0;
    return AppBar(
      toolbarHeight: height,
      titleSpacing: titleSpacing,
      elevation: elevation,
      scrolledUnderElevation: elevation,
      // Có drawer thì AppBar tự thêm nút menu bên trái; app dùng avatar bên phải thay.
      automaticallyImplyLeading: false,
      title: title,
      actions: actions,
    );
  }
}

/// Chữ tiêu đề chuẩn của [AppHeader].
class AppHeaderTitle extends StatelessWidget {
  const AppHeaderTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
