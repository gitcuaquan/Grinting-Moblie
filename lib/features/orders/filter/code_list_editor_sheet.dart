import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../order_list_filter.dart';

/// Dán / sửa một danh sách mã ([kind]). Mỗi dòng một mã (phẩy, chấm phẩy cũng được).
/// Trả danh sách đã tách khi bấm "Lưu" (rỗng = bỏ lọc), `null` khi đóng ngang.
Future<List<String>?> showCodeListEditor(
  BuildContext context,
  CodeListKind kind,
  List<String> initial,
) {
  return showModalBottomSheet<List<String>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (_) => _CodeListEditor(kind: kind, initial: initial),
  );
}

class _CodeListEditor extends StatefulWidget {
  const _CodeListEditor({required this.kind, required this.initial});

  final CodeListKind kind;
  final List<String> initial;

  @override
  State<_CodeListEditor> createState() => _CodeListEditorState();
}

class _CodeListEditorState extends State<_CodeListEditor> {
  late final _text = TextEditingController(text: widget.initial.join('\n'));

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  /// Dán thêm vào cuối (xuống dòng nếu đang có chữ), không thay chữ cũ.
  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final pasted = data?.text?.trim();
    if (pasted == null || pasted.isEmpty || !mounted) return;
    final current = _text.text.trimRight();
    _text.text = current.isEmpty ? pasted : '$current\n$pasted';
    _text.selection = TextSelection.collapsed(offset: _text.text.length);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = scheme.onSurface.withValues(alpha: 0.6);
    final kind = widget.kind;

    return Padding(
      // Đẩy lên trên bàn phím.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ValueListenableBuilder(
        valueListenable: _text,
        builder: (context, value, _) {
          final codes = parseCodeList(value.text);
          final over = codes.length > maxCodesPerList;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        kind.label,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      codes.isEmpty ? 'Chưa có mã' : '${codes.length} mã',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: over ? scheme.error : muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  kind.hint,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _text,
                  autofocus: widget.initial.isEmpty,
                  minLines: 6,
                  maxLines: 12,
                  keyboardType: TextInputType.multiline,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontFamily: 'monospace',
                    height: 1.4,
                  ),
                  decoration: InputDecoration(
                    hintText: kind.placeholder,
                    hintStyle: TextStyle(color: muted),
                    filled: true,
                    fillColor: const Color(0xFFF2F2F2),
                    border: OutlineInputBorder(
                      borderRadius: AppTheme.borderRadius,
                      borderSide: BorderSide.none,
                    ),
                    errorText: over
                        ? 'Tối đa $maxCodesPerList mã một lượt'
                        : null,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 20, 0),
                child: Row(
                  children: [
                    TextButton.icon(
                      onPressed: _paste,
                      icon: const Icon(Icons.content_paste_rounded, size: 18),
                      label: const Text('Dán'),
                    ),
                    TextButton.icon(
                      onPressed: value.text.isEmpty ? null : _text.clear,
                      icon: const Icon(Icons.backspace_outlined, size: 18),
                      label: const Text('Xoá'),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: over
                          ? null
                          : () => Navigator.pop(context, codes),
                      child: const Text('Lưu'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12 + MediaQuery.paddingOf(context).bottom),
            ],
          );
        },
      ),
    );
  }
}
