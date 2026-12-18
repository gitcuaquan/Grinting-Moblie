import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/app_scope.dart';
import '../../../data/models/seller.dart';
import '../../../shared/widgets/shimmer.dart';
import '../order_list_filter.dart';

/// Chọn nhiều khách hàng, tìm theo tên/mã/email/SĐT. Trả danh sách đã chọn khi bấm
/// "Xong", `null` khi đóng ngang. Khách đã chọn luôn nằm trên cùng để bỏ chọn nhanh.
Future<List<SellerRef>?> showSellerMultiPicker(
  BuildContext context,
  List<SellerRef> initial,
) {
  return showModalBottomSheet<List<SellerRef>>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (_) => _SellerMultiPicker(initial: initial),
  );
}

class _SellerMultiPicker extends StatefulWidget {
  const _SellerMultiPicker({required this.initial});

  final List<SellerRef> initial;

  @override
  State<_SellerMultiPicker> createState() => _SellerMultiPickerState();
}

class _SellerMultiPickerState extends State<_SellerMultiPicker> {
  late final List<SellerRef> _selected = [...widget.initial];
  Timer? _debounce;
  List<SellerListItem>? _sellers;
  String? _error;

  /// Đang tìm (lần đầu hoặc mỗi lần gõ): kết quả cũ thay bằng shimmer.
  bool _loading = true;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _search(''));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _search(String keyword) async {
    final generation = ++_generation;
    setState(() {
      _error = null;
      _loading = true;
    });
    try {
      final page = await AppScope.servicesOf(context).seller.list(
        SellerSearchParams(
          keyword: keyword.isEmpty ? null : keyword,
          pageSize: 30,
        ),
      );
      if (!mounted || generation != _generation) return;
      setState(() => _sellers = page.items);
    } on ApiException catch (e) {
      if (!mounted || generation != _generation) return;
      setState(() => _error = e.message);
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  bool _isSelected(String id) => _selected.any((s) => s.id == id);

  void _toggle(SellerRef seller) => setState(() {
    if (_isSelected(seller.id)) {
      _selected.removeWhere((s) => s.id == seller.id);
    } else {
      _selected.add(seller);
    }
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = scheme.onSurface.withValues(alpha: 0.65);
    final sellers = _sellers;

    Widget body;
    if (_loading) {
      body = SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: SkeletonList(
          count: 10,
          rowBuilder: (_, i) => SkeletonRow(index: i, leading: true),
        ),
      );
    } else if (_error != null || sellers == null) {
      body = Center(
        child: Text(_error ?? 'Lỗi tải', textAlign: TextAlign.center),
      );
    } else if (sellers.isEmpty) {
      body = const Center(child: Text('Không tìm thấy khách hàng'));
    } else {
      body = ListView.separated(
        itemCount: sellers.length,
        separatorBuilder: (_, _) => const Divider(height: 1, indent: 56),
        itemBuilder: (context, index) {
          final s = sellers[index];
          final ref = SellerRef(id: s.id, name: s.name);
          final sub = [
            if (s.code != null) s.code!,
            if (s.companyName != null && s.companyName!.isNotEmpty)
              s.companyName!,
            '${s.orderCount} đơn',
          ].join(' · ');
          return CheckboxListTile(
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            value: _isSelected(s.id),
            onChanged: (_) => _toggle(ref),
            title: Text(
              s.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(sub, style: TextStyle(color: muted)),
          );
        },
      );
    }

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.8,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: TextField(
              textInputAction: TextInputAction.search,
              onChanged: (value) {
                _debounce?.cancel();
                _debounce = Timer(
                  const Duration(milliseconds: 400),
                  () => _search(value.trim()),
                );
              },
              decoration: const InputDecoration(
                isDense: true,
                hintText: 'Tìm tên, mã, email, SĐT…',
                prefixIcon: Icon(Icons.search_rounded, size: 20),
              ),
            ),
          ),
          // Khách đã chọn: chip bấm ✕ để bỏ, kể cả khi không nằm trong kết quả tìm.
          if (_selected.isNotEmpty)
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _selected.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (context, index) {
                  final s = _selected[index];
                  return Center(
                    child: InputChip(
                      label: Text(s.name),
                      visualDensity: VisualDensity.compact,
                      onDeleted: () => _toggle(s),
                    ),
                  );
                },
              ),
            ),
          const Divider(height: 1),
          Expanded(child: body),
          const Divider(height: 1),
          Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              10,
              20,
              10 + MediaQuery.paddingOf(context).bottom,
            ),
            child: Row(
              children: [
                TextButton(
                  onPressed: _selected.isEmpty
                      ? null
                      : () => setState(_selected.clear),
                  child: const Text('Bỏ chọn hết'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => Navigator.pop(context, [..._selected]),
                  child: Text(
                    _selected.isEmpty ? 'Xong' : 'Xong (${_selected.length})',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
