import 'package:drHeals/core/design_system/app_button.dart';
import 'package:drHeals/core/design_system/app_text_field.dart';
import 'package:drHeals/core/design_system/error_note.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/login/controller/login_controller.dart';
import 'package:drHeals/features/login/widgets/login_header.dart';
import 'package:drHeals/features/login/widgets/mobile_number_formatter.dart';
import 'package:drHeals/features/login/widgets/or_divider.dart';
import 'package:drHeals/features/login/widgets/terms_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  String? _validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(' ', '');
    if (digits.isEmpty) return 'Please enter phone number';
    if (digits.length < 10) return 'Please enter a 10-digit phone number';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final loginController = Get.put(LoginController());

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.plainSystemBars,
      child: Scaffold(
        backgroundColor: context.appColors.surface,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const LoginHeader(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s6, AppSpacing.s4, AppSpacing.s6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Form(
                          key: loginController.formKey,
                          child: AppTextField(
                            label: 'Mobile Number',
                            controller: loginController.phoneController,
                            keyboardType: TextInputType.phone,
                            hintText: 'Enter your mobile number',
                            helperText: 'We’ll send a 6-digit OTP by SMS',
                            prefixText: '+91',
                            inputFormatters: const [MobileNumberFormatter()],
                            onChanged: (_) => loginController.onChange(),
                            validator: _validatePhone,
                          ),
                        ),
                        Obx(() {
                          final message = loginController.errorMessage.value;
                          if (message.isEmpty) return const SizedBox(height: AppSpacing.s4);
                          return Padding(
                            padding: const EdgeInsets.only(top: 28, bottom: AppSpacing.s4),
                            child: ErrorNote(message),
                          );
                        }),
                        Obx(
                          () => AppButton(
                            label: 'Send OTP',
                            loadingLabel: 'Sending OTP…',
                            loading: loginController.isLoading.value,
                            onPressed: loginController.canSendOTP.value ? loginController.sendOTP : null,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: AppSpacing.s4),
                          child: OrDivider(),
                        ),
                        Obx(
                          () => AppButton.outlined(
                            label: 'Continue as Guest',
                            loadingLabel: 'Continuing…',
                            loading: loginController.isGuestLoading.value,
                            onPressed: loginController.guestLogin,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s5),
                    child: TermsFooter(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
