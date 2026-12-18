import 'package:material_ui/material_ui.dart';

import '../../../data/models/order.dart';
import 'shipping_edit_diff.dart';

/// Form sửa thông tin giao hàng của đơn. Trả payload chỉ gồm **trường đã đổi** khi bấm Lưu,
/// `null` khi đóng ngang hoặc không đổi gì.
Future<UpdateOrderShippingInput?> showShippingEditSheet(
  BuildContext context,
  OrderDetail order,
) {
  return showModalBottomSheet<UpdateOrderShippingInput>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (_) => _ShippingEditSheet(order: order),
  );
}

class _ShippingEditSheet extends StatefulWidget {
  const _ShippingEditSheet({required this.order});

  final OrderDetail order;

  @override
  State<_ShippingEditSheet> createState() => _ShippingEditSheetState();
}

class _ShippingEditSheetState extends State<_ShippingEditSheet> {
  late final ShippingFields _original = ShippingFields.of(widget.order);
  late final Map<ShippingField, TextEditingController> _controllers = {
    for (final f in ShippingField.values)
      f: TextEditingController(text: _original.values[f] ?? ''),
  };
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  ShippingFields get _current => ShippingFields({
    for (final e in _controllers.entries) e.key: e.value.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  'Giao hàng · ${widget.order.orderCode}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Divider(height: 1),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                  children: [
                    for (final f in ShippingField.values)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: TextFormField(
                          controller: _controllers[f],
                          keyboardType: f.keyboard,
                          textCapitalization: f.capitalization,
                          maxLength: f.maxLength,
                          maxLines: f == ShippingField.note ? 3 : 1,
                          minLines: 1,
                          validator: (v) => f.validate(v ?? ''),
                          decoration: InputDecoration(
                            labelText: f.label,
                            isDense: true,
                            counterText: '',
                          ),
                        ),
                      ),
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
                child: AnimatedBuilder(
                  animation: Listenable.merge(_controllers.values.toList()),
                  builder: (context, _) {
                    final input = shippingDiff(_original, _current);
                    return FilledButton(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                      ),
                      onPressed: input == null
                          ? null
                          : () {
                              if (_formKey.currentState?.validate() ?? false) {
                                Navigator.pop(context, input);
                              }
                            },
                      child: const Text('Lưu'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
