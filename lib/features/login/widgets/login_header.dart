import 'dart:math' as math;

import 'package:drHeals/core/design_system/brand_logo.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Tinted band with the logo, two decorative shapes and the welcome text.
class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  static const double _height = 250;
  static const double _logoTop = 40;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    // Keeps the logo clear of a tall status bar or notch.
    final extraTop = math.max(0.0, MediaQuery.paddingOf(context).top + AppSpacing.s2 - _logoTop);

    // Below 390 dp the circle moves off-screen instead of covering the logo.
    final circleLeft = math.max(240.0, MediaQuery.sizeOf(context).width - 150);

    return Container(
      clipBehavior: Clip.antiAlias,
      constraints: BoxConstraints(minHeight: _height + extraTop),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -40,
            left: circleLeft,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(color: colors.primary.withValues(alpha: 0.9), shape: BoxShape.circle),
            ),
          ),
          Positioned(
            top: 120,
            left: circleLeft - 44,
            child: Container(
              width: 84,
              height: 30,
              decoration: BoxDecoration(color: colors.accent, borderRadius: AppRadius.pillAll),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(AppSpacing.s6, _logoTop + extraTop, AppSpacing.s6, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BrandLogo.small(),
                const SizedBox(height: 93),
                Text(
                  'Welcome Back',
                  style: context.textStyles.headlineMedium?.copyWith(color: colors.onPrimaryContainer),
                ),
                Text(
                  'Login to continue',
                  style: context.textStyles.bodyLarge?.copyWith(
                    fontSize: 15,
                    height: 22 / 15,
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
