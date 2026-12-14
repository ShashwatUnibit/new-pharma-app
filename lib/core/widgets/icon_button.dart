import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

class IconButtonWidget extends StatelessWidget {
  const IconButtonWidget({super.key, required this.text, required this.icon, required this.onPressed});

  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: context.colors.primaryContainer,
        elevation: 0,
        splashFactory: NoSplash.splashFactory,
        surfaceTintColor: Colors.transparent,
        overlayColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: context.colors.outlineVariant, width: 0.75),
        ),
      ),
      label: Text(text, style: context.textStyles.titleMedium),
      icon: Icon(icon, color: context.colors.onSurface),
    );
  }
}
