import 'package:drHeals/core/design_system/app_button.dart';
import 'package:drHeals/core/design_system/app_text_field.dart';
import 'package:drHeals/core/design_system/field_error.dart';
import 'package:drHeals/core/helper/pin.helper.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/features/login/widgets/mobile_number_formatter.dart';
import 'package:drHeals/features/login/widgets/or_divider.dart';
import 'package:drHeals/features/login/widgets/terms_footer.dart';
import 'package:drHeals/features/otp/controller/otp_controller.dart';
import 'package:drHeals/features/otp/widgets/resend_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class OTPView extends StatefulWidget {
  const OTPView({super.key, required this.mobile, required this.otpId, required this.contextProcess});

  final String mobile;
  final String otpId;
  final String contextProcess;

  @override
  State<OTPView> createState() => _OTPViewState();
}

class _OTPViewState extends State<OTPView> {
  final OTPController otpController = Get.put(OTPController());
  DateTime? _lastBackPressed;
  bool _showReferral = false;

  String get _displayNumber => '+91 ${MobileNumberFormatter.group(widget.mobile)}';

  @override
  void initState() {
    super.initState();
    otpController.init(widget.mobile, widget.otpId);
    WidgetsBinding.instance.addPostFrameCallback((_) => _showSentToast());
  }

  void _showSentToast() {
    if (mounted) SnackBarHelper.otpSent('OTP sent to $_displayNumber');
  }

  Future<void> _resend() async {
    if (await otpController.resendOTP()) _showSentToast();
  }

  void _changeNumber() {
    otpController.pinController.clear();
    otpController.errorMessage.value = '';
    context.pop();
  }

  void _onSystemBack() {
    final now = DateTime.now();
    final last = _lastBackPressed;
    if (last == null || now.difference(last) > const Duration(seconds: 2)) {
      _lastBackPressed = now;
      SnackBarHelper.exitToast();
    } else {
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onSystemBack();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: context.plainSystemBars,
        child: Scaffold(
          backgroundColor: context.appColors.surface,
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: AppSpacing.s1, top: AppSpacing.s3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            onPressed: _changeNumber,
                            tooltip: 'Back',
                            constraints: const BoxConstraints.tightFor(
                              width: AppSizes.touchMin,
                              height: AppSizes.touchMin,
                            ),
                            icon: const Icon(Symbols.arrow_back_rounded),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(AppSpacing.s4, 15, AppSpacing.s4, AppSpacing.s6),
                        child: _buildForm(context),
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
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final colors = context.appColors;
    final textStyles = context.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Welcome Back', style: textStyles.headlineMedium),
        Text(
          'Login to continue',
          style: textStyles.bodyLarge?.copyWith(fontSize: 15, height: 22 / 15, color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 17),
        Text.rich(
          TextSpan(
            text: 'Enter the 6-digit OTP sent to ',
            children: [
              TextSpan(
                // No-break spaces keep the number on one line.
                text: _displayNumber.replaceAll(' ', '\u00A0'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          style: textStyles.bodyMedium,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Semantics(
            button: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _changeNumber,
              child: Padding(
                // Inside the detector, so the gap below the link is tappable too.
                padding: const EdgeInsets.only(bottom: AppSpacing.s4),
                child: Text('Change Mobile Number', style: textStyles.titleSmall?.copyWith(color: colors.primary)),
              ),
            ),
          ),
        ),
        Obx(() {
          final error = otpController.errorMessage.value;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s4,
            children: [
              PinHelper(
                controller: otpController.pinController,
                hasError: error.isNotEmpty,
                onComplete: otpController.verifyOTP,
                onChanged: otpController.onChanged,
              ),
              if (error.isNotEmpty) FieldError(error),
            ],
          );
        }),
        const SizedBox(height: AppSpacing.s4),
        Obx(
          () => ResendRow(
            secondsLeft: otpController.otpResendCount.value,
            sending: otpController.isResending.value,
            onResend: otpController.isLoading.value ? null : _resend,
          ),
        ),
        const SizedBox(height: AppSpacing.s4),
        if (widget.contextProcess == 'signup') ...[
          if (_showReferral)
            AppTextField(
              label: 'Referral Code (Optional)',
              controller: otpController.referralCodeController,
              hintText: 'e.g. ANANYA50',
              prefixIcon: Symbols.redeem_rounded,
            )
          else
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => setState(() => _showReferral = true),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.s2,
                  children: [
                    Icon(Symbols.add_rounded, size: AppSizes.iconM),
                    Text('Enter Referral Code'),
                  ],
                ),
              ),
            ),
          const SizedBox(height: AppSpacing.s4),
        ],
        Obx(
          () => AppButton(
            label: 'Verify And Continue',
            loadingLabel: 'Verifying…',
            loading: otpController.isLoading.value,
            onPressed: otpController.verifyOTP,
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
            loading: otpController.isGuestLoading.value,
            onPressed: otpController.guestLogin,
          ),
        ),
      ],
    );
  }
}
