import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:drHeals/core/helper/pin.helper.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/features/otp/controller/otp_controller.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../services/app_service.dart';

class OTPView extends StatelessWidget {
  OTPView({super.key, required this.mobile, required this.otpId, required this.contextProcess});

  final String mobile;
  final String otpId;
  final String contextProcess;
  final OTPController otpController = Get.put(OTPController());

  @override
  Widget build(BuildContext context) {
    otpController.init(mobile, otpId);
    DateTime? lastBackPressed;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        final now = DateTime.now();
        if (lastBackPressed == null || now.difference(lastBackPressed!) > const Duration(seconds: 2)) {
          lastBackPressed = now;
          SnackBarHelper.exitToast();
          return;
        } else {
          SystemNavigator.pop();
        }
        return;
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: context.colors.surface,
          body: SafeArea(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFFF0FDFA), Color(0xFFECFEFF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              child: ListView(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  Align(alignment: Alignment.center, child: Image.asset(AssetUtil.logo(), width: 150)),
                  const SizedBox(height: 15),
                  Text(
                    "Welcome Back",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: context.colors.onSurface),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Login to continue",
                    textAlign: TextAlign.center,
                    style: context.textStyles.titleMedium?.copyWith(color: context.colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: context.colors.primaryContainer,
                      boxShadow: [BoxShadow(color: context.colors.shadow, blurRadius: 50, offset: const Offset(0, 15))],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Enter the 6-digit OTP sent to",
                          textAlign: TextAlign.center,
                          style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: context.colors.onSurfaceVariant),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          mobile,
                          style: context.textStyles.titleMedium?.copyWith(color: context.colors.primary, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 10),
                        if (contextProcess == "signup") ...[
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Enter Referral Code",
                              style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: context.colors.onInverseSurface, fontWeight: FontWeight.w600),
                            ),
                          ),
                          const SizedBox(height: 5),
                          CustomTextField(controller: otpController.referralCodeController, keyboardType: TextInputType.text, hintText: "Referral Code (Optional)", padding: 4),
                          const SizedBox(height: 15),
                        ],
                        PinHelper(
                          controller: otpController.pinController,
                          fillColor: context.colors.surface,
                          fieldWidth: 45,
                          onComplete: () => otpController.verifyOTP(),
                          onChanged: (value) => otpController.onChanged(value),
                        ),
                        const SizedBox(height: 5),
                        Obx(
                          () => otpController.errorMessage.value.isNotEmpty
                              ? Padding(
                                  padding: EdgeInsets.only(bottom: 5),
                                  child: Text(
                                    otpController.errorMessage.value,
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: context.colors.error),
                                  ),
                                )
                              : SizedBox.shrink(),
                        ),
                        Obx(() {
                          return MainButton(
                            text: 'Verify And Continue',
                            onPressed: () => otpController.verifyOTP(),
                            isLoading: otpController.isLoading.value,
                            isDisabled: !otpController.canVerify.value,
                          );
                        }),

                        const SizedBox(height: 10),

                        Obx(() {
                          return GestureDetector(
                            onTap: (otpController.isLoading.value || otpController.otpResendCount.value > 0) ? null : () => otpController.resendOTP(),
                            child: Text(
                              key: ValueKey(otpController.otpResendCount.value),
                              otpController.otpResendCount.value > 0 ? "Resend OTP in ${otpController.otpResendCount.value}s" : "Resend OTP",
                              style: context.textStyles.titleSmall?.copyWith(
                                fontSize: 14,
                                color: (otpController.isLoading.value || otpController.otpResendCount.value > 0) ? context.colors.onSurfaceVariant : context.colors.primary,
                              ),
                            ),
                          );
                        }),

                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () {
                            otpController.pinController.clear();
                            otpController.errorMessage.value = '';
                            context.pop();
                          },
                          child: Text("Change Mobile Number", style: context.textStyles.titleSmall?.copyWith(fontSize: 14, fontWeight: FontWeight.w800)),
                        ),

                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(child: Divider(color: context.colors.outlineVariant)),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text("OR", style: context.textStyles.titleSmall?.copyWith(color: context.colors.onSurfaceVariant)),
                            ),
                            Expanded(child: Divider(color: context.colors.outlineVariant)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Obx(() {
                          return MainButton(
                            text: 'Continue as Guest',
                            onPressed: () => otpController.guestLogin(),
                            isLoading: otpController.isGuestLoading.value,
                            borderColor: context.colors.outlineVariant,
                            buttonColor: context.colors.primaryContainer,
                            onButtonColor: context.colors.onInverseSurface,
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Obx(() {
                    final appConfig = Get.find<AppController>().state.appConfig;
                    return RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "By continuing, you agree to our ",
                        style: context.textStyles.titleSmall,
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: GestureDetector(
                              onTap: () => appRouter.pushNamed(AppRoutes.termsAndConditions, extra: {"termsAndConditions": appConfig.termsAndConditions ?? ""}),
                              child: Text("Terms and Conditions", style: context.textStyles.titleSmall?.copyWith(color: context.colors.primary)),
                            ),
                          ),
                          TextSpan(text: " and ", style: context.textStyles.titleSmall),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: GestureDetector(
                              onTap: () => appRouter.pushNamed(AppRoutes.privacyPolicy, extra: {"privacyPolicy": appConfig.privacyPolicy ?? ""}),
                              child: Text("Privacy Policy", style: context.textStyles.titleSmall?.copyWith(color: context.colors.primary)),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
