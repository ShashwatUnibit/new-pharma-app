import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Clarivance One mark and wordmark.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key}) : _markSize = 44, _iconSize = 34, _fontSize = null, _letterSpacing = -0.5;

  /// Header size: 32 dp mark.
  const BrandLogo.small({super.key}) : _markSize = 32, _iconSize = 24, _fontSize = 18, _letterSpacing = -0.5;

  final double _markSize;
  final double _iconSize;
  final double? _fontSize;
  final double _letterSpacing;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Semantics(
      label: 'Clarivance One',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _markSize,
            height: _markSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: colors.primary, borderRadius: AppRadius.mdAll),
            child: Icon(Symbols.add_rounded, size: _iconSize, weight: 600, color: colors.onPrimary),
          ),
          const SizedBox(width: 10),
          Text.rich(
            TextSpan(
              text: 'Clarivance ',
              children: [
                TextSpan(
                  text: 'One',
                  style: TextStyle(color: colors.primary),
                ),
              ],
            ),
            // A logo, not text: it keeps its size at larger font settings.
            textScaler: TextScaler.noScaling,
            style: context.textStyles.displaySmall?.copyWith(fontSize: _fontSize, letterSpacing: _letterSpacing),
          ),
        ],
      ),
    );
  }
}
