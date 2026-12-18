/// Thời gian tương đối kiểu "2 giờ trước". Quá 7 ngày thì hiện ngày `dd/MM/yyyy`.
///
/// Mốc trong tương lai (lệch đồng hồ máy) coi như "vừa xong".
String relativeTime(DateTime time, {required DateTime now}) {
  final diff = now.difference(time);
  if (diff.inSeconds < 60) return 'vừa xong';
  if (diff.inMinutes < 60) return '${diff.inMinutes} phút trước';
  if (diff.inHours < 24) return '${diff.inHours} giờ trước';
  if (diff.inDays <= 7) return '${diff.inDays} ngày trước';

  final local = time.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(local.day)}/${two(local.month)}/${local.year}';
}

/// Như [relativeTime] nhưng nhận chuỗi ISO từ API; chuỗi hỏng trả rỗng.
String relativeTimeFromIso(String iso, {required DateTime now}) {
  final time = DateTime.tryParse(iso);
  return time == null ? '' : relativeTime(time, now: now);
}
