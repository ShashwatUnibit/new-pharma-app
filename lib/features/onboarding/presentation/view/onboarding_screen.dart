import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/theme/app_typography.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/onboarding/presentation/widgets/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Four intro slides shown on the first launch; Skip and Get Started lead to Login.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<OnboardingPage> _pages = [
    OnboardingPage(
      icon: Symbols.verified_rounded,
      title: 'Trusted Medicines',
      subtitle: 'Access to 100% genuine medicines from verified pharmacies',
    ),
    OnboardingPage(
      icon: Symbols.shield_lock_rounded,
      title: 'Safe & Secure',
      subtitle: 'Your health data is protected with medical-grade security',
    ),
    OnboardingPage(
      icon: Symbols.two_wheeler_rounded,
      title: 'Fast Delivery',
      subtitle: 'Get your medicines delivered to your doorstep quickly',
    ),
    OnboardingPage(
      icon: Symbols.support_agent_rounded,
      title: '24/7 Available',
      subtitle: 'Order anytime, anywhere. We’re always here for you',
    ),
  ];

  final PageController _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() => context.goNamed(AppRoutes.login);

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(duration: AppDurations.page, curve: AppEasing.standard);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.plainSystemBars,
      child: Scaffold(
        backgroundColor: colors.surface,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                height: 56,
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.only(right: AppSpacing.s2),
                child: _isLast
                    ? null
                    : TextButton(
                        onPressed: _finish,
                        style: TextButton.styleFrom(
                          foregroundColor: colors.primary,
                          textStyle: AppTypography.button,
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3),
                          minimumSize: const Size(AppSizes.touchMin, AppSizes.touchMin),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text('Skip'),
                      ),
              ),
              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (index) => setState(() => _index = index),
                  children: _pages,
                ),
              ),
              const SizedBox(height: 25),
              _PageDots(count: _pages.length, index: _index),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding, vertical: AppSpacing.s6),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(onPressed: _next, child: Text(_isLast ? 'Get Started' : 'Next')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Semantics(
      label: 'Page ${index + 1} of $count',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: AppDurations.fast,
              width: i == index ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == index ? colors.primary : colors.outlineVariant,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }
}
