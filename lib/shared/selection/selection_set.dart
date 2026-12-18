/// Tập phần tử đang được chọn trong chế độ chọn nhiều. Bất biến: mọi thao tác trả tập mới,
/// dùng chung cho mọi danh sách (đơn, phiếu kho…).
///
/// Chế độ chọn bật khi và chỉ khi có ít nhất một phần tử được chọn ([isActive]) — bỏ chọn
/// phần tử cuối là tự thoát, không có trạng thái "đang chọn mà rỗng".
class SelectionSet<K> {
  const SelectionSet() : _keys = const {};

  SelectionSet._(Set<K> keys) : _keys = Set.unmodifiable(keys);

  final Set<K> _keys;

  bool get isActive => _keys.isNotEmpty;
  int get count => _keys.length;
  Set<K> get keys => _keys;

  bool contains(K key) => _keys.contains(key);

  /// Bật/tắt một phần tử.
  SelectionSet<K> toggle(K key) => SelectionSet._(
    _keys.contains(key) ? ({..._keys}..remove(key)) : {..._keys, key},
  );

  /// Chọn thêm (không bỏ nếu đã chọn).
  SelectionSet<K> select(K key) =>
      _keys.contains(key) ? this : SelectionSet._({..._keys, key});

  /// Chọn hết [keys] (cộng vào phần đã chọn).
  SelectionSet<K> selectAll(Iterable<K> keys) =>
      SelectionSet._({..._keys, ...keys});

  /// Đã chọn đủ mọi phần tử trong [keys] (rỗng thì coi như chưa).
  bool containsAll(Iterable<K> keys) {
    var any = false;
    for (final k in keys) {
      any = true;
      if (!_keys.contains(k)) return false;
    }
    return any;
  }

  /// Chỉ giữ phần đã chọn còn nằm trong [keys] — VD sau khi tải lại danh sách.
  SelectionSet<K> retainAll(Iterable<K> keys) {
    final keep = keys.toSet();
    return SelectionSet._(_keys.where(keep.contains).toSet());
  }

  SelectionSet<K> clear() => SelectionSet<K>();
}
