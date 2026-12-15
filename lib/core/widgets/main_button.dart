import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? preIcon;
  final IconData? postIcon;
  final Color? buttonColor;
  final Color? onButtonColor;
  final Color? borderColor;
  final double width;
  final double height;
  final double borderRadius;
  final double fontSize;
  final bool isLoading;
  final bool isDisabled;

  const MainButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.preIcon,
    this.postIcon,
    this.buttonColor,
    this.onButtonColor,
    this.borderColor,
    this.width = double.infinity,
    this.height = AppSizes.buttonHeight,
    this.borderRadius = 15,
    this.fontSize = 16,
    this.isLoading = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading || isDisabled ? null : () => onPressed(),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
      ),
      child: Opacity(
        opacity: isDisabled || isLoading ? 0.5 : 1.0,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: buttonColor ?? context.colors.primary,
            borderRadius: BorderRadius.circular(borderRadius),
            border: borderColor != null ? Border.all(color: borderColor!, width: 1) : null,
          ),
          child: isLoading
              ? Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      valueColor: AlwaysStoppedAnimation<Color>(onButtonColor ?? context.colors.onPrimary),
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (preIcon != null) ...[
                      Icon(preIcon, size: fontSize + 3, color: onButtonColor ?? context.colors.onPrimary),
                      SizedBox(width: fontSize * 0.45),
                    ],
                    Text(
                      text,
                      style: context.textStyles.titleMedium?.copyWith(
                        color: onButtonColor ?? context.colors.onPrimary,
                        fontSize: fontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (postIcon != null) ...[
                      SizedBox(width: fontSize * 0.45),
                      Icon(postIcon, size: fontSize + 3, color: onButtonColor ?? context.colors.onPrimary),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
