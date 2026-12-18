import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

import '../../data/models/auth.dart';

/// Sheet chọn xưởng, dùng ở màn đăng nhập và khi chuyển xưởng. Đóng được (bấm ra ngoài,
/// vuốt xuống, nút ✕) hoặc bấm lại xưởng đang dùng: khi đó trả `null`.
Future<Workshop?> showWorkshopPicker(
  BuildContext context,
  List<Workshop> workshops, {
  String? currentId,
  String title = 'Chọn xưởng làm việc',
}) {
  return showModalBottomSheet<Workshop>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppTheme.radiusLg),
      ),
    ),
    builder: (context) => _WorkshopPickerSheet(
      workshops: workshops,
      currentId: currentId,
      title: title,
    ),
  );
}

/// Nội dung sheet: mỗi xưởng là một ô có viền riêng; xưởng đang dùng viền đậm + dấu tích.
class _WorkshopPickerSheet extends StatelessWidget {
  const _WorkshopPickerSheet({
    required this.workshops,
    required this.currentId,
    required this.title,
  });

  final List<Workshop> workshops;
  final String? currentId;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.55);
    final border = theme.colorScheme.onSurface.withValues(alpha: 0.12);

    return SafeArea(
      child: ConstrainedBox(
        // Nhiều xưởng thì cuộn, sheet không cao quá 70% màn hình.
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 8, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Đóng',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                itemCount: workshops.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final workshop = workshops[index];
                  final isCurrent = workshop.id == currentId;
                  return Material(
                    color: theme.colorScheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppTheme.borderRadius,
                      side: isCurrent
                          ? BorderSide(
                              color: theme.colorScheme.primary,
                              width: 1.5,
                            )
                          : BorderSide(color: border),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () =>
                          Navigator.of(context)
                              .pop(isCurrent ? null : workshop),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: isCurrent
                                    ? theme.colorScheme.primary
                                    : const Color(0xFFF5F5F5),
                                borderRadius: AppTheme.borderRadius,
                              ),
                              child: Icon(
                                Icons.factory_outlined,
                                size: 22,
                                color: isCurrent
                                    ? theme.colorScheme.onPrimary
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    workshop.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    isCurrent
                                        ? '${workshop.code} · Đang dùng'
                                        : workshop.code,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            isCurrent
                                ? Icon(
                                    Icons.check_circle_rounded,
                                    color: theme.colorScheme.primary,
                                  )
                                : Icon(
                                    Icons.chevron_right_rounded,
                                    color: muted,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
