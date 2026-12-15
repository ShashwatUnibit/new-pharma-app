import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainButtonComponent extends StatelessWidget {
  const MainButtonComponent({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = double.infinity,
    this.height = AppSizes.buttonHeight,
    this.backgroundColor,
    this.textColor,
    this.preIcon,
    this.postIcon,
    this.iconSize = 18,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    this.borderColor,
     this.semanticLabel = "Main Button",
  });

  final double width;
  final double height;
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback onPressed;
  final IconData? preIcon;
  final IconData? postIcon;
  final double iconSize;
  final MainAxisAlignment mainAxisAlignment;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? borderColor;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      child: MaterialButton(
        onPressed: onPressed,
        minWidth: 0,
        padding: EdgeInsets.zero,
        visualDensity: VisualDensity.compact,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          width: width,
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: backgroundColor ?? context.theme.colorScheme.primary,
            border: borderColor != null ? Border.all(
              color: borderColor!,
            ): null,
          ),
          child: Row(
            mainAxisAlignment: mainAxisAlignment,
            children: [
              if (preIcon != null) ...[
                Icon(
                  preIcon,
                  size: iconSize,
                  color: textColor ?? context.theme.colorScheme.onPrimary,
                ),
                SizedBox(width: 8),
              ],
      
              Flexible(
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: fontWeight,
                    fontSize: fontSize,
                    color: textColor ?? context.theme.colorScheme.onPrimary,
                  ),
                ),
              ),
      
              if (postIcon != null) ...[
                SizedBox(width: 8),
                Icon(
                  postIcon,
                  size: iconSize,
                  color: textColor ?? context.theme.colorScheme.onPrimary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
