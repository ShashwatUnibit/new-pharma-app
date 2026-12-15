import 'package:drHeals/core/design_system/app_button.dart';
import 'package:drHeals/core/design_system/app_text_field.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/addDetails/controller/addDetails.controller.dart';
import 'package:drHeals/features/addDetails/widgets/why_provide_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

class AddDetailsView extends StatelessWidget {
  const AddDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddDetailsController());
    final colors = context.appColors;
    final textStyles = context.textStyles;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.plainSystemBars,
      child: Scaffold(
        backgroundColor: colors.surface,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s5, AppSpacing.s4, AppSpacing.s6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Flexible(child: _WelcomeBadge()),
                          Obx(
                            () => TextButton(
                              onPressed: controller.isLoading.value ? null : controller.skipAndContinue,
                              child: const Text('Skip for now'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s3),
                      Text('Tell us about you', style: textStyles.displaySmall),
                      Text(
                        'So we can address you and send order updates.',
                        style: textStyles.bodyLarge?.copyWith(
                          fontSize: 15,
                          height: 22 / 15,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      AppTextField(
                        label: 'Full Name',
                        controller: controller.fullNameController,
                        keyboardType: TextInputType.name,
                        hintText: 'Enter your full name',
                        prefixIcon: Symbols.person_rounded,
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      AppTextField(
                        label: 'Email',
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        hintText: 'Enter your email address',
                        prefixIcon: Symbols.mail_rounded,
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      const WhyProvideCard(),
                      const SizedBox(height: AppSpacing.s4),
                      Row(
                        spacing: 6,
                        children: [
                          Icon(Symbols.lock_rounded, size: AppSizes.iconS, color: colors.onSurfaceVariant),
                          Expanded(
                            child: Text(
                              'Your information is secure and will never be shared with third parties',
                              style: textStyles.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s6),
                      const Spacer(),
                      Obx(
                        () => AppButton(
                          label: 'Continue',
                          loadingLabel: 'Saving…',
                          loading: controller.isLoading.value,
                          onPressed: controller.updateProfile,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeBadge extends StatelessWidget {
  const _WelcomeBadge();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: colors.accent, borderRadius: AppRadius.pillAll),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s1,
        children: [
          Icon(Symbols.waving_hand_rounded, size: 14, color: colors.onAccent),
          Flexible(
            child: Text(
              'Welcome!',
              style: context.textStyles.labelMedium?.copyWith(color: colors.onAccent, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
