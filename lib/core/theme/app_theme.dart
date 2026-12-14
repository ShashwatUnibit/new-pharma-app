import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_tokens.dart';
import 'app_typography.dart';

/// App themes built from the Clarivance One tokens.
///
/// The static colour constants above `lightTheme` are the pre-redesign palette, still used by
/// screens that have not been rebuilt yet. New code must use `context.appColors` instead.
class AppTheme {
  static const List<Color> categoryBackgrounds = [
    Color(0xFFF5F3FF), // Light Purple
    Color(0xFFECFDF5), // Light Green
    Color(0xFFFFF1F2), // Light Pink/Red
    Color(0xFFF0F9FF), // Light Blue
    Color(0xFFFEFCE8), // Light Yellow
    Color(0xFFFFF7ED), // Light Orange
    Color(0xFFFDF4FF), // Light Magenta
    Color(0xFFF0FDF4), // Emerald
  ];

  static const List<Color> promoBannerGradient = [Color(0xFF00C6FF), Color(0xFF0072FF), Color(0xFF00008B)];

  static const Color ratingColor = Color(0xFF007EFD);
  static const Color rxColor = Color(0xFF003F9C);
  static const Color rxBackgroundColor = Color(0xFFFFF3E0);
  static const Color successColor = Color(0xFF2E7D32);
  static const Color neutralGrey = Color(0xFFF3F4F6);

  static final ThemeData lightTheme = _build(AppColors.light, Brightness.light);
  static final ThemeData darkTheme = _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      primaryContainer: c.primaryContainer,
      onPrimaryContainer: c.onPrimaryContainer,
      secondary: c.secondary,
      onSecondary: c.onSecondary,
      secondaryContainer: c.primaryContainer,
      onSecondaryContainer: c.onPrimaryContainer,
      tertiary: c.accent,
      onTertiary: c.onAccent,
      tertiaryContainer: c.accentContainer,
      onTertiaryContainer: c.onAccentContainer,
      error: c.error,
      onError: c.onError,
      errorContainer: c.errorContainer,
      onErrorContainer: c.onErrorContainer,
      surface: c.surface,
      onSurface: c.onSurface,
      onSurfaceVariant: c.onSurfaceVariant,
      surfaceContainerLowest: c.surfaceContainerLowest,
      surfaceContainerLow: c.surfaceContainerLow,
      surfaceContainer: c.surfaceContainer,
      surfaceContainerHigh: c.surfaceContainerHigh,
      surfaceContainerHighest: c.surfaceContainerHighest,
      outline: c.outline,
      outlineVariant: c.outlineVariant,
      inverseSurface: c.onSurface,
      onInverseSurface: c.surface,
      inversePrimary: brightness == Brightness.light ? AppColors.dark.primary : AppColors.light.primary,
      scrim: c.scrim,
      shadow: const Color(0xFF102826),
      surfaceTint: Colors.transparent,
    );
    final text = AppTypography.textTheme.apply(bodyColor: c.onSurface, displayColor: c.onSurface);

    const buttonSize = Size(AppSizes.touchMin, AppSizes.buttonHeight);
    const buttonPadding = EdgeInsets.symmetric(horizontal: AppSpacing.s5);
    const buttonShape = RoundedRectangleBorder(borderRadius: AppRadius.mdAll);
    final filledStyle = FilledButton.styleFrom(
      backgroundColor: c.primary,
      foregroundColor: c.onPrimary,
      disabledBackgroundColor: c.surfaceContainerHighest,
      disabledForegroundColor: c.onSurfaceVariant,
      minimumSize: buttonSize,
      padding: buttonPadding,
      shape: buttonShape,
      textStyle: AppTypography.button,
      elevation: 0,
    );

    OutlineInputBorder fieldBorder(Color color, double width) => OutlineInputBorder(
      borderRadius: AppRadius.smAll,
      borderSide: BorderSide(color: color, width: width),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: AppTypography.fontFamily,
      textTheme: text,
      scaffoldBackgroundColor: c.surface,
      canvasColor: c.surface,
      dividerColor: c.outlineVariant,
      splashFactory: InkSparkle.splashFactory,
      extensions: [c],
      appBarTheme: AppBarTheme(
        toolbarHeight: AppSizes.appBarHeight,
        backgroundColor: c.surface,
        foregroundColor: c.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
        iconTheme: IconThemeData(color: c.onSurface, size: AppSizes.iconL),
      ),
      iconTheme: IconThemeData(color: c.onSurface, size: AppSizes.iconL),
      filledButtonTheme: FilledButtonThemeData(style: filledStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(style: filledStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.primary,
          disabledForegroundColor: c.onSurfaceVariant,
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: buttonShape,
          side: BorderSide(color: c.primary, width: AppBorder.control),
          textStyle: AppTypography.button,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.primary,
          minimumSize: const Size(AppSizes.touchMin, 40),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3),
          shape: buttonShape,
          textStyle: AppTypography.button,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: 14),
        hintStyle: text.bodyLarge?.copyWith(color: c.onSurfaceVariant),
        helperStyle: text.bodySmall?.copyWith(color: c.onSurfaceVariant),
        errorStyle: text.bodySmall?.copyWith(color: c.error),
        prefixIconColor: c.onSurfaceVariant,
        suffixIconColor: c.onSurfaceVariant,
        border: fieldBorder(c.outline, AppBorder.control),
        enabledBorder: fieldBorder(c.outline, AppBorder.control),
        focusedBorder: fieldBorder(c.primary, AppBorder.focus),
        errorBorder: fieldBorder(c.error, AppBorder.focus),
        focusedErrorBorder: fieldBorder(c.error, AppBorder.focus),
        disabledBorder: fieldBorder(c.outlineVariant, AppBorder.control),
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: c.outlineVariant, width: AppBorder.hairline),
        ),
      ),
      dividerTheme: DividerThemeData(color: c.outlineVariant, thickness: AppBorder.hairline, space: AppBorder.hairline),
      chipTheme: ChipThemeData(
        backgroundColor: c.surface,
        selectedColor: c.primary,
        labelStyle: text.labelLarge?.copyWith(fontSize: 13, fontWeight: FontWeight.w500),
        secondaryLabelStyle: text.labelLarge?.copyWith(fontSize: 13, fontWeight: FontWeight.w500, color: c.onPrimary),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s1),
        shape: StadiumBorder(side: BorderSide(color: c.outlineVariant, width: AppBorder.hairline)),
        checkmarkColor: c.onPrimary,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: c.primary,
        unselectedLabelColor: c.onSurfaceVariant,
        labelStyle: text.labelLarge,
        unselectedLabelStyle: text.labelLarge,
        indicatorColor: c.primary,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: c.outlineVariant,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: AppSizes.bottomNavHeight,
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: c.primaryContainer,
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelMedium?.copyWith(
            color: states.contains(WidgetState.selected) ? c.onSurface : c.onSurfaceVariant,
            fontWeight: states.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: c.scrim,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetTop),
        showDragHandle: true,
        dragHandleColor: c.outlineVariant,
        dragHandleSize: const Size(36, 4),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        barrierColor: c.scrim,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
        insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
        titleTextStyle: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        contentTextStyle: text.bodyMedium?.copyWith(color: c.onSurfaceVariant),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.onSurface,
        contentTextStyle: text.bodyMedium?.copyWith(color: c.surface),
        actionTextColor: c.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
        insetPadding: const EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s3),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.primary,
        linearTrackColor: c.surfaceContainer,
        circularTrackColor: Colors.transparent,
      ),
    );
  }
}
