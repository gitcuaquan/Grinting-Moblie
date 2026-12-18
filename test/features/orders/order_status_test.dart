import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/features/orders/order_status.dart';

void main() {
  test('mọi trạng thái trong bộ lọc có tên tiếng Việt riêng, không trùng nhau', () {
    final labels = orderStatusFilterValues.map(orderStatusLabel).toList();

    for (var i = 0; i < orderStatusFilterValues.length; i++) {
      expect(labels[i], isNot(orderStatusFilterValues[i]),
          reason: 'trạng thái ${orderStatusFilterValues[i]} lọt mã thô');
    }
    expect(labels.toSet().length, labels.length,
        reason: 'bộ lọc có hai mục cùng chữ');
    expect(orderStatusFilterValues.toSet().length,
        orderStatusFilterValues.length);
  });

  test('tab là tập con của bộ lọc, giữ đúng thứ tự vòng đời, không trùng', () {
    final positions =
        orderStatusTabValues.map(orderStatusFilterValues.indexOf).toList();
    expect(positions, isNot(contains(-1)), reason: 'tab có mã ngoài bộ lọc');
    for (var i = 1; i < positions.length; i++) {
      expect(positions[i], greaterThan(positions[i - 1]),
          reason: '${orderStatusTabValues[i]} sai thứ tự hoặc bị trùng');
    }
  });

  test('mã lạ trả lại chính mã và xếp giai đoạn idle', () {
    final random = Random(42);
    const chars = 'abcdefghijklmnopqrstuvwxyz_';
    for (var i = 0; i < 500; i++) {
      final code = 'x_${List.generate(1 + random.nextInt(12), (_) => chars[random.nextInt(chars.length)]).join()}';
      expect(orderStatusLabel(code), code, reason: code);
      expect(orderStatusStage(code), OrderStatusStage.idle, reason: code);
    }
  });

  test('trạng thái cùng tên thì cùng giai đoạn (bí danh không lệch màu với mã chuẩn)', () {
    final byLabel = <String, Set<OrderStatusStage>>{};
    for (final status in orderStatusFilterValues) {
      byLabel
          .putIfAbsent(orderStatusLabel(status), () => {})
          .add(orderStatusStage(status));
    }
    for (final entry in byLabel.entries) {
      expect(entry.value, hasLength(1), reason: entry.key);
    }
  });

  test('màu SLA chỉ có ở mức 1..4, mỗi mức một màu', () {
    final random = Random(7);
    final colors = <int, Object>{};
    for (var i = 0; i < 1000; i++) {
      final level = random.nextInt(21) - 10;
      final color = slaLevelColor(level);
      if (level >= 1 && level <= 4) {
        expect(color, isNotNull, reason: 'level=$level');
        colors[level] = color!;
      } else {
        expect(color, isNull, reason: 'level=$level');
      }
    }
    expect(slaLevelColor(null), isNull);
    expect(colors.values.toSet().length, colors.length);
  });
}
