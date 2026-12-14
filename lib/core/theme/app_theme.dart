import 'package:flutter/material.dart';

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

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      surface: Color(0xFFF9FAFB),
      primary: Color(0xFF154C9F),
      primaryContainer: Color(0xFFFFFFFF),
      onPrimary: Color(0xFFFFFFFF),
      onSurface: Color(0xFF1E2939),
      secondary: Color(0xFF003F9C),
      secondaryFixed: Color(0xFF007EFD),
      secondaryContainer: Color(0xFF0072FF),
      onSurfaceVariant: Color(0xFF6A7282),
      onInverseSurface: Color(0xFF4A5565),
      outline: Color(0xFFD1D5DC),
      outlineVariant: Color(0xFFE5E7EB),
      scrim: Color(0xFF00C950),
      surfaceContainer: Color(0xFFD1D5DC),
      error: Color(0xFFFB2C36),
      shadow: Color(0x20000000),
    ),
    textTheme: TextTheme(
      titleSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF6A7282)),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF1E2939)),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Color(0xFF1E2939)),
    ),
    timePickerTheme: TimePickerThemeData(
      backgroundColor: Color(0xFFF9FAFB),
      hourMinuteTextColor: Color(0xFF01C9AC),
      hourMinuteColor: Color(0xFFE5E7EB),
      dialHandColor: Color(0xFF01C9AC),
      dialBackgroundColor: Color(0xFFFFFFFF),
      entryModeIconColor: Color(0xFF01C9AC),
      dayPeriodColor: Color(0xFF1E2939),
      dayPeriodTextColor: Color(0xFF01C9AC),
    ),
  );
}
