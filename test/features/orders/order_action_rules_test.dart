import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/data/models/design.dart';
import 'package:gt_mobile/data/models/order.dart';
import 'package:gt_mobile/features/orders/actions/order_action_rules.dart';
import 'package:gt_mobile/features/orders/actions/shipping_edit_diff.dart';

const _seeds = 1500;

const _itemStatuses = [
  'pending',
  'picked',
  'processing',
  'waiting_for_ship',
  'shipped',
  'cancel',
];
const _orderStatuses = [
  'pending',
  'processing',
  'waiting_for_ship',
  'shipped',
  'delivered',
  'resend',
  'refund',
  'cancel',
  'cancelled',
  'hold',
];
const _positions = ['FRONT', 'BACK', 'LEFTCHEST', 'SLEEVE'];
const _techs = ['DTF', 'EMB', 'DTG'];
const _permPool = [
  'Order.Edit',
  'Order.Create',
  'Order.Cancel',
  'Order.Revert',
  'Order.AfterShip',
  'Inventory.StockOut',
  'Order.View',
];

T _pick<T>(Random r, List<T> list) => list[r.nextInt(list.length)];

DesignFile _design(Random r, String itemId, {DesignType? type, String? pos}) =>
    DesignFile(
      id: 'd${r.nextInt(1 << 20)}',
      orderItemId: itemId,
      designType:
          type ??
          _pick(r, [
            DesignType.mockup,
            DesignType.design,
            DesignType.embroidery,
          ]),
      printPosition: pos ?? _pick(r, _positions),
      url: 'u',
      stitchCount: r.nextInt(4) == 0 ? null : r.nextInt(20000),
      colorCount: r.nextInt(4) == 0 ? null : r.nextInt(12),
      isPrintOversize: false,
      isRedesignManual: false,
      isRedesignSpecial: false,
      isRedesignCustomSize: false,
      createdAt: '2026-01-01',
      updatedAt: '2026-01-01',
    );

OrderDetailItem _item(Random r, int seq) {
  final id = 'i$seq-${r.nextInt(1 << 20)}';
  final positions = [
    for (final p in _positions)
      if (r.nextInt(3) == 0) p,
  ];
  final tech = _pick(r, _techs);
  final mixed = r.nextInt(4) == 0 && positions.isNotEmpty;
  return OrderDetailItem(
    id: id,
    lineSequence: seq,
    productVariantId: 'v',
    technologyId: 't',
    technologyCode: tech,
    snapProductSku: 'S',
    snapProductName: 'P$seq',
    snapVariantSku: 'VS',
    quantity: 1 + r.nextInt(5),
    status: _pick(r, _itemStatuses),
    holdKind: r.nextInt(5) == 0
        ? _pick(r, [OrderItemHoldKind.hold, OrderItemHoldKind.pause])
        : null,
    refundAmount: r.nextInt(6) == 0 ? '1000' : null,
    orderId: 'o',
    stockQty: r.nextInt(10),
    doneQty: 0,
    productionStarted: r.nextInt(4) == 0,
    reworkOpenQty: 0,
    printPositions: positions,
    positionTechnologies: mixed
        ? [
            for (final p in positions)
              OrderDetailItemPositionTechnology(
                printPosition: p,
                technologyId: 't',
                technologyCode: _pick(r, _techs),
              ),
          ]
        : null,
    units: const [],
    designs: [for (var k = r.nextInt(6); k > 0; k--) _design(r, id)],
  );
}

OrderDetail _order(Random r) => OrderDetail(
  id: 'o${r.nextInt(1 << 20)}',
  sellerId: 's',
  orderCode: 'HN-26${r.nextInt(99)}-${r.nextInt(99999)}',
  status: _pick(r, _orderStatuses),
  sellingTotal: '0',
  itemCount: 0,
  unitCount: 0,
  carrierNames: const [],
  trackingNumbers: const [],
  labelUrls: const [],
  createdAt: '2026-01-01',
  items: [for (var k = 1; k <= r.nextInt(5); k++) _item(r, k)],
);

OrderPermissions _perms(Random r) => OrderPermissions([
  for (final p in [..._permPool, 'admin'])
    if (r.nextInt(p == 'admin' ? 8 : 2) == 0) p,
], isSeller: r.nextInt(5) == 0);

/// Mô hình tham chiếu cho tệp máy: thêu ⇔ công nghệ (của vùng) là EMB.
DesignType _machineType(OrderDetailItem item, String pos) {
  final code =
      item.positionTechnologies
          ?.where((e) => e.printPosition == pos)
          .map((e) => e.technologyCode)
          .firstOrNull ??
      item.technologyCode;
  return code == 'EMB' ? DesignType.embroidery : DesignType.design;
}

