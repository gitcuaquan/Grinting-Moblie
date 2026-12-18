import 'package:material_ui/material_ui.dart';

import '../order_status.dart';

/// Trạng thái đơn/dòng: chấm màu theo giai đoạn + chữ cùng màu, cao đúng một dòng chữ.
class OrderStatusText extends StatelessWidget {
  const OrderStatusText({super.key, required this.status, this.style});

  final String status;

  /// Ghi đè cỡ chữ; mặc định `labelMedium`.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final color = orderStatusStage(status).color;
    // Chữ pha thêm đen để đọc rõ trên nền trắng; chấm giữ màu gốc để nhận giai đoạn nhanh.
    final textColor = Color.lerp(color, Colors.black, 0.3)!;
    final base = style ?? Theme.of(context).textTheme.labelMedium;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          orderStatusLabel(status),
          style: base?.copyWith(color: textColor, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

/// Nhãn trễ SLA, màu theo mức. Không trễ (`slaLevel` 0/null) thì không vẽ gì.
class SlaTag extends StatelessWidget {
  const SlaTag({super.key, required this.slaLevel, this.lateItems});

  final int? slaLevel;
  final int? lateItems;

  @override
  Widget build(BuildContext context) {
    final color = slaLevelColor(slaLevel);
    if (color == null) return const SizedBox.shrink();
    final count = lateItems ?? 0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule_rounded, size: 13, color: color),
        const SizedBox(width: 2),
        Text(
          count > 0 ? 'Trễ $count' : 'Trễ',
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
