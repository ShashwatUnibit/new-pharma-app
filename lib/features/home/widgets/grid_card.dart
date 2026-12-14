import 'package:flutter/material.dart';

import '../../../core/utils/theme.util.dart';

class GridCard extends StatelessWidget {
  const GridCard({super.key, required this.shortcut});

  final HomeShortcut shortcut;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: shortcut.onTap,
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: shortcut.cardColor,
              border: shortcut.isEmergency ? Border.all(color: Color(0xFFFFC9C9), width: 1) : null,
              boxShadow: [BoxShadow(color: context.colors.shadow, blurRadius: 4, offset: Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: shortcut.iconCardColor,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(color: context.colors.shadow, blurRadius: 3, offset: Offset(0, 1))],
                  ),
                  child: Image.asset(shortcut.iconImage, color: shortcut.iconColor, width: 24, height: 24),
                ),
                const SizedBox(height: 12),
                Text(
                  shortcut.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodyMedium?.copyWith(color: shortcut.isEmergency ? context.colors.error : null, fontWeight: FontWeight.w600),
                ),
                Text(
                  shortcut.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.titleSmall?.copyWith(color: shortcut.isEmergency ? context.colors.error : null),
                ),
              ],
            ),
          ),
          if (shortcut.isEmergency)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              margin: EdgeInsets.only(top: 8, right: 8),
              decoration: BoxDecoration(color: context.colors.primary, borderRadius: BorderRadius.circular(12)),
              child: Text(
                "Bangalore Only",
                style: context.textStyles.titleSmall?.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.white),
              ),
            )
          else if (shortcut.badgeText != null && shortcut.badgeText!.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              margin: const EdgeInsets.only(top: 8, right: 8),
              decoration: BoxDecoration(color: shortcut.badgeColor ?? context.colors.error, borderRadius: BorderRadius.circular(12)),
              child: Text(
                shortcut.badgeText!,
                style: context.textStyles.titleSmall?.copyWith(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}

class HomeShortcut {
  const HomeShortcut({
    required this.onTap,
    required this.title,
    required this.subtitle,
    required this.iconImage,
    required this.iconColor,
    required this.cardColor,
    this.isEmergency = false,
    required this.iconCardColor,
    this.badgeText,
    this.badgeColor,
  });

  final VoidCallback onTap;
  final String title;
  final String subtitle;
  final String iconImage;
  final Color iconColor;
  final Color cardColor;
  final Color iconCardColor;
  final bool isEmergency;
  final String? badgeText;
  final Color? badgeColor;
}