void main() {
  test(
    'OrderPermissions: admin là tập cha; seller không reorder / after-ship',
    () {
      final r = Random(1);
      for (var i = 0; i < _seeds; i++) {
        final codes = [
          for (final p in [..._permPool, 'admin'])
            if (r.nextBool()) p,
        ];
        final seller = r.nextBool();
        final perms = OrderPermissions(codes, isSeller: seller);
        final admin = codes.contains('admin');
        for (final p in _permPool) {
          expect(perms.has(p), admin || codes.contains(p));
        }
        expect(
          perms.canReorder,
          !seller && (admin || codes.contains('Order.Create')),
        );
        expect(
          perms.canAfterShip,
          !seller && (admin || codes.contains('Order.AfterShip')),
        );
      }
    },
  );

  test('itemActions khớp điều kiện trạng thái × quyền từng thao tác', () {
    final r = Random(2);
    for (var i = 0; i < _seeds; i++) {
      final order = _order(r);
      final perms = _perms(r);
      for (final item in order.items) {
        final actions = itemActions(order, item, perms);
        final reason =
            'order=${order.status} item=${item.status} '
            'hold=${item.holdKind} started=${item.productionStarted}';
        if (isCancelledStatus(order.status)) {
          expect(actions, isEmpty, reason: reason);
          continue;
        }
        final pick = item.status == 'pending' && perms.canPick;
        expect(actions.contains(ItemAction.pick), pick, reason: reason);
        expect(
          actions.contains(ItemAction.unpick),
          !pick && item.status == 'picked' && perms.canRevert,
          reason: reason,
        );
        final held = item.holdKind != null;
        expect(
          actions.contains(ItemAction.release),
          held && perms.canCancel,
          reason: reason,
        );
        final holdable =
            !held &&
            !{'cancel', 'waiting_for_ship', 'shipped'}.contains(item.status) &&
            perms.canCancel;
        expect(actions.contains(ItemAction.hold), holdable, reason: reason);
        expect(actions.contains(ItemAction.pause), holdable, reason: reason);
        expect(
          actions.contains(ItemAction.cancel),
          perms.canCancel &&
              !item.productionStarted &&
              !{'cancel', 'waiting_for_ship', 'shipped'}.contains(item.status),
          reason: reason,
        );
        // Không trùng thao tác; release và hold/pause loại trừ nhau.
        expect(actions.toSet().length, actions.length);
        expect(
          actions.contains(ItemAction.release) &&
              actions.contains(ItemAction.hold),
          isFalse,
        );
      }
    }
  });

  test(
    'itemReadinessGaps rỗng ⇔ mọi vùng đủ mockup + tệp máy và file thêu đủ số',
    () {
      final r = Random(3);
      for (var i = 0; i < _seeds * 2; i++) {
        final item = _item(r, 1);
        final gaps = itemReadinessGaps(item);
        final designs = item.designs;

        bool ready;
        if (item.printPositions.isNotEmpty) {
          ready = item.printPositions.every(
            (p) =>
                designs.any(
                  (d) =>
                      d.designType == DesignType.mockup && d.printPosition == p,
                ) &&
                designs.any(
                  (d) =>
                      d.printPosition == p &&
                      d.designType == _machineType(item, p),
                ),
          );
        } else {
          ready =
              designs.any((d) => d.designType == DesignType.mockup) &&
              designs.any(
                (d) =>
                    d.designType ==
                    (item.technologyCode == 'EMB'
                        ? DesignType.embroidery
                        : DesignType.design),
              );
        }
        final usesEmb = itemTechnologyCodes(item).contains('EMB');
        final stitchGap =
            usesEmb &&
            designs.any(
              (d) =>
                  d.designType == _machineType(item, d.printPosition) &&
                  d.designType == DesignType.embroidery &&
                  (d.stitchCount == null || d.colorCount == null),
            );
        expect(gaps.isEmpty, ready && !stitchGap, reason: '$gaps');

        // Vùng thiếu mockup được nêu đúng trong câu.
        final missingMockup = [
          for (final p in item.printPositions)
            if (!designs.any(
              (d) => d.designType == DesignType.mockup && d.printPosition == p,
            ))
              p,
        ];
        if (missingMockup.isNotEmpty) {
          expect(gaps, contains('mockup ${missingMockup.join(', ')}'));
        }

        // Lý do khoá duyệt: null ⇔ không bị giữ và đủ điều kiện.
        expect(
          pickBlockedReason(item) == null,
          item.holdKind == null && gaps.isEmpty,
        );
      }
    },
  );

  test(
    'orderActions: điều kiện từng mục; xem nhật ký luôn có và đứng cuối',
    () {
      final r = Random(4);
      for (var i = 0; i < _seeds; i++) {
        final order = _order(r);
        final perms = _perms(r);
        final actions = orderActions(order, perms);
        final cancelled = isCancelledStatus(order.status);
        final pending = cancelled
            ? 0
            : order.items.where((x) => x.status == 'pending').length;
        final picked = cancelled
            ? 0
            : order.items.where((x) => x.status == 'picked').length;

        expect(actions.last, OrderAction.viewLog);
        expect(pendingItemsOf(order).length, pending);
        expect(pickedItemsOf(order).length, picked);
        expect(
          actions.contains(OrderAction.pickAll),
          pending > 0 && perms.canPick,
        );
        expect(
          actions.contains(OrderAction.unpickAll),
          picked > 0 && perms.canRevert,
        );
        expect(
          actions.contains(OrderAction.editShipping),
          perms.canEdit && !shipLockedStatuses.contains(order.status),
        );
        final afterShipDone =
            order.status == 'resend' || order.status == 'refund';
        expect(
          actions.contains(OrderAction.resend),
          perms.canAfterShip &&
              !afterShipDone &&
              order.items.any(
                (x) => x.status == 'waiting_for_ship' && x.refundAmount == null,
              ),
        );
        expect(
          actions.contains(OrderAction.recreate),
          perms.canReorder && order.items.isNotEmpty,
        );
      }
    },
  );

  test('bulkTargets: đúng các dòng có thao tác đó trong menu từng dòng', () {
    final r = Random(5);
    for (var i = 0; i < 400; i++) {
      final orders = List.generate(r.nextInt(5), (_) => _order(r));
      final perms = _perms(r);
      final refs = itemsOfOrders(orders);
      expect(refs.length, orders.fold(0, (n, o) => n + o.items.length));
      for (final action in ItemAction.values) {
        final targets = bulkTargets(refs, action, perms);
        final expected = refs
            .where((x) => itemActions(x.order, x.item, perms).contains(action))
            .map((x) => x.item.id)
            .toList();
        expect([for (final t in targets) t.item.id], expected);
      }
    }
  });

  test('lineItemCode: tách ngược được mã đơn và số dòng', () {
    final r = Random(6);
    for (var i = 0; i < _seeds; i++) {
      final code = 'X${r.nextInt(99)}-${r.nextInt(9999)}.${r.nextInt(9)}';
      final seq = 1 + r.nextInt(500);
      final line = lineItemCode(code, seq);
      final cut = line.lastIndexOf('.');
      expect(line.substring(0, cut), code);
      expect(int.parse(line.substring(cut + 1)), seq);
    }
  });

  group('shippingDiff', () {
    String randomText(Random r) {
      const pool = ['', ' ', 'An', ' Bình ', 'Hà Nội', 'us', 'VN', 'a@b.co'];
      return pool[r.nextInt(pool.length)];
    }

    ShippingFields randomFields(Random r) => ShippingFields({
      for (final f in ShippingField.values)
        f: r.nextInt(5) == 0 ? null : randomText(r),
    });

    test('chỉ gửi trường khác (sau chuẩn hoá); không đổi → null', () {
      final r = Random(7);
      for (var i = 0; i < _seeds; i++) {
        final a = randomFields(r);
        final b = randomFields(r);
        final diff = shippingDiff(a, b);
        final changed = [
          for (final f in ShippingField.values)
            if (a.normalized(f) != b.normalized(f)) f,
        ];
        expect(shippingDiff(a, a), isNull);
        if (changed.isEmpty) {
          expect(diff, isNull);
          continue;
        }
        final json = diff!.toJson();
        for (final f in ShippingField.values) {
          expect(
            json[f.name],
            changed.contains(f) ? b.normalized(f) : null,
            reason: f.name,
          );
        }
      }
    });

    test(
      'validate: rỗng luôn hợp lệ; quá dài báo lỗi; mã quốc gia 2 chữ cái',
      () {
        final r = Random(8);
        for (final f in ShippingField.values) {
          expect(f.validate('  '), isNull);
          expect(f.validate('x' * (f.maxLength + 1 + r.nextInt(5))), isNotNull);
        }
        const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';
        for (var i = 0; i < 500; i++) {
          final len = r.nextInt(4);
          final code = String.fromCharCodes(
            List.generate(len, (_) => letters.codeUnitAt(r.nextInt(52))),
          );
          final err = ShippingField.shipCountryCode.validate(code);
          expect(err == null, len == 0 || len == 2, reason: code);
        }
      },
    );
  });
}
