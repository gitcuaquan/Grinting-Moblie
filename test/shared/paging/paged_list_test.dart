import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile/core/api/api_types.dart';
import 'package:gt_mobile/shared/paging/paged_list.dart';

void main() {
  const cases = 500;

  /// Trang ngẫu nhiên, id lấy từ một kho nhỏ nên hay trùng với trang trước.
  PaginatedData<int> randomPage(Random random, int page, int totalPages) =>
      PaginatedData(
        items: List.generate(random.nextInt(25), (_) => random.nextInt(60)),
        page: page,
        pageSize: 20,
        totalCount: random.nextInt(1000),
        totalPages: totalPages,
      );

  test('nối nhiều trang: không trùng, giữ thứ tự lần xuất hiện đầu, không mất phần tử', () {
    for (var seed = 0; seed < cases; seed++) {
      final random = Random(seed);
      final totalPages = 1 + random.nextInt(8);
      var list = const PagedList<int>();
      final seenOrder = <int>[];

      for (var page = 1; page <= totalPages; page++) {
        final data = randomPage(random, page, totalPages);
        list = list.append(data, keyOf: (x) => x);
        for (final x in data.items) {
          if (!seenOrder.contains(x)) seenOrder.add(x);
        }

        final reason = 'seed=$seed page=$page';
        expect(list.items.toSet().length, list.items.length, reason: reason);
        expect(list.items, seenOrder, reason: reason);
        expect(list.page, page, reason: reason);
        expect(list.totalPages, totalPages, reason: reason);
        expect(list.totalCount, data.totalCount, reason: reason);
        expect(list.hasMore, page < totalPages, reason: reason);
        expect(list.nextPage, page + 1, reason: reason);
      }
    }
  });

  test('trang 1 luôn thay toàn bộ danh sách cũ', () {
    for (var seed = 0; seed < cases; seed++) {
      final random = Random(seed);
      var list = const PagedList<int>();
      for (var page = 1; page <= 1 + random.nextInt(5); page++) {
        list = list.append(randomPage(random, page, 10), keyOf: (x) => x);
      }

      final first = randomPage(random, 1, 10);
      final reset = list.append(first, keyOf: (x) => x);

      expect(reset.items, first.items.toSet().toList(), reason: 'seed=$seed');
      expect(reset.page, 1, reason: 'seed=$seed');
    }
  });

  test('isEmpty chỉ đúng khi đã tải mà không có phần tử nào', () {
    final random = Random(9);
    expect(const PagedList<int>().isEmpty, isFalse);
    for (var i = 0; i < cases; i++) {
      final data = randomPage(random, 1, 1);
      final list = const PagedList<int>().append(data, keyOf: (x) => x);
      expect(list.isEmpty, data.items.isEmpty);
    }
  });
}
