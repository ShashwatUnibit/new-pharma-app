import 'package:drHeals/core/design_system/field_error.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Outlined field with its label above and a helper or error line below. Works inside a [Form].
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hintText,
    this.helperText,
    this.prefixText,
    this.prefixIcon,
    this.keyboardType,
    this.inputFormatters,
    this.onChanged,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? helperText;

  /// Fixed text before the value, with a divider after it (e.g. "+91").
  final String? prefixText;

  /// Leading icon; ignored when [prefixText] is set.
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textStyles = context.textStyles;
    final valueStyle = textStyles.bodyLarge?.copyWith(fontSize: 15, height: 20 / 15);
    final helper = helperText;
    final prefix = prefixText;
    final icon = prefixIcon;
    // InputDecorator adds 4 dp after the prefix.
    const prefixPadding = EdgeInsets.only(left: AppSpacing.s4, right: AppSpacing.s1);

    return FormField<String>(
      validator: (_) => validator?.call(controller.text),
      builder: (field) {
        final error = field.errorText;
        final errorBorder = error == null ? null : context.theme.inputDecorationTheme.errorBorder;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            ExcludeSemantics(
              child: Text(label, style: textStyles.titleSmall?.copyWith(fontSize: 13, height: 16 / 13)),
            ),
            Semantics(
              label: label,
              child: TextField(
                controller: controller,
                keyboardType: keyboardType,
                inputFormatters: inputFormatters,
                onChanged: onChanged,
                style: valueStyle,
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.all(AppSpacing.s4),
                  hintText: hintText,
                  hintStyle: valueStyle?.copyWith(color: colors.onSurfaceVariant),
                  enabledBorder: errorBorder,
                  focusedBorder: errorBorder,
                  prefixIconConstraints: const BoxConstraints(),
                  prefixIcon: prefix == null
                      ? (icon == null
                            ? null
                            : Padding(
                                padding: prefixPadding,
                                child: Icon(icon, size: AppSizes.iconM, color: colors.onSurfaceVariant),
                              ))
                      : Padding(
                          padding: prefixPadding,
                          child: Container(
                            padding: const EdgeInsets.only(right: AppSpacing.s2),
                            decoration: BoxDecoration(
                              border: Border(right: BorderSide(color: colors.outlineVariant)),
                            ),
                            child: Text(prefix, style: valueStyle?.copyWith(fontWeight: FontWeight.w600)),
                          ),
                        ),
                ),
              ),
            ),
            if (error != null)
              FieldError(error)
            else if (helper != null)
              Text(helper, style: textStyles.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
          ],
        );
      },
    );
  }
}
