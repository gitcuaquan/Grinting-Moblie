import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/shimmer.dart';

/// Tên gọi trong lời chào: tên riêng theo kiểu Việt = **từ cuối** của họ tên
/// ("Trần Minh Quân" → "Quân"). Khoảng trắng thừa bị bỏ; họ tên rỗng → `null`.
String? greetingName(String fullName) {
  final parts = fullName.trim().split(RegExp(r'\s+'));
  final last = parts.last;
  return last.isEmpty ? null : last;
}

/// Tiêu đề header của Trang chủ: "Xin chào, Quân".
///
/// [fullName] `null` = chưa tải xong hồ sơ → shimmer chỗ tên. Tải lỗi ([failed]) thì chỉ
/// "Xin chào".
class HomeGreeting extends StatelessWidget {
  const HomeGreeting({super.key, required this.fullName, this.failed = false});

  final String? fullName;
  final bool failed;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium
        ?.copyWith(fontWeight: FontWeight.w700);
    final name = fullName == null ? null : greetingName(fullName!);

    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(name == null ? 'Xin chào' : 'Xin chào, ', style: style),
          if (name != null)
            Flexible(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style,
              ),
            )
          else if (fullName == null && !failed) ...[
            const SizedBox(width: 6),
            const Shimmer(child: SkeletonBox(width: 72, height: 14)),
          ],
        ],
      ),
    );
  }
}
