import 'package:material_ui/material_ui.dart';

import '../../../data/models/order.dart';

/// Các trường giao hàng sửa được (khớp `UpdateOrderShippingInput`).
enum ShippingField {
  shipName('Người nhận', 255),
  shipPhone('Số điện thoại', 50, keyboard: TextInputType.phone),
  shipEmail('Email', 255, keyboard: TextInputType.emailAddress),
  shipAddress1('Địa chỉ', 500),
  shipAddress2('Địa chỉ (dòng 2)', 500),
  shipCity('Thành phố', 255),
  shipProvince('Tỉnh / Bang', 255),
  shipCountryCode('Mã quốc gia (VD US)', 2),
  note('Ghi chú đơn', 2000);

  const ShippingField(
    this.label,
    this.maxLength, {
    this.keyboard = TextInputType.text,
  });

  final String label;
  final int maxLength;
  final TextInputType keyboard;

  TextCapitalization get capitalization => switch (this) {
    ShippingField.shipEmail => TextCapitalization.none,
    ShippingField.shipCountryCode => TextCapitalization.characters,
    _ => TextCapitalization.words,
  };

  /// Lỗi của giá trị (đã cắt khoảng trắng) hoặc `null` khi hợp lệ. Bỏ trống luôn hợp lệ.
  String? validate(String raw) {
    final v = raw.trim();
    if (v.isEmpty) return null;
    if (v.length > maxLength) return 'Tối đa $maxLength ký tự';
    switch (this) {
      case ShippingField.shipEmail:
        return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)
            ? null
            : 'Email không hợp lệ';
      case ShippingField.shipCountryCode:
        return RegExp(r'^[A-Za-z]{2}$').hasMatch(v)
            ? null
            : 'Mã 2 chữ cái (ISO), VD US';
      default:
        return null;
    }
  }
}

/// Giá trị các trường giao hàng (chuỗi thô, chưa chuẩn hoá).
class ShippingFields {
  const ShippingFields(this.values);

  factory ShippingFields.of(OrderDetail o) => ShippingFields({
    ShippingField.shipName: o.shipName,
    ShippingField.shipPhone: o.shipPhone,
    ShippingField.shipEmail: o.shipEmail,
    ShippingField.shipAddress1: o.shipAddress1,
    ShippingField.shipAddress2: o.shipAddress2,
    ShippingField.shipCity: o.shipCity,
    ShippingField.shipProvince: o.shipProvince,
    ShippingField.shipCountryCode: o.shipCountryCode,
    ShippingField.note: o.note,
  });

  final Map<ShippingField, String?> values;

  /// Giá trị đã chuẩn hoá: cắt khoảng trắng, mã quốc gia viết hoa; rỗng = `''`.
  String normalized(ShippingField f) {
    final v = (values[f] ?? '').trim();
    return f == ShippingField.shipCountryCode ? v.toUpperCase() : v;
  }
}

/// Payload chỉ gồm trường **khác** bản gốc (so sau chuẩn hoá); xoá trắng một trường gửi `''`.
/// Không đổi gì → `null`.
UpdateOrderShippingInput? shippingDiff(
  ShippingFields original,
  ShippingFields current,
) {
  final changed = <ShippingField, String>{
    for (final f in ShippingField.values)
      if (original.normalized(f) != current.normalized(f))
        f: current.normalized(f),
  };
  if (changed.isEmpty) return null;
  return UpdateOrderShippingInput(
    shipName: changed[ShippingField.shipName],
    shipPhone: changed[ShippingField.shipPhone],
    shipEmail: changed[ShippingField.shipEmail],
    shipAddress1: changed[ShippingField.shipAddress1],
    shipAddress2: changed[ShippingField.shipAddress2],
    shipCity: changed[ShippingField.shipCity],
    shipProvince: changed[ShippingField.shipProvince],
    shipCountryCode: changed[ShippingField.shipCountryCode],
    note: changed[ShippingField.note],
  );
}
