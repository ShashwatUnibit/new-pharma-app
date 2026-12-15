import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// One onboarding slide: illustration, title and subtitle.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: ExcludeSemantics(child: _Illustration(icon: icon)),
              ),
            ),
          ),
          Text(title, textAlign: TextAlign.center, style: text.headlineMedium),
          const SizedBox(height: 10),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(fontSize: 15, height: 22 / 15, color: context.appColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  const _Illustration({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return SizedBox.square(
      dimension: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(color: colors.primaryContainer, shape: BoxShape.circle),
            ),
          ),
          Container(
            width: 120,
            height: 120,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(44), boxShadow: context.appShadows.s2),
            child: Icon(icon, size: 50, color: colors.primary),
          ),
          Positioned(
            top: 30,
            right: 8,
            child: Container(
              width: 65,
              height: 25,
              decoration: BoxDecoration(color: colors.accent, borderRadius: AppRadius.pillAll),
            ),
          ),
          Positioned(
            left: 4,
            bottom: 36,
            child: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(color: colors.secondary, shape: BoxShape.circle),
            ),
          ),
        ],
      ),
    );
  }
}
