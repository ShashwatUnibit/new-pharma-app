import 'package:drHeals/core/theme/app_colors.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';

extension ThemUtil on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get textStyles => theme.textTheme;
  AppColors get appColors => theme.extension<AppColors>() ?? AppColors.light;
  AppShadows get appShadows => AppShadows.of(theme.brightness);
  double get widths => MediaQuery.of(this).size.width;
  double get heights => MediaQuery.of(this).size.height;
}
