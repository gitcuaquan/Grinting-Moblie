import 'package:material_ui/material_ui.dart';

import '../order_status.dart';

/// Một dòng trong kết quả thao tác: mã dòng (VD `HN-2612-001.2`), tên, chi tiết.
class ActionResultRow {
  const ActionResultRow({this.code, required this.name, this.detail});

  final String? code;
  final String name;
  final String? detail;
}

/// Kết quả thao tác nhiều dòng: dòng được (xanh) và dòng bị từ chối (đỏ, kèm lý do).
Future<void> showActionResultSheet(
  BuildContext context, {
  required String title,
  required List<ActionResultRow> done,
  required List<ActionResultRow> rejected,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (context) {
      final theme = Theme.of(context);
      final ok = OrderStatusStage.done.color;
      final bad = OrderStatusStage.reversed.color;
      final summary = [
        if (done.isNotEmpty) '${done.length} dòng xong',
        if (rejected.isNotEmpty) '${rejected.length} dòng bị từ chối',
      ].join(' · ');
      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    summary.isEmpty ? 'Không có dòng nào' : summary,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final r in rejected) _ResultTile(row: r, color: bad),
                  for (final r in done) _ResultTile(row: r, color: ok),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                10,
                20,
                10 + MediaQuery.paddingOf(context).bottom,
              ),
              child: FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Xong'),
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _ResultTile extends StatelessWidget {
  const _ResultTile({required this.row, required this.color});

  final ActionResultRow row;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  [if (row.code != null) row.code!, row.name].join(' · '),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (row.detail != null && row.detail!.isNotEmpty)
                  Text(
                    row.detail!,
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
