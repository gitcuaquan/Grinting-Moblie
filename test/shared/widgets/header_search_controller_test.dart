import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/shared/widgets/header_search.dart';

/// Mô hình tham chiếu: đang lọc ⇔ từ khoá (bỏ khoảng trắng) khác rỗng hoặc có bộ lọc.
bool _expectActive(String text, int filters) =>
    text.trim().isNotEmpty || filters > 0;

void main() {
  test('isActive khớp mô hình qua chuỗi thao tác ngẫu nhiên', () {
    final random = Random(20261218);
    const pool = ['', ' ', '  ', 'a', ' MYD ', 'LF-1', '\t'];
    final search = HeaderSearchController(hint: 'x');
    var text = '';
    var filters = 0;

    for (var i = 0; i < 500; i++) {
      if (random.nextBool()) {
        text = pool[random.nextInt(pool.length)];
        search.text.text = text;
      } else {
        filters = random.nextInt(4);
        search.filterCount = filters;
      }
      expect(search.isActive, _expectActive(text, filters), reason: 'bước $i');
    }
    search.dispose();
  });

  test('chỉ báo listener khi isActive, isOpen hoặc filterCount đổi — không theo từng phím', () {
    final random = Random(7);
    final search = HeaderSearchController(hint: 'x');
    var notified = 0;
    search.addListener(() => notified++);

    for (var i = 0; i < 300; i++) {
      final beforeActive = search.isActive;
      final beforeOpen = search.isOpen;
      final beforeFilters = search.filterCount;
      final before = notified;

      switch (random.nextInt(4)) {
        case 0:
          // Gõ thêm/bớt chữ, có thể không đổi trạng thái "đang lọc".
          final len = random.nextInt(4);
          search.text.text = 'x' * len;
        case 1:
          search.filterCount = random.nextInt(3);
        case 2:
          search.open();
        default:
          search.close();
      }

      final changed =
          search.isActive != beforeActive ||
          search.isOpen != beforeOpen ||
          search.filterCount != beforeFilters;
      expect(notified - before, changed ? 1 : 0, reason: 'bước $i');
    }
    search.dispose();
  });

  test('open/close idempotent, đóng vẫn giữ từ khoá', () {
    final random = Random(42);
    final search = HeaderSearchController(hint: 'x');
    for (var i = 0; i < 100; i++) {
      final word = String.fromCharCodes(
        List.generate(random.nextInt(6), (_) => 97 + random.nextInt(26)),
      );
      search.text.text = word;
      final opens = random.nextInt(3) + 1;
      for (var k = 0; k < opens; k++) {
        search.open();
      }
      expect(search.isOpen, isTrue);
      search.close();
      search.close();
      expect(search.isOpen, isFalse);
      expect(search.text.text, word);
    }
    search.dispose();
  });
}
