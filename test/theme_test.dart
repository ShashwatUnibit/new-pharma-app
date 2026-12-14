import 'package:drHeals/core/theme/app_colors.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('light and dark themes expose Lagoon tokens', () {
    expect(AppTheme.lightTheme.colorScheme.primary, const Color(0xFF00747C));
    expect(AppTheme.darkTheme.colorScheme.primary, const Color(0xFF5ED3CC));
    expect(AppTheme.lightTheme.extension<AppColors>(), AppColors.light);
    expect(AppTheme.darkTheme.extension<AppColors>(), AppColors.dark);
    expect(AppTheme.lightTheme.textTheme.titleLarge?.fontFamily, 'Lexend');
  });
}
