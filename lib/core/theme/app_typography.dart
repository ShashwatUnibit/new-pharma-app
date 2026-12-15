import 'package:flutter/material.dart';

/// Clarivance One type scale (Lexend). Source: docs/ai/design-system/tokens.json `type`.
///
/// Colours are left unset so the theme applies `on-surface`; set colour at the call site
/// only when the token calls for another role.
abstract final class AppTypography {
  static const String fontFamily = 'Lexend';

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static TextStyle _style(double size, double lineHeight, FontWeight weight, [double letterSpacing = 0]) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      leadingDistribution: TextLeadingDistribution.even,
    );
  }

  static final TextTheme textTheme = TextTheme(
    displayLarge: _style(40, 48, FontWeight.w700, -0.5),
    displayMedium: _style(34, 40, FontWeight.w700, -0.4),
    displaySmall: _style(28, 34, FontWeight.w700, -0.3),
    headlineLarge: _style(26, 32, FontWeight.w700, -0.2),
    headlineMedium: _style(22, 28, FontWeight.w700),
    headlineSmall: _style(20, 26, FontWeight.w600),
    titleLarge: _style(18, 24, FontWeight.w600),
    titleMedium: _style(16, 22, FontWeight.w600),
    titleSmall: _style(14, 20, FontWeight.w600),
    bodyLarge: _style(16, 24, FontWeight.w400),
    bodyMedium: _style(14, 20, FontWeight.w400),
    bodySmall: _style(12, 16, FontWeight.w400),
    labelLarge: _style(14, 20, FontWeight.w600, 0.1),
    labelMedium: _style(12, 16, FontWeight.w500, 0.2),
    labelSmall: _style(11, 14, FontWeight.w600, 0.4),
  );

  /// Selling price on Product Details and sticky bars.
  static final TextStyle priceLarge = _style(22, 28, FontWeight.w700).copyWith(fontFeatures: _tabular);

  /// Selling price on cards.
  static final TextStyle priceMedium = _style(16, 20, FontWeight.w700).copyWith(fontFeatures: _tabular);

  /// Struck MRP. Pair with `on-surface-variant`.
  static final TextStyle priceStrike = _style(
    13,
    18,
    FontWeight.w500,
  ).copyWith(fontFeatures: _tabular, decoration: TextDecoration.lineThrough);

  /// Button label (Button component: 15/20 w600).
  static final TextStyle button = _style(15, 20, FontWeight.w600, 0.1);
}
