import 'package:drHeals/core/design_system/arc_spinner.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Full-width button. While [loading] it shows a spinner with [loadingLabel] and ignores taps.
class AppButton extends StatelessWidget {
  const AppButton({super.key, required this.label, required this.onPressed, this.loading = false, this.loadingLabel})
    : _outlined = false,
      pill = false;

  const AppButton.outlined({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.loadingLabel,
    this.pill = false,
  }) : _outlined = true;

  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;
  final bool loading;
  final String? loadingLabel;
  final bool _outlined;

  /// Fully rounded ends.
  final bool pill;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final child = loading
        ? Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              ArcSpinner(color: _outlined ? colors.primary : colors.onPrimary, strokeWidth: 2.5),
              Flexible(child: Text(loadingLabel ?? label)),
            ],
          )
        : Text(label, textAlign: TextAlign.center);
    // A null callback would paint the disabled colours, so loading keeps one and blocks the taps.
    final callback = loading ? () {} : onPressed;
    return IgnorePointer(
      ignoring: loading,
      child: SizedBox(
        width: double.infinity,
        child: _outlined
            ? OutlinedButton(
                onPressed: callback,
                style: pill ? OutlinedButton.styleFrom(shape: const StadiumBorder()) : null,
                child: child,
              )
            : FilledButton(onPressed: callback, child: child),
      ),
    );
  }
}
