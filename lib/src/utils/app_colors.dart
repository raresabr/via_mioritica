// lib/src/utils/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  // Via Mioritica brand palette (client feedback): identity red, warm cream,
  // charcoal black, subtle gold. `green`/`sun` keep their legacy names but
  // now carry the primary (red) and accent (gold) brand colors.
  static const green = Color(0xFF8D1010); // identity red
  static const greenLight = Color(0xFFA63A3A);
  static const brown = Color(0xFF7A705A);
  static const cream = Color(0xFFF5EFE2);
  static const parchment = Color(0xFFE9DEC8); // sand
  static const night = Color(0xFF211D17);
  static const night800 = Color(0xFF2B261E);
  static const earth = Color(0xFF3F3929);
  static const sun = Color(0xFFC39A55);
  static const sun300 = Color(0xFFDDBE8A);
  static const sun600 = Color(0xFFA57C38);
  static const sky = Color(0xFF211D17);
  static const segmentRed = Color(0xFF8D1010);
  static const textDark = Color(0xFF211D17);
  static const textMuted = Color(0xFF7A705A);

  /// Alternating brand palette per segment/stage (Faza 9), in order:
  /// #8D1010 (red) / #211D17 (charcoal). Both are dark enough for
  /// white text on top (contrast) and dark enough to read as accents on
  /// light backgrounds (cards, legend swatches).
  static const List<Color> segmentPalette = [
    Color(0xFF8D1010),
    Color(0xFF211D17),
  ];

  /// Deterministic color for a stage/segment based on its `order` field
  /// (not array/JSON position), so coloring stays stable regardless of
  /// how stages.json is reordered.
  static Color colorForStageOrder(int order) =>
      segmentPalette[order % segmentPalette.length];

  /// Deterministic, colorblind-safe short text label per segment (Faza
  /// 19), e.g. `E1`, `E2`, ... — used everywhere `colorForStageOrder` is
  /// used, so segments stay distinguishable even for users who can't
  /// reliably tell #870203 (dark red) apart from #000000 (black) by hue
  /// alone. `E` = "Etapa" (Romanian for "Stage").
  static String shortCodeForStageOrder(int order) => 'E${order + 1}';
}
