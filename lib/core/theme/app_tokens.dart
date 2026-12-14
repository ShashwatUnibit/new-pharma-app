import 'package:flutter/material.dart';

/// Spacing tokens (dp). Source: docs/ai/design-system/tokens.json `spacing`.
abstract final class AppSpacing {
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;
  static const double s8 = 32;
  static const double s10 = 40;

  /// Left/right padding of every screen.
  static const double screenPadding = 16;

  /// Vertical gap between Home blocks and checkout sections.
  static const double sectionGap = 24;
}

/// Corner radius tokens (dp).
abstract final class AppRadius {
  static const double xs = 6;
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 20;
  static const double xl = 28;
  static const double pill = 999;

  static const BorderRadius xsAll = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));

  /// Bottom-sheet top corners.
  static const BorderRadius sheetTop = BorderRadius.vertical(top: Radius.circular(xl));
}

/// Border width tokens (dp).
abstract final class AppBorder {
  /// Card borders and dividers (outline-variant).
  static const double hairline = 1;

  /// Text fields, outlined buttons, search bar.
  static const double control = 1.5;

  /// Focus ring width.
  static const double focus = 2;
}

/// Size tokens (dp).
abstract final class AppSizes {
  static const double iconS = 16;
  static const double iconM = 20;
  static const double iconL = 24;
  static const double iconXl = 32;

  /// Minimum touch target for every tappable element.
  static const double touchMin = 48;
  static const double buttonHeight = 52;
  static const double buttonHeightS = 36;
  static const double fieldHeight = 52;

  // Screen layout constants (DESIGN_HANDOFF 8.2).
  static const double appBarHeight = 60;
  static const double bottomNavHeight = 72;
  static const double cartBarHeight = 64;
  static const double dialogWidth = 328;
  static const double bottomSheetMaxHeightFactor = 0.9;
}

/// Motion durations.
abstract final class AppDurations {
  static const Duration tap = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration toast = Duration(milliseconds: 220);
  static const Duration sheet = Duration(milliseconds: 280);
  static const Duration page = Duration(milliseconds: 300);
  static const Duration shimmer = Duration(milliseconds: 1200);
}

/// Motion easing curves.
abstract final class AppEasing {
  static const Cubic standard = Cubic(0.2, 0, 0, 1);
  static const Cubic decelerate = Cubic(0.05, 0.7, 0.1, 1);
  static const Cubic accelerate = Cubic(0.3, 0, 0.8, 0.15);
}

/// Elevation tokens as box shadows, per brightness. Read with `context.appShadows`.
@immutable
class AppShadows {
  const AppShadows._({required this.s1, required this.s2, required this.s3, required this.s4});

  /// Resting cards on white.
  final List<BoxShadow> s1;

  /// Floating cart bar, raised back button, toast.
  final List<BoxShadow> s2;

  /// Sticky bottom bars (Add to Cart, Place Order).
  final List<BoxShadow> s3;

  /// Bottom sheets and dialogs.
  final List<BoxShadow> s4;

  static const AppShadows light = AppShadows._(
    s1: [BoxShadow(offset: Offset(0, 1), blurRadius: 2, color: Color(0x0F102826))],
    s2: [BoxShadow(offset: Offset(0, 4), blurRadius: 12, color: Color(0x14102826))],
    s3: [BoxShadow(offset: Offset(0, -4), blurRadius: 16, color: Color(0x14102826))],
    s4: [BoxShadow(offset: Offset(0, -8), blurRadius: 28, color: Color(0x24102826))],
  );

  static const AppShadows dark = AppShadows._(
    s1: [],
    s2: [BoxShadow(spreadRadius: 1, color: Color(0x0FFFFFFF))],
    s3: [BoxShadow(offset: Offset(0, -1), color: Color(0x14FFFFFF))],
    s4: [BoxShadow(offset: Offset(0, -1), color: Color(0x1AFFFFFF))],
  );

  static AppShadows of(Brightness brightness) => brightness == Brightness.dark ? dark : light;
}
