/// Đuôi email hay dùng, gợi ý theo thứ tự này.
const commonEmailDomains = [
  'gmail.com',
  'outlook.com',
  'hotmail.com',
  'yahoo.com',
  'icloud.com',
];

/// Gợi ý email đầy đủ từ phần đang gõ: `abc` → `abc@gmail.com`…, `abc@g` → `abc@gmail.com`.
///
/// Không gợi ý khi chưa có phần tên, khi có hơn một `@`, hoặc khi đuôi đã gõ trọn (gợi ý lại
/// chính nó là thừa). Đuôi so khớp không phân biệt hoa thường; phần tên giữ nguyên như gõ.
List<String> emailSuggestions(
  String input, {
  List<String> domains = commonEmailDomains,
  int limit = 5,
}) {
  final text = input.trim();
  final at = text.indexOf('@');
  if (text.isEmpty || at == 0 || text.indexOf('@', at + 1) != -1) {
    return const [];
  }

  final local = at == -1 ? text : text.substring(0, at);
  final typedDomain = at == -1 ? '' : text.substring(at + 1).toLowerCase();

  return domains
      .where(
        (domain) => domain.startsWith(typedDomain) && domain != typedDomain,
      )
      .take(limit)
      .map((domain) => '$local@$domain')
      .toList();
}
