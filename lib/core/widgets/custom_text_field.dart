import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final int? maxLines;
  final int? minLines;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool filled;
  final Color? fillColor;
  final FocusNode? focusNode;
  final void Function(String)? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final double? padding;
  final double borderRadius;
  final double borderWidth;

  const CustomTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines = 1,
    this.minLines,
    this.onChanged,
    this.validator,
    this.readOnly = false,
    this.onTap,
    this.filled = true,
    this.fillColor,
    this.focusNode,
    this.onFieldSubmitted,
    this.textInputAction,
    this.maxLength,
    this.inputFormatters,
    this.padding,
    this.borderRadius = 12,
    this.borderWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
      onChanged: onChanged,
      validator: validator,
      readOnly: readOnly,
      autofocus: false,
      onTap: onTap,
      onFieldSubmitted: onFieldSubmitted,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      style: TextStyle(color: colors.onSurface.withValues(alpha: readOnly && onTap == null ? 0.6 : 1.0)),
      decoration: InputDecoration(
        contentPadding: padding != null ? EdgeInsets.symmetric(horizontal: 5, vertical: padding!) : null,
        labelText: labelText,
        counterText: '',
        floatingLabelStyle: TextStyle(color: colors.onSurfaceVariant.withValues(alpha: readOnly ? 0.6 : 1.0)),
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: colors.onSurfaceVariant.withValues(alpha: readOnly ? 0.6 : 1.0)) : null,
        suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: colors.onSurfaceVariant.withValues(alpha: readOnly ? 0.6 : 1.0)) : null,
        filled: filled,
        fillColor: fillColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(borderRadius)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colors.outline, width: borderWidth),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colors.error, width: borderWidth),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colors.outline.withValues(alpha: 0.2)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colors.outline, width: borderWidth),
        ),
      ),
    );
  }
}
