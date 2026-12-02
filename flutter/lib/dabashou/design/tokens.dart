import 'package:flutter/widgets.dart';

/// Spacing scale. Layout gaps and paddings in Dabashou UI come from here.
abstract final class DbsSpace {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

abstract final class DbsRadius {
  static const double sm = 4;
  static const double md = 6;
  static const double lg = 10;
  static const double full = 999;
}

abstract final class DbsFontSize {
  static const double caption = 11;
  static const double small = 12;
  static const double body = 13;
  static const double bodyLarge = 14;
  static const double title = 16;
  static const double heading = 20;
  static const double display = 28;
}

abstract final class DbsDuration {
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration base = Duration(milliseconds: 200);
  static const Duration slow = Duration(milliseconds: 320);
}

/// Text styles without color; take the color from [DbsColors] at the call site.
abstract final class DbsText {
  // The platform default font has no CJK glyphs on Windows; name the system CJK faces
  // so Chinese text does not fall back to a mismatched font.
  static const List<String> _fallback = ['PingFang SC', 'Microsoft YaHei UI'];

  static const TextStyle caption = TextStyle(
    fontSize: DbsFontSize.caption,
    height: 16 / 11,
    fontWeight: FontWeight.w400,
    fontFamilyFallback: _fallback,
  );
  static const TextStyle small = TextStyle(
    fontSize: DbsFontSize.small,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    fontFamilyFallback: _fallback,
  );
  static const TextStyle body = TextStyle(
    fontSize: DbsFontSize.body,
    height: 20 / 13,
    fontWeight: FontWeight.w400,
    fontFamilyFallback: _fallback,
  );
  static const TextStyle bodyStrong = TextStyle(
    fontSize: DbsFontSize.body,
    height: 20 / 13,
    fontWeight: FontWeight.w600,
    fontFamilyFallback: _fallback,
  );
  static const TextStyle bodyLarge = TextStyle(
    fontSize: DbsFontSize.bodyLarge,
    height: 22 / 14,
    fontWeight: FontWeight.w400,
    fontFamilyFallback: _fallback,
  );
  static const TextStyle title = TextStyle(
    fontSize: DbsFontSize.title,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    fontFamilyFallback: _fallback,
  );
  static const TextStyle heading = TextStyle(
    fontSize: DbsFontSize.heading,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    fontFamilyFallback: _fallback,
  );
  static const TextStyle display = TextStyle(
    fontSize: DbsFontSize.display,
    height: 36 / 28,
    fontWeight: FontWeight.w600,
    fontFamilyFallback: _fallback,
  );
}
