import 'package:get/get.dart';
import 'package:drHeals/core/utils/asset.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/custom_text_field.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/login/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/routes/app_router_name.dart';
import '../../../services/app_service.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = Get.put(LoginController());

    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        body: SafeArea(
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFFF0FDFA), Color(0xFFECFEFF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView(
                children: [
                  SizedBox(height: context.height * 0.1),
                  Align(alignment: Alignment.center, child: Image.asset(AssetUtil.logo(), width: 180)),
                  const SizedBox(height: 30),
                  Text("Welcome Back", textAlign: TextAlign.center, style: context.textStyles.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    "Login to continue",
                    textAlign: TextAlign.center,
                    style: context.textStyles.titleMedium?.copyWith(color: context.colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: context.colors.primaryContainer,
                      boxShadow: [BoxShadow(color: context.colors.shadow, blurRadius: 5, offset: const Offset(0, 5))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Mobile Number", style: context.textStyles.titleMedium?.copyWith(fontSize: 14, color: context.colors.onInverseSurface)),
                        const SizedBox(height: 5),
                        Form(
                          key: loginController.formKey,
                          child: CustomTextField(
                            controller: loginController.phoneController,
                            keyboardType: TextInputType.phone,
                            hintText: "Enter your mobile number",
                            prefixIcon: Icons.phone_outlined,
                            maxLength: 10,
                            padding: 4,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            onChanged: (value) => loginController.onChange(),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter phone number';
                              }
                              if (value.trim().length < 10) {
                                return 'Please enter a 10-digit phone number';
                              }
                              return null;
                            },
                          ),
                        ),

                        const SizedBox(height: 20),
                        Obx(() {
                          if (loginController.errorMessage.isEmpty) return const SizedBox.shrink();
                          return Column(
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Text(loginController.errorMessage.value, style: context.textStyles.titleSmall?.copyWith(color: context.colors.error)),
                              ),
                              const SizedBox(height: 5),
                            ],
                          );
                        }),
                        Obx(() {
                          return MainButton(text: 'Send OTP', onPressed: () => loginController.sendOTP(), isLoading: loginController.isLoading.value, isDisabled: !loginController.canSendOTP.value);
                        }),

                        const SizedBox(height: 20),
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
                        const SizedBox(height: 20),
                        Obx(() {
                          return MainButton(
                            text: 'Continue as Guest',
                            onPressed: () => loginController.guestLogin(),
                            isLoading: loginController.isGuestLoading.value,
                            borderColor: context.colors.outlineVariant,
                            buttonColor: context.colors.primaryContainer,
                            onButtonColor: context.colors.onInverseSurface,
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
