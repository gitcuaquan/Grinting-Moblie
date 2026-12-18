import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

/// Tìm kiếm trên header, dùng chung cho các màn danh sách.
///
/// Khung app giữ một controller cho mỗi màn **được phép** tìm kiếm kiểu này, đặt
/// [HeaderSearchButton] lên header và, khi [isOpen], thay cả header bằng [HeaderSearchBar].
/// Màn nhận controller, nghe [text] để lọc dữ liệu của mình và (tuỳ chọn) gắn [onFilter]
/// để có nút bộ lọc nâng cao trong ô tìm kiếm.
///
/// Thu ô lại vẫn giữ từ khoá — nút trên header hiện chấm báo khi [isActive].
class HeaderSearchController extends ChangeNotifier {
  HeaderSearchController({required this.hint}) {
    text.addListener(_onTextChanged);
  }

  /// Chữ gợi ý trong ô, VD "Tìm mã đơn, số đơn seller…".
  final String hint;

  /// Nội dung ô tìm kiếm. Màn tự debounce nếu cần.
  final TextEditingController text = TextEditingController();

  /// Mở bộ lọc nâng cao; `null` = màn không có bộ lọc, ô không hiện nút lọc.
  /// Gán thẳng, không báo — màn gắn trong `initState`.
  VoidCallback? onFilter;

  bool _isOpen = false;
  bool get isOpen => _isOpen;

  int _filterCount = 0;

  /// Số bộ lọc nâng cao đang bật — hiện thành số trên nút lọc.
  int get filterCount => _filterCount;
  set filterCount(int value) {
    if (value == _filterCount) return;
    _filterCount = value;
    notifyListeners();
  }

  /// Có từ khoá hoặc bộ lọc → danh sách đang bị thu hẹp.
  bool get isActive => text.text.trim().isNotEmpty || _filterCount > 0;

  bool _wasActive = false;

  void _onTextChanged() {
    // Chỉ báo khi chấm "đang lọc" đổi, không báo theo từng phím.
    if (isActive != _wasActive) notifyListeners();
  }

  @override
  void notifyListeners() {
    _wasActive = isActive;
    super.notifyListeners();
  }

  void open() {
    if (_isOpen) return;
    _isOpen = true;
    notifyListeners();
  }

  void close() {
    if (!_isOpen) return;
    _isOpen = false;
    notifyListeners();
  }

  @override
  void dispose() {
    text.dispose();
    super.dispose();
  }
}

/// Nút tìm kiếm tròn nền xám nhạt trên header, cùng cỡ avatar. Chấm đen khi đang lọc.
class HeaderSearchButton extends StatelessWidget {
  const HeaderSearchButton({super.key, required this.controller});

  final HeaderSearchController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => IconButton(
        tooltip: 'Tìm kiếm',
        visualDensity: VisualDensity.compact,
        onPressed: controller.open,
        icon: Badge(
          isLabelVisible: controller.isActive,
          smallSize: 7,
          backgroundColor: scheme.primary,
          child: CircleAvatar(
            radius: 13,
            backgroundColor: const Color(0xFFF0F1F3),
            foregroundColor: scheme.onSurface,
            child: const Icon(Icons.search_rounded, size: 16),
          ),
        ),
      ),
    );
  }
}

/// Ô tìm kiếm thay chỗ cả header: ← | [🔍 ô gõ  ✕ | ⚙n]. Mở ra là gõ được ngay.
class HeaderSearchBar extends StatelessWidget {
  const HeaderSearchBar({super.key, required this.controller});

  static const _height = 34.0;

  final HeaderSearchController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final muted = scheme.onSurface.withValues(alpha: 0.55);
    final onFilter = controller.onFilter;

    return Row(
      children: [
        IconButton(
          tooltip: 'Thu gọn',
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.arrow_back_rounded, size: 20),
          onPressed: () {
            FocusScope.of(context).unfocus();
            controller.close();
          },
        ),
        Expanded(
          child: Container(
            height: _height,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F1F3),
              borderRadius: AppTheme.borderRadius,
            ),
            child: Row(
              children: [
                const SizedBox(width: 10),
                Icon(Icons.search_rounded, size: 18, color: muted),
                const SizedBox(width: 6),
                Expanded(
                  child: TextField(
                    controller: controller.text,
                    autofocus: true,
                    textInputAction: TextInputAction.search,
                    style: Theme.of(context).textTheme.bodyMedium,
                    decoration: InputDecoration(
                      hintText: controller.hint,
                      hintStyle: TextStyle(color: muted),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: controller.text,
                  builder: (context, value, _) => value.text.isEmpty
                      ? const SizedBox(width: 8)
                      : IconButton(
                          tooltip: 'Xoá',
                          visualDensity: VisualDensity.compact,
                          iconSize: 16,
                          color: muted,
                          icon: const Icon(Icons.close_rounded),
                          onPressed: controller.text.clear,
                        ),
                ),
              ],
            ),
          ),
        ),
        if (onFilter != null)
          IconButton(
            tooltip: 'Bộ lọc',
            visualDensity: VisualDensity.compact,
            onPressed: onFilter,
            icon: Badge(
              isLabelVisible: controller.filterCount > 0,
              label: Text('${controller.filterCount}'),
              backgroundColor: scheme.primary,
              textColor: scheme.onPrimary,
              child: const Icon(Icons.tune_rounded, size: 20),
            ),
          )
        else
          const SizedBox(width: 12),
      ],
    );
  }
}
