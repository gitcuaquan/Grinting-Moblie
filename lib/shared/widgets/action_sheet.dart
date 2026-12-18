import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

/// Một mục trong menu thao tác.
class ActionItem<T> {
  const ActionItem({
    required this.value,
    required this.label,
    required this.icon,
    this.destructive = false,
    this.disabledReason,
  });

  final T value;
  final String label;
  final IconData icon;

  /// Thao tác rủi ro (huỷ, giữ…): chữ + icon đỏ.
  final bool destructive;

  /// Có giá trị = mục bị khoá, lý do hiện ngay dưới nhãn.
  final String? disabledReason;
}

/// Menu thao tác dạng bottom sheet: tiêu đề nhỏ (VD mã đơn) + danh sách mục. Trả giá trị
/// mục được chọn, `null` khi đóng ngang.
Future<T?> showActionSheet<T>(
  BuildContext context, {
  required String title,
  String? subtitle,
  required List<ActionItem<T>> items,
}) {
  return showModalBottomSheet<T>(
    context: context,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (context) {
      final theme = Theme.of(context);
      final scheme = theme.colorScheme;
      final muted = scheme.onSurface.withValues(alpha: 0.55);
      return SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(color: muted),
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 4),
                children: [
                  for (final item in items)
                    _ActionTile(
                      item: item,
                      onTap: () => Navigator.pop(context, item.value),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}

class _ActionTile<T> extends StatelessWidget {
  const _ActionTile({required this.item, required this.onTap});

  final ActionItem<T> item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final disabled = item.disabledReason != null;
    final color = disabled
        ? scheme.onSurface.withValues(alpha: 0.35)
        : (item.destructive ? scheme.error : scheme.onSurface);
    return InkWell(
      onTap: disabled ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Icon(item.icon, size: 20, color: color),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.label,
                    style: TextStyle(color: color, fontWeight: FontWeight.w500),
                  ),
                  if (item.disabledReason case final reason?)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        reason,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.55),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Hộp xác nhận. Trả `true` khi bấm nút xác nhận.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final scheme = Theme.of(context).colorScheme;
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Thôi'),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(backgroundColor: scheme.error)
              : null,
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return ok ?? false;
}

/// Hộp nhập lý do. [required]: bắt buộc có chữ mới bấm được. Trả lý do (đã cắt khoảng
/// trắng; rỗng khi không bắt buộc và bỏ trống), `null` khi huỷ.
Future<String?> showReasonDialog(
  BuildContext context, {
  required String title,
  String? message,
  required String confirmLabel,
  bool required = true,
  bool destructive = false,
  String hint = 'Lý do…',
  int maxLength = 500,
  List<String> suggestions = const [],
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _ReasonDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      required: required,
      destructive: destructive,
      hint: hint,
      maxLength: maxLength,
      suggestions: suggestions,
    ),
  );
}

class _ReasonDialog extends StatefulWidget {
  const _ReasonDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.required,
    required this.destructive,
    required this.hint,
    required this.maxLength,
    required this.suggestions,
  });

  final String title;
  final String? message;
  final String confirmLabel;
  final bool required;
  final bool destructive;
  final String hint;
  final int maxLength;
  final List<String> suggestions;

  @override
  State<_ReasonDialog> createState() => _ReasonDialogState();
}

class _ReasonDialogState extends State<_ReasonDialog> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.message != null) ...[
            Text(widget.message!),
            const SizedBox(height: 12),
          ],
          if (widget.suggestions.isNotEmpty) ...[
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final s in widget.suggestions)
                  ActionChip(
                    label: Text(s),
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      _text.text = s;
                      _text.selection = TextSelection.collapsed(
                        offset: s.length,
                      );
                    },
                  ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          TextField(
            controller: _text,
            autofocus: true,
            minLines: 2,
            maxLines: 4,
            maxLength: widget.maxLength,
            decoration: InputDecoration(
              hintText: widget.hint,
              border: OutlineInputBorder(borderRadius: AppTheme.borderRadius),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Thôi'),
        ),
        ValueListenableBuilder(
          valueListenable: _text,
          builder: (context, value, _) {
            final reason = value.text.trim();
            return FilledButton(
              style: widget.destructive
                  ? FilledButton.styleFrom(backgroundColor: scheme.error)
                  : null,
              onPressed: widget.required && reason.isEmpty
                  ? null
                  : () => Navigator.pop(context, reason),
              child: Text(widget.confirmLabel),
            );
          },
        ),
      ],
    );
  }
}

/// Chạy [task] với lớp chặn toàn màn (không bấm, không Back) cho tới khi xong — tránh bấm
/// lặp hay bấm nhầm khi đang gửi thao tác. Lỗi ném lại cho nơi gọi.
Future<T> runBlocking<T>(
  BuildContext context,
  Future<T> Function() task,
) async {
  final navigator = Navigator.of(context);
  final route = DialogRoute<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const PopScope(
      canPop: false,
      child: Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: SizedBox.square(
              dimension: 28,
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
          ),
        ),
      ),
    ),
  );
  navigator.push(route);
  try {
    return await task();
  } finally {
    if (route.isActive) navigator.removeRoute(route);
  }
}
