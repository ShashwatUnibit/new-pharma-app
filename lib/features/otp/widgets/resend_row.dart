import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Countdown, then the "Resend OTP" button, with the SMS hint on the right.
class ResendRow extends StatelessWidget {
  const ResendRow({super.key, required this.secondsLeft, required this.sending, required this.onResend});

  final int secondsLeft;
  final bool sending;
  final VoidCallback? onResend;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textStyles = context.textStyles;
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: secondsLeft > 0
                ? Text.rich(
                    TextSpan(
                      text: 'Resend OTP in ',
                      children: [
                        TextSpan(
                          text: '${secondsLeft ~/ 60}:${(secondsLeft % 60).toString().padLeft(2, '0')}',
                          style: TextStyle(color: colors.onSurface, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    style: textStyles.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  )
                : TextButton(
                    onPressed: sending ? null : onResend,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(sending ? 'Sending OTP…' : 'Resend OTP'),
                  ),
          ),
        ),
        Icon(Symbols.sms_rounded, size: AppSizes.iconS, color: colors.onSurfaceVariant),
        const SizedBox(width: AppSpacing.s1),
        Text('Auto-reading SMS', style: textStyles.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
      ],
    );
  }
}
