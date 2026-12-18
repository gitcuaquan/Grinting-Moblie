import '../../core/api/api_types.dart';

/// Danh sách đã tải theo trang, cho màn cuộn-tới-đâu-tải-tới-đó.
class PagedList<T> {
  const PagedList({
    this.items = const [],
    this.page = 0,
    this.totalPages = 1,
    this.totalCount = 0,
  });

  final List<T> items;

  /// Trang cuối đã tải; `0` là chưa tải trang nào.
  final int page;
  final int totalPages;
  final int totalCount;

  bool get isEmpty => page > 0 && items.isEmpty;
  bool get hasMore => page < totalPages;
  int get nextPage => page + 1;

  /// Ghép trang vừa tải. Trang 1 thay toàn bộ (làm mới / đổi bộ lọc); trang sau nối vào và bỏ
  /// phần tử đã có — dữ liệu đổi giữa hai lần tải làm một đơn trôi sang trang kế, không được
  /// hiện hai lần.
  PagedList<T> append(
    PaginatedData<T> data, {
    required Object Function(T) keyOf,
  }) {
    final base = data.page <= 1 ? <T>[] : items;
    final seen = {for (final item in base) keyOf(item)};
    final merged = [
      ...base,
      for (final item in data.items)
        if (seen.add(keyOf(item))) item,
    ];
    return PagedList(
      items: merged,
      page: data.page,
      totalPages: data.totalPages,
      totalCount: data.totalCount,
    );
  }
}
