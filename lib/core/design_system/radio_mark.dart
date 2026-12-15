import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

/// Radio circle without its own tap handling; the row or card around it is the button.
class RadioMark extends StatelessWidget {
  const RadioMark({super.key, required this.selected});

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
