import 'package:flutter/material.dart';
import '../utils/theme.util.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PinHelper extends StatelessWidget {
  final TextEditingController controller;
  final Color fillColor;
  final double fieldWidth;
  final FocusNode? focusNode;
  final Function onComplete;
  final Function onChanged;

  const PinHelper({super.key, required this.controller, required this.fillColor, required this.fieldWidth, this.focusNode, required this.onComplete, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      focusNode: focusNode,
      appContext: context,
      controller: controller,
      autoDisposeControllers: false,
      length: 6,
      animationType: AnimationType.fade,
      onCompleted: (value) => onComplete(),
      onChanged: (value) => onChanged(value),
      pinTheme: PinTheme(
        fieldHeight: fieldWidth,
        fieldWidth: fieldWidth,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        disabledBorderWidth: 1,
        inactiveBorderWidth: 1,
        inactiveFillColor: fillColor,
        inactiveColor: context.colors.outline,
        selectedFillColor: fillColor,
        selectedColor: context.colors.primary,
        activeFillColor: fillColor,
        activeColor: context.colors.primary,
        selectedBorderWidth: 1,
        activeBorderWidth: 1,
        borderWidth: 1,
        shape: PinCodeFieldShape.box,
      ),
      enableActiveFill: true,
      keyboardType: TextInputType.number,
    );
  }
}
