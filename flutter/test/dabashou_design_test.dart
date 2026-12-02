import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hbb/dabashou/design/design.dart';
import 'package:flutter_test/flutter_test.dart';

// WCAG 2.x contrast ratio, 1 (none) to 21 (black on white).
double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
}

void main() {
  for (final entry in {
    'light': DbsColors.light,
    'dark': DbsColors.dark,
  }.entries) {
    final c = entry.value;

    test('${entry.key} text is readable on canvas and surface', () {
      for (final background in [c.canvas, c.surface, c.surfaceHover]) {
        expect(contrast(c.textPrimary, background), greaterThanOrEqualTo(4.5));
        expect(
            contrast(c.textSecondary, background), greaterThanOrEqualTo(4.5));
      }
    });

    test('${entry.key} accent is readable in both directions', () {
      expect(contrast(c.onAccent, c.accent), greaterThanOrEqualTo(4.5));
      expect(contrast(c.accent, c.surface), greaterThanOrEqualTo(4.5));
    });

    test('${entry.key} status colors are readable on surface', () {
      for (final status in [c.success, c.warning, c.danger]) {
        expect(contrast(status, c.surface), greaterThanOrEqualTo(4.5));
      }
    });
  }

  testWidgets('dbsColors follows the theme brightness without registration',
      (tester) async {
    late DbsColors seen;
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(brightness: Brightness.dark),
      home: Builder(builder: (context) {
        seen = context.dbsColors;
        return const SizedBox();
      }),
    ));
    expect(seen, same(DbsColors.dark));
  });

  testWidgets('dbsColors prefers the registered extension', (tester) async {
    final custom = DbsColors.light.copyWith(accent: const Color(0xFF112233));
    late DbsColors seen;
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(extensions: [custom]),
      home: Builder(builder: (context) {
        seen = context.dbsColors;
        return const SizedBox();
      }),
    ));
    expect(seen.accent, const Color(0xFF112233));
  });
}
