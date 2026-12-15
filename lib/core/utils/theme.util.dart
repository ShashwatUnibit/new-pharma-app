import 'package:drHeals/core/theme/app_colors.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

extension ThemUtil on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get textStyles => theme.textTheme;
  AppColors get appColors => theme.extension<AppColors>() ?? AppColors.light;
  AppShadows get appShadows => AppShadows.of(theme.brightness);
  /// System bars for screens without an app bar: transparent on top, `surface` at the bottom.
  SystemUiOverlayStyle get plainSystemBars {
    final iconBrightness = theme.brightness == Brightness.dark ? Brightness.light : Brightness.dark;
    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: theme.brightness,
      statusBarIconBrightness: iconBrightness,
      systemNavigationBarColor: appColors.surface,
      systemNavigationBarIconBrightness: iconBrightness,
    );
  }

  double get widths => MediaQuery.of(this).size.width;
  double get heights => MediaQuery.of(this).size.height;
}
