import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Consent line with links to the two policy pages.
class TermsFooter extends StatefulWidget {
  const TermsFooter({super.key});

  @override
  State<TermsFooter> createState() => _TermsFooterState();
}

class _TermsFooterState extends State<TermsFooter> {
  late final TapGestureRecognizer _terms = TapGestureRecognizer()..onTap = _openTerms;
  late final TapGestureRecognizer _privacy = TapGestureRecognizer()..onTap = _openPrivacy;

  @override
  void dispose() {
    _terms.dispose();
    _privacy.dispose();
    super.dispose();
  }

  void _openTerms() {
    final config = Get.find<AppController>().state.appConfig;
    appRouter.pushNamed(AppRoutes.termsAndConditions, extra: {"termsAndConditions": config.termsAndConditions ?? ""});
  }

  void _openPrivacy() {
    final config = Get.find<AppController>().state.appConfig;
    appRouter.pushNamed(AppRoutes.privacyPolicy, extra: {"privacyPolicy": config.privacyPolicy ?? ""});
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final link = TextStyle(color: colors.primary, fontWeight: FontWeight.w600);
    return Text.rich(
      TextSpan(
        text: 'By continuing, you agree to our ',
        children: [
          TextSpan(text: 'Terms and Conditions', style: link, recognizer: _terms),
          const TextSpan(text: ' and '),
          TextSpan(text: 'Privacy Policy', style: link, recognizer: _privacy),
        ],
      ),
      textAlign: TextAlign.center,
      style: context.textStyles.bodySmall?.copyWith(color: colors.onSurfaceVariant),
    );
  }
}
