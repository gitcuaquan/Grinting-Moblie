import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/core/utils/relative_time.dart';

void main() {
  const cases = 2000;

  test('số trong chuỗi khớp đúng khoảng lệch và đơn vị', () {
    final random = Random(1);
    final now = DateTime.utc(2026, 1, 1).add(Duration(days: random.nextInt(400)));

    for (var i = 0; i < cases; i++) {
      // Lệch từ 0 tới ~10 ngày, rải đều qua mọi đơn vị.
      final diff = Duration(seconds: random.nextInt(10 * 24 * 3600));
      final text = relativeTime(now.subtract(diff), now: now);
      final reason = 'diff=$diff text=$text';
      final number = int.tryParse(text.split(' ').first);

      if (diff.inSeconds < 60) {
        expect(text, 'vừa xong', reason: reason);
      } else if (diff.inMinutes < 60) {
        expect(text.endsWith('phút trước'), isTrue, reason: reason);
        expect(number, diff.inMinutes, reason: reason);
      } else if (diff.inHours < 24) {
        expect(text.endsWith('giờ trước'), isTrue, reason: reason);
        expect(number, diff.inHours, reason: reason);
      } else if (diff.inDays <= 7) {
        expect(text.endsWith('ngày trước'), isTrue, reason: reason);
        expect(number, diff.inDays, reason: reason);
      } else {
        final local = now.subtract(diff).toLocal();
        final parts = text.split('/').map(int.parse).toList();
        expect(parts, [local.day, local.month, local.year], reason: reason);
      }
    }
  });

  test('mốc tương lai coi như vừa xong', () {
    final random = Random(2);
    final now = DateTime.now();
    for (var i = 0; i < cases; i++) {
      final ahead = Duration(seconds: 1 + random.nextInt(30 * 24 * 3600));
      expect(relativeTime(now.add(ahead), now: now), 'vừa xong');
    }
  });

  test('chuỗi ISO hợp lệ cho cùng kết quả với DateTime; chuỗi hỏng trả rỗng', () {
    final random = Random(3);
    final now = DateTime.now().toUtc();
    for (var i = 0; i < cases; i++) {
      final time = now.subtract(Duration(minutes: random.nextInt(20 * 24 * 60)));
      expect(relativeTimeFromIso(time.toIso8601String(), now: now),
          relativeTime(time, now: now));
      expect(relativeTimeFromIso('x${random.nextInt(1 << 30)}', now: now), '');
    }
  });
}
