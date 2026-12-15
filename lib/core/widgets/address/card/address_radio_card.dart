import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/features/login/widgets/mobile_number_formatter.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Address as a radio option, for picking one from a list.
class AddressRadioCard extends StatelessWidget {
  const AddressRadioCard({super.key, required this.address, required this.selected, required this.onTap});

  final AddressData address;
  final bool selected;
  final VoidCallback onTap;

  (String, IconData) get _type => switch (address.addressCategory?.toLowerCase()) {
    'home' => ('Home', Symbols.home_rounded),
    'work' => ('Work', Symbols.work_rounded),
    _ => ('Other', Symbols.location_on_rounded),
  };

  String get _fullAddress {
    String join(List<String?> parts, String separator) =>
        parts.nonNulls.map((part) => part.trim()).where((part) => part.isNotEmpty).join(separator);
    final place = join([address.city, address.state], ', ');
    return join([
      address.completeAddress,
      address.landmark,
      join([place, address.pinCode], ' '),
    ], ', ');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.textStyles;
    final (label, icon) = _type;
    final titleColor = selected ? colors.onPrimaryContainer : colors.onSurface;
    final mobile = address.mobile ?? '';

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      child: Material(
        color: selected ? colors.primaryContainer : colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(
            color: selected ? colors.primary : colors.outlineVariant,
            width: selected ? AppBorder.focus : AppBorder.hairline,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s3,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: _RadioMark(selected: selected),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(icon, size: AppSizes.iconM, color: titleColor),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              label,
                              style: text.titleMedium?.copyWith(fontSize: 15, height: 20 / 15, color: titleColor),
                            ),
                          ),
                          if (address.isDefault ?? false) ...[const SizedBox(width: 6), const _DefaultBadge()],
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        address.fullName ?? '',
                        style: text.bodyMedium?.copyWith(
                          fontSize: 13,
                          height: 14 / 13,
                          fontWeight: FontWeight.w500,
                          color: titleColor,
                        ),
                      ),
                      Text(
                        _fullAddress,
                        style: text.bodySmall?.copyWith(height: 18 / 12, color: colors.onSurfaceVariant),
                      ),
                      if (mobile.isNotEmpty)
                        Text(
                          mobile.length == 10 ? '+91 ${MobileNumberFormatter.group(mobile)}' : mobile,
                          style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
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
}

class _RadioMark extends StatelessWidget {
  const _RadioMark({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: selected ? colors.primary : colors.outline, width: 2),
      ),
      child: selected
          ? Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
            )
          : null,
    );
  }
}

class _DefaultBadge extends StatelessWidget {
  const _DefaultBadge();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: AppRadius.xsAll),
      child: Text(
        'Default',
        style: context.textStyles.labelSmall?.copyWith(letterSpacing: 0.2, color: colors.onPrimaryContainer),
      ),
    );
  }
}
