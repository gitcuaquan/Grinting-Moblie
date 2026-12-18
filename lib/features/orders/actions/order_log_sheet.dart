import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/app_scope.dart';
import '../../../data/models/order.dart';
import '../../../shared/widgets/shimmer.dart';
import '../detail/order_detail_format.dart';

/// Nhật ký đơn: mỗi sự kiện một dòng (thời gian · người làm · nội dung), mới nhất trên cùng.
Future<void> showOrderLogSheet(BuildContext context, OrderDetail order) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (_) => _OrderLogSheet(order: order),
  );
}

class _OrderLogSheet extends StatefulWidget {
  const _OrderLogSheet({required this.order});

  final OrderDetail order;

  @override
  State<_OrderLogSheet> createState() => _OrderLogSheetState();
}

class _OrderLogSheetState extends State<_OrderLogSheet> {
  List<OrderLogEntry>? _entries;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final entries = await AppScope.servicesOf(context).order
          .getLog(widget.order.id);
      if (!mounted) return;
      // Mới nhất trên cùng.
      entries.sort((a, b) => b.at.compareTo(a.at));
      setState(() => _entries = entries);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.55);
    final entries = _entries;

    Widget body;
    if (_loading) {
      body = SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: SkeletonList(
          count: 8,
          rowBuilder: (_, i) => SkeletonRow(index: i),
        ),
      );
    } else if (_error != null || entries == null) {
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error ?? 'Lỗi tải nhật ký'),
            TextButton(onPressed: _load, child: const Text('Thử lại')),
          ],
        ),
      );
    } else if (entries.isEmpty) {
      body = const Center(child: Text('Chưa có nhật ký'));
    } else {
      body = ListView.separated(
        itemCount: entries.length,
        separatorBuilder: (_, _) => const Divider(height: 1, indent: 20),
        itemBuilder: (context, i) {
          final e = entries[i];
          final meta = [
            formatIsoDateTime(e.at) ?? e.at,
            if (e.actorName != null && e.actorName!.isNotEmpty) e.actorName!,
          ].join(' · ');
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e.summary),
                const SizedBox(height: 2),
                Text(
                  meta,
                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
          );
        },
      );
    }

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.75,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: Text(
              'Nhật ký ${widget.order.orderCode}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(child: body),
        ],
      ),
    );
  }
}
