// Port từ shared/schemas/stock-count.schema.ts.

import 'package:json_annotation/json_annotation.dart';

part 'stock_count_schema.g.dart';

/// Chọn ở cấp **mặt hàng**, không phải biến thể.
@JsonEnum(alwaysCreate: true)
enum OpenStockCountInputItemKind { product, material }

/// Gửi `product` thì BE tự lấy mọi biến thể của mặt hàng đó đang có số dư trong sổ. Biến thể
/// chưa từng phát sinh giao dịch không vào phiên vì không có số sổ để đối chiếu.
@JsonSerializable(createFactory: false)
class OpenStockCountInputItem {
  const OpenStockCountInputItem({required this.itemKind, required this.itemId});

  final OpenStockCountInputItemKind itemKind;

  /// UUID.
  final String itemId;

  Map<String, dynamic> toJson() => _$OpenStockCountInputItemToJson(this);
}

/// Mở phiên kiểm kê trong khoảng ngày `from`–`to`; kỳ kế toán do BE suy từ tháng của `to`.
/// `items` bỏ trống là **kiểm cả kho**; có danh sách thì chỉ đếm (và chỉ khoá xuất nhập) đúng
/// những mặt hàng đó.
@JsonSerializable(createFactory: false)
class OpenStockCountInput {
  const OpenStockCountInput({required this.from, required this.to, this.items});

  /// Ngày `YYYY-MM-DD`.
  final String from;

  /// Ngày `YYYY-MM-DD`.
  final String to;
  final List<OpenStockCountInputItem>? items;

  Map<String, dynamic> toJson() => _$OpenStockCountInputToJson(this);
}
