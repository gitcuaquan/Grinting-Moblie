import 'package:material_ui/material_ui.dart';

/// Theme chung của app. Màu chủ đạo là đen.
abstract final class AppTheme {
  static const Color primary = Colors.black;
  static const Color surface = Colors.white;

  /// Icon/chữ ở trạng thái không chọn.
  static const Color muted = Color(0xFF9E9E9E);

  /// Font toàn app, khai ở `pubspec.yaml` (nhúng sẵn, không tải qua mạng).
  static const String fontFamily = 'BeVietnamPro';

  /// Viền nhạt mặc định (ô nhập, ô chọn, nút viền).
  static const Color border = Color(0xFFE0E0E0);

  // Bo góc toàn app: góc gọn, vuông vức. Dùng các hằng này, không gõ số tay.

  /// Badge, nhãn nhỏ.
  static const double radiusXs = 4;

  /// Mặc định: ô nhập, nút, chip, ô trong danh sách chọn.
  static const double radius = 6;

  /// Khối lớn: thẻ trong drawer, mép trên bottom sheet, dialog.
  static const double radiusLg = 8;

  static BorderRadius get borderRadiusXs => BorderRadius.circular(radiusXs);
  static BorderRadius get borderRadius => BorderRadius.circular(radius);
  static BorderRadius get borderRadiusLg => BorderRadius.circular(radiusLg);

  static ThemeData get light {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: primary,
          dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
        ).copyWith(
          primary: primary,
          onPrimary: Colors.white,
          surface: surface,
          onSurface: primary,
        );
    final shape = RoundedRectangleBorder(borderRadius: borderRadius);

    final base = ThemeData(
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      // Header trắng, tách khỏi body bằng bóng đổ thay vì đổi màu.
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        foregroundColor: primary,
        centerTitle: false,
        elevation: 3,
        // Giữ nguyên bóng khi cuộn, và tắt lớp phủ màu M3 để nền luôn trắng.
        scrolledUnderElevation: 3,
        shadowColor: Color(0x33000000),
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(borderRadius: borderRadius),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFF424242),
          shape: shape,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(shape: shape),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(shape: shape),
      ),
      chipTheme: ChipThemeData(shape: shape),
      // Mặc định M3 bo 16–28px: kéo về cùng thang với phần còn lại.
      bottomSheetTheme: const BottomSheetThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusLg)),
        ),
      ),
      drawerTheme: const DrawerThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            right: Radius.circular(radiusLg),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: borderRadiusLg),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: shape,
      ),
    );

    // textTheme của ThemeData chưa có fontSize (Flutter gắn cỡ chữ sau, ở Theme.of), mà
    // apply(fontSizeDelta) đòi fontSize có sẵn: gắn bộ cỡ chuẩn M3 trước rồi mới trừ.
    TextTheme shrink(TextTheme theme) => Typography.englishLike2021
        .merge(theme)
        .apply(fontFamily: fontFamily, fontSizeDelta: fontSizeDelta);

    return base.copyWith(
      textTheme: shrink(base.textTheme),
      primaryTextTheme: shrink(base.primaryTextTheme),
    );
  }

  /// Cỡ chữ toàn app nhỏ hơn mặc định của Material bấy nhiêu px.
  static const double fontSizeDelta = -2;
}
