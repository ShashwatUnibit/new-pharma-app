import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

/// Six OTP boxes. [onComplete] runs when the sixth digit lands.
class PinHelper extends StatelessWidget {
  final TextEditingController controller;
  final bool hasError;
  final VoidCallback onComplete;
  final ValueChanged<String> onChanged;

  const PinHelper({
    super.key,
    required this.controller,
    required this.onComplete,
    required this.onChanged,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final restWidth = hasError ? AppBorder.focus : AppBorder.control;
    return PinCodeTextField(
      appContext: context,
      controller: controller,
      autoDisposeControllers: false,
      length: 6,
      animationType: AnimationType.fade,
      autovalidateMode: AutovalidateMode.disabled,
      errorTextSpace: 0,
      onCompleted: (_) => onComplete(),
      onChanged: onChanged,
      cursorColor: colors.primary,
      textStyle: context.textStyles.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        fieldHeight: 54,
        fieldWidth: 46,
        borderRadius: AppRadius.smAll,
        inactiveColor: hasError ? colors.error : colors.outline,
        activeColor: hasError ? colors.error : colors.onSurfaceVariant,
        selectedColor: hasError ? colors.error : colors.primary,
        inactiveBorderWidth: restWidth,
        activeBorderWidth: restWidth,
        selectedBorderWidth: AppBorder.focus,
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    );
  }
}
