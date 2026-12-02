import 'package:flutter/material.dart';

/// Semantic colors of Dabashou UI, one set per brightness.
///
/// Registered on both app themes, so widgets read it with `context.dbsColors`.
@immutable
class DbsColors extends ThemeExtension<DbsColors> {
  const DbsColors({
    required this.canvas,
    required this.surface,
    required this.surfaceHover,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.accent,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.danger,
  });

  /// Window background.
  final Color canvas;

  /// Cards, panels, inputs.
  final Color surface;
  final Color surfaceHover;
  final Color border;
  final Color borderStrong;
  final Color textPrimary;
  final Color textSecondary;

  /// Placeholders and disabled text only; too faint for content.
  final Color textTertiary;
  final Color accent;

  /// Text and icons drawn on [accent].
  final Color onAccent;
  final Color success;
  final Color warning;
  final Color danger;

  static const light = DbsColors(
    canvas: Color(0xFFF7F7F8),
    surface: Color(0xFFFFFFFF),
    surfaceHover: Color(0xFFF0F0F2),
    border: Color(0xFFE4E4E7),
    borderStrong: Color(0xFFD0D0D6),
    textPrimary: Color(0xFF18181B),
    textSecondary: Color(0xFF5F5F6B),
    textTertiary: Color(0xFF8E8E99),
    accent: Color(0xFF4F5BD5),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF177F45),
    warning: Color(0xFFB45F06),
    danger: Color(0xFFCF2F3A),
  );

  static const dark = DbsColors(
    canvas: Color(0xFF111113),
    surface: Color(0xFF1A1A1E),
    surfaceHover: Color(0xFF242429),
    border: Color(0xFF2C2C33),
    borderStrong: Color(0xFF3A3A43),
    textPrimary: Color(0xFFEDEDF0),
    textSecondary: Color(0xFFA1A1AC),
    textTertiary: Color(0xFF6E6E7A),
    accent: Color(0xFF7C85F2),
    onAccent: Color(0xFF0F1020),
    success: Color(0xFF3CCB7F),
    warning: Color(0xFFF0A93B),
    danger: Color(0xFFF2616B),
  );

  @override
  DbsColors copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceHover,
    Color? border,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? accent,
    Color? onAccent,
    Color? success,
    Color? warning,
    Color? danger,
  }) {
    return DbsColors(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceHover: surfaceHover ?? this.surfaceHover,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
    );
  }

  @override
  DbsColors lerp(ThemeExtension<DbsColors>? other, double t) {
    if (other is! DbsColors) {
      return this;
    }
    return DbsColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceHover: Color.lerp(surfaceHover, other.surfaceHover, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

extension DbsColorsContext on BuildContext {
  DbsColors get dbsColors {
    final theme = Theme.of(this);
    return theme.extension<DbsColors>() ??
        (theme.brightness == Brightness.dark
            ? DbsColors.dark
            : DbsColors.light);
  }
}
