import 'package:flutter/material.dart';

extension ThemUtil on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get textStyles => theme.textTheme;
  double get widths => MediaQuery.of(this).size.width;
  double get heights => MediaQuery.of(this).size.height;
}
