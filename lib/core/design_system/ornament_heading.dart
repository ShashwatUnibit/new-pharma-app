import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Centred uppercase section title between two dashes and flourishes.
class OrnamentHeading extends StatelessWidget {
  const OrnamentHeading(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final color = context.appColors.onSurfaceVariant;
    final flare = Icon(Symbols.flare_rounded, size: 18, color: color);
    final dash = Container(width: 22, height: 2, color: color);
    return Semantics(
      header: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          children: [
            flare,
            const SizedBox(width: 10),
            dash,
            const SizedBox(width: 7),
            Text(
              title.toUpperCase(),
              style: context.textStyles.bodyMedium?.copyWith(
                fontSize: 13,
                height: 18 / 13,
                fontWeight: FontWeight.w500,
                letterSpacing: 1.4,
                color: color,
              ),
            ),
            const SizedBox(width: 7),
            dash,
            const SizedBox(width: 9),
            flare,
          ],
        ),
      ),
    );
  }
}
